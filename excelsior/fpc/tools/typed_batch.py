"""Generate and compile typed Pascal candidates without replacing saved ports."""
import argparse
from collections import Counter
import csv
from pathlib import Path
import re
import shlex
import subprocess
from tempfile import TemporaryDirectory

from m2pas import ROOT, SYS, Parser, TranslationError, translate
from port_batch import SEARCH, static_program
from typed_units import generate_unit

SOURCE = SYS.parent
OUT = ROOT/'build/typed'
DYNAMIC = re.compile(r'\b(?:ICell|TImports|ArcBinary|ExArchive|TStaticOps)\b|\bK_\w+\s*\(', re.I)


def core_unit(path):
    # Always start from Modula, including files with a handwritten Pascal port.
    first = Parser(path, {}, typed=True)
    if first.word == 'IMPLEMENTATION':
        if not path.with_suffix('.d').is_file():
            first.fail('missing sibling .d')
        if '.' in path.stem:
            first.fail('alternate implementation name')
        text = translate(path.with_suffix(''), typed=True)
        name = 'ex'+path.stem.lower()
    else:
        name, text = static_program(path, typed=True)
    return name.lower()+'.pas', text


def generate(path, origins=None):
    try:
        name, text = core_unit(path)
    except TranslationError as exc:
        try:
            name, text = generate_unit(path, origins)
        except TranslationError:
            raise exc from None
    match = DYNAMIC.search(text)
    if match:
        raise TranslationError(f'unsupported runtime dependency {match[0]}')
    return name, text


def compile_unit(path, fpc, origins=None):
    relative = path.relative_to(SOURCE)
    try:
        name, text = generate(path, origins)
    except (TranslationError, UnicodeError) as exc:
        return 'blocked', str(exc).replace(str(SOURCE)+'/', '')
    target = OUT/relative/name
    target.parent.mkdir(parents=True, exist_ok=True)
    # Use a fresh unit cache for each historical variant. Only publish after FPC.
    with TemporaryDirectory(dir=OUT) as tmp:
        unit = Path(tmp)/name
        unit.write_text(text)
        cmd = [*fpc, '-Mobjfpc', '-Cr', '-Co', '-Ci', *SEARCH, '-FU'+tmp, str(unit)]
        try:
            proc = subprocess.run(cmd, cwd=ROOT, stdout=subprocess.PIPE,
                                  stderr=subprocess.STDOUT, text=True, errors='replace', timeout=60)
        except subprocess.TimeoutExpired:
            return 'error', 'FPC timeout'
        if proc.returncode:
            message = next((s for s in proc.stdout.splitlines() if re.search('Error:|Fatal:', s)),
                           proc.stdout[-300:])
            return 'error', message.replace(tmp+'/', '')
        unit.replace(target)
    return 'compiled', str(target.relative_to(OUT))


def inventory(paths, folder):
    """List dependencies even when the first unresolved name blocks emission."""
    headers = set(paths)
    headers.update(p.with_suffix('.d') for p in paths if p.with_suffix('.d').is_file())
    coverage = Counter()
    with (folder/'imports.csv').open('w', newline='') as stream:
        rows = csv.writer(stream)
        rows.writerow(['source', 'line', 'module', 'member', 'local', 'diagnostic'])
        for path in sorted(headers):
            relative = path.relative_to(SOURCE)
            try:
                parser = Parser(path, {}, typed=True)
                kind = parser.word if parser.word in ('DEFINITION', 'IMPLEMENTATION') else None
                parser.header(kind, resolve=False)
            except (TranslationError, UnicodeError) as exc:
                rows.writerow([relative, '', '', '', '', str(exc).replace(str(SOURCE)+'/', '')])
                continue
            for item in parser.import_nodes:
                rows.writerow([relative, item.line, item.module, item.member, item.local, ''])
            coverage.update({item.module for item in parser.import_nodes})
    print('Most imported modules (distinct source files):',
          ', '.join(f'{name} {n}' for name, n in coverage.most_common(5)))


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('source', nargs='?', default='.', help='file or directory under excelsior/src')
    ap.add_argument('--fpc', default='fpc')
    args = ap.parse_args()
    root = (SOURCE/args.source).resolve()
    if root != SOURCE and SOURCE not in root.parents:
        ap.error('source outside excelsior/src')
    paths = sorted(root.rglob('*.m')) if root.is_dir() else [root]
    if not paths or not all(p.is_file() and p.suffix == '.m' for p in paths):
        ap.error('expected Modula-2 .m sources')
    report = OUT/'report.csv' if root == SOURCE else OUT/root.relative_to(SOURCE)/'report.csv'
    report.parent.mkdir(parents=True, exist_ok=True)
    inventory(paths, report.parent)
    counts, problems = Counter(), Counter()
    services, bindings = [], []
    distinct = set()
    with report.open('w', newline='') as stream:
        rows = csv.writer(stream)
        rows.writerow(['source', 'status', 'output or first diagnostic'])
        for path in paths:
            origins = {}
            status, note = compile_unit(path, shlex.split(args.fpc), origins)
            counts[status] += 1
            rows.writerow([path.relative_to(SOURCE), status, note])
            if status == 'compiled':
                distinct.add(path.read_bytes())
                for key,decl in sorted(origins.items()):
                    bindings.append((path.relative_to(SOURCE), key, decl.kind,
                                     decl.path.relative_to(ROOT.parent), decl.line))
            if status == 'compiled' and Path(note).name.startswith('extyped'):
                code = (OUT/note).read_text()
                services.append((path.relative_to(SOURCE), note, sorted(set(
                    re.findall(r'\bHost_\w+', code)))))
            if status == 'blocked':
                reason = re.sub(r'^.*?:\d+: ', '', note)
                if not reason.startswith('expected '):
                    reason = reason.split(', got ')[0]
                problems[reason] += 1
            if len(paths)==1:
                print(note)
    print(f"{len(paths)} sources: {counts['compiled']} compiled, "
          f"{counts['blocked']} blocked, {counts['error']} FPC errors")
    print(f'{len(distinct)} byte-distinct .m sources compiled')
    with (report.parent/'definitions.csv').open('w', newline='') as stream:
        rows = csv.writer(stream)
        rows.writerow(['source', 'import', 'kind', 'definition (excelsior)', 'line'])
        rows.writerows(bindings)
    print(f'{len(bindings)} imports resolved from .d files in {len({r[0] for r in bindings})} sources')
    with (report.parent/'services.csv').open('w', newline='') as stream:
        rows = csv.writer(stream)
        rows.writerow(['source', 'unit', 'required host members'])
        for source, unit, required in services:
            rows.writerow([source, unit, ', '.join(required)])
    print(f'{len(services)} class units, {sum(bool(r) for _, _, r in services)} require host bindings')
    for reason, n in problems.most_common(6):
        print(f'{n:4}  {reason}')
    print(report.relative_to(ROOT))
    if counts['error'] or (len(paths)==1 and counts['blocked']):
        raise SystemExit(1)


if __name__ == '__main__':
    main()

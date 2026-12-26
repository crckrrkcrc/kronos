"""Translate whole modules in isolation. Keep a diagnostic for every input."""
import argparse
from collections import Counter
import csv
from pathlib import Path
import re
import shlex
import subprocess
import sys
from tempfile import TemporaryDirectory

from inventory import sources
from archive_pas import Archive
from mxprogram import Program
from incmd_api import DIRS as I86_DIRS
from m2pas import (ROOT, SYS, Parser, ProgramParser, TreeParser, TranslationError,
                   translate)


ARCHIVE_SOURCES = {SYS.parent/relative for relative in
                   (ROOT/'tools/archive-set.txt').read_text().splitlines()}

NATIVE = {
    SYS/'drvvm/XD.m': ROOT/'src/sys/drvvm/exxddriver.pas',
    SYS/'api/regExpr.m': ROOT/'src/sys/api/exregexp.pas',
    SYS/'api/fsWalk.m': ROOT/'src/sys/api/exfswalk.pas',
    SYS/'util/ex/excal.m': ROOT/'src/sys/util/ex/exexcal.pas',
    SYS/'os/Users.m': ROOT/'src/sys/os/exaccounts.pas',
    SYS/'pure/Formats.m': ROOT/'src/sys/pure/exformats.pas',
    SYS/'lib/Lexicon.m': ROOT/'src/sys/lib/exlexicon.pas',
    SYS/'lib/CPD.m': ROOT/'src/sys/lib/excpd.pas',
    SYS/'drvvm/MOUSEqq.m': ROOT/'src/sys/drvvm/exmouseqq.pas',
    SYS/'util/ex/exMacro.m': ROOT/'src/sys/util/ex/exexmacro.pas',
    SYS/'util/ex/exMem.m': ROOT/'src/sys/util/ex/exexmem.pas',
    SYS/'lib/Heap.m': ROOT/'src/sys/lib/exheap.pas',
    SYS/'os/osFiles.m': ROOT/'src/sys/os/osFiles.pas',
    SYS/'lib/BIO.m': ROOT/'src/sys/lib/exbio.pas',
    SYS/'lib/tskArgs.m': ROOT/'src/sys/lib/extskargs.pas',
    SYS/'lib/tskEnv.m': ROOT/'src/sys/lib/extaskenv.pas',
    SYS/'lib/StdIO.m': ROOT/'src/sys/lib/exstreams.pas',
    SYS/'api/realMath.m': ROOT/'src/sys/api/exrealmath.pas',
    SYS/'util/ex/exTex.m': ROOT/'src/sys/util/ex/exextex.pas',
    SYS/'pure/Random.m': ROOT/'src/sys/pure/exrandom.pas',
    SYS/'pure/lowLevel.m': ROOT/'src/sys/pure/exlowlevel.pas',
    SYS/'lib/Tasks.m': ROOT/'src/sys/lib/extasks.pas',
    SYS/'lib/Threads.m': ROOT/'src/sys/lib/exthreads.pas',
    SYS/'lib/Signals.m': ROOT/'src/sys/lib/exsignals.pas',
    SYS/'lib/Time.m': ROOT/'src/sys/lib/extime.pas',
    SYS/'util/major/cp.m': ROOT/'src/sys/util/major/excopy.pas',
    SYS/'util/major/time.m': ROOT/'src/sys/util/major/extimecmd.pas',
}


# The commands are linked into exshell and exercised by testmodules.
LINKED = {SYS/'util/major'/(name+'.m') for name in ('ascii','mou','txc','unpkr','dt','diff','find','load','patch','tmspo','rm','mkfs','ln','mv','chmode','mknode')}


USER_DIRS = {
    unit: 'src/users/eugene/'+directory
    for directory, units in {
        'abc': 'abcbuf abcdefs',
        'cds': 'pointsheap bmp brd cdshash gph tm vs',
        'm86': 'incmd',
        'ped.1': 'genlib',
    }.items() for unit in units.split()
}
CORE_DIRS = (ROOT/'tools/core.dirs').read_text().split()
SEARCH = [flag+directory for directory in CORE_DIRS for flag in ('-Fu','-Fi')]
SEARCH.extend('-Fu'+directory for directory in sorted(set(USER_DIRS.values())))


def user_ports(directories, modules):
    # Explicit paths only. Other versions with the same basename may have
    # different interfaces or implementations.
    for directory in directories:
        for module, unit in modules.items():
            path = SYS.parent/'users'/directory/(module+'.m')
            if not path.is_file() or path in NATIVE:
                raise ValueError(path)
            NATIVE[path] = ROOT/USER_DIRS[unit]/('ex'+unit+'.pas')


user_ports(('eugene/abc', 'misc/abc/old'), {
    'abcDefs': 'abcdefs', 'vocdefs': 'abcdefs',
    'abcBuf': 'abcbuf', 'vocbuf': 'abcbuf',
})
user_ports(('eugene/abc_new', 'misc/abc'), {'abcBuf': 'abcbuf'})
user_ports(('eugene/'+d for d in I86_DIRS), {'inCmd': 'incmd'})
user_ports(('eugene/ped.1', 'eugene/ped.9', 'eugene/ped1'), {'genlib': 'genlib'})
cds = ('eugene/cds', 'eugene/ped.10')
editors = cds + ('eugene/ped-exciv', 'eugene/ped.6')
user_ports(cds, {'PointsHeap': 'pointsheap', 'tm': 'tm', 'vs': 'vs'})
user_ports(editors, {'bmp': 'bmp', 'brd': 'brd', 'gph': 'gph'})
user_ports(editors + ('eugene/ped',), {'cdsHash': 'cdshash'})


def convert(path):
    if path in NATIVE:
        native = NATIVE[path]
        return native.stem, native.read_text()
    first = Parser(path, {})
    if first.word == 'IMPLEMENTATION':
        if not path.with_suffix('.d').is_file():
            first.fail('missing sibling .d')
        if path.stem.count('.'):
            first.fail('alternate implementation name')
        body = translate(path.with_suffix(''), strings=path == SYS/'pure/Strings.m')
        return 'ex'+path.stem.lower(), body
    try:
        return static_program(path)
    except TranslationError:
        if first.word != 'MODULE':
            raise
        return Program(path).generate()


def static_program(path, *, typed=False):
    program = ProgramParser(path, {}, typed=typed)
    program.header(resolve=not typed)
    tree = 'fsWalk' in program.aliases.values() or any(i.module == 'fsWalk' for i in program.import_nodes)
    cls = TreeParser if tree else ProgramParser
    program = cls(path, {}, typed=typed)
    name, body = program.translate()
    return name.lower(), body


def check(path, dest, fpc, archive=False):
    translated = None
    try:
        name, body = convert(path)
    except (TranslationError, UnicodeError) as error:
        if not archive:
            return 'blocked', str(error).replace(str(SYS.parent)+'/', '')
        try:
            translated = Archive(path)
            name, body = translated.generate()
        except TranslationError as reason:
            return 'blocked', str(reason)
    target = dest / path.relative_to(SYS.parent)
    target.mkdir(parents=True, exist_ok=True)
    unit = target / (name+'.pas')
    unit.write_text(body)
    with TemporaryDirectory(dir=dest) as tmp:
        proc = subprocess.run([*fpc, '-Mobjfpc', '-Cr', '-Co', '-Ci', *SEARCH, '-Fi'+str(dest/'support'), '-Fu'+str(dest/'support'),
                               '-FU'+tmp, str(unit)], cwd=ROOT, capture_output=True,
                              text=True, errors='replace', timeout=60)
    if proc.returncode:
        message = next((line for line in proc.stdout.splitlines()
                        if re.search('Error:|Fatal:', line)), proc.stderr[:250])
        return 'FPC error', message.replace(str(ROOT)+'/', '')
    if translated:
        for filename, content in translated.fixtures.items():
            (target/filename).write_text(content)
        if translated.assembly:
            (target/'assembly.txt').write_text(''.join(
                f'{key}\t{ops}\n' for key,ops in translated.assembly.items()))
        return translated.status(), str(unit.relative_to(dest))
    kind = 'native' if path in NATIVE else 'compiled'
    if name.startswith('exprogram') and 'H.Require(' in body and path not in LINKED:
        kind = 'imports'
    return kind, str(unit.relative_to(dest))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--static', action='store_true', help='include the verified static Pascal build')
    parser.add_argument('--fpc', default='fpc')
    parser.add_argument('--out', type=Path, default=ROOT/'build/port')
    args = parser.parse_args()
    dest = args.out.resolve()
    dest.mkdir(parents=True, exist_ok=True)
    stock = set(sources())
    static = {}
    if args.static:
        from aot_sources import OBJECTS
        from aot import read
        folder = dest/'aot'
        modules = read(folder)
        for name,m in modules.items():
            _,path = OBJECTS[name]
            if SYS.parent not in path.parents or path in NATIVE:
                continue
            source = folder/f'static_{m.file}.inc'
            if not source.is_file() or not (folder/'bin/exshell').is_file():
                sys.exit('Missing static Pascal build. Run make port-all.')
            kind = 'external' if m.missing else 'static'
            if path not in static or static[path][0]=='external':
                static[path] = kind, str(source.relative_to(dest))
    counts = Counter()
    with (dest/'report.csv').open('w', encoding='utf-8-sig', newline='') as out:
        rows = csv.writer(out)
        rows.writerow(['source', 'stock', 'status', 'output or first diagnostic'])
        for path in sorted(SYS.parent.rglob('*.m')):
            status, note = check(path, dest, shlex.split(args.fpc), path in ARCHIVE_SOURCES and path not in static)
            if path in static and status in ('blocked','imports'):
                status, note = static[path]
            rows.writerow([path.relative_to(SYS.parent), int(path in stock), status, note])
            counts[status] += 1
    print(dest/'report.csv', dict(counts))
    return int(bool(counts['FPC error']))


if __name__ == '__main__':
    sys.exit(main())

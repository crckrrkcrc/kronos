"""Build the read-only, shared ARM library for user-mode MX tasks."""

import re
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from rpi_arm import (LIBRARY, aot_entry, check_package, compiler_flags, dependency, encode_imports,
                     module_ids, pack, parse_root, user_source, words)


def catalog(exports, addresses):
    """The directory contains named exports and their imports in MX ordinal order.
    Dispatcher slots never cross the package boundary.
    """
    identities = module_ids()
    external = set()
    members = []
    for slot, (symbol, targets) in sorted(exports.items()):
        offset = addresses[symbol]
        if offset % 4:
            raise ValueError(f'Unaligned library entry {symbol}')
        external.update(targets)
        members.append(words([offset, len(targets)]) + encode_imports([identities[slot]])
                       + encode_imports(identities[n] for n in targets))
    imports = sorted(identities[n] for n in external - exports.keys())
    return words([len(members)]) + b''.join(members), imports


def write_initializers(output, libraries):
    """Build module descriptors for exactly the requested MX slots."""
    initializers = ['unit ExLibInit;', '{$mode objfpc}{$H+}', 'interface',
                    'uses ExCodeTypes;']
    bodies = ['implementation']
    for n, source in sorted(libraries.items()):
        text = source.read_text()
        body = text.split('implementation', 1)[1]
        head = f'procedure Init{n}(var Image: TCodeModule);'
        init = body.split(f'procedure Run{n}(', 1)[0].split(head, 1)
        if len(init) != 2 or not init[1].strip().endswith('end end;'):
            raise ValueError(f'Unsupported initializer in {source}')
        initializers.append(head)
        bodies.append(head + init[1].rstrip())
    (output/'exlibinit.pas').write_text('\n'.join(initializers+bodies+['end.', '']))


def build(output, compiler, rtl, sources, libraries):
    # Keep kernel-owned module descriptors and their initialization separate
    # from the generated Run procedures. Wrapper units may also use a body
    # that does not have a slot of its own in the active module graph.
    exports = {}
    with TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        pending = []
        for n, source in sorted(libraries.items()):
            symbol = aot_entry(n, source)
            exports[n] = (symbol, parse_root(n, source, '').imports)
            pending.append(source)
        write_initializers(output, libraries)
        units = set()
        while pending:
            path = pending.pop()
            if path.stem in units:
                continue
            units.add(path.stem)
            (work/path.name).write_text(user_source(path.read_text()))
            parent = dependency(path)
            if parent:
                pending.append(sources[parent])
        # A single compiler call follows all Pascal imports, sharing the
        # user ABI and the arithmetic helpers between library members.
        index = work / 'exlibunits.pas'
        index.write_text('unit ExLibUnits;\n{$mode objfpc}\ninterface\nuses '
                         + ',\n'.join(sorted(units)) + ';\nimplementation\nend.\n')
        subprocess.run([compiler, *compiler_flags(rtl, work), index], check=True)
        objects = [work / (unit+'.o') for unit in sorted(units)]
        objects.extend([work / 'exuserdirect.o', work / 'exusermath.o', rtl / 'system.o'])
        # app.ld rejects writable data. Retain the same relocation records
        # as the individual programs, rooting all public MX procedures.
        response = work / 'lib.rsp'
        response.write_text(''.join(f'-u {symbol}\n' for symbol, _ in exports.values())
                            + ''.join(f'"{path.as_posix()}"\n' for path in objects))
        elf = work / 'exuserlib.elf'
        subprocess.run(['arm-none-eabi-ld', '--emit-relocs', '--gc-sections', '--fatal-warnings',
                        '-T', 'platform/bare/app.ld', '-e', '0', '-o', elf, '@'+str(response)], check=True)
        listing = subprocess.check_output(['arm-none-eabi-nm', elf], text=True)
        addresses = {name: int(value, 16) for value, name in re.findall(
            r'^([0-9a-fA-F]+) T (\S+)$', listing, re.M)}
        metadata, imports = catalog(exports, addresses)
        image = pack(elf, LIBRARY, metadata, 'exuserlib', imports)
        folder = output/'bin-arm'
        folder.mkdir(exist_ok=True)
        result = work/'exuserlib.cod'
        result.write_bytes(image)
        destination = folder/result.name
        if destination.exists():
            check_package(destination)
        result.replace(destination)
    write_graph(output, exports)


def write_graph(output, exports):
    # The kernel owns the dispatcher and native services. Resolve the file's
    # names first and compare the resulting graph with this build's allowlist.
    graph = [f'  {n},{len(targets)}' + ''.join(f',{t}' for t in targets)
             for n, (_, targets) in sorted(exports.items())]
    count = sum(2+len(targets) for _, targets in exports.values())
    (output/'exlibexports.inc').write_text(
        f'const LibraryExports = {len(exports)};\n'
        f'      LibraryLinks: array[0..{count-1}] of Word = (\n' + ',\n'.join(graph) + ');\n')

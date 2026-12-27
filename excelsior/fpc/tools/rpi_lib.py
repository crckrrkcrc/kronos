"""Build the read-only, shared ARM library for user-mode MX tasks."""

import re
import subprocess
from pathlib import Path
from tempfile import TemporaryDirectory

from rpi_arm import aot_entry, compiler_flags, dependency, user_source


def build(output, compiler, rtl, sources, libraries):
    # Keep kernel-owned module descriptors and their initialization separate
    # from the generated Run procedures. Wrapper units may also use a body
    # that does not have a slot of its own in the active module graph.
    initializers = ['unit ExLibInit;', '{$mode objfpc}{$H+}', 'interface',
                    'uses ExCodeTypes;', '{$L exuserlib.o}']
    bodies = ['implementation']
    names = []
    with TemporaryDirectory(dir=output) as temp:
        work = Path(temp)
        pending = []
        for n, source in sorted(libraries.items()):
            text = source.read_text()
            body = text.split('implementation', 1)[1]
            head = f'procedure Init{n}(var Image: TCodeModule);'
            init = body.split(f'procedure Run{n}(', 1)[0].split(head, 1)
            if len(init) != 2 or not init[1].strip().endswith('end end;'):
                raise ValueError(f'Unsupported initializer in {source}')
            initializers.append(head)
            symbol = aot_entry(n, source)
            names.append(symbol)
            initializers.append(f"procedure RunLib{n}; external name 'USR_{symbol}';")
            bodies.append(head + init[1].rstrip())
            pending.append(source)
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
        # Keep relocations so the final link can place the library at its
        # actual section-aligned address. Root only the public Run entries.
        script = work / 'lib.ld'
        script.write_text('SECTIONS { .exuserlib : { *(.text .text.* .rodata .rodata.*) } }\n')
        response = work / 'lib.rsp'
        response.write_text(''.join(f'-u {name}\n' for name in names)
                            + ''.join(f'"{path.as_posix()}"\n' for path in objects))
        obj = work / 'library.o'
        subprocess.run(['arm-none-eabi-ld', '-r', '--gc-sections', '--fatal-warnings',
                        '-T', script, '-o', obj, '@'+str(response)], check=True)
        validate_sections(obj)
        # A partial link retains undefined symbols even in unused RTL
        # sections. Copying only text and its relocations eliminates these
        # names and fails on references to any discarded data or function.
        result = work / 'exuserlib.o'
        subprocess.run(['arm-none-eabi-objcopy', '-j', '.exuserlib', '-j', '.ARM.attributes',
                        '--prefix-symbols=USR_', obj, result], check=True)
        validate_symbols(result, names)
        result.replace(output/result.name)
    (output/'exlibinit.pas').write_text('\n'.join(initializers+bodies+['end.', '']))


def validate_sections(obj):
    sections = subprocess.check_output(['arm-none-eabi-objdump', '-h', obj], text=True)
    lines = iter(sections.splitlines())
    for line in lines:
        fields = line.split()
        if not fields or not fields[0].isdigit():
            continue
        flags = next(lines).strip().split(', ')
        if 'ALLOC' not in flags or not int(fields[2], 16):
            continue
        if fields[1] != '.exuserlib' or not {'READONLY','CODE','CONTENTS','LOAD'} <= set(flags):
            raise ValueError(f'Unexpected library section: {line}')


def validate_symbols(obj, names):
    undefined = subprocess.check_output(['arm-none-eabi-nm', '-u', obj], text=True)
    if undefined:
        raise ValueError(f'External library references: {undefined}')
    listing = subprocess.check_output(['arm-none-eabi-nm', obj], text=True)
    addresses = set(re.findall(r'^[0-9a-fA-F]+ T (\S+)$', listing, re.M))
    missing = {'USR_'+name for name in names} - addresses
    if missing:
        raise ValueError(f'Missing library procedures: {missing}')

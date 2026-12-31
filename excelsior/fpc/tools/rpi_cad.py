"""Generate the Ultibo application registry, static dispatcher and bCad fonts."""
import argparse
import csv
import re
import struct
from pathlib import Path
from tempfile import TemporaryDirectory
from hosted_apps import build
from hosted_audit import MAJOR, APPS, ROOT
from rpi_extra import EXTRA, build as build_extra


COMPILERS = {
    MAJOR+'mas.m', 'src/users/eugene/soft/as80.m', 'src/users/eugene/ns/as.m',
    *(f'src/users/eugene/{folder}/m86.m' for folder in ('m86a','m86o','mx86')),
}
ARCHIVED_COMPILERS = {
    'src/sys/util/mx/mx.m', 'src/users/eugene/ada/ada.m',
    'src/users/eugene/lib286p/m86.m', 'src/users/eugene/m86/m86.m',
    'src/users/eugene/ns/mc.m','src/users/misc/f77/fn.m',
    'src/users/misc/f77.2/for.m','src/users/misc/mc/pc/mc.m',
    'src/users/misc/mc/pc/tester.m',
}
ARCHIVED_DEVICES = {
    'src/sys/test/wdWStest.m','src/users/leo/test/wdWStest.m',
    'src/users/eugene/cds/THG.m','src/users/eugene/ped.10/THG.m',
    'src/users/eugene/soft/ld.m', 'src/users/eugene/soft/rom.m',
    'src/users/eugene/lib286p/mem_tst.m','src/users/eugene/lib286p/vme.m',
    'src/users/eugene/ns/hello.m','src/users/eugene/ns/ns.m','src/users/eugene/ns/t.m',
    'src/users/eugene/vmcpu/t.m','src/users/eugene/vmcpu.2/t.m',
    'src/users/eugene/utk6/bmu6.m','src/users/eugene/utk6.1/bmu6.m',
    *(f'src/users/eugene/keyboard_7004/{app}.m' for app in ('LB7004','t','tt')),
}
OTHER = {
    'src/users/misc/f77.2/link.m': 'missing f77 compiler dependencies: fcHeap, lkPass',
    'src/users/bCad/bcplot.m':'empty body',
    'src/users/leo/bcad/bcplot.m':'empty body',
    'src/users/eugene/ns/a.m':'test, no output or side effects',
    'src/users/eugene/ns/tt.m':'test, no output or side effects',
}

# Each of these accesses a controller, bus or test fixture directly.
DEVICES = {
    'src/users/eugene/soft/elorgROM.m', 'src/users/eugene/ns/nst.m',
    'src/users/leo/test/mainWStest.m','src/users/leo/test/arcwst~1.m',
    *(f'src/users/eugene/{folder}/run.m' for folder in ('m86','m86a','m86o')),
    *(f'src/users/eugene/{folder}/{app}.m' for folder in ('utk6','utk6.1')
      for app in ('alu6','her','ram6','tst','vga6','wdc6')),
}

ARCHIVE = {
    **EXTRA,
    'src/users/eugene/ada/lrk.m': 'lrk.pas',
    'src/sys/util/ex/excal.m': 'excal.pas',
    'src/users/misc/mc/kr/sk.m': 'sk.pas',
    'src/users/eugene/i41/rom.m': 'rom.i41.pas',
    'src/users/eugene/abc/t.m': 'abc_t.pas',
    'src/users/misc/abc/old/t.m': 'abc_old_t.pas',
    'src/users/eugene/m86o/re.m': 're.m86o.pas',
    'src/users/misc/pcc/m2/stat.m': 'stat.pas',
    'src/users/misc/pcc/m2/lint.m': 'lint.pas',
}
STATIC = {
    'src/users/bCad/bcad.m': ('bcad',193),
    'src/users/math/xxx.m': ('xxx.pas',704),
    'src/users/eugene/myio/crc.m': ('crc.pas',594),
    'src/users/eugene/soft/parity.m': ('parity.pas',679),
}
NATIVE = {
    'src/users/leo/game/xonix.m':'xonix',
    'src/users/leo/games/xonix.m':'xonix',
    'src/users/misc/games/xonix.m':'xonix',
}


def static_programs(bare):
    # ExPrograms registers these commands outside the optional launchers.
    # Their paths stay in the inventory even when the ARM CLI owns the body.
    if not bare:
        return STATIC
    from rpi_arm_gui import DIRECT
    return {path: (cmd, '' if cmd.removesuffix('.pas') in DIRECT else slot)
            for path, (cmd, slot) in STATIC.items()}


def aot_commands(programs, bare):
    entries = [(cmd, slot) for _,cmd,slot in programs]
    entries.extend(static_programs(bare).values())
    return [(cmd, slot) for cmd,slot in entries if slot != '']


def inventory(output, programs, bare=False):
    """Keep the original path and the reason for every unregistered program."""
    entries = {path:(cmd,idx) for path,cmd,idx in programs}
    entries.update(static_programs(bare))
    entries.update({path:(cmd,'') for path,cmd in {**NATIVE,**ARCHIVE}.items()})
    # Source aliases may have different translations. Share an entry only
    # when the actual Modula texts match, allowing for CRLF checkouts.
    def body(path):
        return (ROOT.parent/path).read_bytes().replace(b'\r\n',b'\n')

    canonical = {}
    for path,entry in entries.items():
        canonical.setdefault(body(path),(path,*entry))
    with (ROOT.parent/'PORT-HOSTED.csv').open(encoding='utf-8-sig') as source, \
            (output/'rpi-apps.csv').open('w',newline='',encoding='utf-8') as stream:
        writer = csv.writer(stream,lineterminator='\n')
        writer.writerow(['source','command','object','status','reason'])
        for row in csv.DictReader(source):
            if row['kind']!='program':
                continue
            path = row['source']
            cmd,idx = entries.pop(path,('', ''))
            if cmd:
                status,reason = 'registered',''
            elif body(path) in canonical:
                reason,cmd,idx = canonical[body(path)]
                status = 'alias'
            elif path in COMPILERS or path in ARCHIVED_COMPILERS:
                status,reason = 'excluded','compiler or assembler'
            elif path in DEVICES or path in ARCHIVED_DEVICES or path.startswith('src/users/eugene/i41/'):
                status,reason = 'unavailable','original hardware or firmware required'
            elif path in OTHER:
                status,reason = 'unavailable',OTHER[path]
            elif row['excluded']:
                status,reason = 'excluded',row['excluded']
            elif row['entry'] and path not in APPS:
                status,reason,cmd = 'system','',row['entry']
            elif row['adapter']:
                status,reason = 'adapter',row['adapter']
            else:
                status,reason = 'unavailable',row['missing'] or row['status']
            writer.writerow([path,cmd,idx,status,reason])
    if entries:
        raise ValueError(f'Applications missing from PORT-HOSTED.csv: {sorted(entries)}')


def registry(directory, user_commands=(), *, direct_commands=()):
    """Generate launchers and return their canonical commands, before aliases."""
    extras = [(path,cmd,index) for path,(cmd,index) in STATIC.items()]
    extras += [(path,cmd,'') for path,cmd in {**ARCHIVE,**NATIVE}.items()]
    extras += [('apps/exped.pas','ped',''),('apps/exdesktop.pas','desktop',''),
               ('platform/exrpicad.pas','examples','')]
    programs = build(directory, rpi=True, skip=COMPILERS | DEVICES, extra=extras,
                     user_commands=user_commands, direct_commands=direct_commands)
    return programs, extras


def launchers(directory, bare=False):
    user_commands = direct_commands = ()
    if bare:
        from rpi_arm_gui import DIRECT, OPTIONAL
        direct_commands = DIRECT
        (directory/'exdirectcommands.inc').write_text(
            ' or\n'.join(f"(Name='{name}')" for name in sorted(DIRECT))+'\n')
        user_commands = tuple(OPTIONAL)
        (directory/'exrequiredoptional.inc').write_text(
            ' or\n'.join(f"(Name='{name}')" for name in sorted(user_commands))+'\n')
    programs, extras = registry(directory, user_commands, direct_commands=direct_commands)
    inventory(directory, programs, bare)
    with (directory/'rpi-apps.csv').open(encoding='utf-8') as stream:
        aliases = [(row['source'],row['command'],'') for row in csv.DictReader(stream)
                   if row['status']=='alias']
    if aliases:
        build(directory, rpi=True, skip=COMPILERS | DEVICES, extra=extras+aliases,
              user_commands=user_commands, direct_commands=direct_commands)
    return programs


def generate(directory, bare=False, compiler=None, rtl=None):
    programs = launchers(directory, bare)
    cad_modules(directory, programs, bare, compiler, rtl)
    build_extra(directory)
    fonts(directory)
    return programs


def arm_bindings(output, slots, libraries):
    from rpi_arm import module_ids
    ids = module_ids()
    entries = sorted((ids[n][0], ids[n][1], n) for n in slots)
    rows = [f"    (Name:'{name}'; Stamp:${stamp:08X}; Slot:{slot})"
            for name, stamp, slot in entries]
    (output/'exarmbindings.pas').write_text(
        'unit ExArmBindings;\n{$mode objfpc}{$H+}\ninterface\nuses ExArmFormat;\n'
        f'const ArmSlotCount = {max(slots)+1};\n'
        f'  ArmBindings: array[0..{len(rows)-1}] of TArmBinding = (\n'
        + ',\n'.join(rows)+'\n  );\n'
        + f"  ArmLibrarySlots: array[0..{len(libraries)-1}] of Integer = (\n    "
        + ','.join(map(str, sorted(libraries)))+');\nimplementation\nend.\n')


# MX adapters that have an image in the hosted tree and an ARM user body.
# The count includes the initializer and any internal callbacks.
USER_MODULES = {
    # MX name, hosted adapter suffix, number of supported entries
    32: ('ASCII', 'ASCII', 4),
    33: ('Formats', 'Formats', 2),
    34: ('Strings', 'Strings', 19),
    38: ('Lexicon', 'Lexicon', 8),
    41: ('StdIO', 'StdIO', 14),
    44: ('myEditor', 'MyEditor', 6),
    45: ('tskArgs', 'Args', 8),
    49: ('deBug', 'Debug', 2),
    61: ('exMacro', 'Macros', 17),
    62: ('exMem', 'EditorMemory', 15),
    63: ('exTex', 'EditorText', 3),
    64: ('regExpr', 'RegExpr', 8),
    74: ('realMath', 'RealMath', 21),
    75: ('Sorts', 'Sorts', 8),
    76: ('fsWalk', 'FsWalk', 17),
}


def user_module(source, output, slot):
    """Keep the original MX image and supply the ARM user implementation."""
    from rpi_arm import parse_root
    text = source.read_text()
    image = text.split('implementation\n', 1)[1]
    if slot in USER_MODULES:
        name, adapter, count = USER_MODULES[slot]
    else:
        if 'calls NativeDefinition via the native adapter.' not in text:
            raise ValueError(f'Expected a definition-only module in {source}')
        name = re.search(r"Name := '(\w+)';", image)[1]
        adapter, count = 'Definition', 1
    image = image.removesuffix('end.\n').replace('    NativeBody := True;\n', '')
    header = (f'unit ExAot{slot}_{name};\n'
              '{$mode objfpc}{$H+}{$B-}{$J-}{$goto on}\ninterface\n'
              'uses ExCodeTypes, ExDirectApi;\n'
              f'procedure Init{slot}(var Image: TCodeModule);\n'
              f'procedure Run{slot}(var PC: Integer; const D: TDirectContext);\n'
              'implementation\n')
    if adapter in ('Formats', 'RealMath'):
        header += 'uses ExUserMath;\n'
    if adapter == 'ASCII':
        # Reuse the pure classification and case conversions without pulling
        # ExKronos's thread-local checkpoint hook into the read-only library.
        public, functions = Path('src/sys/pure/exascii.pas').read_text().split('implementation\n')
        constants = public.split('uses ExKronos;')[1].split('function Kind(')[0]
        header += ('type TExChar = AnsiChar; TExBits = Cardinal;\n'
                   + constants + functions.removesuffix('end.\n'))
    if adapter == 'Strings':
        header += ('type TExChar = AnsiChar; TExInteger = LongInt; TExWord = Cardinal;\n\n'
                   + Path('runtime/exstringscan.inc').read_text() + '\n')
    unit = output/source.name
    if adapter == 'Definition':
        body = (f'procedure Run{slot}(var PC: Integer; const D: TDirectContext);\n'
                'begin\n'
                '  if PC<>DefinitionEntry[0] then D.Trap(1);\n'
                '  D.ResultWord(0);\n'
                '  D.ReturnFrame();\n'
                'end;\n')
    else:
        body = Path(f'runtime/exuser{adapter.lower()}.inc').read_text()
        if adapter in ('Lexicon', 'StdIO'):
            # Keep the formatter visible to both the ARM and host compilers
            # when they read these units from a temporary build directory.
            body = body.replace('{$I exuserioformat.inc}', Path('runtime/exuserioformat.inc').read_text())
    unit.write_text(header + image + body + '\nend.\n')
    # Only the pool is mapped into guest memory. Read the procedure addresses
    # from the following MX table while the image is available.
    root = parse_root(slot, unit, '')
    meta = root.metadata
    if root.name != name or meta.procs < count:
        raise ValueError(f'Unexpected MX interface for {name}')
    if adapter == 'Definition' and meta.procs != 1:
        raise ValueError(f'Unexpected procedures in {name}')
    # Keep the MX slots and import ordinals used by existing clients.
    module_layout = {
        38: (17, (37, 36, 46, 34, 58, 56)),
        41: (21, (45, 37, 46, 38, 34, 7, 56, 32, 36)),
        44: (23, ()),
        45: (11, (46, 37, 34)),
        61: (20, (37, 15)),
        62: (18, (37, 15, 56, 55)),
        63: (4, (62,)),
        76: (12, (64, 34, 37, 56, 36)),
    }
    if slot in module_layout and (meta.globals, root.imports) != module_layout[slot]:
        raise ValueError(f'Unexpected {name} globals or imports')
    if slot == 61 and (meta.multi, meta.extra) != (6, 1712):
        raise ValueError('Unexpected exMacro storage')
    if slot == 62:
        # Private task-local editor state, including the borrowed line buffer.
        image = image.replace('Globals := 18;', 'Globals := 353;')
    if adapter == 'RegExpr':
        # Private task-local list head and last handle. Keep the original MX
        # interface stamp and import ordinals for existing ABI 7 clients.
        if meta.globals != 9 or root.imports != (56, 37):
            raise ValueError('Unexpected regExpr globals or imports')
        image = image.replace('Globals := 9;', 'Globals := 11;')
    entries = struct.unpack_from(f'<{count}I', meta.data, meta.pool*4)
    prefix = adapter.removesuffix('s')
    table = (f'const {prefix}Entry: array[0..{count-1}] of Integer = ('
             + ','.join(map(str, entries)) + ');\n')
    unit.write_text(header + table + image + body + '\nend.\n')
    return unit


# These service slots have definitions in the static registry but no MX source
# image. Keep the names and procedure ordinals used by existing .cod imports.
USER_LEGACY = {'@Env286': 2, '@BIO': 18, '@FsPublic': 2, '@Args': 8, '@Image': 5, '@Terminal': 27,
               '@Edit': 2, '@StdIO': 42, '@ModelPbl': 5, '@Scheduler': 2, '@Strings': 11,
               '@KRONOS': 6, '@cdsHeap': 4, '@CdsHash': 4, '@Resource': 2, '@Video': 17,
               '@Pattern': 2, '@Keyboard': 2, '@Terminal286': 6, '@Time': 10, '@Clock': 3,
               '@Random': 2, '@intExcp': 5, '@GameHost': 3, '@Misc': 3, '@FileNames': 4,
               '@MouseDrv': 5, '@SIOmBUS': 4, '@Toshiba': 2, '@WMHost': 9}
LEGACY_GLOBALS = {'@ModelPbl': 25, '@Video': 19}


def legacy_modules(dispatcher):
    modules = {}
    for number, name, count, size in re.findall(
            r"Modules\[(\d+)\]\.Name := '(@\w+)'; Modules\[\1\]\.Procs := (\d+); Modules\[\1\]\.Globals := (\d+);",
            dispatcher):
        if name in USER_LEGACY:
            if int(count) != USER_LEGACY[name] or int(size) != LEGACY_GLOBALS.get(name, 12):
                raise ValueError(f'Unexpected legacy interface for {name}')
            modules[int(number)] = name
    if len(modules) != len(USER_LEGACY) or set(modules.values()) != USER_LEGACY.keys():
        raise ValueError('Missing or duplicate ARM legacy module')
    return modules


def legacy_source(filename):
    # The packer compiles a private copy of the unit and its shared helpers.
    body = (Path('runtime')/filename).read_text()
    return re.sub(r'\{\$I (exuserlegacy\w+\.inc)\}', lambda m: legacy_source(m[1]), body)


def legacy_module(output, slot, name):
    from rpi_arm import parse_root, words
    count = USER_LEGACY[name]
    pool = name.encode('ascii') + bytes(4-len(name)%4)
    # Enter uses the table ordinal itself as the continuation. Prepare reserves
    # the original globals plus task-local scratch outside the import ABI.
    extra = {'@CdsHash': 992, '@Args': 1}.get(name, 0)
    data = pool + words(range(count))
    adapter = name[1:]
    unit = output/f'exaot{slot}_legacy{adapter.lower()}.pas'
    run = f'procedure Run{slot}(var PC: Integer; const D: TDirectContext);'
    header = (f'unit ExAot{slot}_Legacy{adapter};\n'
              '{$mode objfpc}{$H+}{$B-}{$J-}\ninterface\n'
              'uses ExCodeTypes, ExDirectApi;\n'
              f'procedure Init{slot}(var Image: TCodeModule);\n{run}\nimplementation\n')
    image = (f'procedure Init{slot}(var Image: TCodeModule);\n'
             f'const DataBytes: array[0..{len(data)-1}] of Byte = ('
             + ','.join(map(str, data)) + ');\n'
             f"begin with Image do begin\n    Name := '{name}'; Path := Name+'.pas';\n"
             f'    Pool := {len(pool)//4}; Procs := {count}; Code := Procs;\n'
             f'    Multi := 0; Extra := {extra};\n'
             f'    Globals := {LEGACY_GLOBALS.get(name, 12)}; SetLength(Imports,0);\n'
             '    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));\n'
             '  end end;\n')
    body = legacy_source(f'exuserlegacy{adapter.lower()}.inc')
    if name in ('@CdsHash', '@Time'):
        body = 'uses ExUserMath;\n' + body
    if name == '@Image':
        body = ('type TExChar = AnsiChar; TExInteger = LongInt; TExWord = Cardinal;\n\n'
                + Path('runtime/exstringscan.inc').read_text() + '\n' + body)
    if name == '@Pattern':
        body = body.replace('{$I exmatchbytes.inc}', Path('src/sys/api/exmatchbytes.inc').read_text())
    helpers, main = body.split('procedure RunLegacy(', 1)
    unit.write_text(header + helpers + image + f'procedure Run{slot}(' + main + '\nend.\n')
    if parse_root(slot, unit, '').name != name:
        raise ValueError(f'Unexpected legacy name for {slot}')
    return unit


def cad_modules(output, programs, bare=False, compiler=None, rtl=None):
    # Keep module IDs: generated Run procedures refer to the original slot numbers.
    static = Path('runtime/static')
    names = (static / 'exstaticuses.inc').read_text().split(',')
    units = {int(re.match(r'ExAot(\d+)_', name.strip())[1]): name.strip()
             for name in names if name.strip()}
    sources = {path.stem: path for path in Path('src').rglob('exaot*_*.pas')}
    # Prepare in excpu.inc also pulls these console drivers in implicitly.
    roots = ('bcad', 'SIOqqBUS', 'TT2ANSI', 'Keyboard', 'Terminal')
    pending = [next(i for i, unit in units.items() if unit == f'ExAot{i}_{root}')
               for root in roots]
    entries = aot_commands(programs, bare)
    pending.extend(number for _,number in entries)
    dispatcher = (static / 'exstatic.inc').read_text()
    services = set(map(int,re.findall(r"Modules\[(\d+)\]\.Name := '@",dispatcher)))
    used = set()
    imported = set()
    while pending:
        index = pending.pop()
        if index in used or index in services:
            continue
        used.add(index)
        source = sources[units[index].lower()].read_text()
        targets = set(map(int, re.findall(r'Imports\[\d+\]\.Target := (\d+);', source)))
        imported.update(targets)
        pending.extend(targets)

    external = {}
    libraries = {}
    if bare:
        from rpi_arm import arm_roots, module_ids
        from rpi_lib import build as build_library
        external = arm_roots(programs)
        identities = module_ids()
        commands = {n: cmd for cmd,n in entries}
        for n, root in external.items():
            if n not in used or n in imported or commands[n].removesuffix('.pas') != root.command:
                raise ValueError(f'Expected a registered leaf program for slot {n}')
            if f'      {n}: Run{n}(PC, Direct);\n' not in dispatcher:
                raise ValueError(f'Custom dispatcher for ARM slot {n}')
        # A slot can have a native service, a generated body or both. The
        # bCad dispatcher handles selected PCs natively, including in USR builds.
        adapters = {slot: adapter for slot, (_, adapter, _) in USER_MODULES.items() if slot in used}
        for number in re.findall(r'^      (\d+): NativeDefinition;$', dispatcher, re.M):
            if int(number) in used:
                adapters[int(number)] = 'Definition'
        for slot, adapter in adapters.items():
            native = f'      {slot}: Native{adapter};\n'
            if dispatcher.count(native) != 1:
                raise ValueError(f'Expected the hosted {adapter} dispatcher')
            dispatcher = dispatcher.replace(native, f'      {slot}: Run{slot}(PC, Direct);\n')
        generated = set(map(int, re.findall(r'\bRun(\d+)\(PC, Direct\);', dispatcher)))
        libraries = {n: sources[units[n].lower()] for n in (generated & used) - external.keys()}
        legacy = legacy_modules(dispatcher)
        used.update(legacy)
        for slot in legacy:
            dispatcher = re.sub(rf'^    Modules\[{slot}\]\.Name := .*$', f'    Init{slot}(Modules[{slot}]);',
                                dispatcher, flags=re.M)
        arms = ''.join(f'      {slot}: Run{slot}(PC, Direct);\n' for slot in sorted(legacy))
        dispatcher = dispatcher.replace("    else Trap('static module')", arms+"    else Trap('static module')")
        with TemporaryDirectory(dir=output) as temp:
            for slot, name in legacy.items():
                libraries[slot] = legacy_module(Path(temp), slot, name)
            arm_bindings(output, used | services, libraries)
            for slot in adapters:
                libraries[slot] = user_module(libraries[slot], Path(temp), slot)
            build_library(output, compiler, rtl, sources, libraries)
    linked = sorted(used - external.keys() - libraries.keys())
    (output / 'exstaticuses.inc').write_text(
        ('  ExLibInit, ExArmBindings,\n' if bare else '') + ''.join(f'  {units[n]},\n' for n in linked))
    # Drop unused initializers and complete case arms including nested CAD handlers.
    lines = []
    keep = True
    for line in dispatcher.splitlines(keepends=True):
        match = re.match(r'^    Init(\d+)\(', line)
        if match:
            n = int(match[1])
            if n not in used:
                continue
            if n in external:
                root = external[n]
                imports = ','.join(map(str, root.imports))
                stamp = identities[n][1]
                line = (f"    LoadArmRoot({n},'{root.name}','{root.command}',"
                        f"${stamp:08X},Modules[{n}],[{imports}]);\n")
        if bare and line.startswith("  procedure RunBlock;"):
            # Resolve after the last Init, including native services.
            if lines[-1] != '  end;\n':
                raise ValueError('Unknown InitModules terminator')
            lines.insert(-1, '    BindArmModules;\n')
        arm = re.match(r'^      (\d+): ', line)
        if arm:
            keep = int(arm[1]) in used
            if int(arm[1]) in external:
                line = f'      {arm[1]}: RunArmRoot(PC, Direct);\n'
        elif line.startswith('    else Trap('):
            keep = True
        if keep:
            if bare:
                line = re.sub(r'\bRun(\d+)\(PC, Direct\);', r'RunArmRoot(PC, Direct, ArmLibraryEntry(\1));', line)
            lines.append(line)
    (output / 'exstatic.inc').write_text(''.join(lines))


def fonts(output):
    cad = Path('../src/users/bCad')
    with (output / 'rpicadfonts.inc').open('w') as stream:
        for name in ('PM.fnt', 'bcPM.fnt', 'bcDesk1.fnt', 'bcDesk2.fnt', 'bcSpec.fnt', 'bcMain.plf'):
            folder = Path('../src/sys/graph') if name == 'PM.fnt' else cad
            data = (folder / name.lower()).read_bytes()
            stream.write(f"  InstallFont('{name}',[\n")
            for offset in range(0, len(data), 32):
                if offset:
                    stream.write(',\n')
                stream.write('    ' + ','.join(map(str, data[offset:offset+32])))
            stream.write(']);\n')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', type=Path)
    parser.add_argument('--bare', action='store_true')
    parser.add_argument('--compiler')
    parser.add_argument('--rtl', type=Path)
    args = parser.parse_args()
    if args.bare and not (args.compiler and args.rtl):
        parser.error('--bare requires --compiler and --rtl')
    args.directory.mkdir(parents=True, exist_ok=True)
    generate(args.directory, args.bare, args.compiler, args.rtl)

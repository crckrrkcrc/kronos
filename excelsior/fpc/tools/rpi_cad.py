"""Generate the Ultibo application registry, static dispatcher and bCad fonts."""
import csv
import re
import sys
from pathlib import Path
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


def inventory(output, programs):
    """Keep the original path and the reason for every unregistered program."""
    entries = {path:(cmd,idx) for path,cmd,idx in programs}
    entries.update(STATIC)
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


def generate(directory):
    extras = [(path,cmd,index) for path,(cmd,index) in STATIC.items()]
    extras += [(path,cmd,'') for path,cmd in {**ARCHIVE,**NATIVE}.items()]
    extras += [('apps/exped.pas','ped',''),('apps/exdesktop.pas','desktop',''),
               ('platform/exrpicad.pas','examples','')]
    programs = build(directory, rpi=True, skip=COMPILERS | DEVICES, extra=extras)
    inventory(directory, programs)
    with (directory/'rpi-apps.csv').open(encoding='utf-8') as stream:
        aliases = [(row['source'],row['command'],'') for row in csv.DictReader(stream)
                   if row['status']=='alias']
    if aliases:
        build(directory, rpi=True, skip=COMPILERS | DEVICES, extra=extras+aliases)
    cad_modules(directory, programs)
    build_extra(directory)
    fonts(directory)
    return programs


def cad_modules(output, programs):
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
    pending.extend(index for _,index in STATIC.values())
    pending.extend(number for _,_,number in programs if number!='')
    dispatcher = (static / 'exstatic.inc').read_text()
    services = set(map(int,re.findall(r"Modules\[(\d+)\]\.Name := '@",dispatcher)))
    used = set()
    while pending:
        index = pending.pop()
        if index in used or index in services:
            continue
        used.add(index)
        source = sources[units[index].lower()].read_text()
        pending.extend(map(int, re.findall(r'Imports\[\d+\]\.Target := (\d+);', source)))

    (output / 'exstaticuses.inc').write_text(''.join(f'  {units[n]},\n' for n in sorted(used)))
    # Drop unused initializers and complete case arms including nested CAD handlers.
    lines = []
    keep = True
    for line in dispatcher.splitlines(keepends=True):
        match = re.match(r'^    Init(\d+)\(', line)
        if match and int(match[1]) not in used:
            continue
        arm = re.match(r'^      (\d+): ', line)
        if arm:
            keep = int(arm[1]) in used
        elif line.startswith('    else Trap('):
            keep = True
        if keep:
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
    directory = Path(sys.argv[1])
    directory.mkdir(parents=True, exist_ok=True)
    generate(directory)

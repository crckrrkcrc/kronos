"""Build the freestanding ARM GUI programs for the standalone Pi image."""

from pathlib import Path
import re
import subprocess

from rpi_arm import CLI, compile_program, pack


GUI = ('desktop', 'ped', 'xonix')
# Preserve the original commands. Aliases of the same translated program
# are installed as identical images under their own names.
OPTIONAL = {
    'examples': 'examples',
    'hello.pas': 'hello', 'hel.pas': 'hel', 'strtest.pas': 'strtest',
    'pc_t9p5d7.pas': 't9p5d7', 'm2_t9p5d7.pas': 't9p5d7',
    'plotter.pas': 'plotter', 'plotter_leo.pas': 'plotter_leo',
    'heap_tst.pas': 'heaptst', 'apps.pas': 'apps',
    'stat.pas': 'stat', 're.m86o.pas': 're', 'rom.i41.pas': 'rom',
    'roms.pas': 'roms', 'vmstat.pas': 'vmstat', 'vmstat2.pas': 'vmstat',
    'vobj.pas': 'vobj',
    'oldls.pas': 'ls', 'oldmv.pas': 'mv.mx',
    'cremdl.pas': 'cremdl', 'cremdl10.pas': 'cremdl',
    'genlib.pas': 'genlib', 'genlib6.pas': 'genlib', 'genlib_iv.pas': 'genlib',
    'genlib_cds.pas': 'genlib', 'genlib10.pas': 'genlib',
    'nettest.pas': 'nettest', 'zero.pas': 'zero', 'prg48.pas': 'prg48',
    'rus.pas': 'rus', 'dmp.pas': 'dmp', 'fnt.pas': 'fnt', 'senv.pas': 'senv',
    'bad.pas': 'bad', 'bad10.pas': 'bad',
    'chp.pas': 'chp', 'chp10.pas': 'chp',
    'sig.pas': 'sig', 'sig10.pas': 'sig',
    'sk.pas': 'sk', 'lrk.pas': 'lrk', 'excal.pas': 'excal',
    'abc_t.pas': 'abc', 'abc_old_t.pas': 'abc', 'lint.pas': 'lint',
}
CLI_ALIASES = {'ls', 'mv.mx'}
FILE_UNITS = {'lookup', 'abcfilter', 'stat', 're', 'rom', 'roms', 'vmstat', 'vobj',
              'fnt', 'f', 'zero', 'sk', 'abc', 'lint',
              'udav', 'cave', 'robot', 'r2', 'sk86', 'sk86_286', 'sk86_old',
              'l86', 'l86_old', 'lvme'}
# Direct programs keep their registered .pas launcher and the original .cod stem.
DIRECT = {
    'pedgd.832': 'pedgd', 'f.194': 'f', 'f.474': 'f',
    'genlib.768': 'diplib_pcb', 'genlib.770': 'diplib', 'genlib.772': 'diplib',
    'genlib.791': 'pwblib',
    'abcfilter.820': 'abcfilter', 'abcfilter.823': 'abcfilter',
    'abcsem.821': 'lookup', 'abcsem.824': 'lookup',
    'dry.291': 'dry', 'dry.485': 'dry', 'dry.451': 'dry_guest', 'dry.577': 'dry_286',
    'dry': 'dry_guest', 'speed.747': 'speed', 'speed.757': 'speed',
    'sort.283': 'sort', 'crc': 'crc', 'parity': 'parity', 'xxx': 'xxx',
    'piano.799': 'piano', 'piano.801': 'piano', 'piano.803': 'piano',
    'perc.798': 'perc', 'perc.800': 'perc', 'perc.802': 'perc',
    't.477': 'bands', 't.482': 'bands', 'testgraphics0.840': 'bands',
    'udav.805': 'udav', 'udav.807': 'udav', 'udav.809': 'udav',
    'cave.804': 'cave', 'cave.806': 'cave', 'cave.808': 'cave',
    'robot.700': 'robot', 'robot.702': 'robot', 'robot.712': 'robot',
    'r2.699': 'r2', 'r2.701': 'r2', 'r2.711': 'r2',
    'sk86.230': 'sk86', 'sk86.330': 'sk86', 'sk86.360': 'sk86',
    'sk86.578': 'sk86_286', 'sk86.593': 'sk86_old',
    'l86.217': 'l86', 'l86.317': 'l86', 'l86.592': 'l86_old',
    'lvme.218': 'lvme', 'lvme.319': 'lvme',
    'link.304': 'link86', 'link.318': 'link86', 'link.350': 'link86',
    'vs.751': 'vs', 'vs.761': 'vs', 'shift.614': 'shift', 'shift.662': 'shift',
    'sig.601': 'sigboard', 'sig.615': 'sigboard', 'sig.663': 'sigboard',
}
COMMANDS = (*GUI, *OPTIONAL, *DIRECT)


def resources(work):
    from rpi_cad import launchers, build_extra
    from hosted_apps import RUN, ROOT
    launchers(work, bare=True)
    build_extra(work)
    # Use the same reviewed registry, including aliases, as the static launcher.
    # The character table is the byte string in hel.m, including 8-bit DCS.
    path = next(path for path, name in RUN.items() if name == 'hel')
    source = (ROOT.parent/path).read_text(encoding='utf-8')
    data = bytes(int(n,8) for n in re.findall(r'([0-7]+)c',source.split('{',1)[1].split('}',1)[0]))
    if not data or 0 in data:
        raise ValueError('Unexpected hel soft character table')
    (work/'usrhel.inc').write_text(
        'const Font: array[0..'+str(len(data)-1)+'] of Byte = (\n'
        + ',\n'.join('  '+','.join(map(str,data[i:i+24])) for i in range(0,len(data),24))+');\n')


def build_gui(work, compiler, rtl):
    resources(work)
    flags = ['-dEX_BARE_GUI', '-Fusrc/users/leo/game', '-Fuapps/armgui', f'-Fi{work}']
    programs = OPTIONAL | DIRECT
    for command, name in programs.items():
        if name in CLI_ALIASES:
            (work / (command+'.cod')).write_bytes((work / (name+'.cod')).read_bytes())
    for name in (*GUI, *sorted(set(programs.values()) - CLI_ALIASES)):
        # Select the source variant at build time, including for direct .cod paths.
        unit, defines = {
            'plotter_leo': ('plotter', ['-dLEO_PLOT']),
            'diplib_pcb': ('diplib', ['-dDIP_PCB']),
            'abcfilter': ('lookup', ['-dABC_FILTER']),
            'dry_guest': ('dry', ['-dDRY_GUEST']),
            'dry_286': ('dry', ['-dDRY_286']),
            'r2': ('robot', ['-dROBOT_PAIR']),
            'sk86_286': ('sk86', ['-dSK286']),
            'sk86_old': ('sk86', ['-dSKOLD']),
            'l86_old': ('l86', ['-dL86_OLD']),
            'lvme': ('l86', ['-dL86_VME']),
        }.get(name, (name, []))
        source = Path('apps/armgui') / ('usr'+unit+'.pas')
        objects = compile_program(source, work, compiler, rtl, extra_flags=flags+defines)
        private = objects[0].parent
        elf = work / (name+'.elf')
        if name in FILE_UNITS:
            objects.append(private / 'usrfileio.o')
        if name in ('cremdl', 'genlib'):
            objects.append(private / 'usrfootprint.o')
        if name in GUI or unit in ('piano', 'perc', 'bands', 'robot', 'udav', 'cave'):
            objects.append(private / 'exarmgui.o')
        if name == 'xonix':
            objects.append(private / 'xonix.o')
        if unit in ('xonix', 'dry'):
            objects.append(private / 'exusermath.o')
        subprocess.run(['arm-none-eabi-ld', '--emit-relocs', '--gc-sections', '--fatal-warnings',
                        '-T', 'platform/bare/app.ld', '-e', 'ArmMain', '-o', elf, *objects],
                       check=True)
        image = pack(elf, CLI, b'')
        if name in GUI:
            (work / (name+'.cod')).write_bytes(image)
        else:
            for command, unit in programs.items():
                if unit == name:
                    (work / (command+'.cod')).write_bytes(image)

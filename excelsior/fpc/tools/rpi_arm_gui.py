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
CLI_ALIASES = {'find', 'ls', 'mv.mx'}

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
    'abc_test.818': 'abctest', 'abc_test.819': 'abctest_misc',
    'bmp.756': 'bmp_cds', 'bmp.766': 'bmp_cds', 'bmp.774': 'bmp',
    'bmp.778': 'bmp',
    'brd.754': 'brd_cds', 'brd.764': 'brd_cds', 'brd.775': 'brd',
    'brd.779': 'brd',
    'chain.660': 'chain', 'chain.767': 'chainpcb_ext', 'chain.769': 'chainpcb',
    'chain.771': 'chainpcb',
    'chess.268': 'chess', 'chess.479': 'chess', 'chess.505': 'chess',
    'cnv.833': 'cnv',
    'csh.817': 'csh',
    'ex': 'ex',
    'gph.755': 'gph_cds', 'gph.765': 'gph_cds', 'gph.776': 'gph',
    'gph.780': 'gph',
    'link.596': 'linkns',
    'logic.826': 'logic',
    'lr.810': 'lr', 'lr.812': 'lr', 'lr.814': 'lr',
    'new.613': 'new', 'new.661': 'new',
    'newcond.834': 'newcond', 'newcond.835': 'newcond',
    'orbit.827': 'orbit',
    'ped.726': 'pedclassic_early', 'ped.727': 'pedclassic_early', 'ped.728': 'pedclassic_early',
    'ped.731': 'pedclassic_cds', 'ped.734': 'pedclassic_cds', 'ped.738': 'pedclassic_pcb_ext',
    'ped.742': 'pedclassic_pcb', 'ped.746': 'pedclassic_pcb',
    'prom.447': 'prom', 'prom.450': 'prom_filip',
    'sv.180': 'sv',
    't.794': 'cdsfree', 't.797': 'tile',
    'tetris.811': 'tetris', 'tetris.813': 'tetris', 'tetris.815': 'tetris',
    'tl.386': 'tl', 'tl.616': 'tl', 'tl.664': 'tl',
    'tl.748': 'tl_cds', 'tl.758': 'tl_cds',
    'tm.753': 'tm', 'tm.763': 'tm',
    'tn.571': 'tn_cds', 'tn.602': 'tn', 'tn.617': 'tn',
    'tn.648': 'tn_cds', 'tn.665': 'tn',
    've.749': 've', 've.759': 've',
    'abc.836': 'abcedit', 'abc.837': 'abcedit', 'abc.838': 'abcedit',
    'abc.839': 'abcedit', 'bcad': 'bcad', 'bcad.473': 'bcad', 'cds.790': 'cds',
    'chn.793': 'chn', 'config': 'config', 'config.292': 'config292',
    'cpm.250': 'cpm', 'd31g.828': 'd31g', 'd31g.829': 'd31g', 'dpm.830': 'dpm',
    'dsu': 'dsu', 'dsu.293': 'dsu293', 'dwnd.831': 'dwnd', 'fed.536': 'fedcds',
    'fed.795': 'fed', 'fed.796': 'fed', 'find.177': 'find', 'fschk': 'fschk',
    'fsdb': 'fsdb', 'fsdb.294': 'fsdb', 'gc11.259': 'gc11', 'gc11.458': 'gc11',
    'grep': 'grep', 'hi': 'hi', 'human': 'human', 'int.841': 'int',
    'ipecho.140': 'ipecho', 'kar': 'kar', 'kc.279': 'kc', 'krest.154': 'krest',
    'krest.487': 'krest', 'krest7': 'krest7', 'krest7.488': 'krest7', 'ld.81': 'ld',
    'lexicon.82': 'lexicon', 'link': 'link', 'msdos.137': 'msdos', 'msex': 'msex',
    'msex.336': 'msex336', 'msflx': 'msflx', 'mshell': 'mshell',
    'mshell.295': 'mshell295', 'pc.144': 'pc', 'pcn.145': 'pcn', 'pf.195': 'pf',
    'pf.475': 'pf', 'pfe.196': 'pfe', 'pfe.476': 'pfe', 'pkc': 'pkc', 'pkr': 'pkr',
    'pm.179': 'pm', 'ptp': 'ptp', 'pwb.271': 'pwb', 're.228': 're228',
    're.302': 're302', 're.367': 're367', 'remind.281': 'remind',
    'rtflx.253': 'rtflx', 'setkb.282': 'setkb', 't.197': 't197', 't.300': 't300',
    'te.816': 'te', 'turbo2x.181': 'turbo2x', 'turbohi': 'turbohi', 'voc.822': 'voc',
    'voc.825': 'voc', 'vx': 'vx', 'wm.789': 'wm',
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

    # chessBoard.m stores the pieces as 30 scan lines each. The order
    # here matches the indices in the original chess.m search tables.
    board = (ROOT.parent/'src/users/leo/game/chessBoard.m').read_text(encoding='utf-8')
    shapes = {}
    for body, piece in re.findall(r'  begin;(.*?)  end\((\w+)\);', board, re.S):
        lines = re.findall(r'app\("([ *]{30})"\);', body)
        if len(lines) != 30 or piece in shapes:
            raise ValueError(f'Unexpected chess board data for {piece}')
        shapes[piece] = [sum(1 << x for x, ch in enumerate(line) if ch == '*') for line in lines]
    order = ('queen', 'rook', 'bishop', 'knight', 'king', 'pawn')
    if set(shapes) != set(order):
        raise ValueError('Missing chess piece')
    (work/'usrchesspieces.inc').write_text(
        'const Pieces: array[1..6,0..29] of Cardinal = (\n'
        + ',\n'.join('  (' + ','.join(map(str, shapes[piece])) + ')' for piece in order) + ');\n')


def program_source(name):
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
        'chainpcb_ext': ('chainpcb', ['-dPCB_EXTENSION']),
        'prom_filip': ('prom', ['-dPROM_FILIP']),
        'abctest_misc': ('abctest', ['-dABC_MISC']),
        'pedclassic_early': ('pedclassic', ['-dPED_EARLY']),
        'pedclassic_cds': ('pedclassic', ['-dPED_CDS']),
        'pedclassic_pcb': ('pedclassic', ['-dPED_PCB']),
        'pedclassic_pcb_ext': ('pedclassic', ['-dPED_PCB', '-dPCB_EXTENSION']),
        'tl_cds': ('tl', ['-dPED_CDS']),
        'tn_cds': ('tn', ['-dPED_CDS']),
        'bmp_cds': ('bmp', ['-dPED_CDS']),
        'brd_cds': ('brd', ['-dPED_CDS']),
        'gph_cds': ('gph', ['-dPED_CDS']),
    }.get(name, (name, []))
    return Path('apps/armgui') / ('usr'+unit+'.pas'), defines


def build_gui(work, compiler, rtl):
    resources(work)
    flags = ['-dEX_BARE_GUI', '-Fusrc/users/leo/game', '-Fuapps/armgui', f'-Fi{work}']
    programs = OPTIONAL | DIRECT
    order = ('usrfileio.o', 'usrfootprint.o', 'exarmgui.o', 'xonix.o', 'exusermath.o')
    priority = {name: index for index, name in enumerate(order)}
    for command, name in programs.items():
        if name in CLI_ALIASES:
            (work / (command+'.cod')).write_bytes((work / (name+'.cod')).read_bytes())
    for name in (*GUI, *sorted(set(programs.values()) - CLI_ALIASES)):
        source, defines = program_source(name)
        objects = compile_program(source, work, compiler, rtl, extra_flags=flags+defines)
        elf = work / (name+'.elf')
        # FPC compiles only imported units into this program's private folder.
        # Preserve link order for existing packages, then append new helpers.
        helpers = set(objects[0].parent.glob('*.o')) - set(objects)
        objects.extend(sorted(helpers, key=lambda p: (priority.get(p.name, len(order)), p.name)))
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

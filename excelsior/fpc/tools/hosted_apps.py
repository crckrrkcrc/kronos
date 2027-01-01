"""Build optional process entry points from reviewed paths, never by name alone."""
import csv
from pathlib import Path
import re
import sys
from hosted_audit import ROOT, BASE, APPS, ADAPTERS, MAJOR, declaration, exclusion

# These units have a hosted Run entry, unlike editor plugins and abstract
# graphics frontends. Keep colliding Pascal unit names in separate copies.
RUN = {
    'src/users/eugene/cds/chp.m': 'chp',
    'src/users/eugene/ped.10/chp.m': 'chp10',
    'src/users/eugene/cds/sig.m': 'sig',
    'src/users/eugene/ped.10/sig.m': 'sig10',
    'src/users/eugene/cds/bad.m': 'bad',
    'src/users/eugene/ped.10/bad.m': 'bad10',
    'src/users/bCad/p.m': 'plotter',
    'src/users/leo/bcad/p.m': 'plotter_leo',
    'src/users/eugene/cds/cremdl.m': 'cremdl',
    'src/users/eugene/ped.10/cremdl.m': 'cremdl10',
    'src/users/eugene/cds/genlib.m': 'genlib_cds',
    'src/users/eugene/ped.10/genlib.m': 'genlib10',
    'src/users/eugene/ped/genlib.m': 'genlib',
    'src/users/eugene/ped.6/genlib.m': 'genlib6',
    'src/users/eugene/ped-exciv/genlib.m': 'genlib_iv',
    'src/users/eugene/8048_util/rus.m': 'rus',
    'src/users/eugene/8048_util/prg48.m': 'prg48',
    'src/users/eugene/i41/fnt.m': 'fnt',
    'src/users/int/dmp.m': 'dmp',
    'src/users/eugene/pc_test/T9P5D7.m': 'pc_t9p5d7',
    'src/users/misc/modula2tests/T9P5D7.m': 'm2_t9p5d7',
    'src/users/guest/hello.m': 'hello',
    'src/users/eugene/lib286p/heap_tst.m': 'heap_tst',
    'src/users/eugene/soft/as80.m': 'as80',
    'src/users/leo/test/t.m': 'strtest',
    'src/usr/util/hel.m': 'hel',
    'src/usr/util/senv.m': 'senv',
    MAJOR+'#/ls.m': 'oldls',
    MAJOR+'#/mv.m': 'oldmv',
    MAJOR+'zero.m': 'zero',
    'src/sys/net/t.m': 'nettest',
}


# Only intercept an explicit help-only invocation. Several original entry
# points ignore flags and immediately start writing to the current disk.
FLOPPY = '[device]  Browse FAT12 (default /dev/fd0). Use --media fd0=IMAGE --save-device COPY. F10 exits.'
HELP = {
    **{key:'MODEL  Edit components in MODEL.mdl. Commands: move position delete insert kill bye.' for key in ('chp','chp10')},
    **{key:'MODEL  Edit signals in MODEL.mdl. Commands: fixed fantom power name bye.' for key in ('sig','sig10')},
    **{key:'MODEL  Repair pin connections and rewrite MODEL.mdl.' for key in ('bad','bad10')},
    **{key:'Generate component .mdl files in the current directory.' for key in
       ('genlib','genlib6','genlib_iv','genlib_cds','genlib10')},
    **{key:'Redirect SVG plot to a file with >drawing.svg.' for key in ('plotter','plotter_leo')},
    'rus': '[-w] FILE  Rewrite tabs/CR or convert Kronos newlines to CRLF (-w).',
    'fnt': 'Read gt.fnt and print its words.',
    'prg48': '[-r|-w] FILE  Convert ABS and ROM files. Enter the output name at the prompt.',
    'dmp': 'Inspect DUMP in memory. Enter an address followed by / or q to exit.',
    'ld.81': 'NAME FILE [-c s=BLOCKS]  Start a file-backed disk. Create on a writable volume (6..8192 blocks of 4 KiB), then mkfs NAME before the first mount.',
    'setkb.282': '-i | -f FILE | FROM TO ...  Reset, load or set keyboard translations. Example: setkb.282.pas 161 231 maps q to F10.',
    'zero': ' Fill free space with zeros and release it. Requires a writable current volume.',
    'nettest': ' Create a 6 MiB /DATA.NET file on a writable root volume (--save-as COPY).',
    'msex': FLOPPY, 'msex.336': FLOPPY,
    'msflx': '/dev/fd0  Browse FAT12. Use --media fd0=IMAGE --save-device COPY. Esc exits.',
    'ipecho.140': ' Echo one local frame. Use --media arc0=REQUEST --save-device REPLY.',
    'pc.144': ' Use --media arc0=REQUEST --save-device REPLY --media dk5=IMAGE --save-device COPY.',
    'pcn.145': 'c=1  Use --media arc0=REQUEST --save-device REPLY --media dos0=IMAGE --save-device COPY.',
}
FONT_APPS = {'fed.795':'run-fed','fed.796':'run-fed','pf.195':'run-pf','pf.475':'run-pf',
             'pfe.196':'run-pfe','pfe.476':'run-pfe','t.797':'run-ted'}
GAME_APPS = {f'{name}.{i}' for name,numbers in (
    ('robot',(700,702,712)), ('r2',(699,701,711)), ('perc',(798,800,802)), ('piano',(799,801,803))
) for i in numbers}
GAME_APPS.update(f'{app}.{n}' for app, nums in (
    ('cave',(804,806,808)), ('udav',(805,807,809)), ('lr',(810,812,814)),
    ('tetris',(811,813,815)), ('te',(816,))) for n in nums)
HELP['csh.817'] = ' Simulate cache access from block 600 of ADR.ST.'
for n in (447,450):
    HELP[f'prom.{n}'] = '[FILE]  Virtual EPROM. Select type, P program, C compare, R read, W save, B exit.'
HELP['int.841'] = '[-w] [INT.DISK]  Run a Kronos P4.1 image. Default read-only.'
HELP['msdos.137'] = '/dev/fd0 PATH [LOCAL]  FAT12/16 read, -w overwrite same size, -c create, -m mkdir, -d delete.'
for n in (820,823):
    HELP[f'abcfilter.{n}'] = 'TEXT  Translate words using vvv.abc.'
    HELP[f'abcsem.{n+1}'] = 'WORD  Look up a word in vvv.abc.'
    HELP[f'voc.{n+2}'] = '-m NAME ...  Merge dictionaries into tmp.abc.'
for app in GAME_APPS:
    HELP[app] = f" Use make -C excelsior/fpc run-{app.split('.')[0]} GAME_APP={app}.pas"
for app,target in FONT_APPS.items():
    HELP[app] = f' Use make -C excelsior/fpc {target}' + ('' if target=='run-ted' else f' FONT_APP={app}.pas')
HELP['pwb.271'] = ' Use make -C excelsior/fpc run-pwb'
HELP['cds.790'] = ' Use make -C excelsior/fpc run-cds'
HELP['t.794'] = ' Use make -C excelsior/fpc run-cds CDS_APP=t.794.pas'
HELP['genlib.791'] = ' Create 21 PWB package descriptions in a writable directory.'
for number in (726,727,728,731,734,738,742,746):
    HELP[f'ped.{number}'] = f' Start with make -C excelsior/fpc run-ped-classic PED_APP=ped.{number}.pas. F12 exits.'
for number in (749,759):
    HELP[f've.{number}'] = f' make -C excelsior/fpc run-ve VE_APP=ve.{number}.pas VE_MODEL=drawing VE_FLAGS=-n'
for number in (751,761):
    HELP[f'vs.{number}'] = 'FILE  List components and signals.'
for number in (747,757):
    HELP[f'speed.{number}'] = 'COUNT  Allocate and release shuffled heap blocks.'
for number in (753,763):
    HELP[f'tm.{number}'] = 'FILE [-v] [-p]  Trace logic events or list initial pin levels (-p).'
for number in (768,770,772):
    HELP[f'genlib.{number}'] = ' Create a DIP footprint library on a writable volume.'
HELP['ex'] = 'FILE  Edit a text file. Ctrl-E saves and exits.'
HELP['kc.279'] = ' Kronos Commander. 7 creates a directory, 0 exits.'
HELP['cpm.250'] = ' Extract CP/M files in a writable directory using --media dk0=IMAGE.'
for app in ('f.194','f.474'):
    HELP[app] = 'FONT.plf  Print the bCAD vector font as a Modula-2 constant.'
for app in ('gc11.259','gc11.458'):
    HELP[app] = f' Use make -C excelsior/fpc run-gc11 GC_APP={app}.pas'
for app in ('t.197','t.477','t.482','bcad.473','chess.268','chess.479','chess.505'):
    HELP[app] = f' Start with fonts and SDL using make -C excelsior/fpc run-hosted-graph GRAPH_APP={app}.pas. F12 exits.'


EXTRA_GRAPH = ('orbit.827','dpm.830','dwnd.831','testgraphics0.840')
for app in EXTRA_GRAPH:
    HELP[app] = ' Use make -C excelsior/fpc run-'+app.split('.')[0]+'. F12 exits.'
HELP['logic.826'] = ' Boolean expressions. Press 0 or 1, Esc exits.'
HELP['pedgd.832'] = ' Compare integer and real square roots.'
HELP['cnv.833'] = 'MODEL  Convert MODEL.mdl to MODEL.pcb.'
for n in (828,829):
    HELP[f'd31g.{n}'] = 'NAME [+v]  Compile NAME.3db into .objg1 files.'
for n in (834,835):
    HELP[f'newcond.{n}'] = 'MODEL  Upgrade version 21 conductors on a writable copy of MODEL.mdl.'


for n in range(836,840):
    HELP[f'abc.{n}'] = '[FILE]  Full screen dictionary. Use a writable copy of vvv.abc. /? help, /! shell, /e suspend, /q quit.'


RPI_HELP = {
    'msdos.137': r'/dev/fd0 PATH [LOCAL]  FAT12/16 read-only image C:\fd0.img',
    'nettest': ' Create /DATA.NET (6 MiB) in RAM until reboot.',
    'cpm.250': r' Extract CP/M files from read-only C:\dk0.img into the current directory.',
    'ipecho.140': r' Echo C:\arc0.img into a new C:\arc0.out on shell exit.',
    'pc.144': r' Read C:\arc0.img and C:\dk5.img. New .out copies on shell exit.',
    'pcn.145': r'c=1  Read C:\arc0.img and C:\dos0.img. New .out copies on shell exit.',
    'msflx': r'/dev/fd0  Browse read-only C:\fd0.img. Esc exits.',
}


ARM_HELP = {
    'msdos.137': 'image=FILE PATH LOCAL [-w|-c]  Extract, overwrite or create. Use -m/-d image=FILE PATH for mkdir/delete.',
    'cpm.250': 'image=FILE  Extract CP/M files into the current directory.',
    'ipecho.140': 'frame=REQUEST [out=REPLY]  Echo one local frame.',
    'pc.144': 'frame=REQUEST disk=IMAGE [out=REPLY]  Exchange frames with a local disk image.',
    'pcn.145': 'frame=REQUEST disk=IMAGE [out=REPLY] [c=CHANNEL]  Exchange frames with a local disk image.',
    'msflx': 'image=FILE  Browse a FAT image. Esc exits.',
    'msex': 'image=FILE  Browse a FAT image. F10 exits.',
    'msex.336': 'image=FILE  Browse a FAT image. F10 exits.',
    **{f'abc.{n}': '[FILE]  Use a writable copy of vvv.abc. /? help, /e suspend, /q quit.'
       for n in range(836,840)},
}


def help_check(name, rpi=False, direct=False):
    if name not in HELP:
        return ''
    help_text = HELP[name]
    if direct and name in ARM_HELP:
        help_text = ARM_HELP[name]
    elif rpi:
        help_text = RPI_HELP.get(name, help_text)
        if help_text == FLOPPY:
            help_text = r'[device]  Browse read-only C:\fd0.img. F10 exits.'
    return ("  if (Length(T.Args.Raw)=1) and (T.Args.Raw[0]='-h') then begin\n"
            f"    T.IO.WriteLn('usage: {name}.pas {help_text}'); Exit\n  end;\n")


def write(path, text):
    if not path.exists() or path.read_text()!=text:
        path.write_text(text)


def build(out, *, rpi=False, skip=(), extra=(), user_commands=(), direct_commands=()):
    out.mkdir(parents=True,exist_ok=True)
    units,procedures,registrations,rows = [],[],[],[]
    with (ROOT/'src/INDEX.csv').open() as stream:
        source = csv.reader(stream)
        next(source)
        for path,target,kind in source:
            if path in APPS or path in ADAPTERS or exclusion(path) or path in skip:
                continue
            if path in RUN:
                name = RUN[path]
                if name+'.pas' in user_commands:
                    rows.append((path,name+'.pas',''))
                    continue
                unit = 'ExOptional'+name
                body = (ROOT/target).read_text()
                if name in ('plotter','plotter_leo'):
                    # Both p.m demos idle forever after drawing. The hosted
                    # driver flushes SVG when the task returns.
                    idle = '    while True do begin\n      ExCheckpoint;\n    end;\n  end;\nbegin'
                    if body.count(idle)!=1:
                        raise ValueError('Review plotter demo '+path)
                    body = body.replace(idle,'  end;\nbegin')
                body = re.sub(r'^unit \w+;',f'unit {unit};',body,count=1)
                write(out/(unit.lower()+'.pas'),body)
                units.append(unit)
                if 'procedure Run(Task: TExTask)' in body:
                    entry = unit+'.Run'
                elif 'function Run(H: TImports)' in body:
                    entry = 'Launch'+name
                    procedures.append(f'procedure {entry}(T: TExTask);\nbegin\n{help_check(name,rpi)}  RunImported(T,@{unit}.Run)\nend;')
                else:
                    raise ValueError(path)
                number = ''
            elif kind=='direct' and declaration(BASE/path,kind)=='program':
                body = (ROOT/target).read_text()
                number = int(re.match(r'exaot(\d+)_',Path(target).name)[1])
                module = re.search(r"Name := '(\w+)'; Path :=",body)[1]
                name = re.sub('[^a-z0-9_]', '_', Path(path).stem.lower())
                if Path(path).parent.as_posix()!=MAJOR.rstrip('/') and name!='ex':
                    name += '.'+str(number)
                entry = 'Launch'+str(number)
                graphical = (name in FONT_APPS or name in GAME_APPS or name in EXTRA_GRAPH
                             or module in ('gc11','ped','ve')
                             or name in ('cds.790','t.794','pwb.271','fed.536','t.197',
                                         't.477','t.482','bcad.473','chess.268','chess.479','chess.505'))
                if rpi and graphical:
                    check = ("  if (Length(T.Args.Raw)=1) and (T.Args.Raw[0]='-h') then begin\n"
                             f"    T.IO.WriteLn('usage: {name}.pas [arguments]  F12 exits'); Exit\n  end;\n")
                else:
                    check = help_check(name,rpi,name in direct_commands)
                # The PED converter takes exactly one model stem. An empty
                # argument would otherwise be passed to ModelIO as ".mdl".
                interactive = module in ('wm','abc','abcOld','logic')
                if interactive:
                    if 'ExWMTerminal' not in units: units.append('ExWMTerminal')
                    if name in direct_commands:
                        execute = f"G.ExecuteArmCLI(T,'{name}')"
                        number = ''
                    else:
                        execute = f"G.ExecuteStatic(T,'{module}',{number})"
                    procedures.append(f'''procedure {entry}(T: TExTask);
var G: TCodeGraph; State: TWMTerminal;
begin
{check}  EnterEditor(T,State);
  try
    G:=TCodeGraph.Create(T.Files,T.Env,nil,nil);
    try {execute} finally G.Free end
  finally LeaveEditor(T,State) end
end;''')
                if name=='ex':
                    check += "  if not T.Env.Get('ETC',EtcPath) then T.Env.Put('ETC','/etc');\n"
                if not rpi and (name in FONT_APPS or name in GAME_APPS or module=='gc11' or name in EXTRA_GRAPH):
                    check += f"  if not Assigned(ConfigureGraph) then begin T.IO.WriteLn('{HELP[name].strip()}'); Exit end;\n"
                if not rpi and name in ('cds.790','t.794'):
                    check += f"  if not Assigned(ConfigureGraph) then begin T.IO.WriteLn('make -C excelsior/fpc run-cds CDS_APP={name}.pas'); Exit end;\n"
                if not rpi and module=='ve':
                    check += f"  if not Assigned(ConfigureGraph) then begin T.IO.WriteLn('make -C excelsior/fpc run-ve VE_APP={name}.pas'); Exit end;\n"
                if not rpi and module=='ped':
                    check += f"  if not Assigned(ConfigureGraph) then begin T.IO.WriteLn('make -C excelsior/fpc run-ped-classic PED_APP={name}.pas'); Exit end;\n"
                if module=='new' and number in (613,661):
                    check = f"  if Length(T.Args.Words)=0 then begin T.IO.WriteLn('usage: {name}.pas <model>'); Exit end;\n"
                if not interactive:
                    if name in direct_commands:
                        if rpi and number in (193, 195, 196, 197, 259, 271, 458, 473, 475, 476,
                                              536, 790, 795, 796, 816, 830, 831):
                            folder = 'fonts' if number in (195, 196, 475, 476, 795, 796) else ''
                            check += f"  ExRpiCAD.PrepareResources(T,'{folder}',{number});\n"
                        execute = f"    G.ExecuteArmCLI(T,'{name}')"
                        number = ''
                    elif rpi and graphical:
                        execute = f"    ExRpiCAD.RunGraph(T,G,'{module}',{number})"
                    else:
                        execute = f"    G.ExecuteStatic(T,'{module}',{number})"
                        if not rpi:
                            execute = '    if Assigned(ConfigureGraph) then ConfigureGraph(T,G);\n'+execute
                    procedures.append(f"""procedure {entry}(T: TExTask);
var G: TCodeGraph;{' EtcPath: string;' if name=='ex' else ''}
begin
{check}  G:=TCodeGraph.Create(T.Files,T.Env,nil,nil);
  try
{execute}
  finally G.Free end
end;""")
            else:
                continue
            command = name+'.pas'
            if not re.fullmatch(r'[\w.]+',command) or len(command)>31:
                raise ValueError(command)
            registrations.append(f"  Loader.RegisterModule('{command}',[],0,nil,nil,@{entry});")
            rows.append((path,command,number))
    if len({r[1] for r in rows})!=len(rows) or not RUN.keys()-set(skip) <= {r[0] for r in rows}:
        raise ValueError('duplicate or missing hosted command')
    if 'apps.pas' in user_commands:
        lines = [f'{command}  {source}' for source,command,_ in sorted([*rows,*extra],key=lambda r:r[1])]
        write(out/'usrapps.inc', 'const Applications: array[0..'+str(len(lines)-1)+'] of PAnsiChar = (\n'
              + ',\n'.join("  '"+line.replace("'", "''")+"'" for line in lines)+');\n')
    else:
        procedures.extend(['procedure ListApps(T: TExTask);','var Filter: string;',
                       '  procedure Show(const Line: string);',
                       '  begin',
                       "    if (Filter='') or (Pos(Filter,LowerCase(Line))>0) then T.IO.WriteLn(Line)",
                       '  end;', 'begin',
                       "  if Length(T.Args.Words)>1 then begin T.IO.WriteLn('usage: apps.pas [substring]'); Exit end;",
                       "  Filter:='';",
                       "  if Length(T.Args.Words)>0 then Filter:=LowerCase(T.Args.Words[0]);"])
        for path,command,_ in sorted([*rows,*extra],key=lambda r:r[1]):
            procedures.append(f"  Show('{command}  {path}');")
        procedures.append('end;')
        registrations.append("  Loader.RegisterModule('apps.pas',[],0,nil,nil,@ListApps);")
    if rpi:
        units.append('ExRpiCAD')
    write(out/'exoptionalapps.pas','\n'.join([
        'unit ExOptionalApps;', '{$mode objfpc}{$H+}', 'interface','uses ExLoader,ExCode;',
        '' if rpi else 'var ConfigureGraph: procedure(T: TExTask; G: TCodeGraph);',
        'procedure RegisterOptional(Loader: TExLoader);', 'implementation',
        'uses SysUtils,ExProgramImports,'+','.join(units)+';',*procedures,
        'procedure RegisterOptional(Loader: TExLoader);','begin',*registrations,'end;','end.','']))
    with (out/'apps.csv').open('w',newline='') as stream:
        writer = csv.writer(stream,lineterminator='\n')
        writer.writerow(['source','command','object'])
        writer.writerows(rows)
    print(len(rows),'optional Pascal commands')
    return rows


if __name__=='__main__':
    build(Path(sys.argv[1]))

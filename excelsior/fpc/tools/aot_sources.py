"""Build Kronos intermediate objects from the checked-out Modula-2 sources."""
from concurrent.futures import ThreadPoolExecutor
from io import BytesIO
from pathlib import Path
from legacy_mx import adapt
import sys, subprocess, tempfile
ROOT = Path(__file__).resolve().parents[1]
SYS = ROOT.parent/'src/sys'
sys.path.insert(0,str(ROOT.parents[1]/'tools'))
import mkxd

GROUPS = {
    'os':'osKernel osLoader',
    'lib':'Exceptions Shell Execute exeCut Keyboard Terminal strEditor ttyMenus ttyWindows',
    'drvvm':'TT2ANSI',
    'util/major':'login shell turbohi',
    'util/ex':'exHead exIO exScreen exSetUp exCmd exMain ex',
    'cool':'coolIO coolSystem xRef',
    'util/mx':'mxObj mxSym mxScan mxCmd mxGen mxPars mx',
}
PATHS = {name: SYS/group/(name+'.m') for group, names in GROUPS.items() for name in names.split()}

SUPPORT = {
    'pure':'ASCII Formats Strings lowLevel',
    'lib':'BIO Heap Lexicon Signals Statistics StdIO Tasks Time myEditor tskArgs tskEnv',
    'drvvm':'SIOqqBUS',
    'os':'Users deBug osFiles osFileSystem',
    'cool':'coolDefs coolSym',
    'def':'defCode defCodes defErrors defKeyboard defRequest defTasks defTerminal',
    'util/ex':'exMacro exMem exTex',
    'api':'regExpr',
}
SOURCES = dict(PATHS)
SOURCES.update({name: SYS/group/(name+'.m') for group,names in SUPPORT.items() for name in names.split()})

SOURCES['StaticProbe'] = ROOT/'tests/StaticProbe.m'


# A directory is an independent symbol namespace. Use numeric prefixes for
# host filenames so case-insensitive filesystems preserve every variant.
BATCHES = {'': {name+'.m':path for name,path in SOURCES.items()}}
ARCHIVE = set()
for manifest in ('aot-set.txt', 'aot-archive.txt'):
    for line in (ROOT/'tools'/manifest).read_text().splitlines():
        if not line:
            continue
        if line.startswith('['):
            group = line[1:-1]
            if group in BATCHES:
                raise ValueError(f'Duplicate scope {group}')
            BATCHES[group] = {}
            if manifest == 'aot-archive.txt':
                ARCHIVE.add(group)
        else:
            filename,relative = line.split(' ',1)
            if filename in BATCHES[group]:
                raise ValueError(f'Duplicate {group}/{filename}')
            BATCHES[group][filename] = (ROOT/'tools/legacy'/relative[1:]
                                        if relative.startswith('@') else SYS.parent/relative)

OBJECTS = {}
for group,files in BATCHES.items():
    for filename,path in files.items():
        if filename.endswith('.m'):
            name = filename[:-2]
            key = (group,name)
            OBJECTS[key] = (f'm{len(OBJECTS):03}_{name}',path)


# Append recovered objects after the bootstrap manifest so existing Pascal
# unit numbers and procedure tokens remain stable.
RECOVERED = {
    'legacy/users/eugene/ada': {'adaLex':'users/eugene/ada/adaLex.m'},
    'legacy/users/math': {'Poly':'users/math/Poly.m'},
    'legacy/users/misc/f77.2': {n:f'users/misc/f77.2/{n}.m'
                               for n in ('fcScan','fcTproc','fcGen','objFile')},
    'legacy/users/cds/cds': {'cdsIcon':'users/cds/cds/cdsIcon.m',
                             'libWindows':'users/cds/lib/libwindows6.m'},
    'legacy/users/int': {'intMemory':'users/int/intMemory.m'},
    'legacy/users/eugene/soft': {'Gtek':'users/eugene/soft/Gtek.m'},
    **{f'archive/users/eugene/{version}': {'ped':f'users/eugene/{version}/ped.m'}
       for version in ('ped','ped-exciv','ped.6')},
}
# The early keyboard editions use the Labtam VIDEO and ModelPbl interfaces.
for version in ('cds','ped.10','ped.1','ped.9','ped1'):
    group = 'legacy/users/eugene/'+version
    BATCHES[group].setdefault('Args.d', ROOT/'tools/legacy/Args.d')
    for definition in ('VIDEO.d','ModelPbl.d'):
        BATCHES[group].setdefault(definition, SYS.parent/'users/eugene/cds'/definition)
    RECOVERED[group] = {name:f'users/eugene/{version}/{name}.m'
                        for name in ('pedMacro','pedScreen','pedEditor','ped')
                        if (group,name) not in OBJECTS}

# Append after the editors to keep the versioned command names stable.
PED_TOOLS = {
    'cds': 'Speed tl ve VisModel vs cdsEmul tm brd gph bmp',
    'ped.10': 'Speed tl ve VisModel vs cdsEmul tm brd gph bmp',
    'ped.1': 'chain genlib', 'ped.9': 'chain genlib', 'ped1': 'chain genlib',
    'ped.6': 'bmpGrafic bmp brd gph', 'ped-exciv': 'bmpGrafic bmp brd gph',
}

# Commands in each historical directory share that directory's symbol files.
for version, names in PED_TOOLS.items():
    group = 'legacy/users/eugene/'+version
    for definition in ('Clock','Random','Misc','FsPublic','KRONOS','Resource','Strings'):
        BATCHES[group].setdefault(definition+'.d', ROOT/'tools/legacy'/(definition+'.d'))
    if 'bmp' in names:
        BATCHES[group].setdefault('Toshiba.d', SYS.parent/'users/eugene'/version/'Toshiba.d')

def append_recovered(group, entries):
    for name,relative in entries.items():
        path = SYS.parent/relative
        if (group,name) in OBJECTS:
            raise ValueError(f'Duplicate recovered unit {group}/{name}')
        BATCHES[group][name+'.m'] = path
        OBJECTS[group,name] = (f'm{len(OBJECTS):03}_{name}',path)

for group,entries in RECOVERED.items():
    append_recovered(group,entries)

for version,names in PED_TOOLS.items():
    group = 'legacy/users/eugene/'+version
    additions = {n:f'users/eugene/{version}/{n}.m' for n in names.split()}
    append_recovered(group,additions)
    RECOVERED.setdefault(group,{}).update(additions)

WM_GROUP = 'legacy/users/misc/wordmaker'
ARCHIVE.add(WM_GROUP)
BATCHES[WM_GROUP] = {name+'.d':ROOT/'tools/legacy'/(name+'.d')
    for name in 'Args FsPublic BIO Edit Strings Misc Terminal KRONOS WMHost'.split()}
WM_MODULES = 'WMBuffer WMFiles WMUtil WMQuick WMScreen WMEdBuf WMBlMenu WMReform'.split()
for name in WM_MODULES:
    BATCHES[WM_GROUP][name+'.d'] = SYS.parent/'users/misc/wordmaker'/(name+'.d')
RECOVERED[WM_GROUP] = {n:f'users/misc/wordmaker/{n}.m' for n in WM_MODULES+['wm']}
append_recovered(WM_GROUP,RECOVERED[WM_GROUP])


PWB_GROUP = 'users/leo/pwb'
BATCHES[PWB_GROUP]['Chain.d'] = SYS.parent/PWB_GROUP/'Chain.d'
for group,names in [('legacy/users/cds/cds',('cds',)), (PWB_GROUP,('genlib','Chain','chn'))]:
    entries = {name:group.removeprefix('legacy/')+'/'+name+'.m' for name in names}
    append_recovered(group,entries)
    RECOVERED.setdefault(group,{}).update(entries)


cds_test = {'t':'users/cds/cds/t.m'}
append_recovered('legacy/users/cds/cds',cds_test)
RECOVERED['legacy/users/cds/cds'].update(cds_test)


TED_GROUP = 'legacy/users/eugene/ted'
BATCHES[TED_GROUP]['Keyboard.d'] = ROOT/'tools/legacy/Keyboard.d'
BATCHES[TED_GROUP]['Random.d'] = ROOT/'tools/legacy/Random.d'
for group,name in [('users/leo/fed','fed'),('archive/users/misc/fed','fed'),(TED_GROUP,'t')]:
    entry = {name:group[group.index('users/'): ]+'/'+name+'.m'}
    append_recovered(group,entry)
    RECOVERED.setdefault(group,{}).update(entry)


GAME_GROUPS = ('legacy/users/leo/game','legacy/users/leo/games','legacy/users/misc/games')
for group in GAME_GROUPS:
    BATCHES[group] = {'GameHost.d':ROOT/'tools/legacy/GameHost.d', **BATCHES[group]}
    BATCHES[group]['Random.d'] = ROOT/'tools/legacy/Random.d'
    entries = {n:group.removeprefix('legacy/')+'/'+n+'.m' for n in ('perc','piano')}
    append_recovered(group,entries)
    RECOVERED.setdefault(group,{}).update(entries)


VIDEO_GROUPS = ('users/leo/game','archive/users/leo/games','archive/users/misc/games')
for group,names in ([(g,('cave','udav')) for g in GAME_GROUPS] +
                    [(g,('lr','tetris')) for g in VIDEO_GROUPS] +
                    [('users/misc/box',('te',)),('users/int',('csh',)),
                     ('users/eugene/abc_new',('abc_test',)),('archive/users/misc/abc',('abc_test',))]):
    entries = {n:group[group.index('users/'): ]+'/'+n+'.m' for n in names}
    append_recovered(group,entries)
    RECOVERED.setdefault(group,{}).update(entries)


DICTIONARY_GROUPS = ('users/eugene/abc_new','archive/users/misc/abc')
for group,old in zip(DICTIONARY_GROUPS,('users/eugene/abc','users/misc/abc/old')):
    entries={n:group.removeprefix('archive/')+'/'+n+'.m' for n in ('abcFilter','abcsem')}
    entries['voc']=old+'/voc.m'
    append_recovered(group,entries)
    RECOVERED[group].update(entries)


EXTRA_GROUPS = {
    'users/math': 'logic',
    'users/leo/game': 'orbit',
    'users/leo/3d3': 'd31g',
    'archive/users/leo/3d3.1': 'd31g',
    'archive/users/misc/wnd': 'dpm dwnd',
    'legacy/users/eugene/ped.1': 'pedGD cnv',
    'legacy/users/eugene/ped.6': 'newcond',
    'legacy/users/eugene/ped-exciv': 'newcond',
}
for definition in ('Model.d','ModelIO.d'):
    BATCHES['legacy/users/eugene/ped.1'][definition]=BATCHES['legacy/users/eugene/ped.6'][definition]
for group,names in EXTRA_GROUPS.items():
    entries={n:group[group.index('users/'):]+ '/'+n+'.m' for n in names.split()}
    if 'orbit' in entries:
        entries['orbit']='users/math/orbit.m'
    append_recovered(group,entries)
    RECOVERED.setdefault(group,{}).update(entries)


for group,old in zip(DICTIONARY_GROUPS,('users/eugene/abc','users/misc/abc/old')):
    screens={'abc':group.removeprefix('archive/')+'/abc.m','abcOld':old+'/abc.m'}
    append_recovered(group,screens)
    RECOVERED[group].update(screens)


GRAPH_TEST = 'users/leo/graph'
BATCHES.setdefault(GRAPH_TEST,{})
graphic_test = {'testgraphics0':'users/leo/graph/testgraphics0.m'}
append_recovered(GRAPH_TEST,graphic_test)
RECOVERED.setdefault(GRAPH_TEST,{}).update(graphic_test)


int_program = {'int':'users/int/int.m'}
append_recovered('users/int',int_program)
RECOVERED['users/int'].update(int_program)


def hosted_ped_source(path, text):
    """Apply hosted PED changes to compiler input, keeping the archive intact."""
    if path.parent.parent != SYS.parent/'users/eugene' or path.parent.name not in ('ped','ped.6','ped-exciv'):
        return text
    if path.name == 'ModelFS.m':
        # BIO.create on a hosted volume is exclusive. Existing models need
        # a writable open and truncation before rewriting their blocks.
        start = text.index("  bio.open(f,FileName,'r');", text.index('PROCEDURE Create('))
        end = text.index('  IF Bufs=NIL', start)
        return text[:start]+"""  bio.open(f,FileName,'rw');
  IF bio.done THEN bio.end(f,0); chk
  ELSE bio.create(f,FileName,'rw',i); chk END;
"""+text[end:]
    if path.name == 'Layout.m' and path.parent.name == 'ped':
        # A single sweep cannot depend on later passes to restore torn-up nets.
        text = text.replace('IMPORT ModelMisc;', 'IMPORT arg: tskArgs; IMPORT ModelMisc;')
        text = text.replace('VAR Evr', 'VAR preserve: BOOLEAN; Evr')
        text = text.replace('((fixed+l) IN Pipe(x,y))', '(preserve OR ((fixed+l) IN Pipe(x,y)))')
        text = text.replace('(fixedvias IN Pipe(x,y))', '(preserve OR (fixedvias IN Pipe(x,y)))')
        text = text.replace('  sht:=sh;', "  preserve:=arg.flag('-','p'); sht:=sh;")
        return text
    if path.name == 'tl.m':
        # Batch mode can save after one sweep even when some nets are blocked.
        flag = "arg.flag('-','p')" if path.parent.name=='ped' else "Flag?('p')"
        text = text.replace('CrsX:=mdl^.ctY', 'CrsY:=mdl^.ctY')
        return text.replace('All,LayoutSignal,0);',
                            f'All,LayoutSignal,0); IF {flag} THEN Abort:=TRUE END;')
    if path.name == 'pedEditor.m':
        # Show / chip and the first placement have no prior selection.
        for ref in ('Chip','LastChip'):
            text = text.replace(f'IF {ref}^.RB>=0 THEN',
                                f'IF ({ref}#NIL)&({ref}^.RB>=0) THEN')
        return text
    if path.name == 'ped.m':
        # Share the normal sheet initialization with the unfinished New item.
        text = text.replace('|2: Name[0]', '|2,3: Name[0]')
        text = text.replace('mdl:=ReadModel(Name);', """IF n=2 THEN mdl:=ReadModel(Name)
          ELSE
            mdl:=NewObject(chiptype); mdl^.Name:=Name;
            mdl^.ctX:=4800; mdl^.ctY:=9600
          END;""")
        return text.replace("|3: men.alarm('Не реализовано')", '')
    return text


def compile_group(dest, shell, compiler, group, files, log):
    disk = mkxd.Volume.blank(8,'translation',0)
    entries = []
    for filename,path in files.items():
        text = adapt(path) if group.startswith('legacy/') else path.read_text()
        if group in (TED_GROUP,'users/leo/fed','archive/users/misc/fed','legacy/users/cds/cds',
                     'users/bCad','archive/users/leo/bcad','sys/graph'):
            import font_sources
            text = font_sources.adapt(path,text)
        if filename=='prom.m':
            import archive_sources
            text=archive_sources.prom(text)
        if group=='users/int' and filename=='int.m':
            import archive_sources
            text=archive_sources.interpreter(text)
        if group=='sys/net' and filename=='MSDOS.m':
            import msdos_sources
            text = msdos_sources.adapt(text)
        if group=='users/filippov/adds' and filename=='rtflx.m':
            import rtflx_sources
            text = rtflx_sources.adapt(text)
        if group in DICTIONARY_GROUPS and filename in ('abc.m','abcOld.m'):
            import dictionary_sources
            text = dictionary_sources.fullscreen(filename[:-2],text,files['abcBuf.d'].with_suffix('.m').read_text())
        if group in DICTIONARY_GROUPS and filename in ('abc_test.m','abcFilter.m','abcsem.m','voc.m'):
            import dictionary_sources
            text = dictionary_sources.adapt(filename,text)
        if group in ('users/int','users/misc/box'):
            import archive_sources
            text = archive_sources.adapt(path,text)
        if group in GAME_GROUPS or group in VIDEO_GROUPS:
            import game_sources
            text = game_sources.adapt(path,text)
        if group==PWB_GROUP:
            import pwb_sources
            text = pwb_sources.adapt(path,text)
        if group==GRAPH_TEST and filename=='testgraphics0.m':
            # The surviving file has a stray token before its imports.
            text=text.replace('\nsadasd\n','\n').replace('MODULE t;', 'MODULE testgraphics0;').replace('END t.', 'END testgraphics0.')
        if group in EXTRA_GROUPS and filename.endswith('.m') and (
                path.stem in EXTRA_GROUPS[group].split() or filename=='pmWnd.m'):
            import extra_sources
            text = extra_sources.adapt(filename,text)
        text = hosted_ped_source(path, text)
        data = text.encode('koi8-r').replace(b'\n',b'\x1e')+b'\x1e'
        entries.append((filename,disk.store_file(data,0,0),mkxd.D_FILE))
    disk._extend_root(entries)
    with tempfile.TemporaryDirectory(dir=dest) as tmp:
        src, out = Path(tmp)/'seed', Path(tmp)/'objects'
        disk.save(src)
        sym = '. /sym /usr/sym' if group in ARCHIVE else '/sym /usr/sym .'
        script = 'mount -rw /mnt xd2\ncd /mnt\n'+''.join(
            f'{compiler} {name.removesuffix(".m")} mxTEXT=/mnt SYM="{sym}"\n'
            for name in files)
        result = subprocess.run([shell, ROOT.parent/'xd/xd1.dsk','--device',f'xd2={src}','--save-device',out],
            input=script.encode(),capture_output=True,timeout=180)
        log.write(result.stdout+result.stderr)
        if result.returncode or not out.exists():
            sys.exit(f'MX build failed in {group}. See {dest}/compile.log')
        disk = mkxd.Volume.load(out)
        missing = {n[:-2] for n in files if n.endswith('.m')}
        for file,node,_ in disk.read_dir(disk.inode(0)):
            if file.endswith('.cod'):
                name = file[:-4]
                missing.remove(name)
                stem,_ = OBJECTS[group,name]
                (dest/(stem+'.cod')).write_bytes(disk.read_file(disk.inode(node)))
        if missing:
            sys.exit(f'Missing objects in {group}: {sorted(missing)}. See {dest}/compile.log')


def build(dest, shell, compiler='/bin/mx.cod'):
    dest.mkdir(exist_ok=True,parents=True)
    def compile_one(group):
        log = BytesIO()
        try:
            compile_group(dest, shell, compiler, group, BATCHES[group], log)
        except SystemExit as error:
            return log.getvalue(), error
        return log.getvalue(), None

    # Each namespace owns its XD image. Keep logs in manifest order.
    with (dest/'compile.log').open('wb') as log, ThreadPoolExecutor(4) as pool:
        for output, error in pool.map(compile_one, BATCHES):
            log.write(output)
            if error:
                raise error


















if __name__=='__main__':
    build(Path(sys.argv[1]),Path(sys.argv[2]))

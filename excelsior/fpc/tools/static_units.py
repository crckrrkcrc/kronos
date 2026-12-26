"""Split the reference MX translation into individually compilable FPC units."""
from hashlib import sha256
from pathlib import Path
import re

from aot_sources import OBJECTS
from aot import metadata
from legacy_links import link, SLOTS
from direct_pas import signature, translate


# The bindings depend on procedure order, argument layout and module globals.
# Require a fresh review if the reference translation changes.
NATIVE = {
    'm032_ASCII': ('NativeASCII', 'f8bd101b9b03e3fccf38f8088bf692a12533e5cd55f75075c633e9de21073fa6'),
    'm033_Formats': ('NativeFormats', '4874a03ec9432dd116bfa0c81560b1b7dd4997550fdda01713d578fdde72a747'),
    'm034_Strings': ('NativeStrings', 'ce8a75890872974152dd3dad650ef3a9131e1ffe7a8fed90cbb2bdfaf1ae14f4'),
    'm039_Signals': ('NativeSignals', '1f399d5aee443fe24b10387c8ca46f472e91115a88129191be61cd8dfe0fa193'),
    'm043_Time': ('NativeTime', '2065e0a02bc5b08fb5fefed0a759c65d0531469d5da255d745665647309d7d7a'),
    'm035_lowLevel': ('NativeLowLevel(False)', '5b93e33ed5c962e1f30d1e13ba40b72ce49f1a2b82d39853299009117fc84f49'),
    'm040_Statistics': ('NativeStatistics', 'f3162dcf24ca9367dd2a2f07b761e90203685fb49c65b202b9523d9505540a58'),
    'm044_myEditor': ('NativeMyEditor', '1ef4b87ec2b1493f7b6767c0d9ef96540d1fc51a337faaa7eb4e306e0c284f83'),
    'm049_deBug': ('NativeDebug', '3be0291241f756330944a1b0ad4afad77adbcfb603b3f0546ea593081a3cc89b'),
    'm074_realMath': ('NativeRealMath', 'bdf908c3c762820b50e5cc8cc53956286181c317d6158caf5cbe8c6de4611f44'),
    'm045_tskArgs': ('NativeArgs', '00720492b28d552616c28f2187489aa262c1c5bd5328437cda474823a5864045'),
    'm064_regExpr': ('NativeRegExpr', '225bdd005ce1a120a65149bf8b4eff3447441d8671783b0463ca5b8fbedc1bf4'),
    'm075_Sorts': ('NativeSorts', 'fd6fcf939bf27e65799627a1f87c55965d1045c1f1dd814ece7202fa0c75994f'),
    'm061_exMacro': ('NativeMacros', 'fb5fc7782fd1b1fecac91233e83e9ce07a102d6ea20364aad09fc6cded5a8e95'),
    'm062_exMem': ('NativeEditorMemory', '5975c325d2fb409cb7ce48defc7a2e4530f5a74b78a4cb0b19d4361a85aecc6d'),
    'm063_exTex': ('NativeEditorText', '6d357fb791ec571c0c46d07a3cfdad5a754f24391ae8e2694da982e0fdcbc5a1'),
    'm072_CPD': ('NativeCPD', 'd6fd13b6c7540488f7943975a0c815d747de6266d691b4d5cc0c58d109829e63'),
    'm038_Lexicon': ('NativeLexicon', '2691990dca822fc3660d8030ffe34c85f2b21af57415a23e6c8be83a2a36a2e1'),
    'm041_StdIO': ('NativeStdIO', 'a904049ec75221dc752c80cba5e44fd8a3daa92f099de4ee07fe0287d0022c4f'),
    'm048_Users': ('NativeUsers', '86c48fe5b777245b02bf9d70990efe5c33151bfcbb7b50265bb292fc6b9de0d1'),
    'm037_Heap': ('NativeHeap', 'a7697e83cb0a2a0835ea1cf1bcb926efb41d279b11f8a3a160bf4c6d3648960b'),
    'm046_tskEnv': ('NativeEnv', '66f4005d3cc98d8b61d5c2cb1ff35883fd4b9029ed1bec336ce31b387fc102e8'),
    'm076_fsWalk': ('NativeFsWalk', '9357716cf69963a7e3ad72193df0f5336def75e1a0af8b42c27d9e2f54d93171'),
    'm042_Tasks': ('NativeTasks', '9c031e51a5b9da0d89e15a6ba762679cb07d65e04feb3f57aef06059f3e8f2bb'),
    'm036_BIO': ('NativeBIO', '1b4536403da268fc91528ea136b3d8e1fab4da0c0a96d3e917f86632bec76de3'),
    'm050_osFiles': ('NativeosFiles', '2253f57dd51ab1da18668ca795954e9ad3d250584675a828457e8a59baae4e52'),
    'm073_Threads': ('NativeThreads', '48470c4c9b28b7649ba750a61db181ef6739a54e56d4f4d6925613f140b9f533'),
    'm006_Keyboard': ('NativeKeyboard', 'ee2cd2fec96324ee8feb36fd8399d07891a2144f8877d3169d379e09a6db0275'),
    'm007_Terminal': ('NativeTerminal', 'e67916a0efb71d67d21fd250f741bec244b75cafc4187dcbf10ea24a2400df49'),
    'm011_TT2ANSI': ('NativeTT2ANSI', 'cd20d40c8487005a3cd6fc30d149f5569917f894b88c2b82f769b1db64c6ddba'),
    'm047_SIOqqBUS': ('NativeSIOqqBUS', '68aa5081da671489c06aaea1f5087b2ec64095ecdc9a94dfc31944b9fd810123'),
    'm290_lowLevel': ('NativeLowLevel(False)', 'ad280d716f825410109fcb552c2886fcfd08cec696a4fac08756b0801a13efbd'),
    'm528_lowLevel': ('NativeLowLevel(True)', '1eeaaf9071216e2018415966c257dbabbf75bfa17b8c0d95bb361c3336946592'),
}


def split_modules(build, paths):
    dispatcher = (build/'aot/exstatic.inc').read_text()
    helpers, rest = dispatcher.split('  {$I ', 1)
    runtime = Path('runtime/static')
    files = {}
    keys = re.findall(r'\{\$I (static_\w+\.inc)\}', dispatcher)
    if set(keys) != paths.keys() or len(keys) != len(paths):
        raise ValueError('Inconsistent static module list')
    names = []
    native = {}
    cad_entries = {}
    definitions = set()
    direct = set()
    originals = list(OBJECTS.values())
    linked,ids,services = link(build/'aot')
    images = list(linked.values())
    for i, key in enumerate(keys):
        path = paths[key]
        name = 'ExAot'+str(i)+'_'+re.sub('[^a-zA-Z0-9_]', '_', path.stem)
        names.append(name)
        target = path.with_name(name.lower()+'.pas')
        paths[key] = target
        code = (build/'aot'/key).read_text()
        init = f'procedure Init{i}(var Image: TCodeModule);'
        if '    Missing := ' in code:
            _, executable = code.split('  end end;\n',1)
            code = metadata(images[i],i,ids)+executable
        meta, body = code.split(f'  begin with Modules[{i}] do begin')
        meta = meta.replace(f'  procedure Init{i};', init)+'\n  begin with Image do begin'
        data, blocks = body.split('  end end;\n', 1)
        if i==192:
            cad_entries[i] = {12050: 'cadMove', 12051: 'cadInsert', 12052: 'cadDelete'}
        if i==184:
            cad_entries[i] = {8329: 'cadRadius', 8337: 'cadDiameter'}
        binding = NATIVE.get(Path(key).stem[len('static_'):])
        alias = re.fullmatch(r'  procedure Module\d+; begin Module(\d+) end;\n', blocks)
        # A definition-only image has no exported routines. Match the entire
        # initializer or an exact alias of a previously verified initializer.
        empty = """  procedure Block@_0;
  begin
    case PC of
    4: begin K_li0; K_rtn; end;
    else Trap('invalid block') end;
  end;
  procedure Module@;
  begin
    case PC div 1024 of
    0: Block@_0;
    else Trap('invalid page') end;
  end;
""".replace('@', str(i))
        if 'Procs := 1;' in data and (blocks == empty or
                                      (alias and int(alias[1]) in definitions)):
            definitions.add(i)
            native[i] = 'NativeDefinition'
        elif binding:
            handler, expected = binding
            if sha256(code.encode()).hexdigest() != expected:
                raise ValueError(f'Review native binding for {key}')
            native[i] = handler
        if i in native:
            handler = native[i]
            files[target] = f'''unit {name};
{{$mode objfpc}}{{$H+}}
interface
uses ExCodeTypes;

{{ Module image only. The runtime calls {handler} via the native adapter. }}
{init}

implementation
{meta}{data}    NativeBody := True;
  end end;
end.
'''
            continue
        owner = int(alias[1]) if alias else None
        stem, source = originals[i]
        if key != 'static_'+stem+'.inc':
            raise ValueError(f'{key}: object order differs from source manifest')
        direct.add(i)
        native[i] = f'Run{i}(PC, Direct)'
        if owner in direct:
            implementation = f'uses {names[owner]};'
            procedure = signature(i)+f'\nbegin\n  Run{owner}(PC, D);\nend;\n'
        else:
            implementation = 'uses SysUtils, ExKronos;'
            procedure = translate(build/'aot'/(stem+'.cod'), i)
        files[target] = f"""unit {name};
{{$mode objfpc}}{{$H+}}{{$B-}}{{$goto on}}
interface
uses ExCodeTypes, ExDirectApi;

{{ Generated from {source.parent.name}/{source.name}. Routine numbers and
  continuation addresses follow the MX procedure table. }}
{init}
{signature(i)}

implementation
{implementation}
{meta}{data}  end end;

{procedure}end.
"""
    if len(native)-len(definitions)-len(direct) != len(NATIVE):
        raise ValueError('Missing native binding in reference build')
    files[runtime/'exstaticuses.inc'] = ',\n  '.join(names)+',\n'
    init = rest[rest.index('  procedure InitModules;'):]
    init = re.sub(r'    Init(\d+);', r'    Init\1(Modules[\1]);', init)
    # Append service descriptors without changing any bootstrap object ID.
    init = init.replace(f'SetLength(Modules,{len(keys)});',
                        f'LegacyBase := {len(keys)};\n    SetLength(Modules,{len(ids)});')
    adapters = ''.join(f"    Modules[{i}].Name := '@{name}'; Modules[{i}].Procs := {max(SLOTS[name],default=0)+1}; Modules[{i}].Globals := {25 if name=='ModelPbl' else 19 if name=='Video' else 12};\n"
                       for name,i in services.items())
    init = init.replace('  end;\n  procedure RunBlock;',adapters+'  end;\n  procedure RunBlock;')
    for index, handler in native.items():
        original = f' {index}: Module{index};'
        if init.count(original) != 1:
            raise ValueError(f'Invalid dispatch entry for {index}')
        init = init.replace(original, f' {index}: {handler};')
    for index, entries in cad_entries.items():
        fallback = native[index]+';'
        cases = ''.join(f'\n        {pc}: NativeCAD({action});' for pc, action in entries.items())
        init = init.replace(f' {index}: {fallback}',
                            f' {index}: case PC of{cases}\n      else {fallback} end;')
    # Only the two shared call-frame operations are needed from the bootstrap.
    common = ''
    for old,new in [('K_rtn','ReturnFrame'),('K_cf','IndirectCall')]:
        start = helpers.index('  procedure '+old+';')
        stop = helpers.index('\n  end;',start)+len('\n  end;')
        common += helpers[start:stop].replace(old,new,1)+'\n'
    files[runtime/'exstatic.inc'] = common+'  {$I exdirect.inc}\n'+'  {$I expure.inc}\n  {$I exnativelib.inc}\n  {$I exstock.inc}\n  {$I exbridge.inc}\n  {$I exconsole.inc}\n  {$I exserial.inc}\n  {$I exeditorcalls.inc}\n  {$I exsystemcalls.inc}\n  {$I exallocation.inc}\n  {$I exlegacy.inc}\n'+init
    return files

"""Resolve only verified legacy interfaces for the saved Pascal build.

The bootstrap stays independent. Its XD libraries use different procedure
numbers even where the names of the old interfaces match.
"""
from hashlib import sha256
import re
from functools import lru_cache
from aot_sources import BATCHES, OBJECTS
from inventory import strip_text
from legacy_mx import adapt
from aot import read

# ABI slots implemented in runtime/exlegacy.inc. Negative slots are globals.
SLOTS = {
    'GameHost': {1,2},
    'WMHost': set(range(1,9)),
    'Definition': set(), 'Toshiba': {1},
    'FileNames': {1,2,3}, 'Misc': {1,2}, 'MouseDrv': {-2,2,3,4},
    'intExcp': {1,2,4}, 'SIOmBUS': {1,2,3},
    'Image': {1,2,3,4},
    'Terminal': {1,2,3,4,5,6,7,8,9,10,11,12,13,14,16,17,18,19,20,21,22,24,25,26},
    'StdIO': {1,2,3,4,5,6,7,8,10,11,12,13,14,15,16,35,36,40,41},
    'Resource': {1}, 'Clock': {1,2}, 'Random': {1},
    'KRONOS': {1,2,3,4,5},
    'Strings': {1,2,3,4,5,6,7,8,9,10},
    'Args': {1,3,4,5,6,7},
    'Edit': {1}, 'FsPublic': {1},
    'BIO': {1,2,3,4,5,6,8,9,10,11,12,13,14,15,16,17},
    'Video': set(range(-17,-1))|{2,3,5,6,7,8,10,11,16},
    'Ped': set(range(-9,-1))|{2,4,5,6,7},
    'PedSeg': set(range(-9,-1))|{2,4,5,6,7},
    'CdsHash': {1,2,3}, 'Terminal286': {5}, 'Env286': {-1,-2,1},
    'Keyboard': {-2,1}, 'Scheduler': {-2,1}, 'Pattern': {1}, 'Time': {5,9},
    'ModelPbl': {-2,1,2,4}, 'pedHeap': {1},
    'cdsHeap': {1,2,3}, 'cdsHeap5': {4,5}, 'pcSystem': {8,9,10},
}

# A different definition requires reviewing its slots and calling convention.
INTERFACES = {
    ('GameHost', '83a992d37975cdd8b9b25e967dd696c541f3ebd8c1481bc955086c8210010c9c'): 'GameHost',
    ('WMHost', 'a0c4244dba8d47a476c20999d34ca39e2437aef868d10c3f0ba8e80d55e7006c'): 'WMHost',
    ('Toshiba', '696f3be83ac1ec019c30cab0a3363abc2d1ddd486eed0f6c24bc33c15bfa9468'): 'Toshiba',
    ('Toshiba', '42dc496be81fb47c3731eb255f56cc78fc954315cc52d256a1847cbd6617b933'): 'Toshiba',
    ('FileNames', 'b08cba1f4489714bd98ffded1b255c1bf7b1e0aee5e6bed03de0349640220218'): 'FileNames',
    ('Misc', '6852ccc73e4ef470191cabdedebe2f185072c3c3564d85c70d173211416919c9'): 'Misc',
    ('MouseDrv', '1032655f78b4dce47a6136ce5145fdef444c4d6040fb7ab6f375483911ac1439'): 'MouseDrv',
    ('SIOmBUS', 'aa2ac9f18003a5ee8d75c35306ffd5a26da22c9124321f2b70e6d1afb6bff6f3'): 'SIOmBUS',
    ('StdIO', 'f56928be8ce649e6b6d2518a5698231ad04c5b2db8f93336119710f33c11377f'): 'StdIO',
    ('intExcp', 'c7652ef8eafc969e198d07e422513c5b154c18b75f1369929229b431ad543d20'): 'intExcp',
    ('Terminal', 'e31059ae975ccefa7872e632e4966d9cee9a81bf364289694fec935bc0e24b01'): 'Terminal286',
    ('VIDEO', '35beff34dbbdf4264578c96fb729c4abc82a78e739082049ffc27b823c7992a9'): 'Video',
    ('VIDEO', 'fb653fa63edbb3ad1cc31515cd7112b8c3beb2239051e491d0e5ae42927e09e7'): 'Video',
    ('cdsHash', 'cdc338b9373428a686b2d79176a748f8d601d722c8bc30fc189333f3e33abfcd'): 'CdsHash',
    ('pedScreen', '8e796428c0b65987f4d2a558a39ac6f9093dcfb5674463cf093d176b1dbf5c76'): 'Ped',
    ('pedScreen', '9a2f3523792d1f79f53f1073df7c5ce8efbf55fdd9e055c1539fa3398f114238'): 'PedSeg',
    ('tskEnv', '04516b7acb65b45d57b071e7e26db93fcd9ad782d65d91318307cf8215361cfe'): 'Env286',
    ('Keyboard', '26552e014a11716acdcf2860921cfb364b30e9c850cd22b8a89db8494e2c22a9'): 'Keyboard',
    ('ModelPbl', '541e809c70f2de10890cec069a174b7e85a19f7ce3d9f141b8a0f03f74ace21c'): 'ModelPbl',
    ('ModelPbl', '87c9511703f86073aa50df7e6d10a6433fce108a721c2768cada0d2673688633'): 'ModelPbl',
    ('Pattern', '8b4d86f2c125b575e5b50e2af41373867989a80c1ee3656a781b86497678b25f'): 'Pattern',
    ('Scheduler', '4142af6ef525b3a7c8786709405a9a276e880e43914f2625888c9d9909608a99'): 'Scheduler',
    ('Time', '71bad8c0e386f15b34b7e16df88e1fd526565d76c03c94e05ddd75f7ee6ee003'): 'Time',
    ('cdsHeap', '11906279c59b87d1a73a3701cab60d3a59aa439a47ffe2a91d75dbcf7e63f8f3'): 'pedHeap',
    ('Args', 'ea1cf888f4cc96889c1a3363acf4e829b0a98602f22cc42e2273ecebc1e94160'): 'Args',
    ('BIO', '679b1a340a2bfa28ccdfc29c2dbae0b71c8e88075cbf0206b9e2e3a4230c74f3'): 'BIO',
    ('Clock', 'ae672b9e93490fc12379846015ae746d87c98b6b68c2374266bbf48b44dad6a2'): 'Clock',
    ('Edit', '178ca73241c3f1060dd46b679a7afc0a402f8c6980144b04cb7107fe81e0ac9e'): 'Edit',
    ('FsPublic', '50250ab322aaff3f1198d683688fc79487679134dd6309e372df714026f90d80'): 'FsPublic',
    ('Image', '923c8a05673d73cf9bcba6943b58191ec5d51094df76ea233251f424d991629a'): 'Image',
    ('KRONOS', '3d69ab07f4ab98d90015a3f11d73c972231d966bf4a3a4924fe851306e660caa'): 'KRONOS',
    ('Random', 'c65cc65c44c8efd01ca9cec6e9e901f8656ece421985d6e6f0dcbb0eab81e8ad'): 'Random',
    ('Resource', '8cc0b0d54ea7ef813fed70e82620462337babd3fab88acc06375757f9e76176d'): 'Resource',
    ('StdIO', '2040ede7967dcbddb43e720d1a1a3027b62b2936c9a5835c6508af386d7c3b6a'): 'StdIO',
    ('Strings', 'b42414b211e77a503181b18cdeb622e642b162791440a5f647b67d987e474a25'): 'Strings',
    ('Terminal', '91aa3c781f59bc140cc21d047eee31c01fb37e66364926899771b8468b9340d1'): 'Terminal',
    ('cdsHeap', '0bfbc149b406eda8edd4b8cb46b1b20bdaa1c224ace54c9d0c21534cd982c3f1'): 'cdsHeap',
    ('cdsHeap', '45aa7fac358a24341bfcc7ecf93854df906a831e57c8abb7ac51b9963e1251fa'): 'cdsHeap5',
    ('pcSystem', 'c2c902a9bda807b618fdee8725fe1bca8d6fb4b54be00c964b22a740a7a733bd'): 'pcSystem',
}


@lru_cache(None)
def definition(group,name):
    path = BATCHES[group].get(name+'.d')
    if not path:
        return None
    text = adapt(path) if group.startswith('legacy/') else path.read_text()
    return text


def compatible(left,right,name,seen):
    """Compare the local .d and its imported type definitions recursively."""
    if name in seen:
        return True
    seen.add(name)
    a,b = definition(left,name),definition(right,name)
    # pcTab.m initializes function-pointer slots to the same trap. The
    # earlier client ABI changes two callback signatures but not storage.
    # Only legacy clients populate/call these slots, never the new backend.
    if name=='pcTab' and left.startswith('legacy/') and right=='users/eugene/m86a':
        path = BATCHES[right]['pcTab.d']
        if BATCHES[left]['pcTab.d']==path:
            return (sha256(b.encode()).hexdigest()=='fd0170392627cb3adc359b7c10ae439e7689fbccbc8848e44a0f3657969bf8a7'
                    and sha256(path.with_suffix('.m').read_text().encode()).hexdigest()=='e4fd2b1e9831471f5dc51a9dfb92510a903a5b440c152c40cebdf2c73e93d25e')
    if a!=b:
        # Gtek copies differ in indentation. Avoid normalizing quoted data.
        if a is None or b is None or re.search(r'''['"]''',a+b) or a.split()!=b.split():
            return False
    if a is None:
        return True  # both use the same XD symbol library
    a = ' '.join(strip_text(a).split())
    for dep,items in re.findall(r'(?:FROM (\w+) )?IMPORT ([^;]+);',a):
        names = [dep] if dep else [s.split(':')[-1].strip() for s in items.split(',')]
        if not all(compatible(left,right,n,seen) for n in names):
            return False
    return True


def sibling(group,name,slots,modules):
    path = BATCHES[group][name+'.d']
    if name=='pcTab' and group.startswith('legacy/') and any(i>=0 for i in slots):
        return None
    candidates = []
    for other,unit in modules:
        if unit!=name:
            continue
        if BATCHES[other].get(name+'.d')!=path:
            if (group,name,other)==('legacy/users/eugene/m86','inCmd','users/eugene/m86a'):
                if path.with_suffix('.m').read_bytes()!=OBJECTS[other,name][1].read_bytes():
                    continue
            elif (group,name,other) not in (
                ('legacy/users/eugene/ped.6','Chain','legacy/users/eugene/ped-exciv'),
                ('archive/users/filippov/adds','Gtek','legacy/users/eugene/soft')):
                continue
        if not compatible(group,other,name,set()):
            continue
        dest = modules[other,unit]
        if any(i>=len(dest.entries) or -i>=dest.globals for i in slots):
            continue
        candidates.append((other,unit))
    same = [k for k in candidates if k[0].removeprefix('archive/')==group.removeprefix('legacy/')]
    if len(same)>1:
        same = [k for k in same if k[0].startswith('archive/')]
    if len(same)==1:
        return same[0]
    if len(candidates)==1:
        return candidates[0]
    return None


def link(folder):
    modules = read(folder)
    ids = {k:i for i,k in enumerate(modules)}
    services = {}
    for key, m in modules.items():
        used = {}
        for op,x,_,_ in m.ops.values():
            if op in (0xcc,0xeb,0x17,0x22,0x32) and x&255:
                slot = x>>8
                used.setdefault((x&255)-1,set()).add(slot if op in (0xcc,0xeb) else -slot)
        for i,(group,name) in enumerate(m.imports):
            if (group,name) in modules:
                continue
            resolved = sibling(group,name,used.get(i,()),modules)
            if resolved:
                m.imports[i] = resolved
                continue
            path = BATCHES[group][name+'.d']
            service = None
            if name in ('inSym','def_GDT','krSym') and not used.get(i):
                body = path.with_suffix('.m').read_text()
                if ' '.join(strip_text(body).split())==f'IMPLEMENTATION MODULE {name}; END {name}.':
                    service = 'Definition'
            elif group.startswith('legacy/') or (group,name)==('archive/users/eugene/lib286p','tskEnv'):
                service = INTERFACES.get((name,sha256(path.read_text().encode()).hexdigest()))
            if service is None or not used.get(i,set()) <= SLOTS[service]:
                continue
            target = ('@legacy',service)
            if target not in ids:
                ids[target] = len(ids)
                services[service] = ids[target]
            m.imports[i] = target
        m.missing = {name for group,name in m.imports if (group,name) not in ids}
    # Recompute the transitive guard even for mutually importing modules.
    changed = True
    while changed:
        changed = False
        for m in modules.values():
            before = len(m.missing)
            for ref in m.imports:
                if ref in modules:
                    m.missing.update(modules[ref].missing)
            changed |= len(m.missing)!=before
    return modules,ids,services

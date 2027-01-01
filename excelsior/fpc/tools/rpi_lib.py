"""Legacy MX exports and image fixtures for host-side compatibility checks."""

from rpi_arm import encode_imports, module_ids, words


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


def write_graph(output, exports):
    # Resolve package names against the interface map supplied to the binder.
    graph = [f'  {n},{len(targets)}' + ''.join(f',{t}' for t in targets)
             for n, (_, targets) in sorted(exports.items())]
    count = sum(2+len(targets) for _, targets in exports.values())
    (output/'exlibexports.inc').write_text(
        f'const LibraryExports = {len(exports)};\n'
        f'      LibraryLinks: array[0..{count-1}] of Word = (\n' + ',\n'.join(graph) + ');\n')

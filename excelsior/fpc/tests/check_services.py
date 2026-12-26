"""Check service entry points separately from the guest behavior probes."""
from pathlib import Path
import re
import sys

root = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(root/'tools'))
from inventory import SYS, strip_text


def procedures(path):
    source = path.read_text().replace('\x1e', '\n')
    # Several modules include free-form notes after the closing END.
    text = strip_text(re.split(r'(?m)^END\s+' + re.escape(path.stem) + r'\.', source, maxsplit=1)[0])
    if path.suffix == '.d':
        return re.findall(r'\bPROCEDURE\s+(\w+)', text)
    return [name for name, rest in re.findall(r'^[ \t]*PROCEDURE\s+(\w+)(.*)', text, re.M)
            if 'FORWARD' not in rest]


def require(condition, message):
    if not condition:
        raise SystemExit(message)


def check_bindings(module, bindings, missing=()):
    require(set(api[module]) == set(bindings) | set(missing), f'{module}: update the API map')
    for name, (path, symbol) in bindings.items():
        require(symbol in (root/path).read_text(), f'{module}.{name}: missing {symbol}')


api = {}
for module, count in [('os/system', 9), ('os/Users', 10), ('lib/BIO', 114), ('lib/Shell', 81),
                      ('lib/Execute', 50), ('lib/Tasks', 43), ('lib/tskEnv', 12),
                      ('lib/Keyboard', 26), ('lib/Terminal', 54), ('lib/StdIO', 19),
                      ('drvvm/TT2ANSI', 28), ('drvvm/SIOqqBUS', 24),
                      ('pure/Strings', 20), ('pure/Formats', 19), ('lib/strEditor', 97),
                      ('api/regExpr', 24), ('graph/BMG', 64), ('graph/Fonts', 21),
                      ('graph/Screen', 14), ('graph/pmWnd', 91)]:
    body = procedures(SYS/(module+'.m'))
    definition = SYS/(module+'.d')
    names = procedures(definition) if definition.exists() else []
    require(len(body) == count and set(names) <= set(body), f'{module}: review inventory')
    api[module] = names
    print(f'{module}: {len(body)} procedures, {len(names)} exports')

bridge = (root/'runtime/exbridge.inc').read_text().split('procedure NativeBIO;', 1)[1]
bridge = bridge.split("else Trap('BIO entry')", 1)[0]
imports = (root/'runtime/exprogramimports.pas').read_text().split('function TTaskImports.FileCall(', 1)[1]
imports = imports.split('function TTaskImports.Call(', 1)[0]
for number, name in enumerate(api['lib/BIO'], 1):
    entry = re.search(rf'^      {number}: (.*)$', bridge, re.M)
    target = f"'BIO.{name}'"
    require(entry and target in imports, f'BIO.{name}: missing dispatch')
    if name == 'print':
        require("ImportsAPI.Call('BIO.putstr'" in bridge[entry.start():].split('end;', 1)[0],
                'BIO.print: missing formatted write')
    else:
        require(target in entry[1], f'BIO.{name}: wrong entry {number}')

accounts = 'src/sys/os/exaccounts.pas'
users = 'src/sys/os/exusers.pas'
check_bindings('os/Users', {
    'user': ('runtime/exstockcalls.inc', 'Push(Task.Files.User)'),
    'su': (users, 'function SuperUser('),
    'pack': (users, 'function PackUser('),
    'unpack': (users, 'procedure UnpackUser('),
    'get_user': (accounts, 'procedure TAccounts.GetUser('),
    'set_user': (accounts, 'procedure TAccounts.SetUser('),
    'get_group': (accounts, 'procedure TAccounts.GetGroup('),
    'set_group': (accounts, 'procedure TAccounts.SetGroup('),
    'find': (accounts, 'procedure TAccounts.FindUser('),
    'get_shell': (accounts, 'procedure TAccounts.GetShell('),
})
shell = 'src/sys/lib/exshelllib.pas'
check_bindings('lib/Shell', {
    'get_prompt': (shell, 'procedure TExShellLib.GetPrompt('),
    'get_echo': (shell, 'procedure TExShellLib.GetEcho('),
    'system': (shell, 'procedure TExShellLib.SystemCommand('),
    'submit': (shell, 'procedure TExShellLib.SubmitFile('),
    'hold_break': (shell, 'procedure TExShellLib.HoldBreak('),
})
for module, unit in [('Execute','exexecute'), ('Tasks','extasks'), ('tskEnv','extaskenv')]:
    text = (root/f'src/sys/lib/{unit}.pas').read_text()
    for name in api['lib/'+module]:
        require(f"'{module}.{name}'" in text, f'{module}.{name}: missing import')
print('BIO dispatch, Users, Shell, Execute, Tasks and tskEnv bindings OK')

dispatch = (root/'runtime/exprogramimports.pas').read_text()
support = dispatch.split('function SupportsTaskImport(', 2)[2].split('procedure TTaskImports.Require', 1)[0]
calls = dispatch.split('function TTaskImports.Call(', 1)[1]
for module in ('pure/Strings', 'pure/Formats', 'api/regExpr', 'lib/strEditor'):
    for name in api[module]:
        target = f"'{module.split('/')[1]}.{name}'"
        require(target in support and target in calls, f'{target}: missing task import')
print('Strings, Formats, regExpr and strEditor task dispatch OK')

graphics = (root/'runtime/exprogramgraphics.inc').read_text()
registry = graphics.split('function TTaskImports.Windows', 1)[0]
fonts, rest = registry.split("'Screen': case Op of")
screen, rest = rest.split("'pmWnd','BMG': begin")
shared, rest = rest.split("if ModuleName='BMG' then begin")
bmg, windows = rest.split('end else case Op of')
for name, entries in [('Fonts', fonts), ('Screen', screen), ('BMG', shared+bmg), ('pmWnd', shared+windows)]:
    missing = set(api['graph/'+name]) - set(re.findall(r"'(\w+)'", entries))
    require(not missing, f'{name}: missing graphics imports {sorted(missing)}')
for probe in ('graphedge', 'windowedge', 'drawedge'):
    source = strip_text((root/f'tests/{probe}.m').read_text())
    for alias, name in re.findall(r'(\w+)\s*:\s*(BMG|Fonts|Screen|pmWnd)\b', source):
        for proc in set(re.findall(rf'\b{alias}\.(\w+)', source)) & set(api['graph/'+name]):
            require(f"'{proc}'" in graphics, f'{name}.{proc}: missing graphics dispatch')
font = bytes(map(int, re.findall(r'\d+', (root/'src/sys/graph/font6x14.inc').read_text().split('}',1)[1])))
require(font == (SYS/'graph/6x14.fnt').read_bytes(), 'Embedded 6x14 font differs from original')
from pm_icons import generate
require((root/'src/sys/graph/pmicons.inc').read_text() == generate(), 'Regenerate pmicons.inc')
desktop = (root/'src/sys/graph/expmwm.pas').read_text()
for name in ('pmWM', 'pmCrs', 'CPD'):
    directory = 'lib' if name == 'CPD' else 'graph'
    exports = procedures(SYS/f'{directory}/{name}.d')
    for proc in exports:
        require(f"'{name}.{proc}'" in desktop, f'{name}.{proc}: missing desktop import')
    print(f'{name}: {len(exports)} desktop imports')
print('Graphics probe bindings and embedded font OK')

"""Translate selected user-interface routines, leaving host I/O and task creation native."""
import argparse
from pathlib import Path
from m2pas import SYS, TreeParser, Symbol, TranslationError, lex


class SessionParser(TreeParser):
    user = 'TLoginInfo'

    def bind(self):
        s, i, b = self.text, self.integer, 'Boolean'
        self.records[self.user].update(priv=b, **{'pass': s})
        self.pointers.update(('TEditor', 'TScreen'))
        self.records['TEditor'] = {'ins': b, 'bel': b, 'last': self.char}
        self.records['TScreen'] = {'lines': i, 'columns': i}
        self.api = {
            'Terminal.state': Symbol('Screen', 'TScreen'),
            'Users.no_users': Symbol('AccountCount', i),
            'Heap.done': Symbol('MemoryReady', b),
            'Heap.error': Symbol('K_no_memory', i),
            'Shell.result': Symbol('ShellResult', i),
            'tskEnv.done': Symbol('EnvDone', b),
            'tskEnv.home': Symbol("'HOME'", s),
            'tskEnv.info': Symbol("'INFO'", s),
            'tskEnv.args': Symbol("'ARGS'", s),
            'tskArgs.words': Symbol('Task.Args.Words', 'array of string'),
        }

        def bind(key, name, result, *args, seq=False):
            if seq:
                args += ('array of const',)
            self.api[key] = Symbol(name, result, (args, result), seq)

        bind('Users.find', 'FindUser', '', self.user)
        bind('Users.get_user', 'GetUser', '', self.user)
        bind('Users.get_shell', 'GetShell', '', self.user, s)
        bind('Users.pack', 'PackUser', i, i, i, b)
        bind('Terminal.reset', 'ResetInput', '')
        bind('Keyboard.reset', 'ResetInput', '')
        bind('Terminal.print', 'PrintText', '', s, seq=True)
        bind('Strings.len', 'Length', i, s)
        bind('Strings.print', 'FormatText', '', s, s, seq=True)
        bind('Strings.sub_str', 'SubText', '', s, s, i, i)
        bind('Strings.skip', 'SkipChar', '', s, i, self.char)
        bind('Shell.get_prompt', 'GetPrompt', '', s, b, b)
        bind('Shell.get_echo', 'GetEcho', '', s)
        bind('strEditor.edit_str', 'EditLine', '', s, s, i, i, i, 'TEditor', self.char)
        bind('Shell.system', 'SystemCommand', '', s, s)
        bind('Shell.submit', 'SubmitFile', '', s, b)
        bind('tskArgs.string', 'ArgString', b, s, s)
        bind('tskEnv.put_str', 'PutEnv', '', s, s, b)
        bind('tskEnv.get_str', 'GetEnv', '', s, s)
        self.scope.update({
            'readstr': Symbol('ReadField', b, ((s, b, i), b)),
            'delay': Symbol('DelayMs', '', ((i,), '')),
            'roll': Symbol('NewLine', '', ((), '')),
            'TRUE': Symbol('True', b), 'FALSE': Symbol('False', b),
            'bump': Symbol('Bump', s), 'desc': Symbol('Editor', 'TEditor'),
            'echo': Symbol('EchoMode', s)
        })

    def atom(self):
        if self.accept('HIGH'):
            self.take('(')
            name = self.convert(self.expr(), self.text)
            self.take(')')
            return f'TExInteger(Length({name}))', self.integer
        if self.accept('" "'):
            return '#32', self.char
        if self.word in self.aliases:
            module = self.aliases[self.take()]
            self.take('.')
            key = module + '.' + self.ident()
            if key not in self.api:
                self.fail('unsupported import ' + key)
            self.scope[key] = self.api[key]
            return self.reference(key)
        return super().atom()

    def reference(self, key):
        sym = self.scope.get(key)
        if sym and sym.typ == self.text:
            value, typ = sym.name, sym.typ
        else:
            value, typ = super().reference(key)
        if typ == self.text and self.accept('['):
            index = self.convert(self.expr(), self.integer)
            self.take(']')
            return f'CharAt({value},{index})', self.char
        return value, typ

    def convert(self, expr, target):
        if target == self.text and expr[1] == 'string':
            return expr[0]
        return super().convert(expr, target)

    def extra_statement(self, ret, pad):
        if self.word in ('NEW', 'DISPOSE'):
            op = self.take()
            self.take('(')
            sym = self.scope.get(self.ident())
            if not sym or sym.typ != self.text:
                self.fail('expected managed string')
            if op == 'NEW':
                self.take(',')
                self.convert(self.expr(), self.integer)
            self.take(')')
            return [pad + sym.name + " := '';"]
        return super().extra_statement(ret, pad)

    def routines(self, names):
        tokens = list(lex(self.path, session=True))
        words = [t[0] for t in tokens]
        self.module = words[1]
        for j, word in enumerate(words):
            if word == 'IMPORT':
                alias = words[j+1]
                self.aliases[alias] = words[j+3] if words[j+2] == ':' else alias
        if self.module == 'shell':
            for key in ('version', 'PRO_NAME'):
                j = words.index(key)
                self.tokens = iter(tokens[j:])
                self.word, self.line = next(self.tokens)
                self.take(key)
                self.take('=')
                value, typ = self.expr()
                self.take(';')
                self.scope[key] = Symbol(value, typ)
        for name in names:
            starts = [j for j in range(len(words)-1) if words[j:j+2] == ['PROCEDURE', name]
                      and words[words.index(';', j)+1] != 'FORWARD']
            if len(starts) != 1:
                raise TranslationError(f'{self.path}: missing or ambiguous procedure {name}')
            self.tokens = iter(tokens[starts[0]:])
            self.word, self.line = next(self.tokens)
            key, header, lines = self.procedure()
            lines[0] = header.replace('local_', 'TSession.local_', 1)
            if key == 'log_in':
                # Clear the two transient fields on every RETURN and exception.
                start = lines.index('begin') + 1
                lines[start:-2] = ['  try', *['  '+line for line in lines[start:-2]],
                                   '  finally', '    Wipe(v_psw); Wipe(v_u.m_pass);', '  end;']
            yield header, [line.replace('Mx.Stop(', 'Self.Stop(') for line in lines]


def generate(out, base=SYS / 'util/major'):
    headers, bodies = [], []
    for module, names in [
        ('login', ['log_in']),
        ('shell', ['comp', 'skip', 'skipn', 'command_file', 'profile', 'home',
                   'execute', 'monitor', 'submit', 'usage'])
    ]:
        parser = SessionParser(base / (module + '.m'), {})
        for header, lines in parser.routines(names):
            headers.append('    ' + header)
            bodies.extend(lines)
        if module == 'shell':
            bodies.insert(0, 'const ShellVersion = ' + parser.scope['version'].name + ';')
        print(module + '.m:', ', '.join(names))
    for name, content in [('session_api', headers), ('session_impl', bodies)]:
        (out / (name + '.inc')).write_text('\n'.join(content) + '\n')


if __name__ == '__main__':
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('--out', required=True, type=Path)
    args = cli.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    try:
        generate(args.out)
    except TranslationError as error:
        cli.error(str(error))

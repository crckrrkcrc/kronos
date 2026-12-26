"""Regression tests for the mx pilot. No Pascal units from src/ are used here."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
from m2pas import translate, TranslationError, SYS, ProgramParser, TreeParser
from sessionpas import SessionParser


class TranslatorTests(unittest.TestCase):
    def setUp(self):
        tmp = TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.base = Path(tmp.name) / 'Demo'
        self.base.with_suffix('.d').write_text(
            'DEFINITION MODULE Demo; PROCEDURE f(x: INTEGER): INTEGER; END Demo.')

    def compile_text(self, text):
        self.base.with_suffix('.m').write_text('IMPLEMENTATION MODULE Demo;\n' + text)
        return translate(self.base)

    def test_nested_comments_precedence_and_source_changes(self):
        source = ('(* outer (* nested *) *) -- comment\x1e'
                  'PROCEDURE f(a: INTEGER): INTEGER;\n'
                  'BEGIN RETURN a+2*3 END f; END Demo.')
        first = self.compile_text(source)
        self.assertIn('Exit((p_a + (2 * 3)));', first)
        self.assertNotEqual(first, self.compile_text(source.replace('2*3', '2*4')))

    def test_case_labels_and_ranges(self):
        body = ('PROCEDURE f(x: INTEGER): INTEGER; BEGIN CASE x OF '
                '|0,1..3: RETURN 1 |10h: RETURN 2 ELSE RETURN 0 END END f; END Demo.')
        result = self.compile_text(body)
        self.assertIn('0, 1..3: begin', result)
        self.assertIn('$10: begin', result)
        with self.assertRaises(TranslationError):
            self.compile_text(body.replace('10h', 'bad_label'))

    def test_diagnostics(self):
        for header, body, error in [
            ('INTEGER', 'CODE cod.li0', 'machine code'),
            ('INTEGER', 'BEGIN RETURN missing', 'unknown symbol'),
            ('INTEGER', 'BEGIN RETURN 377c', 'cannot convert'),
            ('INTEGER', '(*$U+*) BEGIN RETURN a', 'unsupported directive'),
            ('INTEGER', '(*', 'unterminated comment'),
            ('CHAR', 'BEGIN RETURN 1', 'interface mismatch'),
        ]:
            with self.subTest(error=error), self.assertRaisesRegex(
                    TranslationError, rf'Demo\.m:3: {error}'):
                self.compile_text(f'PROCEDURE f(a: {header}): INTEGER;\n{body} END f; END Demo.')

    def test_dynamic_and_open_arrays_are_distinct(self):
        self.base.with_suffix('.d').write_text(
            'DEFINITION MODULE Demo; PROCEDURE f(x: ARRAY OF CHAR); END Demo.')
        with self.assertRaisesRegex(TranslationError, 'expected dynamic array'):
            self.compile_text('PROCEDURE f(VAL x: ARRAY OF CHAR); VAR y: DYNARR OF CHAR; '
                              'BEGIN RESIZE(x,4) END f; END Demo.')

    def test_reject_implicit_array_aliasing(self):
        with self.assertRaisesRegex(TranslationError, 'whole-array assignment'):
            self.compile_text('PROCEDURE f(x: INTEGER): INTEGER; VAR a,b: DYNARR OF CHAR; '
                              'BEGIN a:=b; RETURN x END f; END Demo.')

    def test_sequence_forwarding(self):
        self.base.with_suffix('.d').write_text(
            'DEFINITION MODULE Demo; PROCEDURE f(SEQ a: INTEGER): INTEGER; END Demo.')
        with self.assertRaisesRegex(TranslationError, 'cannot mix'):
            self.compile_text('PROCEDURE f(SEQ x: INTEGER): INTEGER; '
                              'BEGIN RETURN f(x,2) END f; END Demo.')

    def test_task_globals(self):
        result = self.compile_text('VAR a,b: WORD; c: INTEGER; '
                                   'PROCEDURE f(x: INTEGER): INTEGER; '
                                   'BEGIN a:=b; RETURN c END f; BEGIN c:=40 END Demo.')
        for i, field in enumerate(['WordValue', 'WordValue', 'IntValue']):
            self.assertIn(f"GlobalSlot('Demo', {i})^.{field}", result)
        self.assertIn("RegisterModule('Demo', [], 3, @InitNative)", result)
        with self.assertRaisesRegex(TranslationError, 'unsupported module global'):
            self.compile_text('VAR a: CHAR; END Demo.')

    def test_full_translation_fails_closed(self):
        for path, error in [('pure/Formats', "got 'FROM'"), ('pure/lowLevel', "got 'VAL'")]:
            result = subprocess.run([sys.executable, ROOT / 'tools/m2pas.py',
                                     SYS / path, '--out', self.base],
                                    capture_output=True, text=True)
            self.assertEqual(result.returncode, 1)
            self.assertIn(error, result.stderr)
            self.assertFalse(self.base.exists())

    def test_program_imports(self):
        path = self.base.with_suffix('.m')
        path.write_text('MODULE Demo; IMPORT a: tskArgs; IMPORT d: BIO; '
                        'VAR i: INTEGER; BEGIN FOR i:=1 TO HIGH(a.words) DO '
                        'd.mkdir(a.words[i],FALSE) END; HALT END Demo.')
        unit, code = ProgramParser(path, {}).translate()
        self.assertEqual(unit, 'ExMxDemo')
        self.assertIn('for v_i := 1 to TExInteger(High(Task.Args.Words))', code)
        self.assertIn('Mx.MakeDir(Task.Args.Words[v_i], False)', code)
        self.assertIn('Mx.Stop(0)', code)
        path.write_text(path.read_text().replace('d.mkdir', 'd.unknown'))
        with self.assertRaisesRegex(TranslationError, 'unsupported import BIO.unknown'):
            ProgramParser(path, {}).translate()

    def test_structured_program(self):
        path = self.base.with_suffix('.m')
        text = (SYS / 'util/major/ls.m').read_text()
        path.write_text(text.replace('max:=17', 'max:=19'))
        name, code = TreeParser(path, {}).translate()
        self.assertEqual(name, 'ExMxls')
        self.assertIn('p_max := 19;', code)
        self.assertIn('Tmx_ENTRYs = array of Tmx_BODY;', code)
        self.assertIn('Mx.GetAttr(v_f, attr_wtime, m_time)', code)
        path.write_text(text.replace('list^.time', 'list^.unknown'))
        with self.assertRaisesRegex(TranslationError, 'unknown field'):
            TreeParser(path, {}).translate()

    def test_session_sources(self):
        src = SYS / 'util/major'
        path = self.base.with_name('login.m')
        path.write_text((src / 'login.m').read_text().replace('i:=3;', 'i:=5;'))
        _, body = next(SessionParser(path, {}).routines(['log_in']))
        self.assertIn('v_i := 5;', '\n'.join(body))
        self.assertIn('Wipe(v_psw)', '\n'.join(body))
        path = self.base.with_name('shell.m')
        path.write_text((src / 'shell.m').read_text().replace('shell.system', 'shell.unknown'))
        with self.assertRaisesRegex(TranslationError, 'unsupported import Shell.unknown'):
            list(SessionParser(path, {}).routines(['home']))

    def test_deterministic_output(self):
        subprocess.run([sys.executable, ROOT / 'tools/m2pas.py', '--out', self.base],
                       check=True, capture_output=True)
        self.assertEqual(len(list(self.base.glob('*.pas'))), 23)
        for path in self.base.glob('*.pas'):
            self.assertEqual(path.read_bytes(), (ROOT / 'build/generated' / path.name).read_bytes())


if __name__ == '__main__':
    unittest.main()

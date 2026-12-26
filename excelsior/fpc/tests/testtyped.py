"""Test strict generation separately from the archive and AOT paths."""
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]/'tools'))
from typed_batch import generate, SOURCE, TranslationError
from m2pas import Parser
from typed_units import generate_unit


class TypedTest(unittest.TestCase):
    def program(self, imports, call):
        with TemporaryDirectory() as tmp:
            path = Path(tmp)/'sample.m'
            path.write_text(f'MODULE sample; {imports} BEGIN {call} END sample.')
            return generate(path)

    def test_inferred_api(self):
        with TemporaryDirectory() as tmp:
            dep = Path(tmp)/'Meter.d'
            main = Path(tmp)/'sample.m'
            dep.write_text('DEFINITION MODULE Meter;\n'
                           'PROCEDURE Add(VAR x: INTEGER; a,b: INTEGER): BOOLEAN; END Meter.')
            main.write_text('MODULE sample; FROM Meter IMPORT Add; VAR n: INTEGER; '
                            'BEGIN IF Add(n,1,2) THEN n:=3 END END sample.')
            origins = {}
            _, body = generate_unit(main, origins)
            self.assertIn('function Host_Meter_Add(var a0: LongInt; a1: LongInt; a2: LongInt): Boolean;', body)
            self.assertEqual(origins['Meter.Add'].line, 2)
            self.assertEqual(origins['Meter.Add'].path, dep)
            dep.write_text(dep.read_text().replace('a,b:', 'a:'))
            with self.assertRaisesRegex(TranslationError, 'argument count'):
                generate_unit(main)

    def test_cyclic_alias(self):
        with TemporaryDirectory() as tmp:
            dep = Path(tmp)/'Meter.d'
            main = Path(tmp)/'sample.m'
            dep.write_text('DEFINITION MODULE Meter; TYPE A=B; B=A; '
                           'PROCEDURE Add(x: A); END Meter.')
            main.write_text('MODULE sample; IMPORT m: Meter; BEGIN m.Add(1) END sample.')
            with self.assertRaisesRegex(TranslationError, 'unresolved name Meter.A'):
                generate_unit(main)

    def test_imports(self):
        direct = self.program('IMPORT io: StdIO;', 'io.print("Hello")')
        named = self.program('FROM StdIO IMPORT print;', 'print("Hello")')
        self.assertEqual(named, direct)
        self.assertIn('Mx.Print(', named[1])

    def test_unknown_import(self):
        with self.assertRaisesRegex(TranslationError, 'unsupported import StdIO.unknown'):
            self.program('FROM StdIO IMPORT unknown;', 'unknown()')

    def test_ambiguous_import(self):
        with self.assertRaisesRegex(TranslationError, 'duplicate'):
            self.program('IMPORT print: StdIO; FROM StdIO IMPORT print;', 'print("Hello")')

    def test_scoped_options(self):
        with TemporaryDirectory() as tmp:
            path = Path(tmp)/'demo.m'
            path.write_text('MODULE demo; (* outer (*$<U+T-*) *) BEGIN (*$>*) END demo.')
            p = Parser(path, {}, typed=True)
            p.header()
            self.assertEqual(p.options.enabled, set('RIU'))
            p.take('BEGIN')
            self.assertEqual(p.options.enabled, set('TRI'))

    def test_directive_diagnostics(self):
        for option in ('$+3000', '$Z+'):
            with self.assertRaisesRegex(TranslationError, ':2: unsupported MX directive'):
                self.program('\n(*'+option+'*)', '')
        self.program('(*$U+$N+*) IMPORT io: StdIO;', 'io.print("$Z+")')

    def test_legacy_import_list(self):
        with TemporaryDirectory() as tmp:
            path = Path(tmp)/'demo.m'
            path.write_text('MODULE demo; FROM Args IMPORT Flag?, Take; IMPORT FROM Model; END demo.')
            p = Parser(path, {}, typed=True)
            p.header(resolve=False)
            self.assertEqual([(i.module, i.member) for i in p.import_nodes],
                             [('Args', 'Flag?'), ('Args', 'Take'), ('Model', '*')])

    def test_imported_types(self):
        with TemporaryDirectory() as tmp:
            path = Path(tmp)/'Demo.m'
            path.write_text('IMPLEMENTATION MODULE Demo; BEGIN END Demo.')
            path.with_suffix('.d').write_text(
                'DEFINITION MODULE Demo; FROM SYSTEM IMPORT ADDRESS, WORD; '
                'TYPE P = ADDRESS; W = WORD; END Demo.')
            _, text = generate(path)
            self.assertIn('T_P = TExAddress;', text)
            self.assertIn('T_W = TExWord;', text)
            path.with_suffix('.d').write_text('DEFINITION MODULE Demo; TYPE P; END Demo.')
            with self.assertRaisesRegex(TranslationError, 'unresolved forward type'):
                generate(path)

    def test_empty_initializer_preserves_imports(self):
        _, text = generate(SOURCE/'sys/net/osNet.m')
        self.assertIn('Loader.RegisterModule', text)
        self.assertIn("'netKernel'", text)

    def test_case_and_unary_minus(self):
        _, text = generate(SOURCE/'users/eugene/ns/tt.m')
        self.assertIn('case v_i of', text)
        self.assertIn('v_i := (-1)', text)

    def test_host_signature(self):
        _, text = self.program('IMPORT draw: Plotter;', 'draw.line(1,2,3,4)')
        self.assertIn('procedure Host_Plotter_line(', text)
        self.assertIn('Host_Plotter_line(1, 2, 3, 4);', text)
        self.assertNotIn('ICell', text)
        with self.assertRaises(TranslationError):
            self.program('IMPORT draw: Plotter;', 'draw.line(1,2,3)')

    def test_interface_contract(self):
        with TemporaryDirectory() as tmp:
            path = Path(tmp)/'Demo.m'
            path.with_suffix('.d').write_text(
                'DEFINITION MODULE Demo; PROCEDURE Save(VAR x: INTEGER); END Demo.')
            path.write_text('IMPLEMENTATION MODULE Demo; BEGIN END Demo.')
            with self.assertRaisesRegex(TranslationError, 'missing implementation'):
                generate_unit(path)
            path.write_text('IMPLEMENTATION MODULE Demo; PROCEDURE Save(x: INTEGER); '
                            'BEGIN END Save; END Demo.')
            with self.assertRaisesRegex(TranslationError, 'signature mismatch'):
                generate_unit(path)

    def test_seq_forwarding(self):
        _, text = generate(SOURCE/'users/eugene/pc_test/IO.m')
        self.assertIn('Host_StdIO_print(BufferText(local_s), local_args)', text)
        self.assertIn('const local_args: array of const', text)

    def test_imported_callback(self):
        _, text = generate(SOURCE/'users/eugene/cds/vs.m')
        self.assertIn('@Host_VisModel_VisObject', text)
        self.assertIn('a1: TVisitModel', text)

    def test_no_manual_substitution(self):
        with self.assertRaisesRegex(TranslationError, 'videoGames'):
            generate(SOURCE/'users/leo/game/xonix.m')


if __name__ == '__main__':
    unittest.main()

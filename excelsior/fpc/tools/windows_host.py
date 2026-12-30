"""Build the Win64 shell and run the hosted checks from the fpc directory."""
from difflib import unified_diff
from pathlib import Path
import subprocess
import sys


OUT = Path('build/windows')
STATIC = OUT/'static'
HOSTED = OUT/'hosted'
TASKS = OUT/'tasks'
XD = Path('../xd/xd1.dsk')
PROBES = ('ServicesProbe EnvironmentProbe FilesProbe ThreadProbe TaskProbe '
          'guest/fileref guest/schedref fsedge execedge ioedge textedge graphedge '
          'windowedge drawedge pmedge pminput').split()


def python(script, *args):
    subprocess.run([sys.executable, '-X', 'utf8', script, *args], check=True)


def compile_win64(fpc, source, output, *flags, rebuild=True):
    output.mkdir(parents=True, exist_ok=True)
    core = Path('tools/core.dirs').read_text().split()
    config = output/'opts.cfg'
    options = ['-vi', '-Mobjfpc', '-Cr', '-Co', '-Ci', '-gl',
               *('-'+flag+path for flag in ('Fu', 'Fi') for path in core),
               *flags, '-FU'+str(output), '-FE'+str(output)]
    if rebuild:
        options.insert(0, '-B')
    config.write_text('\n'.join(options)+'\n')
    subprocess.run([fpc, '-Px86_64', '-Twin64', '@'+str(config), source], check=True)


def build_hosted(fpc):
    units = ['-dEX_AOT', '-dEX_STATIC_UNITS', '-Firuntime/static', '-Furuntime/static',
             *('-Fu'+p.as_posix() for p in sorted(Path('src').rglob('*')) if p.is_dir()), '-Futests']
    compile_win64(fpc, 'tests/testlegacyvideo.pas', OUT/'legacy')
    compile_win64(fpc, 'apps/exshell.pas', STATIC, '-Fi.', *units)
    compile_win64(fpc, 'tests/testhostio.pas', STATIC, rebuild=False)

    python('tools/hosted_apps.py', HOSTED)
    python('tools/hosted_ped.py', HOSTED/'ped.dsk')
    python('tools/hosted_wm.py', HOSTED/'wm.dsk')
    hosted_units = ['-dEX_HOSTED_APPS', '-Fu'+str(HOSTED), *units]
    compile_win64(fpc, 'apps/excelsior.pas', HOSTED, *hosted_units)
    # Both programs have the same unit search order and defines.
    compile_win64(fpc, 'apps/exwm.pas', HOSTED, *hosted_units, rebuild=False)

    python('tools/mxprogram.py', '--out', TASKS, *(f'tests/{probe}.m' for probe in PROBES))
    compile_win64(fpc, 'tests/testtasks.pas', TASKS/'units', '-Fu'+str(TASKS), '-gh')


def compare(output, name, prefix=b'', *, filter_rows=False):
    # Only textual references allow CRLF. Keep control characters inside records.
    expected = Path(f'tests/{name}.ref').read_bytes().replace(b'\r\n', b'\n')
    if filter_rows:
        output = b''.join(line.rsplit(prefix, 1)[1]+b'\n' for line in output.split(b'\n')
                          if prefix in line)
    elif prefix:
        output = b'\n'.join(line.removeprefix(prefix) for line in output.split(b'\n'))
    if output != expected:
        raise AssertionError('\n'.join(unified_diff(expected.decode(errors='replace').split('\n'),
                                                    output.decode(errors='replace').split('\n'),
                                                    name+'.ref', 'Win64', lineterm='')))


def test_tasks():
    binary = TASKS/'units/testtasks.exe'

    def run(case='', keys=b''):
        args = [binary, XD]
        if case:
            args.append(case)
        result = subprocess.run(args, input=keys, check=True, stdout=subprocess.PIPE, timeout=60)
        return result.stdout.replace(b'\r\n', b'\n')

    compare(run(), 'args')
    print(run('native').decode().strip())
    compare(run('fileref'), 'files', b'FILE ')
    compare(run('schedref'), 'scheduler', b'RUN ')
    fs = TASKS/'fsedge.translated'
    fs.write_bytes(run('fsedge'))
    python('tests/check_translated_fsedge.py', fs)
    compare(run('execedge'), 'execedge', b'XREF ')
    compare(run('ioedge', b'\x9bIAA'), 'ioedge', b'IOREF ', filter_rows=True)
    compare(run('textedge', b'abc\x1b[D\x7fZ\n'), 'textedge', b'TXREF ', filter_rows=True)
    graph = run('graphedge')
    for prefix, ref in ((b'GREF ', 'graphedge'), (b'DREF ', 'drawedge')):
        rows = b''.join(line+b'\n' for line in graph.split(b'\n') if line.startswith(prefix))
        compare(rows, ref, prefix)
    for marker in (b'Desktop OK', b'Windows OK'):
        if marker not in graph.split(b'\n'):
            raise AssertionError(marker)
    python('tests/testtexteditor.py', binary, XD)
    print('Win64 task references OK')


def test_hosted(fpc):
    subprocess.run([OUT/'legacy/testlegacyvideo.exe'], check=True, timeout=30)
    python('tests/testhostio.py', STATIC)
    python('tests/testlegacy.py', STATIC/'exshell.exe')
    python('tests/teststaticprobe.py', STATIC/'exshell.exe', '--services')
    python('tests/testwm.py', HOSTED)
    test_tasks()

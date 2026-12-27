"""Bootstrap a private FPC 3.2.2 ARM compiler and embedded RTL on Linux."""

import fcntl
import json
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory


def build_compiler(output, source, messages, fpc):
    compiler = source / 'compiler'
    units = output / 'compiler'
    units.mkdir(exist_ok=True)
    subprocess.run([fpc, '-FE.', compiler / 'utils/msg2inc.pp'], cwd=units, check=True)
    subprocess.run([units / 'msg2inc', messages, 'msg', 'msg'], cwd=units, check=True)
    subprocess.run([fpc, '-B', '-O2', '-vew', '-darm', '-dFPC_ARMHF', '-Fusystems', '-Fuarm', '-Fiarm',
                    f'-Fi{units}', f'-FU{units}', f'-FE{output}', '-oppcrossarm', 'pp.pas'],
                   cwd=compiler, check=True)
    if subprocess.check_output([output / 'ppcrossarm', '-n', '-Tembedded', '-iTO'], text=True).strip() != 'embedded':
        raise ValueError('FPC compiler lacks the embedded target')


def board_sysutils(path):
    # HeapMgr would replace the heap installed before PASCALMAIN. The generic
    # embedded clock uses Now, which in turn needs a board implementation.
    code = path.read_text(encoding='latin-1')
    for old, new in [
        ('sysconst,heapmgr;', 'sysconst;'),
        ('{$i sysutils.inc}', """{$define HAS_GETTICKCOUNT64}
  function GetTickCount64: QWord; external name 'EX_BARE_TICKS64';
  {$i sysutils.inc}"""),
        ('Procedure GetLocalTime(var SystemTime: TSystemTime);\nbegin\nend ;',
         """Procedure GetLocalTime(var SystemTime: TSystemTime);
begin
  DateTimeToSystemTime(EncodeDate(1986,1,1)+GetTickCount64/86400000,SystemTime);
end;"""),
    ]:
        if code.count(old) != 1:
            raise ValueError(f'Unsupported embedded SysUtils in {path}: expected {old!r}')
        code = code.replace(old, new)
    return code


def build_rtl(output, source, units, flags):
    rtl = source / 'rtl'
    sysutils = output / 'sysutils.pp'
    sysutils.write_text(board_sysutils(rtl / 'embedded/sysutils.pp'), encoding='latin-1')
    # FPC searches the main unit's own directory first. Compile Classes next
    # to the board copy so it cannot pick up the stock embedded/sysutils.pp.
    classes = output / 'classes.pp'
    shutil.copyfile(rtl / 'embedded/classes.pp', classes)
    paths = [rtl / name for name in ('inc', 'arm', 'objpas', 'charmaps')]
    paths.append(source / 'packages/rtl-objpas/src/inc')
    includes = [*paths, rtl / 'embedded', rtl / 'embedded/arm', rtl / 'objpas/sysutils', rtl / 'objpas/classes']
    command = [output / 'ppcrossarm', '-n', '-Tembedded', *flags, '-O2', '-FU.', '-FE.',
               *(f'-Fu{path}' for path in paths), *(f'-Fi{path}' for path in includes)]
    subprocess.run([*command, '-Us', '-Sg', rtl / 'embedded/system.pp'], cwd=units, check=True)
    for unit in (rtl / 'objpas/objpas.pp', sysutils, classes, rtl / 'objpas/fpwidestring.pp',
                 rtl / 'charmaps/cpkoi8_r.pas', rtl / 'charmaps/cp1252.pas', paths[-1] / 'dateutils.pp'):
        subprocess.run([*command, unit], cwd=units, check=True)
    if (units / 'heapmgr.ppu').exists():
        raise RuntimeError('The embedded RTL selected the stock heap manager')


def main():
    output, source, messages = (Path(arg).resolve() for arg in sys.argv[1:4])
    fpc = sys.argv[4]
    if subprocess.check_output([fpc, '-iV'], text=True).strip() != '3.2.2':
        raise ValueError('arm-embedded requires a native Free Pascal 3.2.2 compiler')
    if not (source / 'compiler/pp.pas').is_file():
        raise FileNotFoundError('Set RPI_FPCSRC to the Free Pascal 3.2.2 source tree')
    if not messages.is_file():
        raise FileNotFoundError('Set RPI_MSG to the FPC 3.2.2 errore.msg file')
    output.mkdir(parents=True, exist_ok=True)
    # Separate recursive makes for UART, SD and GUI may enter here in parallel.
    with (output / '.lock').open('w') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        stamp = output / '.ready'
        config = json.dumps([str(source), str(messages), fpc, *sys.argv[5:],
                             Path(__file__).stat().st_mtime_ns, messages.stat().st_mtime_ns])
        rtl = output / 'rtl'
        if (stamp.exists() and stamp.read_text() == config and (output / 'ppcrossarm').is_file()
                and (rtl / 'system.ppu').is_file() and (rtl / 'sysutils.ppu').is_file()):
            return
        stamp.unlink(missing_ok=True)
        build_compiler(output, source, messages, fpc)
        with TemporaryDirectory(dir=output) as temp:
            units = Path(temp)
            build_rtl(output, source, units, sys.argv[5:])
            rtl.mkdir(exist_ok=True)
            for path in units.iterdir():
                path.replace(rtl / path.name)
        stamp.write_text(config)


if __name__ == '__main__':
    main()

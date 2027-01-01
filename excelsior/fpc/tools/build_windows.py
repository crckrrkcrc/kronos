"""Build the Windows host, bare ARM GUI and its private SD card without make."""

import argparse
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile


ROOT = Path(__file__).resolve().parents[1]
PROFILE = 'windows-bare-gui'
GUI = Path('build/rpi1') / PROFILE
HOST = Path('build/windows')
ARM_FLAGS = ['-n', '-vi', '-Sc', '-Tembedded', '-Parm', '-CpARMV6', '-CfVFPV2',
             '-CaEABIHF', '-CIARM', '-XParm-none-eabi-']


def run(*args, cwd=ROOT):
    print('>', subprocess.list2cmdline(args), flush=True)
    subprocess.run(args, cwd=cwd, check=True)


def script(path, *args):
    run(sys.executable, path, *args)


def kernel_options(rtl):
    # Mirror rpi1-bare-gui. A single response file avoids cmd.exe's length limit.
    core = Path('tools/core.dirs').read_text().split()
    search = ['apps', 'src/users/leo/game', 'src',
              *sorted(p.as_posix() for p in Path('src').rglob('*') if p.is_dir()), 'tests']
    return [*ARM_FLAGS, '-Fu'+rtl.as_posix(), '-Fu../../../platform/bare',
            '-k-T../../../platform/bare/memory.ld', '-k-Texapps.ld',
            '-dEX_QEMU', '-dEX_RPI_BARE', '-dEX_BARE_SD', '-dEX_BARE_GUI',
            '-dEX_RPI_CAD', '-dEX_HOSTED_APPS', '-Fi.', '-Fu.',
            *('-Fu../../../'+p for p in search),
            *('-'+flag+'../../../'+p for flag in ('Fu', 'Fi') for p in core)]


def compile_host(fpc, name):
    from windows_host import compile_win64
    out = HOST / name
    compile_win64(fpc, 'tools/'+name+'.pas', out, '-Fi'+str(GUI))
    return out / (name+'.exe')


def arm(args):
    compiler = args.compiler
    rtl = Path(args.rtl).resolve() if args.rtl else compiler.parent/'rtl'
    if not compiler.is_file() or not (rtl/'system.ppu').is_file():
        raise FileNotFoundError('Specify --compiler and --rtl for FPC arm-embedded')
    cross = ['--compiler', compiler, '--rtl', rtl]
    GUI.mkdir(parents=True, exist_ok=True)
    script('tools/rpi_arm.py', '--output', GUI/'bin-arm', *cross, '--cad', '--generated-dir', GUI)
    script('tools/rpi_hid.py', '--output', GUI, *cross)
    script('tools/rpi_resources.py', GUI)
    script('tools/rpi_app_sections.py', GUI, '--cad')
    (GUI/'opts.cfg').write_text('\n'.join(kernel_options(rtl))+'\n')
    run(compiler, '-B', '@opts.cfg', '-FU.', '-FE.', '../../../apps/excelsior_rpi1.pas', cwd=GUI)
    shutil.copyfile(GUI/'excelsior_rpi1.bin', GUI/'kernel.qimg')
    script('tools/rpi_app_sections.py', GUI, '--patch', 'kernel.qimg', '--bare')
    disk(args.fpc)


def disk(fpc):
    seed = compile_host(fpc, 'rpi_seed')
    install = compile_host(fpc, 'rpi_install')
    with tempfile.TemporaryDirectory(dir=GUI) as work:
        tmp = Path(work)
        script('tools/rpi_grow.py', '../xd/xd1.dsk', tmp/'grown.dsk')
        run(seed, tmp/'grown.dsk', tmp/'seed.dsk')
        run(install, tmp/'seed.dsk', tmp/'programs.dsk', GUI/'bin-arm')
        script('tests/test_rpi1.py', GUI/'kernel.qimg', tmp/'programs.dsk', '--prepare-sd', tmp/'sd.img')
        for image, name in [('programs.dsk', 'xd1-arm.dsk'), ('sd.img', 'sd.img')]:
            (tmp/image).replace(GUI/name)


def powershell(path, *options):
    run('powershell.exe', '-NoProfile', '-File', path,
        '-Python', sys.executable, *options)


def test_arm(fpc):
    os.environ['FPC'] = fpc
    script('tests/test_rpi_arm.py', GUI/'bin-arm')
    script('tests/test_rpi_lib.py', GUI)
    script('tests/test_rpi_grow.py', GUI, HOST/'rpi_install/rpi_install.exe')
    script('tests/test_rpi_seed.py', HOST/'rpi_seed/rpi_seed.exe', '../xd/xd1.dsk')
    powershell('tests/test_rpi1_card.ps1')
    script('tests/test_rpi_windows.py', GUI)


def qemu(executable):
    for mode in ('-TestEditor', '-TestWrite'):
        options = ['-Qemu', executable] if executable else []
        powershell('tools/run-rpi1.ps1', '-Bare', '-Profile', PROFILE, *options, mode)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('stage', choices=['all', 'hosted', 'arm', 'disk', 'test-arm', 'qemu'])
    parser.add_argument('--fpc', default=os.getenv('FPC', 'fpc'))
    parser.add_argument('--compiler', default=os.getenv('RPI_COMPILER', 'ppcrossarm.exe'))
    parser.add_argument('--rtl', default=os.getenv('RPI_RTL'))
    parser.add_argument('--binutils', default=os.getenv('RPI_BINUTILS'))
    parser.add_argument('--qemu', default=os.getenv('QEMU'))
    args = parser.parse_args()
    args.compiler = Path(shutil.which(args.compiler) or args.compiler).resolve()
    binutils = Path(args.binutils).resolve() if args.binutils else args.compiler.parent/'bin'
    if args.binutils or binutils.is_dir():
        os.environ['PATH'] = str(binutils) + os.pathsep + os.environ['PATH']
    if args.rtl:
        args.rtl = Path(args.rtl).resolve()
    args.fpc = shutil.which(args.fpc) or args.fpc
    if args.qemu:
        args.qemu = shutil.which(args.qemu) or args.qemu
    os.chdir(ROOT)
    if args.stage in ('all', 'hosted'):
        from windows_host import build_hosted, test_hosted
        build_hosted(args.fpc)
        test_hosted(args.fpc)
    if args.stage in ('all', 'arm'):
        arm(args)
    if args.stage == 'disk':
        disk(args.fpc)
    if args.stage in ('all', 'test-arm'):
        test_arm(args.fpc)
    if args.stage in ('all', 'qemu'):
        qemu(args.qemu)


if __name__ == '__main__':
    main()
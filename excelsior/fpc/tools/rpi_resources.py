"""Embed the hosted application fixtures in the kernel for existing SD cards."""
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

from hosted_ped import ROOT, mkxd
import hosted_archive
import hosted_cad
import hosted_fonts
import hosted_games
import hosted_ped
import hosted_wm


def resources():
    files = {}
    groups = {}
    with TemporaryDirectory() as work:
        image = Path(work) / 'assets.xd'
        for module in (hosted_archive, hosted_games, hosted_wm, hosted_cad, hosted_ped, hosted_fonts):
            module.build(image)
            volume = mkxd.Volume.load(image)
            for name, number, kind in volume.read_dir(volume.inode(0)):
                if kind == mkxd.D_FILE:
                    data = volume.read_file(volume.inode(number))
                    # PED has its own symbols and model. Keep the CDS project intact.
                    if module == hosted_ped and name in ('ped_c.bmf', 'ped_signs.bmf', 'tt.pcb'):
                        groups['ped/'+name] = data
                    elif module == hosted_fonts and name == 'PM.fnt':
                        groups['fonts/'+name] = data
                    elif name in files and files[name] != data:
                        raise ValueError(f'Conflicting application resource {name}')
                    else:
                        files[name] = data
    source = ROOT.parent / 'src'
    files['sr71.objg1'] = (source / 'users/leo/3d3/sr71.objg1').read_bytes()
    for name in ('PM.fnt', 'bcPM.fnt', 'bcDesk1.fnt', 'bcDesk2.fnt', 'bcSpec.fnt', 'bcMain.plf'):
        folder = source / ('sys/graph' if name == 'PM.fnt' else 'users/bCad')
        files[name] = (folder / name.lower()).read_bytes()
    # Match the default wallpaper from apps/dwndpaper.inc.
    files['paper.raw'] = (bytes([1]) * 60 + bytes(3 * 60) +
                          bytes([16]) * 60 + bytes(3 * 60)) * 45
    files['paper.raw'] = bytes(3 * 360 * 60) + files['paper.raw']
    return {**files, **groups}


def build(output):
    files = resources()
    with (output / 'rpiassets.inc').open('w') as stream:
        stream.write('const\n')
        for index, (name, data) in enumerate(files.items()):
            if not data or len(name) > 31 or name.count('/') > 1 or "'" in name:
                raise ValueError(f'Invalid asset {name}')
            stream.write(f'  Asset{index}: array[0..{len(data)-1}] of Byte = (\n')
            for pos in range(0, len(data), 32):
                stream.write('    ' + ','.join(map(str, data[pos:pos+32])))
                stream.write(',\n' if pos+32 < len(data) else ');\n')
        stream.write('begin\n')
        for index, name in enumerate(files):
            folder, _, filename = name.rpartition('/')
            stream.write(f"  Install('{folder}','{filename}',Asset{index});\n")
        stream.write('end;\n')


if __name__ == '__main__':
    build(Path(sys.argv[1]))

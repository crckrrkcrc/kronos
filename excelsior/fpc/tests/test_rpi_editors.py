"""Run the Pascal editors against a private copy of an installed bare GUI card."""
from pathlib import Path
import shutil
import struct
import sys
import tempfile
from unittest.mock import patch

import test_rpi1_gui
import test_rpi_graphics

sys.path.insert(0,str(Path(__file__).resolve().parents[3]/'tools'))
import mkxd


def check_launchers():
    sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'tools'))
    from rpi_arm_gui import DIRECT, OPTIONAL
    from rpi_cad import registry

    with tempfile.TemporaryDirectory() as work:
        registry(Path(work), OPTIONAL, direct_commands=DIRECT)
        code = (Path(work)/'exoptionalapps.pas').read_text(encoding='utf-8')
        assert "PrepareResources(T,'',536)" in code
        assert "PrepareResources(T,'fonts',795)" in code
        assert 'C:\\' not in code
        assert 'msdos.137.pas image=' in code and 'pc.144.pas frame=' in code
        assert '/! shell' not in code


def child(volume, parent, name):
    return next(i for n,i,t in volume.read_dir(volume.inode(parent)) if n==name)


def editor_keys(key, move, click, start, wait_for, row, boot):
    prompt = row(boot, 1, 4).tobytes()

    def desktop(frame):
        return frame.getpixel((4, 4)) == (0, 0, 0) and frame.getpixel((250, 420)) != (255, 255, 255)

    def back():
        wait_for(lambda frame: any(row(frame,n,4).tobytes()==prompt for n in range(2, 35)),
                 'exit from graphics editor', 45)

    def send(keys):
        for name in keys:
            key(name, 0.6)

    # Reopen the same font. A change of directory between load and save
    # used to discard the first pixel when the second edit was saved.
    for editor in ('fed.536.pas ped_c.bmf', '/bin/arm/fed.536.cod local.bmf'):
        start(editor, desktop)
        send(('spc', 's', 'q'))
        back()
        start(editor, desktop)
        send(('right', 'spc', 's', 'q'))
        back()
    for command in ('fed.795.pas 6x12.fnt', 'fed.796.pas px11.fnt'):
        start(command, desktop)
        send(('spc', 's', 'q'))
        back()
    start('te.816.pas', desktop)
    send(('spc', 'right', 'up', 'spc', 's', 'q'))
    back()
    start('cds.790.pas', desktop)
    send(('n', 'e', 'd', 'i', 't', '4', '3', 'ret'))
    wait_for(lambda f: f.getpixel((267, 283))==(0, 0, 0), 'new CDS model', 30)
    key('s',1)
    key('q')
    back()


def inspect(volume):
    def read(base,name):
        return volume.read_file(volume.inode(child(volume,base,name)))

    graph = child(volume,0,'graph')
    fonts = child(volume,graph,'fonts')
    sources = Path(__file__).resolve().parents[2]/'src/users'
    saved = read(graph,'ped_c.bmf')
    original = bytearray((sources/'cds/cds/ped_c.bmf').read_bytes()[16:])
    original[(65*12+11)*4] ^= 3
    assert saved[16:] == original
    assert read(0,'local.bmf') == saved

    from testfonts import raster
    original = raster((sources/'leo/fed/6x12.fnt').read_bytes())
    changed = raster(read(fonts,'6x12.fnt'))
    assert [i for i in range(256) if original[i]!=changed[i]] == [65]
    assert (original[65][-1]^changed[65][-1]).bit_count()==1
    proportional = read(fonts,'px11.fnt')
    reference = (sources/'leo/fed/px11.fnt').read_bytes()
    # The original A and its Cyrillic counterpart share a bitmap. A local
    # edit may allocate an independent glyph and increase the body size.
    assert proportional[:32] == reference[:32] and proportional[36:40] == reference[36:40]
    assert proportional != reference
    assert len(proportional) == 40 + 4*224 + 4*223 + 4*struct.unpack_from('<I',proportional,32)[0] + 448
    assert all(proportional[40+224*i+223]==0 for i in range(4))

    model = read(graph,'noname')
    assert len(model)==84
    values = struct.unpack('<21i',model)
    assert values[4:9] == (1,400,150,416,166), values
    assert values[9:] == (0,0,0,0,0,6,1,0,0,0,0,6), values
    board = read(graph,'edit43.pcb')
    assert len(board)==4096 and struct.unpack_from('<8I',board,24)==(0,3,145,0,789,0,666,0)
    assert board[4:11]==b'edit43\0'


def main(kernel, image, emulator):
    check_launchers()
    with tempfile.TemporaryDirectory() as tmp:
        card = Path(tmp)/'sd.img'
        shutil.copyfile(image,card)
        font = Path(__file__).resolve().parents[2]/'src/users/cds/cds/ped_c.bmf'
        with card.open('r+b') as f:
            start,sectors=struct.unpack_from('<II',f.read(512),470)
            f.seek(start*512)
            volume = mkxd.Volume(f.read(sectors*512))
            root = volume.read_dir(volume.inode(0))
            local = volume.store_file(font.read_bytes(),0,0)
            volume.write_dir(0,root+[('local.bmf',local,mkxd.D_FILE)],0,0)
            f.seek(start*512)
            f.write(volume.data)
        cmd = [str(emulator),'-M','raspi1ap','-kernel',str(kernel),'-display','none','-device','usb-kbd',
               '-device','usb-mouse','-serial','none','-monitor','none',
               '-drive','if=sd,format=raw,file='+str(card),'-qmp','stdio']
        with patch.object(test_rpi_graphics,'check_graphics',editor_keys):
            test_rpi1_gui.run(cmd,'graphics',False)
        with card.open('rb') as f:
            start,sectors=struct.unpack_from('<II',f.read(512),470)
            f.seek(start*512)
            inspect(mkxd.Volume(f.read(sectors*512)))
        print('RPi graphics: BMF, packed FNT, TE layers and CDS PCB files OK')


if __name__=='__main__':
    main(*(Path(p).resolve() for p in sys.argv[1:]))

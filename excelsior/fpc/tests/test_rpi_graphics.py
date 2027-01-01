"""Check the Ultibo graphics adapters through native Windows QEMU."""

from hashlib import sha256
import struct
import time

from PIL import Image, ImageChops


def ped_prompt(frame):
    # The console can scroll to a different row in each graphics run.
    return any(sha256(frame.crop((4, y, 36, y+16)).tobytes()).hexdigest() ==
               '17996397a9027b5edc43e6befcd30feb39efad7530964a54700132a8694d2572'
               for y in range(4, frame.height-15, 16))


def check_ped_files(key, start, wait_for):
    def send(keys):
        for char in keys:
            key({' ': 'spc', '\n': 'ret'}.get(char, char), 0.35)

    # The translated early PED also implements New using the sheet defaults.
    def menu(frame):
        return frame.getpixel((288, 220)) == (221, 221, 221)

    start('ped.728.pas', menu)
    for buttons, source, copy in ((('down',)*3, 'demo', 'demo2'), (('up',), 'mbus', 'mbus2')):
        for button in buttons:
            key(button)
        send('\n' + source + '\n')
        wait_for(lambda frame: not menu(frame), 'PED board ' + source, 15)
        send('ey' + copy + '\n')
        wait_for(menu, 'PED saved ' + copy, 15)
    key('f12')
    wait_for(lambda frame: frame.getpixel((0, 0)) == (255, 255, 255), 'PED menu exits', 15)

    # A refused Save As must not rename the board later saved by e.
    start('ped.731.pas mbus.mdl', ped_prompt)
    send('w reject\nne\n')
    time.sleep(1)


def check_ped_models(volume, ped):
    assert 'reject' not in ped
    blank = volume.read_file(volume.inode(ped['demo2.mdl']))
    revision, nodes, root = struct.unpack_from('<3i', blank)
    assert (revision, nodes) == (22, 1) and len(blank) % 4096 == 0
    assert struct.unpack_from('<i', blank, root*4)[0] == 4
    assert struct.unpack_from('<ii', blank, (root+5)*4) == (4800, 9600)
    assert blank[(root+11)*4:].startswith(b'demo2\0')
    source = volume.read_file(volume.inode(ped['mbus.mdl']))
    assert volume.read_file(volume.inode(ped['mbus'])) == source
    copied = volume.read_file(volume.inode(ped['mbus2.mdl']))
    assert len(copied) % 4096 == 0
    assert struct.unpack_from('<ii', copied) == struct.unpack_from('<ii', source)
    for data, name in ((source, b'mbus'), (copied, b'mbus2')):
        offset, = struct.unpack_from('<I', data, 8)
        assert data[4*(offset+11):].startswith(name+b'\0')


def check_graphics(key, move, click, start, wait_for, row, boot):
    prompt = row(boot, 1).tobytes()

    def back(line):
        key('f12')
        wait_for(lambda frame: row(frame, line).tobytes() == prompt,
                 'prompt after F12', 15)

    # On a legacy card chess must load FONT10.fnt before other apps install it.
    def chess(frame):
        colors = frame.crop((0, 150, 800, 450)).getcolors(16)
        return frame.getpixel((0, 0)) == (0, 0, 0) and colors and len(colors) >= 3

    start('chess.268.pas', chess)
    back(3)
    def xonix(frame):
        colors = frame.crop((0, 160, 800, 440)).getcolors(4)
        return colors and len(colors) == 2 and min(count for count, _ in colors) > 400

    first = start('xonix', xonix)
    time.sleep(0.12)
    header = wait_for(xonix, 'Xonix initial title', 3)
    assert not ImageChops.difference(first.crop((0,160,800,440)),
                                     header.crop((0,160,800,440))).getbbox(), 'early Xonix animation'
    key('right')
    wait_for(lambda frame: xonix(frame) and ImageChops.difference(
        first, frame).getbbox(), 'Xonix starts and moves', 15)
    back(5)

    def window(frame):
        return frame.getpixel((0, 0)) == (0, 0, 0) and len(frame.crop((230,180,550,385)).getcolors(256) or ()) >= 4

    first = start('desktop', window)
    # Match the entire frame, including the background under the old cursor.
    arrow = first.crop((399, 300, 413, 314))
    arrow.putdata([rgb if rgb == (170, 0, 0) else (0, 0, 0)
                   for rgb in arrow.getdata()])
    if not arrow.getbbox():
        raise AssertionError('No red desktop cursor')
    background = first.copy()
    # The covered outline runs across row 305. Sample the tile four periods
    # of 12 pixels above the cursor, outside all ellipses.
    background.paste(first.crop((399, 252, 413, 266)), (399, 300))
    for x in range(399, 413):
        background.putpixel((x, 305), (0, 255, 255))

    def at(x):
        expected = background.copy()
        width = min(arrow.width, 640 - (x - 1))
        expected.paste(arrow.crop((0, 0, width, arrow.height)), (x - 1, 300))
        return lambda frame: ImageChops.difference(expected, frame).getbbox() is None

    started = time.monotonic()
    for _ in range(24):
        move(8, 0, 0.02)
    wait_for(at(592), 'desktop cursor after 24 steps', 3)
    elapsed = time.monotonic() - started
    if elapsed >= 3:
        raise AssertionError(f'desktop cursor took {elapsed:.3f}s')
    print(f'desktop cursor: 24 steps in {elapsed:.3f}s')

    move(50, 0)
    wait_for(at(633), 'clipped desktop cursor')
    move(-233, 0)
    wait_for(lambda frame: not ImageChops.difference(first, frame).getbbox(),
             'restored desktop after overlapping moves')

    ellipses = (320, 270, 480, 375)
    original = background.crop(ellipses)
    pressed = original.copy()
    pressed.putdata([(0, 255, 0) if rgb == (0, 255, 255) else rgb
                     for rgb in original.getdata()])
    click(-130, -120)
    wait_for(lambda frame: not ImageChops.difference(
        pressed, frame.crop(ellipses)).getbbox(), 'green desktop ellipses', 30)
    click(0, 0)
    wait_for(lambda frame: not ImageChops.difference(
        original, frame.crop(ellipses)).getbbox(),
        'restored desktop ellipses', 30)
    back(7)

    def board(frame):
        return frame.getpixel((0, 0)) == (0, 0, 0) and len(frame.crop((590,120,720,480)).getcolors(256) or ()) >= 5

    first = start('ped', board)
    key('2')
    wait_for(lambda frame: board(frame) and ImageChops.difference(
        first.crop((596, 220, 715, 250)), frame.crop((596, 220, 715, 250))).getbbox(),
        'PED layer change', 15)
    back(9)

    # Labtam coordinates start at the top. Probability zero leaves only
    # the 151 seeds, so the entire image is independent of the random seed.
    dark = (16, 24, 32)
    panel = (0, 150, 800, 450)
    expected = Image.new('RGB', (800, 300), dark)
    for x in range(250, 551, 2):
        expected.putpixel((x, 0), (97, 155, 157))

    def matches(frame):
        return ImageChops.difference(frame.crop(panel), expected).getbbox() is None

    seeds = expected
    start('perc.798.pas 0', matches)
    back(11)

    expected = Image.new('RGB', (800, 300), dark)
    for i in range(12):
        left = 32 + 64*i
        bottom = 161 if i in (1, 3, 6, 8, 10) else 231
        expected.paste((231, 196, 128), (left, 64, left+32, bottom))
    start('piano.799.pas', matches)
    key('a')
    expected.paste((255, 255, 255), (32, 64, 64, 231))

    def indicated(frame, width):
        bar = Image.new('RGB', (800, 4))
        bar.paste((102, 221, 187), (0, 0, width, 4))
        return matches(frame) and frame.crop((0, 144, 800, 148)) == bar

    wait_for(lambda frame: indicated(frame, 261), 'Piano key and indicator', 15)
    key('shift-equal')
    key('a')
    wait_for(lambda frame: indicated(frame, 523), 'Piano octave change', 15)
    back(14)

    # The 480 x 360 bitmap has its origin at the bottom left. The last
    # colour wraps to black for the nine top rows.
    colours = ('#000000', '#aa0000', '#00aa00', '#aaaa00', '#0000aa', '#aa00aa', '#00aaaa', '#aaaaaa',
               '#555555', '#ff0000', '#00ff00', '#ffff00', '#0000ff', '#ff00ff', '#00ffff', '#ffffff')
    panel = (160, 120, 640, 480)
    expected = Image.new('RGB', (480, 360))
    for i, colour in enumerate(colours[1:], 1):
        top = 9 + (15-i)*22
        expected.paste(colour, (0, top, 480, top+22))
    start('testgraphics0.840.pas', matches)
    back(32)
    panel = (0, 150, 800, 450)
    expected = seeds
    start('perc.798.pas $0', matches)
    back(34)
    print('RPi graphics: Xonix, desktop, chess, PED, Perc, Piano, colour bands, input and F12 OK')


def check_games(key, start, wait_for):
    # Reference frames from the translated programs before the first move.
    # Compare only the 800 x 300 Labtam panel in RGB scan order.
    panel = (0, 150, 800, 450)
    dark = (16, 24, 32)

    def launch(command, digest):
        def initial(frame):
            return sha256(frame.crop(panel).tobytes()).hexdigest() == digest
        start(command, initial)
        return initial

    def close_game():
        # Scores and the prompt share a line. Once the console has scrolled
        # there is no fixed line for the prompt after F12.
        key('f12')
        wait_for(lambda frame: frame.getpixel((0, 0)) == (255, 255, 255),
                 'console after leaving the game', 15)

    for command, digest in (
        ('cave.804.pas 1', 'a2f440057079389cfc567c5049681e9c02a425be5c134e2239fcf99ff9cdd173'),
        ('/bin/arm/udav.805.cod 6', '1c30958091f917d4be595a9ffbe68b13344c7a70aae09138bba5d444286c4b9b'),
    ):
        initial = launch(command, digest)
        key('right', 0.5)
        wait_for(lambda frame: not initial(frame), command + ' first move')
        key('right', 0.5)
        # Udav writes its score only when the player acknowledges the result.
        key('spc')
        wait_for(initial, command + ' restart', 15)
        close_game()

    for command, digest in (
        ('robot.700.pas 1', '314057bfc47197a240ffe106a480db8d7f9dc2623286412aeb7a75de10556076'),
        ('r2.699.pas 1', '644af14a5078258868f9e04c2a16c353a3f4b7cba5b89a7fc542ad795734c26d'),
    ):
        launch(command, digest)
        # Change the two horizontal turn rules and run the four-step solution.
        for button in ('right', 'right', '5', 'left', 'left', 'left', 'left', '5'):
            key(button, 0.5)
        # The editor retains the modified rules. Only the board resets.
        field = (0, 150, 512, 406)
        before = wait_for(lambda frame: frame.getpixel((0, 150)) == dark,
                          command + ' editing').crop(field)
        key('spc', 0)
        wait_for(lambda frame: frame.crop(field) != before, command + ' first step', 5)
        wait_for(lambda frame: frame.crop(field) == before, command + ' return to editor', 15)
        close_game()
    # Only the chess board is stable. The right-hand clock advances while
    # QEMU captures a frame. In Lode Runner the hero blinks below row 370.
    panel = (0, 150, 524, 450)
    initial = launch('chess.479.pas', 'd9cd461441e62c9984de8f236361ad17e67471d5c2d7cfee02f020bcae83971c')
    for button in ('e', '2', 'e', '4', 'ret'):
        key(button)
    wait_for(lambda frame: not initial(frame), 'chess e2-e4', 15)
    close_game()

    panel = (0, 150, 800, 370)
    initial = launch('lr.810.pas', '79a69d98296f47c56ccdd8ad58e6d20e43584560814ec7fd406b2b492909e698')
    key('right')
    wait_for(lambda frame: not initial(frame), 'Lode Runner movement', 15)
    close_game()

    # Exclude the blinking hero on row 6. One step right drops him onto
    # the box at (13, 8), where the wall stops him. Guards keep moving.
    panel = (0, 150, 800, 285)
    launch('lr.810.pas level=63', '9adba71dfa3e4ccf342727c0c5b744938f345a0413250d849279504527e5e92c')
    key('right')
    landing = (382, 307, 406, 318)
    wait_for(lambda frame: sha256(frame.crop(landing).tobytes()).hexdigest() ==
             '3f3282421fb9cf28744edb8d8951e8ef9da3e2ab63f344fac2dfa63e7bf0b826',
             'Lode Runner landing on level 63', 15)
    close_game()

    panel = (0, 150, 800, 450)
    initial = launch('tetris.811.pas', '57cc7634b8bf3fd949cf00067a344cf27d6a72212d83091f1c7de6369f3d3253')
    key('y')
    wait_for(lambda frame: not initial(frame), 'Tetris starts', 15)
    key('spc')
    close_game()

    panel = (160, 120, 640, 480)
    launch('t.794.pas', '41f16d846e50bfb9c147d760c8f4137fba2160602e557806f97d12e200881ff1')
    close_game()
    panel = (0, 150, 800, 450)
    initial = launch('t.797.pas', '72684a12430a013575739f58156d0265f32748f095251baadf62270089bc7af4')
    key('ret')
    wait_for(lambda frame: not initial(frame), 'tile rectangles after Return', 15)
    close_game()

    def orbit(frame):
        return sha256(frame.crop(panel).tobytes()).hexdigest() == \
            '8ad3316eff688f39eb4aca548411ae076a0ba4ff4c4dc083bb8e1bd5af4be448'

    start('orbit.827.pas', orbit, 30)
    close_game()
    launch('ve.749.pas drawing -n',
           'e29cd7fb02da5ed5da826570ba275d644bf2f0a6e57893ba2e08a4aefb61f2d1')
    for button in ('insert', 'right', 'esc'):
        key(button)
    wait_for(lambda frame: frame.getpixel((20, 445)) == (255, 255, 255),
             'VE segment on the lower border', 15)
    key('s')
    wait_for(lambda frame: frame.getpixel((0, 0)) == (255, 255, 255), 'VE saves and exits', 15)

    # Edit the actual MBUS board. Start a net at the centre, extend it by
    # one grid unit on the solder side, then save it under a new model name.
    start('ped.731.pas mbus.mdl', ped_prompt)
    key('v')
    key('ret')
    wait_for(lambda frame: frame.getpixel((0, 150)) == (16, 24, 32), 'PED viewport', 15)
    for button in ('insert', 'right', 'ret', 'esc', 'e'):
        key(button, 0.4)
    wait_for(lambda frame: frame.getpixel((0, 0)) == (255, 255, 255), 'PED command prompt', 15)
    for button in ('w', 'spc', 'e', 'd', 'i', 't', 'ret', 'y', 'e', 'ret'):
        key(button)
    time.sleep(1)

    check_ped_files(key, start, wait_for)
    print('RPi graphics: Cave, Udav, Robot, R2, Chess, LR, Tetris, CDS, tiles, orbit, VE and PED OK')


def check_scores(card):
    from test_rpi1_arm import Volume
    with card.open('rb') as image:
        first, blocks = struct.unpack_from('<II', image.read(512), 470)
        image.seek(first*512)
        volume = Volume(image.read(blocks*512))

    def children(node):
        return {name: inode for name, inode, _ in volume.read_dir(volume.inode(node))}

    files = children(children(0)['graph'])
    ped = children(files['ped'])
    check_ped_models(volume, ped)
    drawing = volume.read_file(volume.inode(ped['drawing']))
    assert len(drawing) == 236 and drawing.endswith(struct.pack('<6i', 517, 1, 1, 0, 10, 1))
    board = volume.read_file(volume.inode(ped['edit']))
    version, count = struct.unpack_from('<ii', board)
    assert version == 22 and count > 0
    # ModelIO stores offsets in words. The bounding box includes the tool
    # radius on both sides, plus a 0x8000 bias in each coordinate.
    last, = struct.unpack_from('<I', board, (count+1)*4)
    tag, capacity, used, first, final, flags = struct.unpack_from('<6I', board, last*4)
    assert tag == (count-1)*256+5 and capacity >= used == 1
    assert (first, final, flags) == (0x96dc877c, 0x96e487b4, 0x401003)
    for game, level, width, count, steps in [('cave', 1, 24, 60, 2), ('udav', 6, 20, 60, 2),
                                             ('robot', 1, 84, 60, 4), ('r2', 1, 148, 30, 4)]:
        scores = volume.read_file(volume.inode(files[f'.{game}.best']))
        assert len(scores) == width*count, game
        record = scores[level*width:(level+1)*width]
        assert record[:7] == b'Player\0' and struct.unpack_from('<i', record, 16) == (steps,), game
        if game in ('robot', 'r2'):
            assert record[57:59] == b'\1\2', game
    print('RPi games: all four native score files and recorded rules OK')

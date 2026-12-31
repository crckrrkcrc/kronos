"""Check the Ultibo graphics adapters through native Windows QEMU."""

from hashlib import sha256
import struct
import time

from PIL import Image, ImageChops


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
    print('RPi graphics: Cave, Udav, Robot and R2 initial frames, keys and F12 OK')


def check_scores(card):
    from test_rpi1_arm import Volume
    with card.open('rb') as image:
        first, blocks = struct.unpack_from('<II', image.read(512), 470)
        image.seek(first*512)
        volume = Volume(image.read(blocks*512))

    def children(node):
        return {name: inode for name, inode, _ in volume.read_dir(volume.inode(node))}

    files = children(children(0)['graph'])
    for game, level, width, count, steps in [('cave', 1, 24, 60, 2), ('udav', 6, 20, 60, 2),
                                             ('robot', 1, 84, 60, 4), ('r2', 1, 148, 30, 4)]:
        scores = volume.read_file(volume.inode(files[f'.{game}.best']))
        assert len(scores) == width*count, game
        record = scores[level*width:(level+1)*width]
        assert record[:7] == b'Player\0' and struct.unpack_from('<i', record, 16) == (steps,), game
        if game in ('robot', 'r2'):
            assert record[57:59] == b'\1\2', game
    print('RPi games: all four native score files and recorded rules OK')

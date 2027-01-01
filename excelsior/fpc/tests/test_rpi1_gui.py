"""Exercise the Windows launcher through a private QMP pipe. Requires Pillow."""
import hashlib
import json
from math import isqrt
from pathlib import Path
import re
import struct
import subprocess
import sys
import tempfile
import time
from threading import Timer

from PIL import Image, ImageChops


def check_cad(key, click, start, wait_for, reopen, leave):
    def line_position(frame):
        area = frame.crop((272, 153, 308, 227))
        points = {(i % 36, 153 + i // 36) for i, rgb in enumerate(area.getdata())
                  if rgb == (0, 85, 0)}
        if len(points) != 36:
            return None
        right = min(y for _, y in points)
        if points != {(x, right + round((35 - x) * 15 / 35)) for x in range(36)}:
            return None
        grid = [y for y in range(153, 227) if frame.getpixel((222, y)) == (85, 85, 85)]
        if not grid or grid != list(range(153 + (grid[0] - 153) % 10, 227, 10)):
            return None
        return right, grid[0] % 10

    def drawing(frame):
        position = line_position(frame)
        if position is None:
            return False
        if not reopen:
            return True
        # The editor can pan by one 32-pixel block when reading the file.
        shift = position[0] - reopen[0]
        return shift in (0, -32) and position[1] == (reopen[1] + shift) % 10

    # Ultibo centres the 480 x 360 desktop on an 800 x 600 display.
    # The red arrow appears after the editor has initialized its desktop.
    start('bcad', lambda frame: frame.getpixel((230, 124)) == (170, 170, 170)
          and any(rgb == (170, 0, 0) for _, rgb in frame.crop(
              (400, 300, 416, 316)).getcolors(256)), 90)
    time.sleep(1)
    # As in testbcad.py, menu selections reposition the guest cursor.
    if reopen:
        click(-42, -170)  # Files
        click(-17, -27)   # Read
        for name in ('end', 'up', 'ret', 'esc'):
            key(name)
        frame = wait_for(drawing, 'line restored from the SD card', 20)
    else:
        click(-170, -170)  # Picture
        click(-16, -53)    # Line
        click(-40, 50)
        click(35, -15)
        key('esc')
        key('esc')
        frame = wait_for(drawing, '36 green pixels in the drawing')
        click(108, -32)   # Files
        click(-17, -44)   # Save
        for name in ('end', 'ret', 't', 'ret'):
            key(name)
        time.sleep(2)
    leave()
    return line_position(frame)


def check_gui(vm, filename, mode='gui', reopen=False):
    def request(command, **arguments):
        vm.stdin.write(json.dumps(dict(execute=command, arguments=arguments)) + '\n')
        vm.stdin.flush()
        for line in vm.stdout:
            response = json.loads(line)
            if 'error' in response:
                raise RuntimeError(response['error'])
            if 'return' in response:
                return response['return']
        raise RuntimeError(f'QEMU exited ({vm.wait(timeout=5)}) before replying to {command}')

    def snapshot():
        request('screendump', filename=str(filename))
        with Image.open(filename) as frame:
            return frame.convert('RGB')

    def wait_for(predicate, description, timeout=5, interval=None):
        if interval is None:
            interval = 1 if timeout > 5 else 0.25
        deadline = time.monotonic() + timeout
        while time.monotonic() < deadline:
            frame = snapshot()
            if predicate(frame):
                return frame
            time.sleep(interval)
        frame.save(Path(__file__).resolve().parents[1] / 'build' / 'rpi1' / 'failure.png')
        raise AssertionError('No ' + description + ', see build/rpi1/failure.png')

    def key(name, delay=0.25):
        request('human-monitor-command', **{'command-line': 'sendkey ' + name})
        time.sleep(delay)

    def start(command, predicate, timeout=125):
        for char in command:
            key({'.': 'dot', ' ': 'spc', '$': 'shift-4', '-': 'minus', '/': 'slash',
                 '_': 'shift-minus', '=': 'equal'}.get(char, char))
        started = time.monotonic()
        key('ret', 0)
        frame = wait_for(predicate, command + ' frame', timeout, 0.12)
        print(f'{command}: Enter to first frame in {time.monotonic() - started:.3f}s', flush=True)
        return frame

    def button(down):
        request('input-send-event', events=[
            dict(type='btn', data=dict(button='left', down=down))])

    def move(dx, dy, delay=0.12):
        # QEMU's USB mouse reports a signed byte per axis.
        while dx or dy:
            x, y = (max(-110, min(110, d)) for d in (dx, dy))
            request('input-send-event', events=[
                dict(type='rel', data=dict(axis=axis, value=value))
                for axis, value in [('x', x), ('y', y)]])
            dx -= x
            dy -= y
            time.sleep(delay)

    def click(dx, dy):
        move(dx, dy)
        button(True)
        time.sleep(0.35)
        button(False)
        time.sleep(0.5)

    request('qmp_capabilities')
    # The full-screen Ultibo console has a 4-pixel border and 8 x 16 cells.
    def row(frame, n, cells=6):
        y = 4 + n * 16
        return frame.crop((4, y, 4 + cells * 8, y + 16))

    def prompt(frame):
        line = row(frame, 1, 15).convert('L').point(lambda value: 255 if value < 170 else 0)
        bounds = line.getbbox()
        return bounds and 40 <= bounds[2] <= 64

    boot = wait_for(prompt, 'shell prompt', 90)
    if mode == 'bare-cad':
        move(-340, -275)
        move(340, 275)
        wait_for(lambda frame: row(frame, 1, 8).tobytes() == row(boot, 1, 8).tobytes(),
                 'shell caret after pointer movement')
    if mode in ('graphics', 'bare-graphics'):
        from test_rpi_graphics import check_graphics, check_games
        check_graphics(key, move, click, start, wait_for, row, boot)
        if mode == 'bare-graphics':
            check_games(key, start, wait_for)
        request('quit')
        return
    if mode in ('editor', 'bare-editor', 'apps', 'arc', 'create', 'replace', 'remove', 'model', 'libraries', 'dictionary',
                'large-dictionary', 'pascal', 'more', 'ped-cli'):
        def type_line(line):
            for char in line:
                key({' ': 'spc', '.': 'dot', '/': 'slash', '*': 'shift-8', '>': 'shift-dot',
                     '_': 'shift-minus', '-': 'minus', '=': 'equal', '+': 'shift-equal'}.get(
                    char, 'shift-' + char.lower() if char.isupper() else char))
            key('ret')

        def shell(frame, number):
            return row(frame, number).tobytes() == row(boot, 1).tobytes()

        if mode in ('pascal', 'more', 'ped-cli'):
            if mode == 'pascal':
                from test_rpi_pascal import COMMANDS
            elif mode == 'more':
                from test_rpi_more import COMMANDS, add_word, program_chip
            else:
                from test_rpi_ped import COMMANDS
            prefix = row(boot, 1, 4).tobytes()
            # These final regression commands must be refused before writing.
            # The disk checks verify that the original inputs are intact.
            rejected = {
                'pc.144.pas frame=rd disk=disk out=./disk > refused',
                'pkr.pas -q ./a.pkr > /log5',
                'cpm.250.pas image=clash > rejected',
            }
            for number, line in enumerate(COMMANDS, 2):
                type_line(line)
                if mode == 'more' and line.startswith('ex.pas '):
                    wait_for(lambda frame: row(frame, 23, 72).convert('L').histogram()[0] > 72*8*12,
                             'ex.pas status bar', 45)
                    events = ('right', 'a', 'ret', 'b', 'down', 'right', 'backspace',
                              'f3', 'c', 'f7', 'ctrl-e')
                    if line.endswith(' boundary'):
                        events = ('down', 'a', 'ctrl-e')
                    elif line.endswith(' spaces'):
                        events = ('right', 'a', 'ctrl-e')
                    elif line.endswith(' macroline'):
                        events = ('f2', 'shift-bracket_left', 'left', 'a', 'f2',
                                  'shift-bracket_right', 'x', 'left', 'f2', 'x', 'ctrl-e')
                    for name in events:
                        key(name)
                    wait_for(lambda frame: row(frame, 21, 4).tobytes() == prefix,
                             'ex.pas split and duplicate', 45)
                    continue
                if mode == 'more' and line.startswith('prom.'):
                    time.sleep(2)
                    program_chip(key)
                elif mode == 'more' and line.startswith('tl.'):
                    time.sleep(2)
                    key('y')
                elif mode == 'more' and line.endswith('> editlog'):
                    time.sleep(2)
                    add_word(key)
                if line in rejected:
                    # First eight cells of the shell diagnostic, "exshell:".
                    expected = '1ac7026801f9261b4e484591ef119b9c710e2fc043e128c91f00daab022b7286'
                    wait_for(lambda frame: hashlib.sha256(
                        row(frame, number, 8).convert('RGB').tobytes()).hexdigest() == expected,
                        'rejected ' + line, 60)
                    number += 1
                if mode == 'more' and line.endswith('> overbudget'):
                    # Only the 36 cells of "exshell: dictionary too largevvv.abc".
                    expected = '5d68d7f0525fa4560e60b799a00f1d4037e323e4765dfe19fd16c7b966015304'
                    wait_for(lambda frame: hashlib.sha256(
                        row(frame, number, 36).convert('RGB').tobytes()).hexdigest() == expected,
                        'dictionary too large', 60)
                    number += 1
                wait_for(lambda frame: row(frame, number, 4).tobytes() == prefix, line, 60)
        elif mode == 'large-dictionary':
            lines = ('abcsem.821.pas aaaaa > exact', 'abcfilter.823.pas *aaa > matches',
                     'crc.pas > table', 'xxx.pas > equations', 'parity.pas rom b=63',
                     'sort.283.pas sortin > quick', 'speed.747.pas 1 > speed747',
                     'speed.757.pas 2 > speed757', 'dry.pas > timing', 'piano.803.pas -h > phelp')
            for number, line in enumerate(lines, 2):
                type_line(line)
                wait_for(lambda frame: shell(frame, number), line, 60)
        elif mode == 'dictionary':
            # The stock root has no dictionary. Compare the diagnostic with
            # echo before changing to the directory populated by examples.
            message = 'Missing vvv.abc'
            type_line('echo ' + message)
            reference = wait_for(lambda frame: shell(frame, 3), 'dictionary diagnostic reference', 20)
            type_line('abcsem.821.pas aback')
            wait_for(lambda frame: shell(frame, 5) and
                     row(frame, 4, len(message)).tobytes() == row(reference, 2, len(message)).tobytes(),
                     'missing dictionary', 30)
            prefix = row(boot, 1, 4).tobytes()
            lines = ('cd /graph', 'abcfilter.820.pas AbAcK.word xyzzy > f820',
                     'abcsem.821.pas aback AbAcK > s821', 'abcfilter.823.pas AbAcK abac* > f823',
                     'abcsem.824.pas abac* xyzzy > s824', 'dry.291.pas > d291',
                     'dry.485.pas > d485', 'dry.451.pas > d451', 'dry.577.pas > d577')
            for number, line in enumerate(lines, 6):
                type_line(line)
                wait_for(lambda frame: row(frame, number, 4).tobytes() == prefix, line, 45)
        elif mode == 'libraries':
            # cd changes the prompt to "su /parts ! ". Match the stable prefix.
            prefix = row(boot, 1, 4).tobytes()
            lines = ('cd /parts', 'genlib.768.pas > g768', 'genlib.770.pas > g770',
                     'mv LIB lib770', 'genlib.772.pas > g772', 'mv LIB lib772',
                     'genlib.791.pas > g791', 'mv DIP20.pkg kept', 'genlib.791.pas > again',
                     'echo keep > LIB')
            for number, line in enumerate(lines, 2):
                type_line(line)
                wait_for(lambda frame: row(frame, number, 4).tobytes() == prefix, line, 45)
            # An existing PED library must stop the command with one diagnostic.
            type_line('genlib.770.pas > conflict')
            wait_for(lambda frame: row(frame, 13, 4).tobytes() == prefix, 'LIB collision', 45)
        elif mode == 'model':
            type_line('cremdl.pas -q strip p=4 s=2')
            wait_for(lambda frame: shell(frame, 3), 'cremdl.pas model creation', 45)
            type_line('set SYM=.')
            wait_for(lambda frame: shell(frame, 4), 'symbol path')
            type_line('sk.pas far > /sdtest')
            wait_for(lambda frame: shell(frame, 5), 'symbol listing across a page boundary', 45)
            type_line('examples')
            wait_for(lambda frame: shell(frame, 7), 'install examples', 60)
            type_line('echo edited > /graph/sr71.objg1')
            wait_for(lambda frame: shell(frame, 8), 'edit example', 30)
            type_line('rm /graph/paper.raw')
            wait_for(lambda frame: shell(frame, 9), 'remove example', 30)
            type_line('examples > /examplelog')
            wait_for(lambda frame: shell(frame, 10), 'restore missing example', 60)
            type_line('sort.283.pas +h sortin > /sortout')
            wait_for(lambda frame: shell(frame, 11), 'heap sort with user callbacks', 45)
            type_line('ex.pas gram')
            wait_for(lambda frame: row(frame, 23, 72).convert('L').histogram()[0] > 72*8*12,
                     'ex.pas status bar', 45)
            # Record "ab" in macro x, then play it once and save the file.
            for name in ('f2', 'shift-bracket_left', 'a', 'b', 'f2', 'shift-bracket_right',
                         'x', 'f2', 'x', 'ctrl-e'):
                key(name)
            wait_for(lambda frame: shell(frame, 21), 'ex.pas save and exit', 45)
            type_line('pedgd.832.pas > /roots')
            wait_for(lambda frame: shell(frame, 22), 'pedgd.832.pas table', 30)
            type_line('pedgd.832.pas -h > /rootshelp')
            wait_for(lambda frame: shell(frame, 23), 'pedgd.832.pas help', 30)
            # The stock card has no BIN entry for the unqualified stem.
            # A CLI launch would print 21 rows instead of one diagnostic.
            type_line('pedgd.832')
            wait_for(lambda frame: shell(frame, 25), 'pedgd.832 module lookup', 30)
            type_line('f.194.pas f.plf > /f194')
            wait_for(lambda frame: shell(frame, 26), 'f.194.pas font listing', 45)
            type_line('f.474.pas f.plf > /f474')
            wait_for(lambda frame: shell(frame, 27), 'f.474.pas font listing', 45)
            # Each malformed font must produce one diagnostic and no table.
            type_line('f.194.pas short.plf > /shortout')
            wait_for(lambda frame: shell(frame, 29), 'truncated PLF rejection', 30)
            type_line('f.474.pas bad.plf > /badout')
            wait_for(lambda frame: shell(frame, 31), 'invalid glyph HIGH rejection', 30)
        elif mode == 'create':
            type_line('echo original > /sdtest')
            wait_for(lambda frame: shell(frame, 2), 'XD1 file creation', 45)
            # Quit at the prompt, before the shell's final flush.
        elif mode in ('replace', 'remove'):
            value = 'original' if mode == 'replace' else 'new'
            type_line('echo ' + value)
            reference = wait_for(lambda frame: shell(frame, 3), 'reference text', 20)
            expected = row(reference, 2, len(value) + 1).tobytes()
            type_line('cat /sdtest')
            wait_for(lambda frame: shell(frame, 5) and
                     row(frame, 4, len(value) + 1).tobytes() == expected,
                     'XD1 content after reboot: ' + value, 30)
            type_line('echo new > /sdtest' if mode == 'replace' else 'rm /sdtest')
            wait_for(lambda frame: shell(frame, 6), 'XD1 file ' + mode, 45)
            # Match both words of "Excelsior stopped", including the success suffix.
            type_line('echo stopped')
            reference = wait_for(lambda frame: shell(frame, 8), 'exit reference', 20)
            prefix = row(boot, 0, 10).tobytes()
            suffix = row(reference, 7, 7).tobytes()
            type_line('exit')
            wait_for(lambda frame: row(frame, 9, 10).tobytes() == prefix and
                     row(frame, 9, 17).crop((80, 0, 136, 16)).tobytes() == suffix,
                     'Excelsior stopped', 45)
        elif mode == 'arc':
            type_line('ipecho.140.pas')
            wait_for(lambda frame: shell(frame, 2), 'offline echo completion', 45)
            type_line('exit')
            wait_for(lambda frame: row(frame, 3).tobytes() == row(boot, 0).tobytes(),
                     'volume flush and shell exit', 45)
        elif mode in ('editor', 'bare-editor'):
            # Compare the ink of "axb" to the shell's grey echo. On bare ARM
            # both green and white stand out on the green channel over black.
            def glyphs(frame, line, column=0, light=False, count=3):
                # The editor can underline the first cell with its cursor
                # on the bottom scanline. Compare only the ink of "axb".
                cells = row(frame, line, column+count)
                cells = cells.crop((column*8, 0, cells.width, cells.height - 1))
                if light:
                    return cells.getchannel('G').point(lambda value: 255 if value > 190 else 0).tobytes()
                return cells.convert('L').point(lambda value: 255 if value < 190 else 0).tobytes()

            def colours(area):
                return {colour for _, colour in area.getcolors()}

            bare = mode == 'bare-editor'
            # The bare console has a four-pixel border and a bottom status line.
            status = (boot.height - 8) // 16 - 1 if bare else 23
            prompt_line = status if bare else 24
            black, white, green = (0, 0, 0), (255, 255, 255), (0, 255, 0)
            type_line('echo axb')
            reference = wait_for(lambda frame: shell(frame, 3), 'reference text', 20)
            expected = glyphs(reference, 2)
            type_line('wm.789.pas axb')
            wait_for(lambda frame: glyphs(frame, status, light=bare) == expected, 'WordMaker create prompt', 45)
            for name in ('y', 'a', 'b', 'left', 'x'):
                key(name)
            if bare:
                document = wait_for(lambda frame: glyphs(frame, 8, light=True) == expected,
                                    'WordMaker text under the main menu', 20)
                # The cursor rests on the third character after insertion.
                assert colours(row(document, 8, 2)) == {black, green}, 'WordMaker text colours'
                title = row(document, 0, 76)
                assert colours(title) == {black, white}, 'WordMaker menu colours'
                assert colours(row(document, status, 76)) == {black, white}, 'WordMaker status'
                key('ctrl-j')
                wait_for(lambda frame: glyphs(frame, 0, light=True) == expected, 'WordMaker hide menu')
                key('ctrl-j')
                wait_for(lambda frame: row(frame, 0, 76) == title and glyphs(frame, 8, light=True) == expected,
                         'WordMaker restore menu')
                for prefix in ('ctrl-q', 'ctrl-k', 'ctrl-backslash'):
                    key(prefix)
                    wait_for(lambda frame: row(frame, 0, 76) != title and
                             colours(row(frame, 0, 76)) == {black, white}, 'WordMaker ' + prefix + ' menu')
                    key('spc')
                    wait_for(lambda frame: row(frame, 0, 76) == title, 'WordMaker main menu')
            key('ctrl-k')
            key('x')
            wait_for(lambda frame: shell(frame, prompt_line) and glyphs(frame, 8, light=bare) == expected,
                     'edited text and exit', 60)
            type_line('wm.789.pas axb')
            wait_for(lambda frame: not shell(frame, prompt_line) and glyphs(frame, 8, light=bare) == expected,
                     'WordMaker reopened text', 45)
            key('ctrl-k')
            key('x')
            wait_for(lambda frame: shell(frame, prompt_line), 'second WordMaker exit', 60)
            if bare:
                # The two 49-column windows share a one-cell gutter. Sample
                # unused cells away from the mouse and the selection marks.
                def paper(frame, col, line):
                    return frame.getpixel((4 + col*8, 4 + line*16))

                blue, red, yellow = (0, 0, 255), (255, 0, 0), (255, 255, 0)
                # Work on the manual in memory only. Ctrl+Q X moves to the
                # last visible line. Both ends of the line must fit at once.
                columns = (boot.width - 8) // 8
                last_tab = (columns - 5) // 8
                type_line('wm.789.pas /graph/wm.doc')
                wait_for(lambda frame: row(frame, 0, 76) == title and
                         colours(row(frame, status, 76)) == {black, white}, 'WordMaker manual', 45)
                for menu in (True, False):
                    if not menu:
                        key('ctrl-j')
                    for name in ('ctrl-q', 'x', 'home', 'a', 'x', 'b'):
                        key(name)
                    for _ in range(last_tab):
                        key('tab')
                    for name in ('a', 'x', 'b'):
                        key(name)
                    wait_for(lambda frame: glyphs(frame, status-1, light=True) == expected and
                             glyphs(frame, status-1, last_tab*8, light=True) == expected and
                             colours(row(frame, status, 76)) == {black, white},
                             'WordMaker last text row ' + ('with menu' if menu else 'without menu'), 20)
                for name in ('ctrl-k', 'q', 'y'):
                    key(name)
                wait_for(lambda frame: shell(frame, status), 'WordMaker discard manual edits', 45)

                # The prompt stays on the bottom row as the console scrolls.
                # Require the old prompt on the echoed command line as well.
                type_line('mkdir kctest')
                wait_for(lambda frame: shell(frame, status-1) and shell(frame, status), 'KC test directory', 20)
                type_line('cd kctest')
                wait_for(lambda frame: shell(frame, status-1) and not shell(frame, status) and
                         row(frame, status, 4) == row(boot, 1, 4), 'KC working directory', 20)
                type_line('wm.789.pas sample')
                wait_for(lambda frame: colours(row(frame, status, 6)) == {black, white},
                         'WordMaker sample prompt', 45)
                for name in ('y', 'a', 'x', 'b', 'ret', 'a', 'x', 'b', 'ctrl-k', 'x'):
                    key(name)
                wait_for(lambda frame: row(frame, status, 4) == row(boot, 1, 4), 'KC sample file', 45)
                type_line('kc.279.pas')
                panels = wait_for(lambda frame: paper(frame, 20, 2) == red and
                                  paper(frame, 70, 2) == blue and paper(frame, 70, 32) == blue,
                                  'Kronos Commander side-by-side panels', 30)
                for col in (0, 48, 50, 98):
                    edge = panels.crop((4+col*8, 36, 12+col*8, 52))
                    assert colours(edge) == {black, white}, 'KC vertical frame'
                assert paper(panels, 49, 2) == black
                assert paper(panels, 20, 3) == blue
                key('down')
                wait_for(lambda frame: paper(frame, 20, 3) == red, 'KC select sample')
                key('3')
                viewer = wait_for(lambda frame: paper(frame, 70, 32) == blue and
                                  glyphs(frame, 0, light=True) == expected and
                                  glyphs(frame, 1, light=True) == expected, 'KC view sample on blue', 15)
                assert colours(row(viewer, 0, 3)) == {blue, white}, 'KC viewer colours'
                key('spc')
                wait_for(lambda frame: paper(frame, 20, 3) == red and paper(frame, 70, 32) == blue,
                         'KC return from viewer', 15)
                key('9')
                wait_for(lambda frame: paper(frame, 2, 0) == yellow and paper(frame, 2, 2) == red,
                         'KC Left menu')
                key('right')
                wait_for(lambda frame: paper(frame, 16, 0) == yellow and paper(frame, 2, 0) == black,
                         'KC Files menu')
                key('esc')
                wait_for(lambda frame: row(frame, 0, 75) == row(panels, 0, 75) and paper(frame, 20, 3) == red,
                         'KC close menu and keep selection')
                key('4')
                wait_for(lambda frame: glyphs(frame, 0) == expected and
                         row(frame, 23, 72).convert('L').histogram()[0] > 72*8*12,
                         'KC edit sample in ex.pas', 45)
                key('a')
                key('ret')
                key('ctrl-e')
                wait_for(lambda frame: paper(frame, 20, 3) == red and paper(frame, 70, 32) == blue,
                         'KC return from ex.pas', 45)
                key('3')
                first_letter = glyphs(reference, 2, count=1)
                wait_for(lambda frame: glyphs(frame, 0, light=True, count=1) == first_letter and
                         row(frame, 0, 3).crop((8, 0, 24, 16)).getcolors() == [(256, blue)] and
                         glyphs(frame, 1, light=True) == expected and
                         glyphs(frame, 2, light=True) == expected,
                         'KC saved sample in viewer', 15)
                key('spc')
                wait_for(lambda frame: paper(frame, 20, 3) == red, 'KC return to selected file')
                key('tab')
                switched = wait_for(lambda frame: paper(frame, 20, 2) == blue and paper(frame, 70, 2) == red,
                                    'KC switch to right panel')
                key('7')
                type_line('axb')
                key('end')
                wait_for(lambda frame: paper(frame, 70, 4) == red and paper(frame, 20, 4) == blue,
                         'KC select new directory on the right', 15)
                key('ret')
                wait_for(lambda frame: paper(frame, 70, 2) == red and
                         frame.crop((20, 20, 300, 36)) == switched.crop((20, 20, 300, 36)) and
                         glyphs(frame, 1, 60) == expected,
                         'KC open directory on the right', 15)
                # Save the active side on the private card and check both
                # normal startup and the original -p override.
                for name in ('9', 'right', 'right', 'right', 'down', 'ret'):
                    key(name)
                wait_for(lambda frame: colours(row(frame, 35, 11)) == {black, white}, 'KC save setup', 15)
                key('spc')
                key('0')
                key('ret')
                wait_for(lambda frame: row(frame, 0, 4) == row(boot, 1, 4), 'KC exit after save', 20)
                type_line('kc.279.pas')
                wait_for(lambda frame: paper(frame, 70, 2) == red and paper(frame, 20, 2) == blue,
                         'KC restored active side', 30)
                key('0')
                key('ret')
                wait_for(lambda frame: row(frame, 0, 4) == row(boot, 1, 4), 'KC exit with setup', 20)
                type_line('kc.279.pas -p')
                wait_for(lambda frame: paper(frame, 20, 2) == red and paper(frame, 70, 2) == blue,
                         'KC default side with -p', 30)
                key('0')
                key('ret')
                wait_for(lambda frame: row(frame, 0, 4) == row(boot, 1, 4), 'KC exit', 20)
                type_line('pwd')
                wait_for(lambda frame: row(frame, 2, 4) == row(boot, 1, 4) and
                         row(frame, 1, 7) == row(frame, 0, 10).crop((3*8, 0, 10*8, 16)),
                         'working directory and console colours after KC', 15)
        else:
            type_line('echo Hello World')
            reference = wait_for(lambda frame: shell(frame, 3), 'reference text', 20)
            type_line('hello.pas')
            wait_for(lambda frame: shell(frame, 5) and
                     row(frame, 4, 11).tobytes() == row(reference, 2, 11).tobytes(),
                     'hello.pas output', 30)
            type_line('find.177.pas /sys/os/osF*')

            def matches(frame):
                # The four osFiles and osFileSystem paths start with the typed prefix.
                prefix = row(frame, 5, 31).crop((20 * 8, 0, 31 * 8, 16)).tobytes()
                return shell(frame, 10) and all(row(frame, n, 11).tobytes() == prefix
                                                for n in range(6, 10))

            wait_for(matches, 'four matching source files', 45)
            if mode == 'apps':
                type_line('heap_tst.pas num=6 str=Hi test')

                def argument_output(frame):
                    if not shell(frame, 14):
                        return False
                    line = row(frame, 10, 37)
                    return all(row(frame, n, len(word)).tobytes() == line.crop(
                        (start*8, 0, (start+len(word))*8, 16)).tobytes()
                        for n, word, start in ((11, 'num=6', 20), (12, 'str=Hi', 26), (13, 'test', 33)))

                wait_for(argument_output, 'heap_tst.pas argument parsing', 25)
                type_line('apps.pas hello.pas')
                wait_for(lambda frame: shell(frame, 16) and
                         row(frame, 15, 9).tobytes() == row(frame, 14, 25).crop(
                             (16*8, 0, 25*8, 16)).tobytes(), 'apps.pas filter', 25)
                type_line('stat.pas')
                statistics = wait_for(lambda frame: shell(frame, 19), 'stat.pas volume usage', 25)
                type_line('echo Max')
                wait_for(lambda frame: shell(frame, 21) and all(
                    row(statistics, n, 3).tobytes() == row(frame, 20, 3).tobytes()
                    for n in (17, 18)), 'stat.pas block and inode counters', 20)
                type_line('vobj.pas')
                wait_for(lambda frame: shell(frame, 23) and
                         row(frame, 22, 4).tobytes() == row(frame, 21, 11).crop(
                             (7*8, 0, 11*8, 16)).tobytes(),
                         'vobj.pas usage', 25)
                # Compare the computed expression with the text after the
                # program name. The calculator replaces an old answer at '='.
                type_line('excal.pas 7*8 = 56')
                wait_for(lambda frame: shell(frame, 25) and
                         row(frame, 24, 8).tobytes() == row(frame, 23, 25).crop(
                             (17*8, 0, 25*8, 16)).tobytes(),
                         'excal.pas multiplication', 25)
        request('quit')
        return
    if mode in ('cad', 'bare-cad'):
        def leave():
            if mode == 'cad':
                key('f12')
                return
            # Queue several HID reports together before returning to the shell.
            request('input-send-event', events=[
                dict(type='key', data=dict(down=down, key=dict(type='qcode', data=name)))
                for name in ('f12', 'x', 'y') for down in (True, False)])

        line = check_cad(key, click, start, wait_for, reopen, leave)
        wait_for(lambda frame: row(frame, 3).tobytes() == row(boot, 1).tobytes(),
                 'shell prompt after F12', 15)
        for name in ('p', 'w', 'd', 'ret'):
            key(name)
        wait_for(lambda frame: row(frame, 4, 1).tobytes() == row(boot, 1).crop(
            (24, 0, 32, 16)).tobytes() and row(frame, 5).tobytes() == row(boot, 1).tobytes(),
            'pwd after bCad')
        request('quit')
        return line
    # Resume the same VM and verify that both USB devices still deliver events.
    request('stop')
    if request('query-status')['running']:
        raise AssertionError('QEMU did not pause')
    time.sleep(0.25)
    request('cont')
    for name in ('p', 'w', 'x', 'backspace', 'd', 'ret'):
        key(name)
    # Compare the printed slash with the slash in "su / ! ". Skip the blinking caret.
    slash = row(boot, 1).crop((24, 0, 32, 16))
    wait_for(lambda frame: row(frame, 2, 1).tobytes() == slash.tobytes()
             and row(frame, 3).tobytes() == row(boot, 1).tobytes(), 'pwd output')
    request('input-send-event', events=[
        dict(type='rel', data=dict(axis=axis, value=value))
        for axis, value in [('x', 90), ('y', 60)]])
    area = (360, 260, 550, 420)
    moved = wait_for(lambda frame: ImageChops.difference(
        frame.crop(area), boot.crop(area)).getbbox(), 'pointer movement')
    button(True)
    wait_for(lambda frame: ImageChops.difference(
        frame.crop(area), moved.crop(area)).getbbox(), 'mouse button press')
    button(False)
    wait_for(lambda frame: frame.crop(area).tobytes() == moved.crop(area).tobytes(),
             'mouse button release')
    request('quit')


def run(command, mode, reopen):
    with tempfile.TemporaryDirectory() as tmp:
        with subprocess.Popen(command, cwd=tmp, stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                              text=True, encoding='utf-8',
                              creationflags=getattr(subprocess, 'CREATE_NO_WINDOW', 0)) as process:
            watchdog = Timer(120 if mode == 'gui' else 300, process.kill)
            watchdog.start()
            try:
                result = check_gui(process, Path(tmp) / 'screen.ppm', mode, reopen)
                process.wait(timeout=5)
                if process.returncode:
                    raise subprocess.CalledProcessError(process.returncode, command)
                return result
            finally:
                watchdog.cancel()
                if process.poll() is None:
                    process.kill()


def font_listing(font):
    from testfonts import strokes

    glyphs, _ = strokes(font)
    descriptors = []
    data = []
    # MAIN starts with width, height and 256 pairs of word offsets and HIGHs.
    for glyph in glyphs:
        descriptors.extend((514 + len(data) if glyph else 0x7fffff80, len(glyph) - 1))
        data.extend(glyph)

    def rows(words):
        return ''.join(('\n  ' if i % 7 == 0 else '') + f'0{word & 0xffffffff:08X}h,'
                       for i, word in enumerate(words))

    return ('CONST MAIN = ARRAY OF INTEGER {' + rows((16, 24)) + rows(descriptors)
            + rows(data)).encode('ascii')


def large_dictionary():
    # Keep index and text on separate pages of the right-linked tree.
    from itertools import islice, product
    count = 20000
    nodes = bytearray()
    strings = bytearray()
    for i, letters in enumerate(islice(product(b'abcdefghijklmnopqrstuvwxyz', repeat=5), count)):
        right = (i+1)*7 if i+1<count else 0
        key = count*7 + len(strings)//4
        nodes.extend(struct.pack('<7I', 0, right, key, 2, key+2, 1, 0))
        strings.extend(struct.pack('<8s4s', bytes(letters), b'x'))
    return nodes + strings


def check_dictionary(volume, directory):
    import mkxd
    files = {name: volume.read_file(volume.inode(ino))
             for name, ino, kind in volume.read_dir(volume.inode(directory)) if kind & mkxd.D_FILE
             and name in ('vvv.abc', 'f820', 's821', 'f823', 's824', 'd291', 'd485', 'd451', 'd577')}
    source = Path(__file__).resolve().parents[2] / 'src/users/eugene/abc_new/vvv.abc'
    assert files['vvv.abc'] == source.read_bytes()
    aback = 'aback = назад; сзади; задом; taken __ пораженный, смущенный, захваченный врасплох\n'
    assert files['f820'] == (aback + 'word = слово\nxyzzy: ?\n').encode('utf-8')
    assert files['s821'] == (aback + 'AbAcK: ?\n').encode('utf-8')
    assert files['f823'] == (aback * 2).encode('utf-8')
    assert files['s824'] == (aback + 'xyzzy: ?\n').encode('utf-8')

    # Only the timings and throughput vary with the speed of the emulator.
    for slot in (291, 485):
        assert re.fullmatch(rb'Please, wait about 60 seconds\nDhrystone time for 50000 passes = '
                            rb'[0-9]+ secs\nThis machine benchmarks at [1-9][0-9]* dhrystones/second\n',
                            files[f'd{slot}']), files[f'd{slot}']
    check_dry_guest(files['d451'])
    assert re.fullmatch(rb'begin\nThis machine benchmarks at [1-9][0-9]* drystones/second\.\n',
                        files['d577']), files['d577']


def check_dry_guest(report):
    assert re.fullmatch(rb'Drystone time for 100000 passes = [0-9]+\.[0-9]{2}\n'
                        rb'This machine benchmarks at [1-9][0-9]* drystones/second \n', report), report


def check_libraries(volume, directory):
    import mkxd
    files = {name: volume.read_file(volume.inode(ino))
             for name, ino, kind in volume.read_dir(volume.inode(directory)) if kind & mkxd.D_FILE}
    counts = (8, 14, 16, 20, 24, 28, 40)
    listing = ''.join(f'DIP{n}\n' for n in counts).encode('ascii')
    # The PED file uses sequential type IDs and zero-padded 16-byte names.
    model = bytearray(struct.pack('<i16s5i', 334, b'lib', 0, 0, 0, 145, len(counts)))
    for index, n in enumerate(counts, 1):
        half = n // 2
        height = 288 if n < 24 else 576
        model.extend(struct.pack('<i16s6i', 5*n+10, f'DIP{n}'.encode('ascii'), index,
                                 (half-1)*96, height, 0, 0, n))
        for pin in range(n):
            x = min(pin, n-1-pin)*96
            model.extend(struct.pack('<4i', x, 0 if pin < half else height, 4, 0))
    model.extend(struct.pack('<4i', 789, 0, 666, 0))
    for slot, name in [(768, 'LIB.pcb'), (770, 'lib770'), (772, 'lib772')]:
        assert files[f'g{slot}'] == listing, slot
        assert files[name] == model, name
    assert files['LIB'] == b'keep\n'
    assert 'conflict' not in files

    archive = Path(__file__).resolve().parents[2] / 'src/users/leo/pwb'
    packages = {path.stem.upper()+'.pkg': path.read_bytes() for path in archive.glob('*.pkg')}
    assert len(packages) == 21
    assert files['kept'] == b'keep\n'
    assert files['g791'] == files['again']
    names = ('SIP8 SNP59 DIP8 DIP14 DIP16 DIP18 DIP20 DIP24 DIP28 DIP40 SIP10 PLN42 PLN48 '
             'MLT125 STR3 PIN RH STR32 DIP64 CON6 DIP18W')
    assert files['g791'] == b'\r\n'.join(names.encode('ascii').split()) + b'\r\n'
    for name, data in packages.items():
        assert files[name] == data, name


def check_write(command, card, bare=False):
    sys.path.insert(0, str(Path(__file__).resolve().parents[3] / 'tools'))
    import mkxd

    # Use the original XD1 boundaries for every check, even if a write corrupts the MBR.
    with card.open('rb') as image:
        mbr = image.read(512)
        kind, start, count = struct.unpack_from('<B3xII', mbr, 466)
        if mbr[510:] != b'\x55\xaa' or kind != 0xda or start != 133120 or not count:
            raise ValueError('Unexpected XD1 layout in SD template')
        first, end = start * 512, (start + count) * 512
        if end > card.stat().st_size:
            raise ValueError('XD1 exceeds SD template')

    def inspect(name='sdtest'):
        with card.open('rb') as image:
            outside = hashlib.sha256(image.read(first))
            volume = mkxd.Volume(image.read(end - first))
            outside.update(image.read())
        number = 0
        for part in name.split('/'):
            files = {key: inode for key, inode, _ in volume.read_dir(volume.inode(number))}
            if part not in files:
                return outside.digest(), None
            number = files[part]
        data = volume.read_file(volume.inode(number))
        return outside.digest(), data

    baseline, existing = inspect()
    if existing is not None:
        raise AssertionError('/sdtest already exists on the template')
    for mode, expected in [('create', b'original\n'), ('replace', b'new\n'), ('remove', None)]:
        run(command, mode, False)
        outside, data = inspect()
        if outside != baseline:
            raise AssertionError(f'Write outside XD1 after {mode}')
        if data != expected:
            raise AssertionError(f'XD1 after {mode}: expected {expected!r}, got {data!r}')
    if bare:
        # The launcher gives this test a disposable copy of the SD card.
        if inspect('vvv.abc')[1] is not None:
            raise AssertionError('/vvv.abc already exists on the template')
        if inspect('parts')[1] is not None:
            raise AssertionError('/parts already exists on the template')
        if inspect('strip.mdl')[1] is not None:
            raise AssertionError('/strip.mdl already exists on the template')
        if inspect('examplelog')[1] is not None:
            raise AssertionError('/examplelog already exists on the template')
        font = (Path(__file__).resolve().parents[2] / 'src/users/bCad/bcmain.plf').read_bytes()
        fonts = {'f.plf': font, 'short.plf': font[:-1],
                 'bad.plf': font[:8] + struct.pack('<i', -2) + font[12:]}
        # The module header starts four bytes beyond the first 64 KiB read.
        with card.open('r+b') as image:
            image.seek(first)
            volume = mkxd.Volume(image.read(end - first))
            entries = volume.read_dir(volume.inode(0))
            for name, _, _ in entries:
                if name in fonts or name in ('far.sym', 'sortin', 'sortout', 'gram', 'roots',
                                             'rootshelp', 'f194', 'f474', 'shortout', 'badout'):
                    raise AssertionError(f'/{name} already exists on the template')
            data = (struct.pack('<6I', 0x4d5953ff, 5, 65540, 0, 0, 99) + bytes(65540-24)
                    + b'\x50Sample\0MX\0\x80\x00\x88' + struct.pack('<ii', 0, 42) + b'\xfd')
            inode = volume.store_file(data, 0, 0)
            # A 256-byte record fills BIO.getstr. The following LF then
            # starts an empty record. Keep the 129-byte output boundary too.
            source = volume.store_file(b'z\nm\na\nm\nA\n  ' + b'x'*129 + b'\n' + b'z'*256 + b'\n', 0, 0)
            document = volume.store_file(b'z\nm\na\nm\nA\n', 0, 0)
            entries.extend((name, volume.store_file(data, 0, 0), mkxd.D_FILE)
                           for name, data in fonts.items())
            parts = volume.alloc_inode()
            volume.write_dir(parts, [('..', 0, mkxd.D_DIR | mkxd.D_HIDDEN),
                                     ('DIP20.pkg', volume.store_file(b'keep\n', 0, 0), mkxd.D_FILE)], 0, 0)
            volume.write_dir(0, entries + [('parts', parts, mkxd.D_DIR),
                                           ('far.sym', inode, mkxd.D_FILE),
                                           ('gram', document, mkxd.D_FILE),
                                           ('sortin', source, mkxd.D_FILE)], 0, 0)
            image.seek(first)
            image.write(volume.data)
        run(command, 'model', False)
        # The original %10g drops trailing zeroes after truncating to hundredths.
        expected = ''.join(f'{i:4d} {isqrt(i):4d} {isqrt(i * 10000) / 100:10g}\n'
                           for i in range(21)).encode('ascii')
        assert inspect('roots')[1] == expected
        assert inspect('rootshelp')[1] == b'usage: pedgd.832.pas  Compare integer and real square roots.\n'
        print('RPi 1 pedgd.832.pas: square roots and help OK')
        listing = font_listing(font)
        assert inspect('f194')[1] == listing
        assert inspect('f474')[1] == listing
        assert inspect('shortout')[1] in (None, b'')
        assert inspect('badout')[1] in (None, b'')
        print('RPi 1 f.194.pas and f.474.pas: font listings and invalid PLF rejection OK')
        assert inspect('gram')[1] == b'ababz\nm\na\nm\nA\n'
        print('RPi 1 ex.pas: record, replay and save on XD1 OK')
        sorted_text = b'\nA\na\nm\nm\n' + b'x'*129 + b'\nz\n' + b'z'*256 + b'\n'
        assert inspect('sortout') == (baseline, sorted_text)
        assert inspect('examplelog')[1] == b'Examples ready. Use cd /graph\n'
        assert inspect('graph/sr71.objg1')[1] == b'edited\n'
        assert inspect('graph/paper.raw')[1] == bytes(3 * 360 * 60) + (
            bytes([1]) * 60 + bytes(3 * 60) + bytes([16]) * 60 + bytes(3 * 60)) * 45
        print('RPi 1 examples: missing resource restored and user changes preserved')
        listing = inspect('sdtest')[1]
        if not listing or b'DEFINITION MODULE Sample;' not in listing:
            raise AssertionError(f'Unexpected sk.pas listing: {listing!r}')
        outside, model = inspect('strip.mdl')
        if outside != baseline or not model or len(model) % 4:
            raise AssertionError('Invalid cremdl.pas write or partition bounds')
        words = struct.unpack(f'<{len(model)//4}i', model)
        assert words[:2] == (22, 5)
        root = words[2]
        assert 0 <= root <= len(words)-5
        for i in range(4):
            pins = words[root+4]
            assert 0 <= pins <= len(words)-5
            index = words[pins+1+i]
            assert 0 < index < 5
            start = words[2+index]
            assert 0 <= start <= len(words)-6
            assert words[start:start+6] == (index*256+2, -1, i, 0, 96*i, 0)
        print('RPi 1 cremdl.pas: four pins on XD1 OK')
        for mode in ('libraries', 'dictionary'):
            run(command, mode, False)
            with card.open('rb') as image:
                outside = hashlib.sha256(image.read(first))
                volume = mkxd.Volume(image.read(end - first))
                outside.update(image.read())
            assert outside.digest() == baseline
            if mode == 'libraries':
                check_libraries(volume, parts)
                print('RPi 1 genlib: three PED libraries, 21 PWB packages and existing files OK')
            else:
                graph = next(ino for name, ino, _ in volume.read_dir(volume.inode(0)) if name == 'graph')
                check_dictionary(volume, graph)
                print('RPi 1 abcfilter, abcsem and dry: dictionary lookups and benchmarks OK')
        # Add the second dictionary only after testing the missing file in /.
        entries = volume.read_dir(volume.inode(0))
        reserved = {'vvv.abc', 'exact', 'matches', 'rom', 'table', 'equations', 'quick',
                    'speed747', 'speed757', 'timing', 'phelp'}
        assert reserved.isdisjoint(name for name, _, _ in entries)
        words = large_dictionary()
        entries.append(('vvv.abc', volume.store_file(words, 0, 0), mkxd.D_FILE))
        # Two even words, one odd word, then a suffix beyond the 32 KiB ROM limit.
        rom = bytes(8)+bytes([1])+bytes(7)+bytes([3])+bytes(7)+bytes(32768-24)+b'trail123abc'
        entries.append(('rom', volume.store_file(rom, 0, 0), mkxd.D_FILE))
        volume.write_dir(0, entries, 0, 0)
        with card.open('r+b') as image:
            image.seek(first)
            image.write(volume.data)
        run(command, 'large-dictionary', False)
        assert inspect('exact') == (baseline, b'aaaaa = x\n')
        matches = b''.join(b'a%caaa = x\n' % ch for ch in b"ab")
        assert inspect('matches') == (baseline, matches)
        assert inspect('vvv.abc') == (baseline, words)
        assert inspect('graph/vvv.abc')[1] == (Path(__file__).resolve().parents[2] /
                                               'src/users/eugene/abc_new/vvv.abc').read_bytes()
        print('RPi 1 dictionary: 20000 entries, exact lookup and two suffix matches OK')
        # Use the original table shipped after the end of the source module.
        source = Path(__file__).resolve().parents[2] / 'src/users/eugene/myio/crc.m'
        table = source.read_text(encoding='utf-8').split('END crc.')[1].strip().splitlines()
        assert len(table) == 17 and inspect('table') == (baseline, ('\n'.join(table)+'\n').encode('ascii'))
        assert inspect('equations') == (baseline, (
            b'P1=(-     2x^2+     2x)P1+(x^2)P11\n'
            b'P11=(-     3x^4+    10x^3-    11x^2+     4x)P1+(     2x^4-     6x^3+     4x^2)P11+'
            b'(x^4-     2x^3+x^2)P101+(-x^4+     2x^3)P111\n231 allocations\n'))
        expected = bytearray(rom)
        for i in range(7, 32768, 8):
            if i != 15:
                expected[i] = 128
        assert inspect('rom') == (baseline, expected)
        assert inspect('quick') == (baseline, sorted_text)
        for name in ('speed747', 'speed757'):
            assert inspect(name) == (baseline, b'')
        check_dry_guest(inspect('timing')[1])
        assert inspect('phelp') == (baseline, b'usage: piano.803.pas [arguments]  F12 exits\n')
        print('RPi 1 crc, xxx, parity, sort, both Speed variants, dry and Piano help OK')

        # Start from the guest's latest filesystem, including the previous reboot.
        import test_rpi_pascal
        import test_rpi_more
        import test_rpi_ped

        for mode, suite in (('pascal', test_rpi_pascal), ('more', test_rpi_more), ('ped-cli', test_rpi_ped)):
            with card.open('r+b') as image:
                image.seek(first)
                volume = mkxd.Volume(image.read(end - first))
                originals = suite.prepare(volume)
                image.seek(first)
                image.write(volume.data)
            run(command, mode, False)
            with card.open('rb') as image:
                outside = hashlib.sha256(image.read(first))
                volume = mkxd.Volume(image.read(end - first))
                outside.update(image.read())
            assert outside.digest() == baseline
            suite.check(volume, originals)
            print(f'RPi 1 {mode}: listings and output files OK')
    print('RPi 1 XD1: create, reboot, overwrite, reboot, delete and partition bounds OK')


if __name__ == '__main__':
    mode = sys.argv[1][2:] if sys.argv[1] in ('--cad', '--bare-cad', '--graphics', '--bare-graphics', '--editor', '--bare-editor', '--apps', '--write', '--bare-write') else 'gui'
    args = sys.argv[2:] if mode != 'gui' else sys.argv[1:]
    if mode in ('write', 'bare-write', 'bare-graphics'):
        card = Path(args[0])
        args = args[1:]
    command = [str(Path(args[0]).resolve()), *args[1:], '-qmp', 'stdio']
    if mode in ('write', 'bare-write'):
        check_write(command, card, mode == 'bare-write')
        sys.exit(0)
    line = run(command, mode, False)
    if mode == 'bare-graphics':
        from test_rpi_graphics import check_scores
        check_scores(card)
    elif mode in ('cad', 'bare-cad'):
        # Reopen the drawing in a new VM with the same private SD card.
        run(command, mode, line)
        print('RPi 1 bCad: draw, save, reopen after reboot, F12 and pwd OK')
    elif mode == 'gui':
        print('RPi 1 GUI: pwd, pointer movement and left button OK')
    else:
        print(f'RPi 1 {mode} OK')

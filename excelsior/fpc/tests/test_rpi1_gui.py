"""Exercise the Windows launcher through a private QMP pipe. Requires Pillow."""
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import time
from threading import Timer

from PIL import Image, ImageChops


def check_cad(key, click, wait_for, reopen):
    def drawing(frame):
        area = frame.crop((272, 161, 308, 178))
        return (36, (0, 85, 0)) in area.getcolors(36 * 17)

    for name in ('b', 'c', 'a', 'd', 'ret'):
        key(name)
    # Ultibo centres the 480 x 360 desktop on an 800 x 600 display.
    # The red arrow appears after the editor has initialized its desktop.
    wait_for(lambda frame: frame.getpixel((230, 124)) == (170, 170, 170)
             and any(rgb == (170, 0, 0) for _, rgb in frame.crop(
                 (400, 300, 416, 316)).getcolors(256)), 'bCad menu and cursor', 90)
    time.sleep(1)
    # As in testbcad.py, menu selections reposition the guest cursor.
    if reopen:
        click(-42, -170)  # Files
        click(-17, -27)   # Read
        for name in ('end', 'up', 'ret', 'esc'):
            key(name)
        wait_for(drawing, 'line restored from the SD card', 20)
    else:
        click(-170, -170)  # Picture
        click(-16, -53)    # Line
        click(-40, 50)
        click(35, -15)
        key('esc')
        key('esc')
        wait_for(drawing, '36 green pixels in the drawing')
        click(108, -32)   # Files
        click(-17, -44)   # Save
        for name in ('end', 'ret', 't', 'ret'):
            key(name)
        time.sleep(2)
    key('f12')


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

    def wait_for(predicate, description, timeout=5):
        deadline = time.monotonic() + timeout
        while time.monotonic() < deadline:
            frame = snapshot()
            if predicate(frame):
                return frame
            time.sleep(1 if timeout > 5 else 0.25)
        frame.save(Path(__file__).resolve().parents[1] / 'build' / 'rpi1' / 'failure.png')
        raise AssertionError('No ' + description + ', see build/rpi1/failure.png')

    def key(name):
        request('human-monitor-command', **{'command-line': 'sendkey ' + name})
        time.sleep(0.25)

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
    if mode == 'graphics':
        from test_rpi_graphics import check_graphics
        check_graphics(key, move, click, wait_for, row, boot)
        request('quit')
        return
    if mode in ('editor', 'apps', 'arc'):
        def type_line(line):
            for char in line:
                key({' ': 'spc', '.': 'dot', '/': 'slash', '*': 'shift-8'}.get(
                    char, 'shift-' + char.lower() if char.isupper() else char))
            key('ret')

        def shell(frame, number):
            return row(frame, number).tobytes() == row(boot, 1).tobytes()

        if mode == 'arc':
            type_line('ipecho.140.pas')
            wait_for(lambda frame: shell(frame, 2), 'offline echo completion', 45)
            type_line('exit')
            wait_for(lambda frame: row(frame, 3).tobytes() == row(boot, 0).tobytes(),
                     'volume flush and shell exit', 45)
        elif mode == 'editor':
            # Use a new document in the private XD overlay. WordMaker uses
            # green text. Compare its glyphs to the shell's grey echo.
            def glyphs(frame, line):
                return row(frame, line, 3).convert('L').point(
                    lambda value: 255 if value < 190 else 0).tobytes()

            type_line('echo axb')
            reference = wait_for(lambda frame: shell(frame, 3), 'reference text', 20)
            expected = glyphs(reference, 2)
            type_line('wm.789.pas axb')
            wait_for(lambda frame: glyphs(frame, 23) == expected, 'WordMaker create prompt', 45)
            for name in ('y', 'a', 'b', 'left', 'x', 'ctrl-k', 'x'):
                key(name)
            wait_for(lambda frame: shell(frame, 24) and glyphs(frame, 8) == expected,
                     'edited text and exit', 60)
            type_line('wm.789.pas axb')
            wait_for(lambda frame: not shell(frame, 24) and glyphs(frame, 8) == expected,
                     'WordMaker reopened text', 45)
            key('ctrl-k')
            key('x')
            wait_for(lambda frame: shell(frame, 24), 'second WordMaker exit', 60)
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
        request('quit')
        return
    if mode == 'cad':
        check_cad(key, click, wait_for, reopen)
        wait_for(lambda frame: row(frame, 3).tobytes() == row(boot, 1).tobytes(),
                 'shell prompt after F12', 15)
        for name in ('p', 'w', 'd', 'ret'):
            key(name)
        wait_for(lambda frame: row(frame, 4, 1).tobytes() == row(boot, 1).crop(
            (24, 0, 32, 16)).tobytes() and row(frame, 5).tobytes() == row(boot, 1).tobytes(),
            'pwd after bCad')
        request('quit')
        return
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
                check_gui(process, Path(tmp) / 'screen.ppm', mode, reopen)
                process.wait(timeout=5)
                if process.returncode:
                    raise subprocess.CalledProcessError(process.returncode, command)
            finally:
                watchdog.cancel()
                if process.poll() is None:
                    process.kill()


if __name__ == '__main__':
    mode = sys.argv[1][2:] if sys.argv[1] in ('--cad', '--graphics', '--editor', '--apps') else 'gui'
    args = sys.argv[2:] if mode != 'gui' else sys.argv[1:]
    command = [str(Path(args[0]).resolve()), *args[1:], '-qmp', 'stdio']
    run(command, mode, False)
    if mode == 'cad':
        # Start a new VM with the same private SD to rule out the in-memory XD overlay.
        run(command, mode, True)
        print('RPi 1 bCad: draw, save, reopen after reboot, F12 and pwd OK')
    elif mode == 'gui':
        print('RPi 1 GUI: pwd, pointer movement and left button OK')
    else:
        print(f'RPi 1 {mode} OK')

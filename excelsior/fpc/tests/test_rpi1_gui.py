"""Exercise the Windows launcher through a private QMP pipe. Requires Pillow."""
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import time
from threading import Timer

from PIL import Image, ImageChops


def check_gui(vm, filename):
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


if __name__ == '__main__':
    command = [str(Path(sys.argv[1]).resolve()), *sys.argv[2:], '-qmp', 'stdio']
    with tempfile.TemporaryDirectory() as tmp:
        with subprocess.Popen(command, cwd=tmp, stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                              text=True, encoding='utf-8',
                              creationflags=subprocess.CREATE_NO_WINDOW) as process:
            watchdog = Timer(120, process.kill)
            watchdog.start()
            try:
                check_gui(process, Path(tmp) / 'screen.ppm')
                process.wait(timeout=5)
                if process.returncode:
                    raise subprocess.CalledProcessError(process.returncode, command)
            finally:
                watchdog.cancel()
                if process.poll() is None:
                    process.kill()
    print('RPi 1 GUI: pwd, pointer movement and left button OK')

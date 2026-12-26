"""Run bounded original PED routing sweeps on a private writable XD volume."""
import argparse
from collections import Counter
import os
from pathlib import Path
import re
import select
import subprocess
import tempfile
import time

from ped_board import board, violations


def route(binary, boot, source, model, output, passes=3):
    if passes < 1:
        raise ValueError("passes must be positive")
    if not re.fullmatch(r'[A-Za-z][A-Za-z0-9_]{0,14}', model):
        raise ValueError('expected a model stem of 1-15 letters, digits or underscores')
    if output.exists():
        raise FileExistsError(output)
    shell = [binary, boot, '--device']

    def check(image):
        commands = f'mount /mnt xd2\ncd /mnt\ntn.602.pas {model}\n'
        result = subprocess.run(shell+[f'xd2={image}'], input=commands.encode(),
                                capture_output=True, timeout=30)
        report = result.stdout.decode(errors='replace')
        match = re.search(r'(?m)^ *(\d+) разрывов пригодных', report)
        if result.returncode or result.stderr or not match:
            raise RuntimeError(report + result.stderr.decode(errors='replace'))
        print(report, end='', flush=True)
        return int(match[1])

    def sweep(source, target):
        with subprocess.Popen(shell+[f'xd2={source}', '--save-device', target],
                              stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                              stderr=subprocess.STDOUT) as proc:
            try:
                proc.stdin.write(f'mount -rw /mnt xd2\ncd /mnt\ntl.386.pas {model} -p\n'.encode())
                proc.stdin.flush()
                # Wait for pedMouse.Read so the shell cannot consume its answer.
                prompt = b''
                deadline = time.monotonic()+20
                while 'выбором инструмента?'.encode() not in prompt:
                    remaining = deadline-time.monotonic()
                    if remaining<=0 or not select.select([proc.stdout], [], [], remaining)[0]:
                        raise RuntimeError('PED did not request tool confirmation')
                    data = os.read(proc.stdout.fileno(), 4096)
                    if not data:
                        raise RuntimeError(prompt.decode(errors='replace'))
                    prompt += data
                print(prompt.decode(), flush=True)
                log = proc.communicate(b'y\n', timeout=180)[0].decode(errors='replace')
                if proc.returncode or 'IO error' in log or 'память' in log or 'exshell:' in log:
                    raise RuntimeError(log[-1000:])
            finally:
                if proc.poll() is None:
                    proc.kill()
    best = before = check(source)
    if not before:
        print('Нет доступных разрывов. Образ не создан.')
        return
    chips, tracks = board(source, model)
    protected = Counter({k:n for k,n in tracks.items() if k[-1]&1})
    issues = violations(tracks)
    with tempfile.TemporaryDirectory(dir=output.parent) as tmp:
        for number in range(1, passes+1):
            target = Path(tmp)/f'pass-{number}.dsk'
            print(f'Проход {number}/{passes}', flush=True)
            try:
                sweep(source, target)
                after = check(target)
                if after >= best:
                    print('Число разрывов не уменьшилось.')
                    break
                parts, candidate = board(target, model)
                if chips != parts or protected-candidate:
                    raise RuntimeError('Изменены компоненты или закреплённые сегменты')
                new = violations(candidate)-issues
                if new:
                    raise RuntimeError(f'Новых нарушений зазора: {len(new)}')
            except (OSError, RuntimeError, ValueError, subprocess.TimeoutExpired) as error:
                if best == before:
                    raise
                print(f'Остановлено на проходе {number}, сохранён предыдущий результат. {error}')
                break
            source, best = target, after
            if not best:
                break
        if best == before:
            raise RuntimeError('Образ не создан.')
        os.link(source, output)
        print(f'{model}  {before} → {best}  {output}')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--passes', type=int, default=3)
    for name in ('binary', 'boot', 'source', 'model', 'output'):
        parser.add_argument(name, type=str if name=='model' else Path)
    try:
        route(**vars(parser.parse_args()))
    except (OSError, RuntimeError, ValueError, subprocess.TimeoutExpired) as exc:
        parser.error(str(exc))

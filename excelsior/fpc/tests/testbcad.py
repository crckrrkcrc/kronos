"""Exercise BCAD via the SDL event loop. Use a private host directory per case."""
import os
from pathlib import Path
import struct
from xml.etree import ElementTree
import subprocess
import sys
from tempfile import TemporaryDirectory


def run(folder, events):
    script = folder / 'events'
    script.write_text(''.join(f'{frame}={event}\n' for frame, event in events.items()))
    result = subprocess.run(
        [sys.argv[1], '../xd/xd1.dsk', '../src/users/bCad', '--test', folder, script],
        env=dict(os.environ, SDL_VIDEODRIVER='dummy'), timeout=20,
        stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    output = result.stdout.decode(errors='replace')
    if result.returncode or 'finished' not in output:
        raise RuntimeError(f'{events}\n{output}')
    return output


# End selects the blank row. Up selects the only BDF in this directory.
READ = {1: 'click 198 350', 20: 'click 210 301', 50: 'key 135', 60: 'key 128',
        70: 'key 13', 95: 'key 27', 110: 'ink'}
WRITE = {130: 'click 198 350', 150: 'click 210 318', 180: 'key 135',
         190: 'key 13', 210: 'key 116', 220: 'key 13', 245: 'stop'}


def picture(index, name, offset):
    # BCAD uses relative motion from the selected menu item.
    dy = 17 * index
    actions = {1: 'click 70 350', 30: f'click 90 {318-dy}', 115: 'key 27', 125: 'key 27'}
    for frame, x, y in [(50, 50, 268), (70, 85, 283), (92, 65, 245)]:
        if name == 'Text' and frame > 50:
            actions.update({70: 'key 97', 80: 'key 98', 92: 'key 13'})
            break
        actions[frame] = f'down {x} {y-dy}'
        actions[frame+10] = f'up {x} {y-dy}'
    with TemporaryDirectory() as tmp:
        folder = Path(tmp)
        run(folder, {**actions, **WRITE})
        data = (folder / 't.bdf').read_bytes()
        assert struct.unpack_from('<4I', data) == (2, 102, 0, 1), name
        if offset is None:
            assert data[32:] == bytes(32), name
        else:
            assert struct.unpack_from('<I', data, offset)[0] == 1, name
        if name in ('Pline', 'Box'):
            assert struct.unpack_from('<I', data, 52)[0] == (3 if name == 'Pline' else 5)
        output = run(folder, {**READ, **WRITE, 210: 'key 117'})
        if name == 'Line':
            assert '110 ink 36' in output, output
        assert (folder / 'u.bdf').read_bytes() == data, name
        if name == 'Line':
            run(folder, {**actions, 120: 'print', **WRITE, 150: 'click 210 216'})
            root=ElementTree.parse(folder/'view-1.svg').getroot()
            assert root.attrib['viewBox']=='0 0 480 336'
            assert any(int(path.attrib['data-ink']) & 7 == 2
                       for path in root.findall('{http://www.w3.org/2000/svg}path'))
            plot = (folder / 't.plt').read_bytes()
            # Plot omits the layer name, then appends six view parameters.
            assert plot[:-24] == data[:16] + data[32:]
        print(f'Picture > {name} OK ({len(data)} bytes)', flush=True)
        return data


def original(name):
    data = (Path('../src/users/bCad') / name).read_bytes()
    with TemporaryDirectory() as tmp:
        folder = Path(tmp)
        path = folder / 't.bdf'
        path.write_bytes(data)
        output = run(folder, {**READ, **WRITE})
        assert 'Saved ' in output, output
        if name == 'tt.bdf':
            # In this fixture insertion into circular lists moves the last
            # line and the last group to the front. Compare entire records.
            data = (data[:36] + data[72:108] + data[36:72] + data[108:216] +
                    data[9744:] + data[216:9744])
        assert path.read_bytes() == data, name
        print(f'Read and replace {name} OK', flush=True)


def menus():
    # Smoke coverage only. Enter each active row, cancel and close the window.
    for name, x, rows in [('Edit', 130, 9), ('View', 165, 7), ('Files', 198, 7),
                          ('Settings', 245, 6), ('Dimension', 310, 6), ('Model', 365, 5)]:
        for row in range(rows):
            if name == 'Dimension' and row == 5:
                continue  # tdisable in bcad.m
            with TemporaryDirectory() as tmp:
                run(Path(tmp), {1: f'click {x} 350', 20: f'click {x+8} {318-17*row}',
                                40: 'key 27', 50: 'key 27', 60: 'stop'})
        print(f'{name} menu smoke OK', flush=True)


# Relative to the menu item, the initial crosshair is at model (100,100).
P, Q = (-40, -50), (-5, -35)
H, V = (-10, -50), (-40, -25)
ENTER, ESC, YES = 13, 27, ord('y')


def command(x, row, steps, drawing=None, macro=None, plot=False, overwrite=False):
    """Run one command, then export and optionally reopen the edited drawing."""
    events = dict(READ) if drawing is not None else {}
    frame = 130 if events else 1
    y = 318 - 17 * row
    events[frame] = f'click {x} 350'
    events[frame+20] = f'click {x+8} {y}'
    frame += 45
    for step in [*steps, ESC, ESC, ESC, 'ink']:
        if isinstance(step, tuple):
            pos = f'{x+8+step[0]} {y+step[1]}'
            events[frame] = 'down ' + pos
            events[frame+10] = 'up ' + pos
            frame += 22
        else:
            events[frame] = f'key {step}' if isinstance(step, int) else step
            frame += 13
    save = dict(WRITE) if overwrite else {**WRITE, 210: 'key 117'}
    if plot:
        save[150] = 'click 210 216'
    events.update({frame+k-130: v for k, v in save.items()})
    with TemporaryDirectory() as tmp:
        folder = Path(tmp)
        if drawing is not None:
            (folder / 't.bdf').write_bytes(drawing)
        if macro is not None:
            (folder / 'u.mcr').write_bytes(macro)
        output = run(folder, events)
        if overwrite:
            # Exit, start a fresh editor and read the replaced file from disk.
            data = (folder / 't.bdf').read_bytes()
            run(folder, {**READ, **WRITE, 210: 'key 117'})
            assert (folder / 'u.bdf').read_bytes() == data
        path = folder / ('u.plt' if plot else 'u.bdf')
        assert path.exists(), (x, row, output)
        block = folder / 'u.mcr'
        return path.read_bytes(), block.read_bytes() if block.exists() else None, output


def word(data, offset):
    return struct.unpack_from('<I', data, offset)[0]


def lines(data):
    return [struct.unpack_from('<6f', data, 36+i*36) for i in range(word(data, 32))]


def editing(line):
    original_line = (60, 50, 0, 95, 65, 0)
    moved = (95, 65, 0, 130, 80, 0)
    select = [P, ESC]
    cases = [
        (0, [YES], []),
        (1, [P, Q, YES], [moved]),
        (2, [P, Q, YES], [moved, original_line]),
        (3, [P, H, YES, YES], [(60, 50, 0, 95, 35, 0)]),
        (4, [P, H, V, ENTER, ENTER, ENTER], [(60, 50, 0, 45, 85, 0)]),
        (0, [ord('n')], [original_line]),
    ]
    for row, steps, expected in cases:
        data, _, output = command(130, row, select + steps, line, overwrite=(row==1))
        assert lines(data) == expected, (row, lines(data))
        if not expected:
            assert 'ink 0' in output and data[32:] == bytes(32)
    group, _, _ = command(130, 7, select + [YES], line)
    assert word(group, 60) == word(group, 64) == 1 and group[68:104] == line[36:72]
    restored, _, _ = command(130, 8, select + [YES], group)
    assert restored == line
    print('Edit transforms, delete/cancel and group/ungroup OK', flush=True)


def polyline(poly):
    spline, _, _ = command(130, 6, [P, ord('s')], poly)
    # The three control points stay intact, followed by a sampled curve.
    assert spline[:92] == poly[:92] and word(spline, 92) == 1
    assert word(spline, 96) > 3 and word(spline, len(spline)-24) == 1
    restored, _, _ = command(130, 6, [P, ord('s'), ord('p')], poly)
    assert restored == poly
    print('Edit Pline spline and restore OK', flush=True)


def reopen(data):
    with TemporaryDirectory() as tmp:
        folder = Path(tmp)
        (folder / 't.bdf').write_bytes(data)
        run(folder, {**READ, **WRITE, 210: 'key 117'})
        assert (folder / 'u.bdf').read_bytes() == data


def vertices(poly, box):
    def points(data):
        return [struct.unpack_from('<3f', data, 56+i*12) for i in range(word(data, 52))]

    def edit(data, key, coords):
        steps = [P, ord(key), *map(ord, coords)]
        return command(130, 6, steps, data)[0]

    a, b, c = points(poly)
    moved = edit(poly, 'm', '60 50\r50 40\r')
    assert points(moved) == [(50, 40, 0), b, c]
    reopen(moved)
    # Check regenerated drawing paths for a dashed line and a spline.
    dashed = poly[:-20] + struct.pack('<I', 1) + poly[-16:]
    patterned = edit(dashed, 'm', '60 50\r50 40\r')
    assert points(patterned) == points(moved) and word(patterned, 92) > 0
    assert word(patterned, len(patterned)-20) == 1
    reopen(patterned)
    spline, _, _ = command(130, 6, [P, ord('s'), ord('m'), *map(ord, '60 50\r50 40\r')], poly)
    assert points(spline) == points(moved) and word(spline, len(spline)-24) == 1
    reopen(spline)
    inserted = edit(poly, 'i', '74 56\r62 60\r')
    assert points(inserted) == [a, (62, 60, 0), b, c]
    assert edit(inserted, 'd', '62 60\r') == poly
    two = edit(poly, 'd', '95 65\r')
    assert points(two) == [a, c]
    assert edit(two, 'd', '60 50\r') == two
    assert edit(poly, 'm', '60 50\r') == poly  # Esc at destination
    assert edit(poly, 'i', '12 12\r') == poly  # missed segment
    closed = points(edit(box, 'm', '60 50\r55 42\r'))
    assert closed[0] == closed[-1] == (55, 42, 0)
    assert closed[1:-1] == points(box)[1:-1]
    print('Move/insert/delete vertices, cancellation and closed contours OK', flush=True)


def radial_dimensions(circle, arc):
    for source, labels in [(circle, (b'R38.079', b'D76.158')),
                           (arc, (b'R21.796', b'D43.593'))]:
        for row, label in enumerate(labels, 2):
            data, _, _ = command(310, row, list(map(ord, '95 65\r105 60\r')), source)
            # The new group follows the source layer's group count.
            start = len(source)
            assert data[:start-4] == source[:-4] and word(data, start-4) == 1
            count = word(data, start)
            assert count == (4 if row == 2 else 6)
            x, y, z, tx, ty, tz = struct.unpack_from('<6f', data, start+4)
            assert abs(tx-95) < 0.001 and abs(ty-65) < 0.001
            assert abs(((x-tx)**2+(y-ty)**2)**0.5 - float(label[1:])) < 0.001
            text = start + 4 + count*36 + 16
            assert word(data, text) == 1
            assert data[text+8:].split(b'\0', 1)[0] == label
            reopen(data)
    assert command(310, 2, list(map(ord, '95 65\r')), circle)[0] == circle
    print('Radius and diameter of circles and arcs, BDF reload and cancellation OK', flush=True)


def views(line):
    # PLT ends with the coordinate axes, lower left corner and scale.
    fit = 156 / 35.02  # zoom All includes 0.01 margin at both ends.
    for row, steps, expected in [
            (0, [P, Q], (60, 50, 156/35)),
            (1, [], (59.99, 49.99, fit)),
            (2, [P, Q], (59.99 + 60/fit, 49.99 + 50/fit, fit*156/35)),
            (3, [ord('2'), ENTER], (39, 18.5, 2)),
            (4, [P], (-18, 13, 1))]:
        plot, _, output = command(165, row, steps, line, plot=True)
        assert plot[:-24] == line[:16] + line[32:]
        actual = struct.unpack_from('<3f', plot, len(plot)-12)
        assert all(abs(a-b) < 0.001 for a, b in zip(actual, expected)), (row, actual)
        assert '110 ink 36' in output and 'ink 0' in output
    print('View window, all, dynamic, scale and center OK', flush=True)


def layers_and_dimensions():
    create = [135, ENTER, ord('a'), ENTER]
    activate = [135, 128, ENTER, ord('s'), ord('w'), ESC]
    draw = ['click 70 350', 'click 90 318', 'down 50 268', 'up 50 268',
            'down 85 283', 'up 85 283']
    layer, _, _ = command(245, 4, create + activate + [ESC, ESC] + draw)
    assert word(layer, 12) == 2 and layer[32:64] == bytes(32)
    assert layer[64:66] == b'a\0' and word(layer, 80) == 1
    assert struct.unpack_from('<6f', layer, 84) == (60, 50, 0, 95, 65, 0)
    linear = [P, Q, (-25, -20)] + [ENTER]*5
    angle = list(map(ord, '60 50\r90 50\r60 40\r60 70\r15\r')) + [ENTER]*6
    for row, steps, label in [(0, linear, b'35'), (1, linear, b'15'),
                              (4, angle, b'90\x070\'0"')]:
        data, _, _ = command(310, row, steps)
        assert word(data, 60) == 1
        # Dimension groups contain plain lines followed by four empty
        # object lists, then three text objects (value and tolerances).
        count = word(data, 64)
        assert count == (27 if row == 4 else 7)
        text = 68 + count*36 + 16
        assert word(data, text) == 3
        assert data[text+8:].split(b'\0', 1)[0] == label
    print('Layer creation and horizontal, vertical, angular dimensions OK', flush=True)


def macros(line):
    unchanged, block, _ = command(198, 2, [P, ESC, P, 135, ENTER, ord('u'), ENTER], line)
    assert unchanged == line and block and block[40:] == line[32:]
    placed, _, _ = command(198, 3, [135, 128, ENTER, ENTER], macro=block)
    assert lines(placed) == [(100, 100, 0, 135, 115, 0)]
    print('Files > Save/Load macros OK', flush=True)


def model_paths():
    with TemporaryDirectory() as tmp:
        folder = Path(tmp)
        # An unnamed model needs a destination. Files > Write then
        # assigns a different name, which Write All must remember.
        out = run(folder, {1: 'click 365 350', 20: 'click 373 267', 50: 'key 121',
                           80: 'key 135', 90: 'key 13', 110: 'key 120', 120: 'key 13',
                           145: 'stop'})
        assert '/x.bdf (' in out
        out = run(folder, {**READ, **WRITE, 245: 'key 27', 275: 'click 365 350',
                           295: 'click 373 267', 320: 'key 121', 360: 'stop'})
        assert out.count('/t.bdf (') == 2 and '/x.bdf (' not in out
        assert (folder / 't.bdf').read_bytes() == (folder / 'x.bdf').read_bytes()
    print('Unnamed model and Save As paths OK', flush=True)


def model_windows(line):
    with TemporaryDirectory() as tmp:
        folder = Path(tmp)
        first = folder / 't.bdf'
        second = folder / 'a.bdf'
        first.write_bytes(line)
        # Zoom All changes the scale. New view shows the same line at 1:1.
        out = run(folder, {**READ, 130: 'click 165 350', 150: 'click 173 301',
                           175: 'key 27', 185: 'ink', 200: 'click 165 350',
                           220: 'click 173 233', 245: 'key 27', 265: 'ink', 275: 'stop'})
        assert '185 ink 0' in out and '265 ink 36' in out

        create = {**READ, 130: 'click 365 350', 150: 'click 373 318',
                  180: 'key 97', 195: 'key 13', 225: 'key 27'}
        write_all = {390: 'click 365 350', 410: 'click 373 267', 440: 'key 121', 490: 'stop'}
        # Choose the last model. Removing it before Write All leaves only t.
        for row in (4, 2):
            out = run(folder, {**create, 250: 'click 365 350',
                               270: f'click 373 {318-row*17}', 300: 'key 135',
                               315: 'key 13', 330: 'key 121', 362: 'key 27', **write_all})
            assert first.read_bytes() == line and out.count('/t.bdf (') == 1
            if row == 4:
                assert not second.exists()
            else:
                assert out.count('/a.bdf (') == 2 and second.read_bytes()[32:] == bytes(32)

        other = Path('../src/users/bCad/ii.bdf').read_bytes()
        second.write_bytes(other)
        out = run(folder, {**READ, 130: 'click 365 350', 150: 'click 373 301',
                           180: 'key 135', 195: 'key 128', 210: 'key 128',
                           225: 'key 13', 255: 'key 27', **write_all})
        assert out.count('/t.bdf (') == out.count('/a.bdf (') == 1
        assert first.read_bytes() == line and second.read_bytes() == other
    print('New view, create/read/write/dispose models and Write All OK', flush=True)


def main():
    drawings = {}
    for i, (tool, count_offset) in enumerate([
            ('Line', 32), ('Circle', 36), ('Arca3', 40), ('Pline', 48),
            ('Box', 48), ('Text', 52), ('Hatch', 60), ('Refresh', None)]):
        drawings[tool] = picture(i, tool, count_offset)
    editing(drawings['Line'])
    polyline(drawings['Pline'])
    vertices(drawings['Pline'], drawings['Box'])
    radial_dimensions(drawings['Circle'], drawings['Arca3'])
    views(drawings['Line'])
    layers_and_dimensions()
    macros(drawings['Line'])
    model_paths()
    model_windows(drawings['Line'])
    for fixture in ('ii.bdf', 'mm.bdf', 'tt.bdf'):
        original(fixture)
    menus()


if __name__ == '__main__':
    main()

"""Check copper clearance between different nets in a format 22 PED model."""
import argparse
from collections import Counter, defaultdict
from pathlib import Path
import struct

from hosted_ped import mkxd


def board(path, model):
    volume = mkxd.Volume.load(path)
    for name, inode, _ in volume.read_dir(volume.inode(0)):
        if name == model+'.mdl':
            data = volume.read_file(volume.inode(inode))
            break
    else:
        raise ValueError(f'{model}.mdl missing')
    if len(data) < 8 or len(data)%4:
        raise ValueError('invalid PED model length')
    w = struct.unpack(f'<{len(data)//4}i', data)
    if w[0] != 22 or not 0 < w[1] <= len(w)-2:
        raise ValueError('expected PED model format 22')
    offsets = w[2:2+w[1]]
    chips, tracks = Counter(), Counter()
    for i in offsets:
        if not 2+w[1] <= i < len(w):
            raise ValueError('invalid PED object offset')
        tag = w[i] & 255
        if tag not in (0,3):
            continue
        if i+15 > len(w):
            raise ValueError('truncated PED object')
        name = data[4*i+44:4*i+60].split(b'\0')[0]
        if tag == 3:
            chips[name, w[i+4:i+7]] += 1
        if tag != 0 or w[i+4] == -1:
            continue
        if not 0 <= w[i+4] < len(offsets):
            raise ValueError('invalid conductor index')
        c = offsets[w[i+4]]
        if not 2+w[1] <= c <= len(w)-3:
            raise ValueError('invalid conductor offset')
        if w[c]&255 != 5 or not 0 <= w[c+1] <= (len(w)-c-3)//3:
            raise ValueError('invalid conductor')
        for j in range(c+3, c+3+3*w[c+1], 3):
            a, b, f = w[j:j+3]
            if not f:
                continue
            f &= 0xffffffff
            r = f >> 20
            x, y = (a&65535)+r-32768, (a>>16&65535)+r-32768
            u, v = (b&65535)-r-32768, (b>>16&65535)-r-32768
            if not f&2:
                y, v = v, y
            tracks[name, (x,y), (u,v), f] += 1
    return chips, tracks


def cross(a,b,p):
    return (b[0]-a[0])*(p[1]-a[1]) - (b[1]-a[1])*(p[0]-a[0])


def near(p,a,b,limit):
    dx, dy = b[0]-a[0], b[1]-a[1]
    length = dx*dx+dy*dy
    dot = (p[0]-a[0])*dx+(p[1]-a[1])*dy
    if 0 < dot < length:
        return cross(a,b,p)**2 < limit*length
    x,y = a if dot<=0 else b
    return (p[0]-x)**2+(p[1]-y)**2 < limit


def conflict(a,b,c,d,spacing):
    if cross(a,b,c)*cross(a,b,d)<0 and cross(c,d,a)*cross(c,d,b)<0:
        return True
    limit = spacing**2
    return (near(a,c,d,limit) or near(b,c,d,limit) or
            near(c,a,b,limit) or near(d,a,b,limit))


def violations(tracks, gap=8):
    cells = defaultdict(set)
    result = set()
    for line in tracks:
        net,a,b,f = line
        margin = (f>>20)+gap
        def span(x,y):
            return range((min(x,y)-margin)//192, (max(x,y)+margin)//192+1)
        neighbors = set()
        for x in span(a[0],b[0]):
            for y in span(a[1],b[1]):
                cell = cells[x,y]
                neighbors.update(cell)
                cell.add(line)
        for other in neighbors:
            name,c,d,g = other
            if net != name and f&g&0xff000 and conflict(a,b,c,d,margin+(g>>20)):
                result.add(tuple(sorted((line,other))))
    return result


if __name__=='__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('disk',type=Path)
    parser.add_argument('model')
    args = parser.parse_args()
    try:
        chips, tracks = board(args.disk,args.model)
    except (OSError, ValueError) as exc:
        parser.error(str(exc))
    issues = violations(tracks)
    outline = sum(any(line[0]==b'..board..' for line in pair) for pair in issues)
    print(f'{sum(chips.values())} компонентов, {sum(tracks.values())} сегментов, '
          f'{len(issues)} пар с зазором менее 8 единиц')
    print(f'С контуром платы {outline}, между остальными цепями {len(issues)-outline}')
    for pair in sorted(issues)[:10]:
        print(*pair)

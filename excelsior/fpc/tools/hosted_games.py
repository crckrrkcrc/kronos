"""New training boards and two-plane artwork for the archive Robot loaders."""
from pathlib import Path
import sys
from hosted_ped import mkxd


def pictures():
    def pixel(tile,x,y):
        u,v = x-8,y-8
        if tile==0:
            return ' ' if y%8==0 or (x+4*(y//8))%8==0 else ('.' if y%8==1 else ':')
        if tile in (1,10):
            if y in (6,7) and x in (5,10):
                return '*'
            if y==10 and 5<=x<=10:
                return ' '
            if (3<=x<=12 and 4<=y<=11) or (x in (4,11) and 12<=y<=13) or (x==8 and 1<=y<=3):
                return '.' if tile==1 else ':'
        if tile==2:
            if y in (4,5) and x in (4,11):
                return '*'
            if u*u+2*v*v<26 or (y==12 and 3<=abs(u)<=6):
                return '.'
        if tile==3 and (x in (0,15) or y in (0,15)):
            return '*'
        if tile in (4,5):
            if tile==5:
                u,v = -v,u
            if (-5<=u<=4 and abs(v)<=1) or (0<=u<=5 and abs(v)<=5-u):
                return '*'
        if (tile==6 and x==14) or (tile==7 and y==1):
            return ':'
        if tile==8 and abs(u)+abs(v) in (5,6):
            return '.'
        if tile==9 and 2<=x<=4 and 2<=y<=4:
            return '.'
        return ' '

    rows=[]
    for tile in range(11):
        rows.extend(''.join(pixel(tile,x,y)*2 for x in range(16)) for y in range(16))
        rows.append('-')
    return ('\x1e'.join(rows)+'\x1e').encode()


def board(path):
    grid=[list('Ш'*16) for _ in range(16)]
    for x,y,symbol in path:
        grid[y][x]=symbol
    return ''.join(''.join(row)+'\x1e' for row in grid).encode('koi8-r')


def build(target):
    levels=[
        [(6,7,'>'),(7,7,' '),(8,7,'@')],
        [(x,7,'>' if x==3 else '@' if x in (6,9,12) else ' ') for x in range(3,13)],
        [(x,4,'>' if x==3 else ' ') for x in range(3,12)] +
        [(11,y,'@' if y in (7,11) else ' ') for y in range(5,12)]
    ]
    data={'.robot.pict':pictures()}
    for i,path in enumerate(levels,1):
        data[f'.robot.{i}']=board(path)
    disk=mkxd.Volume.blank(4,'games',0)
    disk._extend_root([(n,disk.store_file(b,0,0),mkxd.D_FILE) for n,b in data.items()])
    disk.save(target)


if __name__=='__main__':
    build(Path(sys.argv[1]))

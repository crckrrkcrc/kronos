"""Exercise archived CDS and PWB on disposable XD volumes."""
import os
from pathlib import Path
import re
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory

from testpedtools import files, mkxd, run
from testoptional import ROOT
sys.path.insert(0,str(ROOT/'tools'))
import hosted_cad


def connections(data):
    chips = {}
    for block in data.split(b';'):
        match = re.search(rb'(\S+)\s+-\s+(\S+)\s+:',block)
        if match:
            name, package = match.groups()
            assert name not in chips, name
            pins = re.findall(rb'(\d+)-(\S+)',block[match.end():])
            chips[name] = package, sorted((n,v) for n,v in pins if v!=b'..free..')
    return chips


def check(folder):
    with TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        src = tmp/'seed'
        hosted_cad.build(src)
        archive = files(src)

        def graph(disk, dest, app, *args):
            result = subprocess.run([folder/'exgraph',disk,app,*args],
                env=dict(os.environ,SDL_VIDEODRIVER='dummy'),
                capture_output=True,timeout=30)
            assert result.returncode==0 and b'SDL OK' in result.stdout and dest.exists(),result
            return result.stdout

        blank = tmp/'blank'
        mkxd.Volume.blank(4,'pkg',0).save(blank)
        run(folder,blank,tmp/'lib','genlib.791.pas')
        packages = files(tmp/'lib')
        assert len(packages)==21 and set(packages)=={n for n in archive if n.endswith('.pkg')}
        assert len(packages['DIP20.pkg'])==540

        run(folder,src,tmp/'existing','genlib.791.pas')
        assert files(tmp/'existing')==archive

        boards = tmp/'boards'
        run(folder,src,boards,'chn.793.pas t -cy\nchn.793.pas mem -cy')
        run(folder,boards,tmp/'rewrite','chn.793.pas t -cy')
        assert files(tmp/'rewrite')['t.pwb']==files(boards)['t.pwb']
        for name in ('t','mem'):
            model = name+'.pwb'
            report = run(folder,boards,tmp/name,'chn.793.pas '+name+' -v')
            expected = connections(archive[name+'.con'])
            actual = connections(report)
            assert len(expected)==archive[name+'.con'].count(b';')
            assert expected and expected==actual, (name,len(expected),len(actual),
                [k for k in expected if expected[k]!=actual.get(k)][:5])
            out = tmp/model
            log = graph(boards,out,'pwb.271.pas','--project','--smoke',out,model)
            assert b'PWB opened '+model.encode() in log and files(out)[model]==files(boards)[model]

        # Closing the error popup must restore just the four active planes.
        missing = tmp/'missing'
        log = graph(boards,missing,'pwb.271.pas','--project','--smoke',missing,'absent.pwb')
        assert b'PWB cannot open absent.pwb' in log and files(missing)==files(boards)

        routed, erased = tmp/'routed', tmp/'erased'
        log = graph(boards,routed,'pwb.271.pas','--project','--smoke-route',routed,'t.pwb')
        assert b'PWB pad a 384 192' in log and log.count(b'PWB track a L0')==3,log
        assert log.count(b'PWB short')==1 and b'PWB saved t.pwb' in log,log
        original = files(boards)['t.pwb']
        edited = files(routed)['t.pwb']
        # Three 12-byte segments, including the snapped end points. PWB
        # stores biased bounding boxes expanded by the trace radius.
        def segment(x1,y1,x2,y2):
            sign = 2 if (x1>x2)==(y1>y2) else 0
            return struct.pack('<4HI',32768+min(x1,x2)-8,32768+min(y1,y2)-8,
                               32768+max(x1,x2)+8,32768+max(y1,y2)+8,
                               (8<<20) | (1<<12) | sign)
        trace = (segment(384,192,400,96)+segment(400,96,1552,96)+
                 segment(1552,96,1536,192))
        assert trace in edited and len(edited)==len(original)+len(trace)
        layer = tmp/'layer'
        log = graph(routed,layer,'pwb.271.pas','--project','--smoke-layer',layer,'t.pwb')
        assert b'PWB deleted' not in log and b'PWB track a L1' in log, log
        both = files(layer)['t.pwb']
        assert trace in both and len(both)==len(edited)+12
        log = graph(routed,erased,'pwb.271.pas','--project','--smoke-erase',erased,'t.pwb')
        assert log.count(b'PWB deleted a')==3,log
        # Exclude the root model's changed flag, written before the name.
        restored = files(erased)['t.pwb']
        assert restored[:-10]==original[:-10] and restored[-6:]==original[-6:]
        assert files(erased)['mem.pwb']==files(boards)['mem.pwb']

        cds = 'cds.790.pas'
        demo, pcb, saved, view, mem = [tmp/n for n in ('demo','pcb','saved','view','heap')]
        graph(src,demo,cds,'--smoke-new',demo)
        assert len(files(demo)['demo.pcb'])==4096
        graph(demo,pcb,cds,'--smoke-mdl',pcb)
        assert len(files(pcb)['mbus.pcb'])==36864
        log = graph(pcb,saved,cds,'--smoke',saved,'mbus')
        for count in (b'read 5 types',b'read 207 signals',b'read 23 chips'):
            assert count in log,log
        assert b'CDS picture mbus' in graph(saved,view,cds,'--smoke-copper',view,'mbus')
        assert b'Free:' in graph(view,mem,'t.794.pas','--smoke',mem)
        assert files(src)==archive
    return {'cds.790.pas','t.794.pas','chn.793.pas','genlib.791.pas','pwb.271.pas'}


if __name__=='__main__':
    print('CAD OK',sorted(check(Path(sys.argv[1]).resolve())))

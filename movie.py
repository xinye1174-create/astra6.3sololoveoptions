"""Build a QuickTime movie with JPEG frames and a synthesized PCM track."""
import struct,random,array
from pathlib import Path
from math import sin,exp,pi,tanh
random.seed(37)
rate=32000
def tone(midi,t):
    x=2*pi*440*2**((midi-69)/12)*t
    return sin(x)+.21*sin(x*2)+.09*sin(x*3)
def music():
    samples=array.array('h')
    for i in range(rate*30):
        t=i/rate
        beat=t*128/60
        n=int(beat)
        a=(beat-n)*60/128
        b=a%(15/64)
        root=[38,34,41,36][n//4%4]
        kick=.62*exp(-14*a)*sin(2*pi*(51*a-2.3*exp(-42*a)))
        noise=random.uniform(-1,1)
        drums=kick+noise*(.26*(n%2)*exp(-23*a)+.12*exp(-58*b))
        bass=.24*tone(root+(12 if n%4==3 else 0),a)*min(1,90*a)*exp(-4*a)
        note=[12,19,15,22,19,24,22,19,12,19,16,24,19,28,26,24][int(beat*2)%16]
        lead=tone(root+note+12,b)*min(1,b*220)*exp(-12*b)*(.12 if n%16<8 else .17)
        pad=.06*sum(tone(root+k,a) for k in (12,15 if root==38 else 16,19))*sin(pi*a*128/60)
        samples.append(int(26500*tanh(drums+bass+lead+pad)*min(1,t*50,(30-t)*3)))
    return samples.tobytes()
def I(*v):return struct.pack('>'+'I'*len(v),*v)
def H(*v):return struct.pack('>'+'H'*len(v),*v)
def atom(tag,*parts):
    data=b''.join(parts)
    return I(len(data)+8)+tag.encode()+data
def full(tag,*p):return atom(tag,I(0),*p)
matrix=I(65536,0,0,0,65536,0,0,0,1<<30)
def track(video,offset,sizes):
    count=len(sizes) if video else rate*30
    scale=30 if video else rate
    dim=(720,1280) if video else (0,0)
    tk=atom('tkhd',I(7,0,0,1 if video else 2,0,900,0,0),H(0,0,0 if video else 256,0),matrix,I(*(x<<16 for x in dim)))
    md=full('mdhd',I(0,0,scale,count),H(0,0))
    hd=full('hdlr',b'mhlr',b'vide' if video else b'soun',bytes(13))
    ref=atom('dinf',full('dref',I(1),atom('url ',I(1))))
    common=bytes(6)+H(1)
    if video:
        info=atom('vmhd',I(1,0,0))
        entry=atom('jpeg',common,bytes(16),H(*dim),I(72<<16,72<<16,0),H(1),bytes(32),H(24,65535))
    else:
        info=full('smhd',I(0))
        entry=atom('sowt',common,bytes(8),H(1,16,0,0),I(rate<<16))
    table=atom('stbl',full('stsd',I(1),entry),full('stts',I(1,count,1)),full('stsc',I(1,1,count,1)),full('stsz',I(0 if video else 2,count,*sizes)),full('stco',I(1,offset)))
    return atom('trak',tk,atom('mdia',md,hd,atom('minf',info,full('hdlr',b'dhlralis',bytes(13)),ref,table)))
files=[Path('frames/%03d.jpg'%i) for i in range(900)]
sizes=[p.stat().st_size for p in files]
pcm=music()
header=atom('ftyp',b'qt  ',I(0),b'qt  ')
mv=full('mvhd',I(0,0,30,900,65536),H(256),bytes(10),matrix,bytes(24),I(3))
pos=len(header)+8
with open('LemonSolo.mov','wb') as out:
    out.write(header+I(8+sum(sizes)+len(pcm))+b'mdat')
    for p in files:out.write(p.read_bytes())
    out.write(pcm)
    out.write(atom('moov',mv,track(True,pos,sizes),track(False,pos+sum(sizes),[])))

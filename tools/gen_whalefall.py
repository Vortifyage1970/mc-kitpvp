"""Whalefall: stand-alone 1.20.1 playtest. Run from repo root."""
from pathlib import Path
from math import sin,cos,pi,hypot,dist
import random, gzip, zipfile, json, collections, struct, zlib
from nbt_tool import nbt_bytes,_L
out=Path(__file__).resolve().parents[1]/'out'/'whalefall'
out.mkdir(exist_ok=True,parents=True)
r=random.Random(809)
B={}
def put(x,y,z,m):
    if not(0<x<95 and 0<y<47 and 0<z<95):return
    if m:B[x,y,z]=m
    else:B.pop((x,y,z),None)
def box(x,y,z,w,h,d,m):
    for i in range(x,x+w):
        for j in range(y,y+h):
            for k in range(z,z+d):put(i,j,k,m)
def ell(x,y,z,a,b,c,m):
    for i in range(round(x-a),round(x+a)+1):
        for j in range(round(y-b),round(y+b)+1):
            for k in range(round(z-c),round(z+c)+1):
                if ((i-x)/a)**2+((j-y)/b)**2+((k-z)/c)**2<=1:
                    put(i,j,k,m() if callable(m) else m)
def arc(points,m):
    for p,q in zip(points,points[1:]):
        n=int(dist(p,q)*2)+1
        for i in range(n+1):
            x,y,z,a=[v+(u-v)*i/n for v,u in zip(p,q)]
            ell(x,y,z,a,a,a,m)
bone=lambda:r.choice(['bone_block']*8+['calcite']*3+['smooth_sandstone'])
rock=lambda:r.choice(['red_sandstone']*4+['smooth_red_sandstone','terracotta','orange_terracotta'])
wood='spruce_planks'
log='stripped_dark_oak_log'
def axis(x):return round(45+6*sin((x-26)/13)-.12*(x-44))
def high(x):return round(24+3*sin((x-29)/13)-max(0,x-63)*.48)
layers='brown_terracotta red_terracotta terracotta terracotta orange_terracotta red_sandstone smooth_red_sandstone yellow_terracotta terracotta white_terracotta orange_terracotta'.split()
sp=[(11,14),(78,79),(47,10),(9,67),(85,24),(33,83),(66,13),(14,39),(88,60)]
H={}
for x in range(1,95):
 for z in range(1,95):
    edge=min(x,z,95-x,95-z)
    v=sin(x/7)+cos(z/6)+sin((x+z)/9)
    h=round(11+v*.84+max(0,7-edge)*(1.6+.65*sin(x/6+z/7))-
            max(0,4-abs(z-69-5*sin(x/10))*.7))
    for a,b in sp:
        if hypot(x-a,z-b)<4:h=11
    H[x,z]=h
    B[x,0,z]='bedrock'
    for y in range(1,h):
        B[x,y,z]=layers[int(y+.6*sin(x/8+z/13))%len(layers)] if y>=6 else 'stone'
    put(x,h,z,rock() if edge>6 else 'red_sandstone')
    if r.random()<.028:put(x,h+1,z,'dead_bush')
# Eroded hoodoos and sandstone shelves
for a,b,h,w in [(18,25,14,6),(32,16,9,4),(56,19,14,6),(72,28,8,4),(84,47,13,5),(60,78,10,5),(24,74,12,4),(9,53,6,3),(39,63,7,3),(72,60,6,3),(37,32,6,3)]:
 for y in range(9,12+h):
    rad=w*(.8+.15*sin(y*.72)+max(0,14-y)*.14)
    for x in range(a-w-3,a+w+4):
     for z in range(b-w-3,b+w+4):
        if hypot(x-a-.8*sin(y/4),z-b)<rad+r.random()*.48:
            put(x,y,z,layers[(y+a)%len(layers)] if y<11+h else 'smooth_red_sandstone')
# Tunnel through northern mesa and south wash
for x in range(45,68):
    box(x,11,18,1,6,5,None)
    box(x,9,18,1,2,5,'coarse_dirt')
    if x in (50,55,61):
        for z in [18,22]:box(x,11,z,1,4,1,log)
        box(x,15,18,1,1,5,wood)
        put(x,14,19,'shroomlight')
for x in range(15,33):
    box(x,10,73,1,5,4,None)
    box(x,8,73,1,2,4,'gravel')
# Jaw forks, teeth, vaulted cranium and eye sockets
for s in (-1,1):
    arc([(6,13,43,1.4),(13,14,43+6*s,1.5),(24,15,43+10*s,2),(30,18,43+7*s,2)],bone)
    arc([(6,18,43,1.3),(18,21,43+7*s,2),(26,23,43+9*s,2)],bone)
    for u in range(9,19,2):
        box(u,round(17+(u-6)*.23)-2,43+s*round((u-6)*.56),1,3,1,'quartz_pillar')
ell(26,21,43,12,10,12,bone)
ell(26,20,43,10,9,10,None)
ell(21,23,43,4,4,16,None)
ell(11,17,43,11,4,5,None)
ell(35,16,44,7,5,5,None)
ell(26,12,43,5,6,15,None)
for s in (-1,1):
    arc([(15,24,43+s*7,1.4),(21,28,43+s*10,1.6),(27,27,43+s*9,1.7)],bone)
    for j in range(10):
        box(24-j//2,11+j,43+s*(j+1),3,1,1,wood)
        box(24-j//2,12+j,43+s*(j+1),3,3,1,None)
    box(19,20,43+s*10+(0 if s==1 else -1),6,1,2,wood)
    box(19,21,43+s*10-1,6,3,3,None)
    box(26,12,43+s*6,1,9,1,log)
    put(26,21,43+s*6,'lantern')
# Vertebrae and asymmetrical hooked ribs
for x in range(34,89):
    z,y=axis(x),high(x)
    box(x,y-2,z-1,1,3,3,bone())
    if x%4 in (0,1):
        box(x,y-1,z-2,1,2,5,'calcite')
        box(x,y+1,z,1,1+(x%8==0),1,'bone_block')
for i,x in enumerate(range(38,70,4)):
    for s in [-1,1]:
        z,y=axis(x),high(x)
        w=round(10+5*sin(i*.54))+(s==1)
        end=11 if (i+s)%3 else 16
        if i==2 and s==1:end=20
        arc([(x,y-1,z,1.35),(x-1,y,z+s*5,1.2),(x,y-2,z+s*(w-2),1.2),
             (x+1,y-6,z+s*w,1.1),(x+2,end,z+s*(w-2),.95)],bone)
for s in [-1,1]:
    arc([(84,13,35,1.6),(87,14,35+s*6,1.6),(91,16,35+s*11,1)],bone)
# Excavation camp, ochre and teal canvas, lighting, survey poles
for a,b,m in [(29,26,'cyan_wool'),(42,21,'yellow_wool'),(53,73,'cyan_wool'),(78,53,'red_wool')]:
    box(a-4,10,b-3,9,2,7,wood)
    box(a-4,12,b-3,9,7,7,None)
    for x in range(-4,5):
        for z in range(-3,4):
            put(a+x,17-abs(z),b+z,'white_wool' if abs(x)==3 else m)
    for x in (-4,4):
        for z in (-3,3):box(a+x,12,b+z,1,3,1,log)
    box(a-1,12,b+2,3,1,1,'bookshelf')
    put(a,13,b+2,'lantern')
    put(a+2,12,b-2,'crafting_table')
    box(a+3,12,b-2,1,2,1,'hay_block')
# Two trestle climbs onto the backbone
for x,s in [(40,-1),(62,1)]:
    z=axis(x)
    for j in range(high(x)-10):
        k=z+s*(high(x)-j-9)
        box(x-1,11+j,k,3,1,1,wood)
        box(x-1,12+j,k,3,3,1,None)
        if j%4==0:
            for u in (-1,1):box(x+u,9,k,1,j+2,1,log)
            put(x,10+j,k,'shroomlight')
# Bone shards, spoil, dig marks
for _ in range(110):
    x,z=r.randint(6,89),r.randint(6,89)
    y=H[x,z]+1
    if any(hypot(x-a,z-b)<5 for a,b in sp) or (x,y,z) in B:continue
    if r.random()<.4:
        box(x,y,z,1,r.randint(1,3),1,bone())
    else:put(x,y,z,r.choice(['red_sandstone_slab','granite','cut_red_sandstone','dead_bush']))
# Dig site: timber derrick with a suspended fossil and sample trays
for x,z in [(32,58),(69,35)]:
    box(x-2,10,z-2,5,3,5,wood)
    for u in (-1,1):
        box(x+u,13,z,1,10,1,log)
        box(x+u,14,z+1,1,1,1,'shroomlight')
    box(x-3,23,z,10,1,1,log)
    box(x-3,21,z,2,2,1,'cut_copper')
    box(x+6,18,z,1,5,1,'chain')
    box(x+5,17,z,3,1,1,'bone_block')
    put(x+6,18,z,'iron_block')
    for j in range(4):put(x+1+j,19+j,z,wood)
for x in (39,47,55,63):
    z=axis(x)
    box(x,high(x)-6,z,1,4,1,'chain')
    put(x,high(x)-7,z,'shroomlight')
for x,z in [(19,46),(26,44),(29,40),(24,76),(51,20),(63,20)]:
    for y in range(14,7,-1):
        if (x,y,z) in B:
            put(x,y,z,'shroomlight')
            break
for pos,m in list(B.items()):
    x,y,z=pos
    if m=='dead_bush' and B.get((x,y-1,z)) not in ('terracotta','orange_terracotta','red_sand'):B[pos]='red_sandstone_slab'
# Finish the occupied sites after scattering small rocks.
def stair(direction,material='spruce'):
    return material+'_stairs[facing='+direction+']'

def deck(x,z):
    return ['spruce_planks','spruce_planks','dark_oak_planks','stripped_spruce_log[axis=x]'][(x*7+z*3+x*z)%4]

for i,(a,b) in enumerate([(29,26),(42,21),(53,73),(78,53)]):
    # Blend into the wash instead of leaving a floating pad or buried threshold.
    for u in range(-6,7):
        for v in range(-5,6):
            x,z=a+u,b+v
            ring=max(abs(u)-4,abs(v)-3)
            if ring>0:
                h=11 if ring==1 else max(10,min(12,H[x,z]))
                box(x,7,z,1,h-6,1,'red_sandstone')
                put(x,h,z,['coarse_dirt','granite','terracotta','smooth_red_sandstone'][(x+z*3)%4])
                box(x,h+1,z,1,3,1,None)
                if ring==2 and abs(u)<=1 and h==10:
                    put(x,11,z,stair('north' if v>0 else 'south'))
                continue
            box(x,6,z,1,5,1,'red_sandstone')
            put(x,11,z,deck(x,z) if abs(v)!=3 else log+'[axis=x]')
            box(x,12,z,1,2,1,None)
            if abs(u)==4 and abs(v)==3:box(x,12,z,1,3,1,log)
    # Each tent has a different workbench and a sample shelf.
    work=['cartography_table','stonecutter','crafting_table','smithing_table'][i]
    box(a-2,12,b+2,5,1,1,'dark_oak_slab[type=top]')
    put(a,12,b+2,work)
    put(a-2,13,b+2,['flower_pot','amethyst_cluster','melon','anvil'][i])
    put(a+2,13,b+2,'lantern')
    put(a-3,12,b+2,'bookshelf' if i<2 else 'hay_block')
    put(a+3,12,b-2,['bookshelf','calcite','hay_block','bricks'][i])
    put(a+3,13,b-2,['bookshelf','bone_block','pumpkin','cut_copper'][i])
    put(a-2,12,b-2,stair('north','dark_oak'))
    put(a-3,12,b-2,'spruce_slab')
    for u in (-1,0,1):
        put(a+u,12,b,['cyan','yellow','blue','red'][i]+'_carpet')
    for u in (-3,3):
        box(a+u,15,b,1,2,1,'chain')
        put(a+u,14,b,'lantern[hanging=true]')
    for u in (-4,4):
        box(a+u,14,b-2,1,1,5,'stripped_spruce_log[axis=z]')
    put(a+1,12,b-2,'loom' if i==0 else 'cut_sandstone')
    put(a+1,13,b-2,['potted_dead_bush','small_amethyst_bud','lantern','stone_button[face=floor]'][i])
# Preserve the hand-built southern ramp and its three-block clearance.
for x,s in [(40,-1),(62,1)]:
    z=axis(x)
    start=z+s*(high(x)-9)
    for j in range(0,high(x)-10):
        k=start-j*s
        for u in (-1,0,1):
            put(x+u,11+j,k,deck(x+u,k))
            box(x+u,12+j,k,1,4,1,None)
            if j<high(x)-11:
                put(x+u,12+j,k,stair('north' if s==1 else 'south'))
    for j in (1,2):
        k=start+j*s
        box(x-1,9,k,3,3,1,'smooth_red_sandstone')
        box(x-1,12,k,3,4,1,None)
    for j in (0,1):
        k=z+s*j
        box(x-1,high(x),k,3,1,1,'calcite')
        box(x-1,high(x)+1,k,3,3,1,None)
# A clear vertebral walkway. The bone ridges remain on its edges.
for x in range(38,65):
    z=axis(x)
    for k in range(z-1,z+2):
        box(x,26,k,1,1,1,bone())
        box(x,27,k,1,3,1,None)
        if 42<=x<=60:put(x,27,k,bone())
        if x in (41,61):put(x,27,k,stair('east' if x==41 else 'west','smooth_sandstone'))
# Skull walkway with mirrored flights, straight central walking line.
for z in range(32,55):
    box(21,11,z,5,1,1,'stripped_spruce_log[axis=x]' if z%4==0 else 'dark_oak_planks')
    box(21,12,z,5,3,1,None)
for s in (-1,1):
    for j in range(10):
        k=43+s*(j+1)
        box(21,11,k,6,12,1,None)
        for u in range(22,25):
            put(u,11+j,k,deck(u,k))
            if j<9:put(u,12+j,k,stair('south' if s==1 else 'north'))
        if j%3==1:
            for u in [21,25]:
                box(u,10,k,1,j+2,1,log)
                put(u,12+j,k,'lantern')
    for k in [43+s*10,43+s*11]:
        box(19,20,k,7,1,1,'stripped_spruce_log[axis=x]')
        box(19,21,k,7,3,1,None)
for a,b in [(32,58),(69,35)]:
    for u in range(-2,3):
        for v in range(-2,3):
            put(a+u,12,b+v,deck(a+u,b+v))
        put(a+u,12,b-3,stair('south'))
        box(a+u,13,b-3,1,3,1,None)


sp=[sp[i-1] for i in [1,5,4,3,2,8,7,6,9]]
for x,z in sp:
    box(x-1,11,z-1,3,1,3,'smooth_red_sandstone')
    box(x-1,12,z-1,3,4,3,None)
for i in range(96):
 for j in range(48):
    for p in [(0,j,i),(95,j,i),(i,j,0),(i,j,95)]:B[p]='barrier'
 for j in range(96):B[i,47,j]='barrier'

def ints(*v):return (9,_L(3,list(v)))
X,Y,Z=8000,64,-4000
points=[[X+x,Y+12,Z+z] for x,z in sp]
layout=dict(key='whalefall',title='平顶山',points=points,tiles=[])
with zipfile.ZipFile(out/'Whalefall.zip','w',zipfile.ZIP_DEFLATED) as f:
    f.writestr('pack.mcmeta',json.dumps({'pack':{'pack_format':15,'description':'Whalefall | 1.20.1'}}))
    cmds=[]
    for i in range(4):
        a,b=i//2*48,i%2*48
        pal={}
        blocks=[]
        for y in range(48):
            for x in range(48):
                for z in range(48):
                    m=B.get((x+a,y,z+b),'air')
                    blocks.append({'pos':ints(x,y,z),'state':(3,pal.setdefault(m,len(pal)))})
        states=[]
        for m in pal:
            block,_,prop=m.partition('[')
            state={'Name':(8,'minecraft:'+block)}
            if prop:
                k,v=prop[:-1].split('=')
                state['Properties']=(10,{k:(8,v)})
            states.append(state)
        root={'DataVersion':(3,3465),'size':ints(48,48,48),'palette':(9,_L(10,states)),'blocks':(9,_L(10,blocks)),'entities':(9,_L(10,[]))}
        raw=gzip.compress(nbt_bytes('',root),6,mtime=0)
        name=f'whale{i+1}'
        file=f'{name}@{X+a}_{Y}_{Z+b}.nbt'
        (out/file).write_bytes(raw)
        layout['tiles'].append(dict(name=file,pos=[X+a,Y,Z+b]))
        f.writestr('data/whale/structures/'+name+'.nbt',raw)
        cmds.append(f'place template whale:{name} {X+a} {Y} {Z+b}')
    def fn(key,s):f.writestr('data/whale/functions/'+key+'.mcfunction',s+'\n')
    fn('restore','\n'.join(cmds))
    fn('build','forceload add 8000 -4000 8095 -3905\nschedule function whale:ready 40t replace')
    fn('ready','execute '+' '.join(f'if loaded {a} 64 {b}' for a in range(8000,8096,16) for b in range(-4000,-3904,16))+' run function whale:restore')
    fn('view','tp @s 8010 104 -3920 -130 28')
    fn('release','forceload remove 8000 -4000 8095 -3905')
    for i,(x,y,z) in enumerate(points,1):fn('spawn/'+str(i),f'tp @s {x+.5} {y} {z+.5} facing 8048 78 -3952')
(out/'layout.json').write_text(json.dumps(layout,ensure_ascii=False,indent=2),'utf8')

def render():
    colors='bone_block:f8e6bb calcite:fff9e1 smooth_sandstone:edd6a2 quartz_pillar:fff8db red_sandstone:c46538 smooth_red_sandstone:e78c51 cut_red_sandstone:a8502c red_sandstone_slab:c65c33 red_terracotta:983928 brown_terracotta:713f35 orange_terracotta:ce5a2b terracotta:b46545 white_terracotta:e6b9a1 yellow_terracotta:e7a239 stone:514043 bedrock:3b3031 gravel:8b7060 dark_oak_log:563929 stripped_dark_oak_log:4e3020 spruce_planks:87583a white_wool:f9ecd2 red_wool:b52e1d yellow_wool:efb039 cyan_wool:128e95 dead_bush:85502d lantern:ffdd67 shroomlight:ffe392 hay_block:e6b237'.split()
    palette={k:bytes.fromhex(v) for k,v in (s.split(':') for s in colors)}
    W,H=1552,1050
    pix=[bytearray(bytes.fromhex('202532')*W) for _ in range(H)]
    faces=[([(0,0),(10,4),(10,13),(0,9)],.82),([(10,4),(15,0),(15,9),(10,13)],.61),([(0,0),(5,-4),(15,0),(10,4)],1.0)]
    # x projects right/down; z projects left/down. Front faces meet at bottom point.
    def mask(poly):
        rows=[]
        for v in range(min(y for x,y in poly),max(y for x,y in poly)):
            cuts=[]
            for (x,y),(a,b) in zip(poly,poly[1:]+poly[:1]):
                if min(y,b)<=v<max(y,b):cuts.append(round(x+(v+.5-y)*(a-x)/(b-y)))
            rows.append((v,min(cuts),max(cuts)))
        return rows
    masks=[(mask(p),s) for p,s in faces]
    visible={k for k,m in B.items() if m!='barrier' and not (k[2]>=89 and k[1]>12 or k[0]>=92 and k[1]>13)}
    tops={}
    for x,y,z in visible:tops[x,z]=max(tops.get((x,z),0),y)
    for x,y,z in sorted(visible,key=lambda p:(p[0]+p[2],p[1])):

        u=530+10*x-5*z
        v=240+4*(x+z)-9*y
        m=B[x,y,z]
        color=palette.get(m.split('[')[0],b'\x85\x5c\x45')
        shade=1-((x*7+y*17+z*23)%11)*.006
        if tops[x,z]>y+1:shade*=.76
        for ((rows,s),q) in zip(masks,[(x,y,z+1),(x+1,y,z),(x,y+1,z)]):
            if q in visible:continue
            rgb=bytes(int(k*s*shade) for k in color)
            for dy,a,b in rows:
                if 0<=v+dy<H:pix[v+dy][3*(u+a):3*(u+b)]=rgb*(b-a)
    def chunk(t,d):return struct.pack('>I',len(d))+t+d+struct.pack('>I',zlib.crc32(t+d))
    (out/'preview.png').write_bytes(b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>IIBBBBB',W,H,8,2,0,0,0))+chunk(b'IDAT',zlib.compress(b''.join(b'\0'+p for p in pix)))+chunk(b'IEND',b''))
render()

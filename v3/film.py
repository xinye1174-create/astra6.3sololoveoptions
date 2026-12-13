import bpy as b,numpy as np,os
from mathutils import Vector
from math import pi
k=np.loadtxt('v3/full.txt')
T=k[:,0]
P=k[:,1:].reshape(-1,13,2)
P[T<180]*=1.45
D=np.gradient(P,T,axis=0)
def sample(t):
 i=np.searchsorted(T,t,side='right')-1
 dt=T[i+1]-T[i]; u=(t-T[i])/dt
 return P[i]+u*u*(3-2*u)*(P[i+1]-P[i])+dt*u*(1-u)*((1-u)*D[i]-u*D[i+1])
b.ops.wm.read_factory_settings(use_empty=True)
s=b.context.scene
s.render.engine='CYCLES';s.cycles.samples=1;s.cycles.use_denoising=False
s.render.resolution_x=540;s.render.resolution_y=960;s.render.resolution_percentage=100;s.render.fps=30
s.render.image_settings.file_format='PNG';s.view_settings.view_transform='Standard'
s.world=b.data.worlds.new('night');s.world.color=(.007,.014,.035)
b.ops.object.camera_add(location=(0,0,12))
s.camera=b.context.object;s.camera.data.type='ORTHO';s.camera.data.ortho_scale=7.4
def mat(rgb):
 m=b.data.materials.new(str(rgb));m.use_nodes=True
 n=m.node_tree.nodes;L=m.node_tree.links
 g=n.new('ShaderNodeNewGeometry');dot=n.new('ShaderNodeVectorMath');dot.operation='DOT_PRODUCT';dot.inputs[1].default_value=(-.35,.55,.75)
 L.new(g.outputs['Normal'],dot.inputs[0]);add=n.new('ShaderNodeMath');add.operation='MULTIPLY_ADD';add.inputs[1].default_value=.64;add.inputs[2].default_value=.48;L.new(dot.outputs['Value'],add.inputs[0])
 em=n.new('ShaderNodeEmission');em.inputs[0].default_value=(*rgb,1);L.new(add.outputs[0],em.inputs[1]);L.new(em.outputs[0],n.get('Material Output').inputs[0]);return m
from math import sin,cos
from mathutils import Quaternion
s.render.film_transparent=True;s.render.image_settings.color_mode='RGBA'
s.render.use_persistent_data=True
honey=mat((1,.622,.135));light=mat((1,.8,.33));tan=mat((.75,.345,.06))
milk=mat((1,.968,.89));skin=mat((1,.632,.447));lip=mat((.58,.097,.108))
hair=mat((.057,.025,.029));lock=mat((.087,.037,.029));ink=mat((.015,.006,.016))
blush=mat((1,.354,.264));shoe=mat((.73,.591,.47));shade=mat((.48,.25,.22))
pool=[]
def get(m,cone=False):
 global idx
 if idx==len(pool):
  if cone:b.ops.mesh.primitive_cone_add(vertices=24,radius1=1,radius2=.74,depth=2)
  else:b.ops.mesh.primitive_uv_sphere_add(segments=24,ring_count=14)
  o=b.context.object;o.data.materials.append(m)
  for face in o.data.polygons:face.use_smooth=True
  pool.append(o)
 o=pool[idx];idx+=1;return o
def put(m,p,w,d,r,q,cone=False):
 o=get(m,cone);o.location=p;o.scale=(w,d,r);o.rotation_mode='QUATERNION';o.rotation_quaternion=q
def ball(m,p,w,d=None,r=None,q=Quaternion()):
 put(m,p,w,d or w,r or w,q)
def tube(m,a,b,w,taper=False,d=1):
 a,b=Vector(a),Vector(b);v=b-a
 put(m,(a+b)/2,w,w*d,max(.001,v.length*.51),v.to_track_quat('Z','Y'),taper)
def V(x=0,y=0,z=0):return Vector((x,y,z))
def frame(t):
 global idx
 idx=0
 a=sample(t);a[:,0]+=np.clip(32-a[0,0],0,26)*.88
 a[:,0]=np.clip(a[:,0],1,144)
 a[:,0]+=9*np.exp(-((t-773)/12)**2)
 p=[V((x-72.5)*.024,(121-y)*.025,0) for x,y in a]
 h=p[0];sh=(p[1]+p[4])/2;hip=(p[7]+p[10])/2
 for i in [2,3,5,6,8,9,11,12]:
  L=(p[i]-p[i-1]).length
  p[i].z=p[i-1].z+(.16+.42*np.sqrt(max(.01,.78**2-L**2)) if i<7 else (.17 if i in [8,11] else -.16))
 for i in [3,6]:p[i].z=max(.56,p[i].z)
 ball(shade,V(hip.x,min(p[9].y,p[12].y)-.19,-1),.99,.088,.03)
 body=(sh-hip).normalized();side=V(body.y,-body.x)
 for i,j in [(7,-1),(10,1)]:
  u,knee,ankle=p[i:i+3];u+=V(-j*.045,.04)
  tube(skin,u,knee,.208,True);ball(skin,knee,.152)
  tube(skin,knee,ankle,.145,True);ball(skin,ankle,.102)
  hem=u.lerp(knee,.46);tube(honey,hem,u+body*.215,.285,True)
  tube(light,hem,hem.lerp(u,.105),.29,False)
  tube(milk,ankle,ankle.lerp(knee,.18),.12,True)
  foot=ankle+V(j*.065,-.077,.09)
  ball(shoe,foot-V(0,.083),.218,.056,.183)
  ball(milk,foot,.219,.114,.19)
  ball(milk,ankle+V(0,-.03,.07),.135,.135,.168)
  for n in range(2):ball(shoe,foot+V(0,.032+n*.039,.179-n*.025),.075,.01,.011)
 ball(honey,hip+body*.081,.476,.29,.269)
 waist=hip+body*.29
 tube(milk,sh,waist,.431,True,.54);ball(milk,sh,.407,.234,.15)
 tube(tan,waist,waist+body*.043,.376,False,.65)
 ball(light,waist+V(0,.015,.247),.069,.039,.015)
 tube(skin,sh,h,.139);ball(skin,sh+V(0,.055,.015),.155)
 for i,j in [(1,-1),(4,1)]:
  upper,elbow,wrist=p[i:i+3]
  collar=sh+side*j*.304+V(0,0,.088)
  bottom=hip+side*j*(.479+.045*sin(.21*t+j)) -body*.099+V(0,0,.1)
  tube(honey,bottom,collar+body*.092,.212,True,.88)
  tube(light,collar-side*j*.123+body*.077,collar+side*j*.024-body*.274+V(0,0,.145),.081,True)
  tube(honey,upper,sh+side*j*.25,.175)
  ball(honey,upper,.188);tube(honey,upper,elbow,.178,True)
  ball(honey,elbow,.155);tube(honey,elbow,wrist,.155,True)
  tube(light,wrist,wrist.lerp(elbow,.14),.128)
  direction=(wrist-elbow).normalized()
  palm=wrist+direction*.116
  ball(skin,palm,.095,.107,.08)
  for n in range(-1,3):
   off=V(direction.y,-direction.x)*(.035*(n-.5))
   tube(skin,palm+off,palm+off*1.37+direction*(.174-.022*abs(n)),.023,True)
  ball(skin,palm+V(-j*.068,0,.04),.051,.062,.042)
 h.z=.205
 angle=np.clip((sh.x-h.x)*1.1,-.52,.52)
 q=Quaternion((0,0,1),angle)@Quaternion((0,1,0),.32*sin(t*.043)+.26*np.tanh((h.x-sh.x)*4))
 def face(x,y,z):return h+q@V(x,y,z)
 ball(hair,face(0,.04,-.134),.384,.463,.302,q)
 ball(skin,h,.303,.374,.272,q)
 for j in [-1,1]:
  ball(skin,face(j*.291,-.047,.018),.063,.09,.062,q)
  ball(light,face(j*.301,-.135,.07),.032,.045,.031,q)
  eye=face(j*.117,.009,.252)
  blink=.14 if t%111 in [18,19,20] else 1
  ball(ink,eye,.053,.068*blink,.022,q)
  ball(milk,face(j*.117-.013,.028*blink,.273),.015,.019*blink,.01,q)
  tube(ink,face(j*.086,.025,.267),face(j*.183,.044,.226),.012)
  tube(hair,face(j*.076,.105,.251),face(j*.172,.115,.213),.012)
  ball(blush,face(j*.164,-.072,.223),.047,.016,.011,q)
  root=face(j*.315,.082,-.052)
  for n in range(3):
   drift=.085*sin(t*.162+n*.51)+.09*(sample(max(t-4,0))[0,0]-a[0,0])*.08
   end=hip+V(j*(.36+.117*n)+drift,.195+.15*n,-.31)
   middle=sh+V(j*(.36+.087*n),-.23,-.317)
   col=hair if n!=1 else lock
   tube(col,root,middle,.172);ball(col,middle,.17)
   tube(col,middle,end,.171)
  strand=sh+V(.355*j,-.295,.332)
  tube(hair,face(.315*j,.063,.047),strand,.088)
  tube(lock,strand,strand+V(.052*sin(t*.2),-.33,.02),.071)
  fringe=Quaternion((0,0,1),j*.72)
  ball(hair,face(j*.193,.252,.141),.135,.237,.115,q@fringe)
 ball(lip,face(0,-.164,.239),.068,.022,.016,q)
 ball(skin,face(0,-.075,.265),.025,.028,.022,q)
for t in ([0,55,99,231,490,775] if os.getenv('TEST') else range(900)):
 frame(t);s.render.filepath=os.path.abspath('work/full/%03d.png'%t)
 b.ops.render.render(write_still=True)

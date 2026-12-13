#import <AVFoundation/AVFoundation.h>
#import <AppKit/AppKit.h>
#define P CGPointMake
#define pi M_PI
typedef CGPoint V;
CGContextRef c;
void color(int h,float a){CGContextSetRGBFillColor(c,(h>>16)/255.,((h>>8)&255)/255.,(h&255)/255.,a);}
void box(int h,double x,double y,double w,double d){color(h,1);CGContextFillRect(c,CGRectMake(x,y,w,d));}
void oval(int h,double x,double y,double w,double d){color(h,1);CGContextFillEllipseInRect(c,CGRectMake(x-w,y-d,w*2,d*2));}
void line(int h,double w,V a,V b){CGContextSetRGBStrokeColor(c,(h>>16)/255.,((h>>8)&255)/255.,(h&255)/255.,1);CGContextSetLineWidth(c,w);CGContextMoveToPoint(c,a.x,a.y);CGContextAddLineToPoint(c,b.x,b.y);CGContextStrokePath(c);}
void poly(int h,V *p,int n){color(h,1);CGContextAddLines(c,p,n);CGContextClosePath(c);CGContextFillPath(c);}
#define shape(h,...) poly(h,(V[]){__VA_ARGS__},sizeof((V[]){__VA_ARGS__})/sizeof(V))
void grad(int a,int b,double y,double z){
CGColorSpaceRef cs=CGColorSpaceCreateDeviceRGB();
CGFloat k[]={(a>>16)/255.,((a>>8)&255)/255.,(a&255)/255.,1,(b>>16)/255.,((b>>8)&255)/255.,(b&255)/255.,1};
CGGradientRef g=CGGradientCreateWithColorComponents(cs,k,0,2);
CGContextDrawLinearGradient(c,g,P(0,y),P(0,z),0);CGGradientRelease(g);CGColorSpaceRelease(cs);}
void save(double x,double y,double r){CGContextSaveGState(c);CGContextTranslateCTM(c,x,y);CGContextRotateCTM(c,r);}
void pop(){CGContextRestoreGState(c);}
void scene(){
grad(0x77bdd2,0xffebcf,0,410);oval(0xfff7db,418,137,65,65);
for(int i=0;i<3;i++){save(i*205-30,89+i*50,0);oval(0xfff6ea,0,0,74,5);oval(0xfff6ea,20,-5,33,9);pop();}
box(0xbf7760,0,332,540,230);
for(int i=0;i<540;i+=23){box(0xb76955,i,318,16,17);box(0x754951,i,349,7,18);}
save(97,0,0);
box(0xcc8064,-59,218,118,286);box(0xa85f54,21,218,38,286);
box(0xe09571,-34,118,68,103);box(0xb46a55,13,118,21,103);
shape(0x4b4255,P(-43,119),P(0,69),P(43,119));line(0x644758,2,P(0,46),P(0,85));
for(int i=-1;i<=1;i++){oval(0x684353,i*20,142,6,10);box(0x684353,i*20-6,142,12,17);}
box(0x76495a,-71,215,142,9);box(0xffc189,-67,224,134,5);
for(int i=-3;i<=3;i++)box(0x814851,i*16-4,239,8,16);
oval(0x694859,0,190,21,21);oval(0xffda91,0,190,17,17);
line(0x82504b,2,P(0,190),P(-10,182));line(0x82504b,2,P(0,190),P(9,187));
oval(0x714050,0,408,28,36);box(0x714050,-28,408,56,60);pop();
srand(34);for(int i=0;i<150;i++){int x=rand()%540,y=392+rand()%97;if(x<145&&x>44)continue;oval(y<423?0x779887:0x38686b,x,y,14+rand()%28,25+rand()%18);}
box(0xfce7ca,0,485,540,15);grad(0x4ab0bd,0xb0e8dc,500,622);
for(int i=0;i<160;i++)oval(0xd9f7e6,rand()%540,501+rand()%119,2+rand()%16,0.8);
box(0xffebcb,0,622,540,13);box(0xd3a898,0,635,540,29);
grad(0xffdec1,0xd69f93,664,960);
for(int i=-8;i<=8;i++)line(0xd3a299,1,P(270+35*i,664),P(270+150*i,960));
for(int i=0;i<5;i++)box(0xd19f92,0,675+17*i*i,540,1);
}
V mix(V a,V b,double f){return P(a.x+(b.x-a.x)*f,a.y+(b.y-a.y)*f);}
void limb(V a,V b,double w,double v,int h,int shade){
double r=atan2(b.y-a.y,b.x-a.x),d=hypot(b.x-a.x,b.y-a.y);
save(a.x,a.y,r);oval(h,0,0,w,w);oval(h,d,0,v,v);
shape(h,P(0,-w),P(d,-v),P(d,v),P(0,w));
shape(shade,P(0,w*.68),P(d,v*.74),P(d,v),P(0,w));pop();}
int skin=0xffc6a3,skinShade=0xe69779,gold=0xffc748,dark=0xd78828,hair=0x2f2231;
void head(double x,double y,double a,double t){
save(x,y,a);oval(hair,0,-5,51,61);oval(skin,0,1,39,48);
for(int s=-1;s<=1;s+=2){
oval(0xfca38d,24*s,17,8,3);
line(0x653841,2.3,P(s*10,-7),P(s*24,-9));
double e=fmod(t,3.7)<.1?0.12:1;
oval(0x402335,17*s,5,6,7*e);oval(0xfff8e6,17*s-1,3,1.9,2*e);
line(hair,2,P(17*s,1),P(26*s,-1));
oval(0xffdf81,s*40,22,3,6);
}
line(0xda907d,1.6,P(0,14),P(-2,17));
oval(0xbf4b5c,0,28,9,3);line(0xb54754,1.6,P(-10,26),P(0,28));
for(int s=-1;s<=1;s+=2){
color(hair,1);CGContextMoveToPoint(c,-5,-43);CGContextAddCurveToPoint(c,s*8,-13,s*47,-15,s*47,40);CGContextAddCurveToPoint(c,s*68,-19,s*36,-84,-5,-58);CGContextFillPath(c);
line(0x583547,3,P(13*s,-48),P(30*s,-35));}
pop();}
void pose(double t){
double beat=t*32/15.,u=beat*pi,sw=sin(u*.5),pulse=pow(sin(u),2);
double lean=sin(u*.25)*.1,dx=20*sin(u/4),hip=dx+23*sw,hy=543+11*pulse;
int part=(int)beat/8;
double low=part==4||part==5?pow(sin(u/4),2):0;
hy+=40*low;lean+=.32*low;
double rx=270+hip,tx=rx+144*sin(lean)-23*sw,ty=hy-148*cos(lean);
double hx=tx+64*sin(lean),hey=ty-79;
CGContextSetAlpha(c,.28);oval(0x633e55,270+dx,850,132,15);CGContextSetAlpha(c,1);
for(int s=-1;s<=1;s+=2){
double lift=pow(fmax(0,s*sw),4),cross=part>=6?111*lift:0;
V a=P(rx+s*27,hy),b=P(270+s*(77-cross)+dx*.12,822-lift*(part>=6?69:27));
V k=mix(a,b,.49);k.x+=s*(10+low*28)-lift*29;
limb(a,k,27,18,skin,skinShade);limb(k,b,18,10,skin,skinShade);
limb(a,mix(a,k,.39),31,34,gold,dark);
save(b.x,b.y,.15*s*lift);box(0xfff7eb,-12,-16,24,28);
oval(0x674657,s*7,20,30,9);oval(0xfffaf0,s*7,15,30,11);oval(0xfffaf0,0,8,19,14);
line(0xe1bc98,3,P(-8,6),P(8,6));line(0xe1bc98,3,P(-8,11),P(8,11));pop();}
for(int i=-3;i<=3;i++){
V a=P(hx+12*i,hey-5);V b=P(tx+15*i+17*sin(u/2-.6),ty+74);
limb(a,b,17,16,hair,0x482937);limb(b,P(rx+i*19+28*sin(u/2-1),hy+16-abs(i)*11),16,2,hair,0x432c39);}
save(rx,hy,lean);oval(gold,0,-7,60,39);box(gold,-54,-44,108,49);
box(dark,-54,-45,108,8);box(0xffdf87,-11,-46,22,10);pop();
limb(P(rx,hy-55),P(tx,ty+11),41,46,0xfff8ea,0xecd9cf);
limb(P(tx,ty),P(hx,hey+36),16,15,skin,skinShade);
for(int s=-1;s<=1;s+=2){
double flap=sin(u*.5-.8)*12;
shape(gold,P(tx+18*s,ty-13),P(tx+53*s,ty),P(rx+s*76+flap,hy+38),P(rx+35*s+flap,hy+34));
shape(0xffdf82,P(tx+17*s,ty-18),P(tx+40*s,ty-6),P(tx+29*s,ty+44));}
for(int s=-1;s<=1;s+=2){
V start=P(hx+s*39,hey+14),mid=P(tx+s*34,ty+38);
limb(start,mid,10,9,hair,0x553444);
limb(mid,P(tx+s*25+sin(u*.5-.3)*13,ty+92),9,1,hair,0x553444);}
head(hx,hey,lean+.12*sw,t);
for(int s=-1;s<=1;s+=2){
V a=P(tx+48*s,ty+lean*42*s);double q=fmin(31,beat/2);int j=floor(q);
double f=q-j;f=f*f*(3-2*f);
V elbow[2],hand[2];
for(int m=0;m<2;m++){
int n=(j+m)%32;double A=0,B=0;
switch(n/4){
case 0:A=s==-1?.20:1.5;B=s==-1?-.15:3.8;break;
case 1:A=.88;B=-1.48;break;
case 2:A=1.3;B=n%2?-1.65:-.65;break;
case 3:A=s==1?.82:1.6;B=s==1?2.49:1.99;break;
case 4:case 5:A=s==1?.68:1.4;B=s==1?2.65:((n%2)?1.54:.35);break;
case 6:A=-.5;B=-1.97;break;
default:A=n%2?-.22:.49;B=n%2?-1.96:-1.16;}
if(n==0){A=1.45;B=1.75;}if(n>=30){A=.72;B=2.59;}
elbow[m]=P(s*75*cos(A),83*sin(A));hand[m]=P(s*79*cos(B),79*sin(B));}
V e=mix(elbow[0],elbow[1],f),h=mix(hand[0],hand[1],f);
double r=atan2(h.y,h.x)+s*.19*sin(u);
e=P(a.x+e.x,a.y+e.y+5*pulse);V b=P(e.x+71*cos(r),e.y+79*sin(r));
limb(a,e,22,19,gold,dark);limb(e,b,19,15,gold,dark);
save(b.x,b.y,r+s*.31*sin(u));oval(skin,10,0,15,10);
for(int l=-1;l<=2;l++)line(skin,4,P(16,l*4-2),P(32-abs(l)*2,l*5-2));line(skin,6,P(9,4),P(18,13));pop();}
}
int main(){@autoreleasepool{
int w=720,h=1280;CGColorSpaceRef cs=CGColorSpaceCreateDeviceRGB();
for(int i=0;i<900;i++)@autoreleasepool{
c=CGBitmapContextCreate(NULL,w,h,8,4*w,cs,(CGBitmapInfo)kCGImageAlphaPremultipliedLast);
CGContextTranslateCTM(c,0,h);CGContextScaleCTM(c,4./3,-4./3);CGContextSetLineCap(c,kCGLineCapRound);
scene();double t=i/30.;
for(int s=-1;s<=1;s+=2)for(int j=0;j<130;j++){
double f=fmod(j/130.+t*.72,1);oval(0xedffff,270+s*(43+208*f),530-750*f*(1-f)+4*sin(j*37+t*4),1.5,3);}
save(270,846,0);CGContextScaleCTM(c,.92,.96);CGContextTranslateCTM(c,-270,-846);pose(t);pop();

CGImageRef im=CGBitmapContextCreateImage(c);
NSBitmapImageRep *rep=[[NSBitmapImageRep alloc]initWithCGImage:im];
NSData *jpg=[rep representationUsingType:NSBitmapImageFileTypeJPEG properties:@{NSImageCompressionFactor:@.82}];
if(![jpg writeToFile:[NSString stringWithFormat:@"frames/%03d.jpg",i] atomically:NO])return 1;
CGImageRelease(im);CGContextRelease(c);}
CGColorSpaceRelease(cs);}return 0;}

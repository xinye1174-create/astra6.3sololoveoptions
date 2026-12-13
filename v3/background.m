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
int main(){@autoreleasepool{
int w=720,h=1280;CGColorSpaceRef cs=CGColorSpaceCreateDeviceRGB();
for(int i=0;i<900;i++)@autoreleasepool{
c=CGBitmapContextCreate(NULL,w,h,8,4*w,cs,(CGBitmapInfo)kCGImageAlphaPremultipliedLast);
CGContextTranslateCTM(c,0,h);CGContextScaleCTM(c,4./3,-4./3);CGContextSetLineCap(c,kCGLineCapRound);
scene();double t=i/30.;
for(int s=-1;s<=1;s+=2)for(int j=0;j<130;j++){
double f=fmod(j/130.+t*.72,1);oval(0xedffff,270+s*(43+208*f),530-750*f*(1-f)+4*sin(j*37+t*4),1.5,3);}

CGImageRef im=CGBitmapContextCreateImage(c);
NSBitmapImageRep *rep=[[NSBitmapImageRep alloc]initWithCGImage:im];
NSData *jpg=[rep representationUsingType:NSBitmapImageFileTypeJPEG properties:@{NSImageCompressionFactor:@.82}];
if(![jpg writeToFile:[NSString stringWithFormat:@"work/bg/%03d.jpg",i] atomically:NO])return 1;
CGImageRelease(im);CGContextRelease(c);}
CGColorSpaceRelease(cs);}return 0;}

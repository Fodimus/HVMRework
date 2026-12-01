// Rasterizes one archived costume attachment into a floating-point RGBA canvas.
// Matches import_battle_figures.render, including overwriting shared triangle edges
// within an attachment before compositing the attachment once.
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <vector>

#ifdef _WIN32
#define EXPORT __declspec(dllexport)
#else
#define EXPORT __attribute__((visibility("default")))
#endif

extern "C" EXPORT void draw_appearance_attachment(
    float* canvas, int width, int height, const double* xy, const double* uv, int vertices,
    const int* triangles, int triangleCount, const uint8_t* texture, int tw, int th, const double* tint)
{
    double x0=xy[0],x1=x0,y0=xy[1],y1=y0;
    for(int i=1;i<vertices;++i){
        x0=std::min(x0,xy[2*i]); x1=std::max(x1,xy[2*i]);
        y0=std::min(y0,xy[2*i+1]); y1=std::max(y1,xy[2*i+1]);
    }
    int l=std::max(0,(int)std::floor(x0)), t=std::max(0,(int)std::floor(y0));
    int r=std::min(width,(int)std::ceil(x1)), b=std::min(height,(int)std::ceil(y1));
    if(l>=r||t>=b) return;
    int stride=r-l;
    thread_local std::vector<float> layer;
    layer.assign((size_t)stride*(b-t)*4,0.f);
    for(int tri=0;tri<triangleCount;tri++){
        int a=2*triangles[3*tri], c=2*triangles[3*tri+1], d=2*triangles[3*tri+2];
        double dx1=xy[c]-xy[a],dy1=xy[c+1]-xy[a+1],dx2=xy[d]-xy[a],dy2=xy[d+1]-xy[a+1];
        double det=dx1*dy2-dx2*dy1;
        if(std::abs(det)<.00001) continue;
        int left=std::max(l,(int)std::floor(std::min({xy[a],xy[c],xy[d]})));
        int right=std::min(r,(int)std::ceil(std::max({xy[a],xy[c],xy[d]})));
        int top=std::max(t,(int)std::floor(std::min({xy[a+1],xy[c+1],xy[d+1]})));
        int bottom=std::min(b,(int)std::ceil(std::max({xy[a+1],xy[c+1],xy[d+1]})));
        for(int y=top;y<bottom;y++) for(int x=left;x<right;x++){
            double px=x+.5-xy[a],py=y+.5-xy[a+1];
            double u=(px*dy2-py*dx2)/det,v=(py*dx1-px*dy1)/det;
            if(u<-.00001||v<-.00001||u+v>1.00001) continue;
            double tx=std::clamp(uv[a]+u*(uv[c]-uv[a])+v*(uv[d]-uv[a]),0.,1.)*(tw-1);
            double ty=std::clamp(uv[a+1]+u*(uv[c+1]-uv[a+1])+v*(uv[d+1]-uv[a+1]),0.,1.)*(th-1);
            int ax=(int)tx,ay=(int)ty,bx=std::min(ax+1,tw-1),by=std::min(ay+1,th-1);
            double fx=tx-ax,fy=ty-ay;
            float* dest=&layer[4*((y-t)*stride+x-l)];
            for(int ch=0;ch<4;ch++){
                double s=(1-fx)*(1-fy)*texture[4*(ay*tw+ax)+ch]+(1-fx)*fy*texture[4*(by*tw+ax)+ch]
                       + fx*(1-fy)*texture[4*(ay*tw+bx)+ch]+fx*fy*texture[4*(by*tw+bx)+ch];
                dest[ch]=(float)(s*tint[ch]/255.);
            }
        }
    }
    for(int y=t;y<b;y++) for(int x=l;x<r;x++){
        float* dest=canvas+4*(y*width+x);
        const float* src=&layer[4*((y-t)*stride+x-l)];
        float alpha=src[3];
        if(alpha==0) continue;
        for(int ch=0;ch<3;ch++) dest[ch]=src[ch]*alpha+dest[ch]*(1-alpha);
        dest[3]=alpha+dest[3]*(1-alpha);
    }
}

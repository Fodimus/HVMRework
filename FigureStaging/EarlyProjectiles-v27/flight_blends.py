"""Bake original slot modes to UGUI-friendly layers with a straight-alpha fallback."""
from pathlib import Path
import struct
import numpy as np
from PIL import Image
from battle_figure_rig import RigReader
from import_battle_figures import draw_triangles

MODES=("normal","additive","multiply","screen")
BACKGROUNDS=((24,29,39),(127,127,127),(235,237,244),(255,255,255))
CELL=160


def original_slots(src):
    r=RigReader(src)
    header=struct.unpack_from("<HHff8H",r.data);offset=header[0]
    for _ in range(header[4]+header[5]): offset=r.next(offset)
    result=[]
    for _ in range(header[7]):
        _,name,_,_,blend,_=r.shorts(offset,6)
        result.append((r.text(offset,name),MODES[blend]))
        offset=r.next(offset)
    return result


def layer_of(draw,radius):
    # The stock baker's centred axes, UV orientation and original attachment tints.
    points=(draw.vertices+radius)*(CELL/(2*radius))
    lo=np.maximum(np.floor(points.min(0)).astype(int),0)
    hi=np.minimum(np.ceil(points.max(0)).astype(int),CELL)
    result=np.zeros((CELL,CELL,4),np.float32)
    if np.all(hi>lo):result[lo[1]:hi[1],lo[0]:hi[0]]=draw_triangles(draw,points,lo,hi)
    return np.clip(result,0,1)


def over(destination,rgba,mode):
    rgb=rgba[...,:3];a=rgba[...,3:]
    if mode=="normal":return rgb*a+destination*(1-a)
    if mode=="additive":return np.minimum(1,destination+rgb*a)
    if mode=="multiply":return destination*(1-a+a*rgb)
    assert mode=="screen"
    return destination+(1-destination)*rgb*a


def encode(premult,alpha):
    return np.clip(np.concatenate((premult/np.maximum(alpha,1e-9),alpha),axis=2),0,1)


def pixels(image):
    return np.uint8(np.clip(image*255+.5,0,255))


def bake_layers(rig,src,out,skill):
    slots=original_slots(src); groups=[]
    for index,(name,mode) in enumerate(slots):
        if not groups or groups[-1]["mode"]!=mode:groups.append({"mode":mode,"slots":[],"names":[]})
        groups[-1]["slots"].append(index);groups[-1]["names"].append(name)
    group_by_slot={slot:i for i,g in enumerate(groups) for slot in g["slots"]}
    slot_by_uv={id(a.uvs):slot for (slot,name),a in rig.attachments.items()}
    duration=rig.clips["loop"][0]
    poses=[rig.pose("loop",duration*(i+.5)/16) for i in range(16)]
    # Keep a two-pixel transparent gutter on all edges for bilinear sheet sampling.
    all_points=np.concatenate([p.vertices for draws in poses for p in draws])
    radius=float(np.ceil(np.max(np.abs(all_points))*CELL/(CELL-4))+2)
    layers=[Image.new("RGBA",(640,640)) for g in groups]
    fallback=Image.new("RGBA",(640,640))
    max_exact_error=0;max_fallback_error=0;fallback_errors=[];source_frames=[]
    for frame,draws in enumerate(poses):
        grouped=[[] for g in groups];group_order=[]
        for draw in draws:
            idx=group_by_slot[slot_by_uv[id(draw.uvs)]]
            group_order.append(idx);grouped[idx].append(layer_of(draw,radius))
        assert group_order==sorted(group_order),"Animated order crosses blend groups; preserve per-frame order first"
        tile=(frame%4*CELL,frame//4*CELL)
        black=np.zeros((CELL,CELL,3),np.float32);white=np.ones_like(black)
        observed=[black+np.array(bg,dtype=np.float32)/255 for bg in BACKGROUNDS]
        decoded=[d.copy() for d in observed]
        for i,(parts,g) in enumerate(zip(grouped,groups)):
            mode=g["mode"]
            if not parts:continue
            rgb=np.full_like(black,1 if mode=="multiply" else 0)
            alpha=np.zeros((CELL,CELL,1),np.float32)
            for part in parts:
                rgb=over(rgb,part,mode)
                alpha=1-(1-alpha)*(1-part[...,3:])
                black=over(black,part,mode);white=over(white,part,mode)
                observed=[over(d,part,mode) for d in observed]
            if mode=="normal":rgba=encode(rgb,alpha)
            elif mode=="multiply":
                amount=1-rgb;peak=amount.max(2,keepdims=True)
                rgba=np.concatenate((1-amount/np.maximum(peak,1e-9),peak),2)
            else:rgba=encode(rgb,rgb.max(2,keepdims=True))
            packed=pixels(rgba)
            layers[i].paste(Image.fromarray(packed),tile)
            decoded=[over(d,packed.astype(np.float32)/255,mode) for d in decoded]
        # A single straight RGBA preserves the source on black and preserves dark
        # ordinary paint. Coloured transmission requires the ordered blend layers.
        alpha=np.maximum(black.max(2,keepdims=True),(1-white+black).max(2,keepdims=True))
        compact=pixels(encode(black,alpha))
        fallback.paste(Image.fromarray(compact),tile)
        for bg,reference,exact in zip(BACKGROUNDS,observed,decoded):
            src=pixels(reference)
            error=np.abs(pixels(exact).astype(int)-src.astype(int))
            max_exact_error=max(max_exact_error,int(error.max()))
            approx=over(np.array(bg,dtype=np.float32)/255,compact.astype(np.float32)/255,"normal")
            approx_error=np.abs(pixels(approx).astype(int)-src.astype(int))
            active=alpha[:,:,0]>.02
            max_fallback_error=max(max_fallback_error,int(approx_error.max()))
            if np.any(active):fallback_errors.extend(approx_error[active].mean(1).tolist())
        source_frames.append([Image.fromarray(pixels(d)) for d in observed])
    assert max_exact_error<=4,(skill,max_exact_error)
    fallback.save(out/f"Projectile{skill}.png",optimize=True)
    result=[]
    for i,(layer,g) in enumerate(zip(layers,groups)):
        if layer.getchannel("A").getbbox() is None:continue
        stem=f"Projectile{skill}-layer{i:02}-{g['mode']}"
        folder=out/"BlendLayers";folder.mkdir(exist_ok=True)
        layer.save(folder/(stem+".png"),optimize=True)
        result.append({"texture":"BlendLayers/"+stem,**g})
    return result,source_frames,{"sourceSlotModes":slots,"maxChannelErrorLayeredOf255":max_exact_error,
        "maxChannelErrorFallbackOf255":max_fallback_error,"fallbackMeanAbsoluteChannelErrorActivePixels":round(float(np.mean(fallback_errors)),3),
        "testBackgroundsRGB":BACKGROUNDS,"frameGutterPixels":2}

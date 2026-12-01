"""Check the exact published JPEG at each painted skill slot in the released PDF."""
from functools import lru_cache
from hashlib import sha256

import build as guide


@lru_cache(maxsize=None)
def file_digest(path):
    return sha256(path.read_bytes()).digest()


def page_images(page,size=32):
    placements={}
    operations=page.get_contents().operations
    for i,(arguments,operator) in enumerate(operations):
        if operator!=b"Do" or i==0 or operations[i-1][1]!=b"cm":
            continue
        width,skew,tilt,height,x,y=map(float,operations[i-1][0])
        if (abs(max(width,height)-size)>.01 or abs(x+width/2-guide.L-size/2)>.01 or skew or tilt):
            continue
        center=round(float(page.mediabox.height)-y-height/2,2)
        image=page["/Resources"]["/XObject"][arguments[0]]
        assert center not in placements and image["/Subtype"]=="/Image"
        assert "/DCTDecode" in image["/Filter"]
        placements[center]=sha256(image.get_data()).digest()
    return placements


def verify_all(reader,previous=None):
    total=old_count=0
    portraits=old_portraits=0
    unique=set()
    for unit in guide.units:
        uid=unit["id"]
        cards=guide.profiles[uid][0]
        for part,(start,end) in enumerate(guide.eachrange(unit)):
            number=guide.card_start[uid]+part
            page=reader.pages[number-1]
            icons=page_images(page)
            assert len(icons)==end-start,(uid,number,len(icons),end-start)
            before=page_images(previous.pages[number-1]) if previous else {}
            if part==0:
                head=page_images(page,63)
                assert head=={79.5:file_digest(guide.image_for(unit))},(uid,number,"portrait")
                portraits+=1
                if previous:
                    old_head=page_images(previous.pages[number-1],63)
                    if old_head:
                        assert head==old_head,(uid,"previous portrait")
                        old_portraits+=1
                    else:
                        assert uid in guide.combat_portraits,(uid,"new portrait needs combat-frame attribution")
            y=92 if part else guide.intro(unit)
            for slot in range(start,end):
                name=str(guide.groups[uid][slot]["icon"])
                unique.add(name)
                center=round(y+9+16,2)
                assert name in guide.icons and center in icons,(uid,slot+1,name,number,center)
                assert icons[center]==file_digest(guide.icons[name]),(uid,slot+1,name,number,"wrong JPEG")
                if center in before:
                    assert before.pop(center)==icons[center],(uid,slot+1,"replaced existing art")
                    old_count+=1
                y+=cards[slot]["h"]
                total+=1
            assert not before,(number,"old icon moved")
    assert (total,len(unique),portraits)==(2405,1841,477)
    if previous:
        expected_icons,expected_portraits=(1830,443) if len(previous.pages)==934 else (2405,477)
        assert old_count==expected_icons,(old_count,expected_icons)
        assert old_portraits==expected_portraits,(old_portraits,expected_portraits)
    print(f"{total} skill slot JPEG placements, {len(unique)} distinct icon keys"+
          (f", {total-old_count} newly filled and {old_count} previous placements unchanged" if previous else ""))
    print(f"{portraits} verified card portraits: 443 published portraits, 34 first idle frames")

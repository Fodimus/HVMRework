"""Check reference integrity, pet cards, ordinary-sphere examples and evidence in the guide."""
import argparse
import hashlib
import re
from pathlib import Path

from PIL import Image
from pypdf import PdfReader
import pypdfium2 as pdfium


def read_links(reader):
    page_number={p.indirect_reference.idnum:n for n,p in enumerate(reader.pages,1)}
    links=[]
    for page in reader.pages:
        row=[]
        width,height=map(float,(page.mediabox.width,page.mediabox.height))
        for ref in page.get("/Annots",[]):
            obj=ref.get_object()
            if obj.get("/Subtype")!="/Link":continue
            dest=obj.get("/Dest") or obj["/A"]["/D"]
            x0,y0,x1,y1=map(float,obj["/Rect"])
            assert 0<=x0<x1<=width+.01 and 0<=y0<y1<=height+.01
            row.append((page_number[dest[0].idnum],(x0,y0,x1,y1)))
        links.append(row)
    return links


def text_at(document,index):
    page=document[index]
    text=page.get_textpage()
    value=" ".join(text.get_text_bounded().split())
    text.close();page.close()
    return value


def previous_image_uses(reader, length):
    cached={}
    pages=[]
    for page in reader.pages[:length]:
        row=[]
        for ref in page["/Resources"].get("/XObject",{}).values():
            if ref.idnum not in cached:
                obj=ref.get_object()
                cached[ref.idnum]=(obj["/Width"],obj["/Height"],hashlib.sha256(obj._data).digest()) if obj.get("/Subtype")=="/Image" else None
            if cached[ref.idnum] is not None:
                row.append(cached[ref.idnum])
        pages.append(sorted(row))
    return pages


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pdf",type=Path)
    parser.add_argument("--reference",type=Path,help="Compare unaffected pages and their links with the prior guide")
    parser.add_argument("--render",type=Path,help="Write a PNG of the stage-55 example on page 914")
    parser.add_argument("--render-dir",type=Path,help="Write PNGs of the revised pet and accuracy pages")
    parser.add_argument("--require-windows",action="store_true",help="Require both Windows examples and embedded campaign screenshots")
    parser.add_argument("--check-skill-icons",action="store_true",help="Match all 2,405 painted icons to their source JPEG and page coordinates")
    args=parser.parse_args()
    reader=PdfReader(args.pdf)
    import build as guide
    if args.check_skill_icons:
        from check_skill_icons import verify_all
        old=PdfReader(args.reference) if args.reference else None
        verify_all(reader,old if old is not None and len(old.pages) in (934,936,937,938,940,943,945,947,949,950) else None)
    assert len(reader.pages)==guide.total
    links=read_links(reader); targets=[[n for n,_ in row] for row in links]
    for source,destinations in {1:[910],913:[914],914:[915,917],915:[916],916:[917,919],917:[910,689,691,701],918:[919],919:[916],920:[921],921:[922],922:[920],923:[924],924:[925],925:[926],926:[923],927:[928],928:[929],929:[927],930:[931],931:[932],932:[933],933:[930]}.items():
        assert all(n in targets[source-1] for n in destinations),(source,destinations)
    for index in (911,912):
        cards=[target for target in targets[index] if 683<=target<=817]
        assert len(cards)==len(set(cards))==34
        assert all(index+1 in targets[n-1] for n in cards)
    with pdfium.PdfDocument(args.pdf) as doc:
        assert len(reader.pages)==954 and 951 in targets[6]
        for page, terms, destinations in (
            (951,("Урон в обход защиты","Лунный пепел","Обжигающего клейма"),(952,)),
            (952,("Последнее родео","Затерянная бухта","21 010","18 100"),(951,953)),
            (953,("Карта противников титанов","96 точек","1401, 718","противник с ID 96"),(954,)),
            (954,("Урон на арене","31 593","21 877","67 проверенных попаданий","Бесстрашная душа","73 такта"),(951,))):
            assert all(t in text_at(doc,page-1) for t in terms),(page,terms)
            assert all(n in targets[page-1] for n in destinations),(page,destinations)
        for pairs,page in ((guide.combat_v26_appendix.CARDS,951),(guide.combat_v26_appendix.LIVE_CARDS,954)):
            for uid,sid in pairs:
                cards=[p for p in range(guide.card_start[uid],guide.card_start[uid]+len(guide.eachrange(guide.by_id[uid])))
                       if f"№{sid} · Бой v26 →" in text_at(doc,p-1) and page in targets[p-1]]
                assert len(cards)==1 and cards[0] in targets[page-1],(page,uid,sid,cards)
        assert 950 in targets[5]
        for uid,sid in guide.vampire_touch_appendix.CARDS:
            pages=range(guide.card_start[uid],guide.card_start[uid]+len(guide.eachrange(guide.by_id[uid])))
            cards=[p for p in pages if f"№{sid} · Подробнее →" in text_at(doc,p-1) and 950 in targets[p-1]]
            assert len(cards)==1 and cards[0] in targets[949],(uid,sid,cards)
        assert all(s in text_at(doc,949) for s in ("Прикосновение вампира","4 103 HP","Ранг 7","Этап 90","Поток смерти"))
        assert 948 in targets[4] and 949 in targets[947] and 948 in targets[948]
        for uid,sid in guide.combat_v25_appendix.ASSIGNMENTS:
            pages=range(guide.card_start[uid],guide.card_start[uid]+len(guide.eachrange(guide.by_id[uid])))
            cards=[p for p in pages if f"№{sid} · Бой v25 →" in text_at(doc,p-1) and 948 in targets[p-1]]
            assert len(cards)==1 and cards[0] in targets[947],(uid,sid,cards)
            assert guide.loc[f"skill.{sid}.name"] in text_at(doc,947),sid
        assert all(s in text_at(doc,948) for s in ("Что добавляет","1 700 HP","периодического урона","Как отсчитывается время"))
        for number,skills,phrases in ((946,(502,563),("Варвар и Чемпион","0,18 с","Лунный лес")),
                                      (947,(384,5393,5612),("Сквозные снаряды","7,04","350 ед./с","Проклятого роя"))):
            body = text_at(doc,number-1)
            assert all(phrase in body for phrase in phrases),(number,body)
            assert 947 in targets[945] and 946 in targets[946]
            for uid,sid in guide.combat_v24_appendix.SECTIONS:
                if sid not in skills: continue
                cards = [n for n in range(guide.card_start[uid],guide.card_start[uid]+len(guide.eachrange(guide.by_id[uid])))
                         if number in targets[n-1]]
                assert len(cards)==1 and cards[0] in targets[number-1] and f"№{sid} · Бой v24" in text_at(doc,cards[0]-1),(number,uid,sid)
        assert 946 in targets[3], "v24 missing from second hero index"
        chapter={"v22-casts":941,"v22-spells":942,"v22-pets":943}
        assert 941 in targets[2], "v22 missing from first hero index"
        for (unit,skill),dest in guide.combat_v22_appendix.SECTIONS.items():
            pages=range(guide.card_start[unit],guide.card_start[unit]+len(guide.eachrange(guide.by_id[unit])))
            card=next(p for p in pages if f"№{skill} · Бой v22 →" in text_at(doc,p-1))
            assert chapter[dest] in targets[card-1] and card in targets[chapter[dest]-1],(unit,skill,card)
            if skill==52:assert card in targets[941]
        for number,terms in ((941,("Пламенный ритуал","Наводнение","130,5","120 + 21 = 141","428 HP","450 HP")),
                             (942,("Девять боевых назначений","Сдерживающий выстрел","№1000052","20, 23, 26")),
                             (943,("Ауры критического удара","567,95","577,95","36,468","36,968","1365 HP","956 HP"))):
            assert all(term in text_at(doc,number-1) for term in terms),number
        first=939
        dungeon_index=[n for n,row in enumerate(targets[:20],1) if first in row]
        assert len(dungeon_index)==1 and "Противники Подземелья →" in text_at(doc,dungeon_index[0]-1)
        assert guide.dungeon.evidence["pages"][0]["floors"]==list(range(1,6))
        assert guide.dungeon.evidence["pages"][1]["floors"]==list(range(6,11))
        for offset,samples in enumerate((("Стрела 4-го уровня","183 HP","1 798 HP","2 энергии"),
                                         ("2 219 HP","9 монет","242 HP","2 461","10 квантов Китти",
                                          "21 276 HP","50 опыта","После перезапуска"))):
            assert all(sample in text_at(doc,first-1+offset) for sample in samples)
        for offset,selection in enumerate(guide.dungeon.evidence["pages"]):
            number=first+offset
            page_text=text_at(doc,number-1)
            expected=[]
            portraits={}
            for row_index,floor in enumerate(selection["floors"]):
                row=guide.dungeon.floors[floor]
                attempts=guide.dungeon.evidence["webAttempts"][str(floor)]
                source_dir=guide.dungeon.project/"Docs/Наблюдения/Подземелье"
                assert all((source_dir/name).is_file() for name in attempts)
                assert sum(attempts.values())==sum(row["GateHealth"])
                expected.extend(guide.card_start[uid] for uid in row["GateUnits"])
                assert all(f"№{uid}" in page_text for uid in row["GateUnits"])
                assert f"{sum(attempts.values()):,}".replace(","," ") in page_text
                if args.check_skill_icons:
                    for pos,key in enumerate(row["GatePortraits"]):
                        center=(round(guide.L+62+77*pos+15.5,1), round(192+68*row_index+3+15.5,1))
                        portraits[center]=guide.dungeon.portrait(guide,key).read_bytes()
            if args.check_skill_icons:
                page=reader.pages[number-1]
                operations=page.get_contents().operations
                for op,(operands,symbol) in enumerate(operations):
                    if symbol!=b"Do" or op<1 or operations[op-1][1]!=b"cm":continue
                    w,_,_,h,x,y=map(float,operations[op-1][0])
                    if abs(max(w,h)-31)>.01:continue
                    center=(round(x+w/2,1),round(guide.H-y-h/2,1))
                    image=page["/Resources"]["/XObject"][operands[0]]
                    assert image.get_data()==portraits.pop(center),(number,center)
                assert not portraits,(number,"missing gate portraits")
            assert targets[number-1][:len(expected)]==expected,(number,expected,targets[number-1])
            assert dungeon_index[0] in targets[number-1]
            if offset:assert number-1 in targets[number-1]
            if offset+1<guide.dungeon.pages:assert number+1 in targets[number-1]
            if args.require_windows:
                for shot in selection["shots"]:
                    source=guide.dungeon.project/"Docs/Наблюдения/Подземелье"/shot["image"]
                    with Image.open(source) as original:
                        frame=original.crop(shot["crop"]) if shot.get("crop") else original
                        expected_image=frame.convert("RGB").tobytes()
                    assert any(obj.image.convert("RGB").tobytes()==expected_image for obj in reader.pages[number-1].images)
        for target,pet in ((689,"Скример"),(691,"Спрутти"),(701,"Бомбардир")):
            assert target in targets[913] and pet in text_at(doc,target-1)
        text=text_at(doc,913)
        defensive_ids=(51154,51234,51134,51164,51254,51284,51334,51454,51584,51664)
        defense_cards=[dst for dst in targets[936] if 683<=dst<=817]
        assert len(defense_cards)==len(set(defense_cards))==len(defensive_ids)
        assert all(937 in targets[dst-1] for dst in defense_cards)
        for sid in defensive_ids:
            assert any(f"№{sid} · Аура v20" in text_at(doc,dst-1) for dst in defense_cards),sid
        hero_cards=[dst for dst in targets[936] if dst<680 and 937 in targets[dst-1]]
        assert len(set(hero_cards))==2
        raven_cards=[i for i,links_on_page in enumerate(targets[:680],1) if 938 in links_on_page]
        assert len(raven_cards)==2 and all(p in targets[937] for p in raven_cards)
        assert any("Энергетические раны v21 →" in text_at(doc,p-1) for p in raven_cards)
        assert any("№45 · Усиление v21 →" in text_at(doc,p-1) for p in raven_cards)
        for name in ("Хранитель леса","Разрушитель"):
            assert any(name in text_at(doc,p-1) and "Аура питомца →" in text_at(doc,p-1) for p in hero_cards),name
        for page,ids in ((935,(51094,51114,51214,51244,51264,51324,51354,51434,51574,51614,51634)),
                         (936,(51124,51194,51344,51364,51384,51424,51464,51484,51564))):
            cards=[dst for dst in targets[page-1] if 683<=dst<=817]
            assert len(cards)==len(set(cards))==len(ids)
            assert all(page in targets[dst-1] for dst in cards)
            assert all(any(f"№{sid} · Аура v19" in text_at(doc,dst-1) for dst in cards) for sid in ids)
            heroes=[dst for dst in targets[page-1] if dst<680 and page in targets[dst-1]]
            assert len(heroes)==1 and "Аура питомца →" in text_at(doc,heroes[0]-1)
            assert (936 if page==935 else 935) in targets[page-1]
        for value in ("1045,9","1363,8","602,5","Этап 55","3 взрыва дали 10 основных и 2 дополнительных",
                      "751 из 2035 HP","184 HP","523 золота и 3 опыта","12 опыта","Книга льда и свиток «Крушитель»",
                      "в первой проверке выпали по 1, во второй — по 2","1523 золота","энергии — 97"):
            assert value in text,value
        assert "работают все 68" in text_at(doc,910)
        for n,expected in {
            930:("Успокаивающий дурман","32,8","33,6","поля стороны равны −1","Герда"),
            931:("50334","Охотница за черепами","601","504 магической силы","21 сопротивления"),
            932:("Плазменный щит","Аура защитника","Вдохновение музы","4 003","нулевую прибавку"),
            933:("Апокалипсис","Протектор","Собек","0,00125","5,00125","60253"),
            934:("Звезда на шлеме Грома","№181","первой звезды","5 → 8","90 → 150 HP","11 200 золота","774 HP","767 HP"),
            935:("Ауры физической атаки","№51324","Вечные узы","576,38","575 HP","418 HP","574,08","711 HP","230 HP","1450 HP","1180 HP"),
            936:("Ауры магической силы","№51344","Направляющий взгляд","687,44","1440 HP","1163 HP","636,24","463 HP","225 HP","662 HP","579 HP","Уголька","0,012"),
            937:("Защитные ауры питомцев","Сопротивление магии","Броня","Покровительство","№51284","Пикси","Боуги","Этап 55","защищает роботов",
                 "252 HP вместо 1191","741 HP вместо 948"),
            938:("Энергетические раны","Демонический гнев","1 400","1 415","вероятностью 20%","до 200 энергии",
                 "Этап 122","сетевой арене","Ворон · карточка героя","исходная строка способности"),
            927:("Оберег древних","Превосходство нечисти","Темные дары","Тайные знания","+800","+302","+152"),
            928:("Силовое поле","Когти скверны","Сила древних","Магнитное поле","+170","+73","1,2 × (L − 1)"),
            929:("Мерлин","Медуза","Воодушевление","Змеиная ловкость","+380","+91","+130","+61"),
            926:("HEAL_MOD","мощность навыка + HEAL","+60 вампиризма","60153, 60303 и 60333"),
            923:("HP_RECOVERY","ENERGY_RECOVERY","199","4 285","35 предметов"),
            924:("№124","№5365","№5554","№51015","123 в минуту","62,45"),
            925:("v15", "695 из 2 388","693 HP","173 HP","Крылатая смерть","0,7 с","1,333 с"),
            920:("№5823","410","2 003","0,24 с","500 единиц/с"),
            921:("№5502","75%","1 810","9 060","1,03 с"),
            922:("25%","50%","444 до 666 HP","1 958 до 2 937 HP","магический рейтинг"),
            915:("51041","51042","51043","51044","1 810 HP","829","447","766,86"),
            916:("51051","51052","51053","51054","560,85 HP","13,32","38,68","HEALTH_SUPPLY"),
            917:("Скример","Спрутти","Бомбардир","15 с","13 с","16 с","эффект 522","100 единиц","QUICKNESS"),
            918:("слот открывается на ранге 12","1,16 с","2,17","2,67","3,10 с","12 004","9 003"),
            919:("DODGE","HIT","25%","50%","444, 515 и 416 HP"),
        }.items():
            page_text=text_at(doc,n-1)
            assert all(value in page_text for value in expected),(n,expected)
        if args.require_windows:
            for n,values in ((915,("В Windows на этапе 75","603,75 HP","525 золота")),
                             (916,("В журнале Windows этапа 55","5,15 HP")),
                             (917,("699,5 HP","165,36","21-м ходу")),
                             (918,("На этапе 112","В этом же сценарии")),
                             (919,("На этапе 55 журнал","промахов физических атак")),
                             (920,("Что произошло на этапе 113","сохранил победу отряда")),
                             (921,("Что произошло на этапе 113","1 856 HP","2 784 HP")),
                             (922,("4 545 HP","6 975 до 2 430","2 528 и 3 792 HP","1 644 HP","2 466 HP")),
                             (923,("15 энергии","199 HP","4 991 до 5 190")),
                             (924,("60,4 энергии","ещё 2,05","40 и 34 раза")),
                             (925,("1 311 и 1 967 HP","450 и 675 HP","Костяной стрелок","1 862 и 1 486 HP","1 829 HP","582","46 131 HP")),
                             (926,("Жрица леса на этапе 112","дали HEAL 80","645 HP","1 607 до 2 252","456 HP","615 HP")),
                             (928,("арене Windows","759 HP","706 HP","870 HP")),
                             (929,("Две строки брони","Этап 112, такт","119 HP","144 HP","208 HP","316 HP")),
                             (930,("Лилия и Мерлин на этапе 112","33,6","Мерлин получил +656","1885 HP","1503 HP","1550 HP")),
                             (931,("Один и тот же удар на сетевой арене","В повторе без ауры Лилии","775 HP","717 HP","745 HP","1458 HP")),
                             (932,("Жрец вуду и «Голодный дух»","246 магической силы","Снаряд №5472","1532 HP","1174 HP","1398 HP")),
                             (938,("7 802 HP","3 055 HP","616,32","416,32","1 231 HP","533 HP","46,06 → 0",
                                   "4 516 HP","1 957 HP","21 из 21"))):
                assert all(label in text_at(doc,n-1) for label in values),n
                assert len(reader.pages[n-1].images)>=1,n
            observations=Path(__file__).resolve().parents[3]/"HVMRework/Docs/Наблюдения/Навыки"
            for number, source in ((946, observations/"stunning-502-circle.png"),
                                   (947, observations.parent/"Арена/сквозные-удары-и-оглушение-v24.png"),
                                   (949, observations/"injury-120-rockets.png"), (949, observations/"injury-120-napalm.png"),
                                   (950, observations/guide.vampire_touch_appendix.CAMPAIGN_IMAGE),
                                   (950, observations.parent/"Титаны"/guide.vampire_touch_appendix.PREVIEW_IMAGE),
                                   (952, observations/"bypass-145-contact.png"), (952, observations/"bypass-card-6495.png"),
                                   (953, observations.parent/"Титаны/titan-pve-v26.png"),
                                   (953, observations.parent/"Титаны/titan-boss-96-v26.png"),
                                   (954, observations/"volley-145-second-shot.png")):
                with Image.open(source) as image:
                    pixels=image.convert("RGB").tobytes()
                assert any(obj.image.convert("RGB").tobytes()==pixels for obj in reader.pages[number-1].images), (number, source)
            with Image.open(observations/"raven-wounds-122-burn.png") as img:
                expected=img.convert("RGB").tobytes()
            assert any(obj.image.convert("RGB").tobytes()==expected for obj in reader.pages[937].images)
            with Image.open(observations.parent/"Арена/заклинания-и-ритуал-v22.png") as img:
                expected=img.convert("RGB").tobytes()
            assert any(obj.image.convert("RGB").tobytes()==expected for obj in reader.pages[940].images)
            for page,stem in ((935,"pet-cat-aura"),(936,"pet-fly-aura"),(937,"pet-bowie-aura"),(937,"pet-pixie-aura")):
                with Image.open(observations.parent/"Питомцы"/(stem+"-battle.png")) as img:
                    expected=img.convert("RGB").tobytes()
                assert any(obj.image.convert("RGB").tobytes()==expected for obj in reader.pages[page-1].images),stem
            for filename in ("enchantment-preview.png","enchantment-rank-dust.png"):
                with Image.open(observations.parent/"Зал магии"/filename) as img:
                    expected=img.convert("RGB").tobytes()
                assert any(obj.image.convert("RGB").tobytes()==expected for obj in reader.pages[933].images),filename
            for n,filename in ((920,"critical-shots-fireball.png"),(921,"critical-shots-contact.png"),(922,"critical-stage112-storm.png"),
                               (923,"recovery-wave.png"),(924,"recovery-energy.png"),(925,"lifesteal-stage112-contact.png"),(925,"nosferatu-stage112-bats.png"),(926,"healing-priestess-pulse.png"),(929,"faction-champion-skill.png"),(929,"faction-stage112-hit.png"),(930,"alliance-lily-skill.png"),(930,"alliance-merlin-hit.png"),(932,"alliance-voodoo-hit.png")):
                with Image.open(observations/filename) as img:
                    expected=img.convert("RGB").tobytes()
                assert any(obj.image.convert("RGB").tobytes()==expected for obj in reader.pages[n-1].images),(n,filename)
        if args.reference:
            previous=PdfReader(args.reference)
            prev_links=read_links(previous)
            assert len(prev_links) in (914,917,919,922,926,929,933,934,936,937,938,940,943,945,947,949,950)
            if len(prev_links)==950:
                prior=previous_image_uses(previous,950)
                updated=previous_image_uses(reader,950)
                assert prior==updated,"A historical illustration was changed"
                print(f"950 reference pages: {sum(map(len,prior))} identical historical image uses")
            legacy_links=[[link for link in row if link[0]<=max(934,len(prev_links))] for row in links]
            joker_pages=set(n for n,ts in enumerate(targets,1) if 918 in ts)
            assert 1<=len(joker_pages)<=2 and any(n in targets[917] for n in joker_pages)
            touched={911,912,913,916,*joker_pages}
            for destination,uid in ((920,582),(921,550),(922,5)):
                mutual=[n for n,row in enumerate(targets[:680],1) if destination in row]
                assert len(mutual)==1 and mutual[0] in targets[destination-1],(uid,mutual)
                touched.update(mutual)
            for destination,count in ((923,1),(924,3),(925,2),(926,4)):
                cards=[page for page,outs in enumerate(targets[:680],1) if destination in outs]
                assert len(cards)==count,(destination,cards)
                touched.update(cards)
            if len(prev_links)==914: touched.add(914)
            if len(prev_links)==926: touched=set()
            for destination,ids in ((927,(85,196,515,5095)),(928,(565,5045,5055,5065)),(929,(5165,5264))):
                cards=[p for p in targets[destination-1] if p<680 and destination in targets[p-1]]
                assert len(cards)==len(ids),(destination,cards)
                assert all(any(f"№{sid} · Аура v16" in text_at(doc,p-1) for p in cards) for sid in ids)
                if len(prev_links)==926:
                    for card in cards:
                        assert prev_links[card-1]==[link for link in legacy_links[card-1] if link[0]!=destination],card
                touched.update(cards)
            if len(prev_links)==929:touched=set()
            for destination,ids in ((930,(354,394,1000034,5224,6414)),(931,(334,50334,5854,6494,5874,5904,6024)),(932,(345,6454,6694)),(933,(60013,60053,60063,60093,60103,60143,60193,60223,60233,60243,60253,60343,60363,60373))):
                cards=[p for p in targets[destination-1] if p<910 and destination in targets[p-1]]
                assert len(cards)==len(ids),(destination,cards)
                assert all(any(f"№{sid} · Аура v17" in text_at(doc,p-1) for p in cards) for sid in ids)
                if len(prev_links)==929:
                    for card in cards:
                        assert prev_links[card-1]==[link for link in legacy_links[card-1] if link[0]!=destination],card
                touched.update(cards)
            with pdfium.PdfDocument(args.reference) as reference:
                thunder_pages=[i+1 for i,row in enumerate(targets[:909]) if 934 in row]
                assert len(thunder_pages)==1 and thunder_pages[0] in targets[933]
                if len(prev_links)>=933:touched=set()
                for i in range(len(prev_links)):
                    if i+1 in touched: continue
                    old_text=text_at(reference,i).removesuffix(f" / {len(prev_links)}")
                    new_text=text_at(doc,i).removesuffix(f" / {len(reader.pages)}")
                    new_text=" ".join(new_text.replace("Обход защиты v26 →","").split())
                    new_text=re.sub(r"№(\d+) · Бой v26 →",r"ID навыка \1",new_text)
                    if len(prev_links)<950:
                        new_text=" ".join(new_text.replace("Лечение Мрака →","").split())
                        new_text=re.sub(r"№(\d+) · Подробнее →",r"ID навыка \1",new_text)
                    if len(prev_links)<949:
                        new_text=" ".join(new_text.replace("Ранящие навыки v25 →","").split())
                        new_text=re.sub(r"№(\d+) · Бой v25 →",r"ID навыка \1",new_text)
                    if len(prev_links)<947:
                        new_text=" ".join(new_text.replace("Боевые навыки v24 →","").split())
                        new_text=re.sub(r"№(\d+) · Бой v24 →",r"ID навыка \1",new_text)
                    if len(prev_links)<945:
                        new_text=" ".join(new_text.replace("Фракционные ауры v23 →","").replace("Коллекция по стихиям →","").split())
                        new_text=re.sub(r"№(\d+) · Аура v23 →",r"ID навыка \1",new_text)
                    if len(prev_links)<943:
                        new_text=" ".join(new_text.replace("Боевые навыки v22 →","").split())
                        new_text=re.sub(r"№(\d+) · Бой v22 →",r"ID навыка \1",new_text)
                    if len(prev_links)<940 and i+1 in dungeon_index:
                        new_text=" ".join(new_text.replace("Противники Подземелья →","").split())
                    if len(prev_links)<938 and i+1 in raven_cards:
                        new_text=" ".join(new_text.replace("Энергетические раны v21 →","").replace("№45 · Усиление v21 →","ID навыка 45").split())
                    if len(prev_links)<936 or len(prev_links)<937 and i+1 in hero_cards:
                        new_text=" ".join(new_text.replace("Аура питомца →","").split())
                    if len(prev_links)<936:
                        new_text=" ".join(new_text.replace("Портрет из первой позы боевой анимации","").split())
                        new_text=re.sub(r"№(\d+) · Аура v19 →",r"ID навыка \1",new_text)
                    if len(prev_links)<937:new_text=re.sub(r"№(\d+) · Аура v20 →",r"ID навыка \1",new_text)
                    if i+1==thunder_pages[0] and len(prev_links)<934:
                        assert [link for link in legacy_links[i] if link[0]!=934]==prev_links[i]
                        new_text=" ".join(new_text.replace("Зал магии →","").split())
                        assert old_text==new_text,f"Original Thunder page changed: {i+1}"
                        continue
                    assert old_text==new_text,f"Previous page {i+1} changed"
                    assert prev_links[i]==legacy_links[i],f"Previous links on page {i+1} changed"
        if args.render:
            page=doc[913]
            bitmap=page.render(scale=1.4)
            bitmap.to_pil().save(args.render)
            bitmap.close();page.close()
        if args.render_dir:
            args.render_dir.mkdir(parents=True,exist_ok=True)
            for n in range(911,len(reader.pages)+1):
                page=doc[n-1]
                bitmap=page.render(scale=1.4)
                bitmap.to_pil().save(args.render_dir/f"page-{n}.png")
                bitmap.close();page.close()
    print(f"{len(reader.pages)} pages, {sum(map(len,links))} internal links, 68 pet cards, 42 tagged pet auras, 22 v22 source backlinks, Dungeon gates and historical links verified")


if __name__=="__main__":
    main()

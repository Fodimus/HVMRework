from __future__ import annotations
from pathlib import Path
from collections import Counter
from functools import lru_cache
from math import ceil
from io import BytesIO
import re, json, os, sys, itertools, unicodedata
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.pagesizes import A4
from reportlab.lib.colors import HexColor
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from PIL import Image

ROOT=Path(__file__).resolve().parents[2]
TMP=Path(__file__).resolve().parent/'sources'
from portal_appendix import PortalAppendix
from periodic_appendix import PeriodicAppendix
from pet_appendix import PetAppendix
from accuracy_appendix import AccuracyAppendix
from critical_appendix import CriticalAppendix
from recovery_appendix import RecoveryAppendix
from faction_appendix import FactionAppendix
from allied_appendix import AlliedAppendix
import enchantment_appendix
import raven_wounds_appendix
from dungeon_enemies_appendix import DungeonEnemiesAppendix
import combat_v22_appendix
import combat_v23_appendix
import combat_v24_appendix
import combat_v25_appendix
import vampire_touch_appendix
import combat_v26_appendix
from tagged_pet_appendix import TaggedPetAppendix
OUT=Path(sys.argv[1]).resolve() if len(sys.argv)>1 else ROOT/'output/pdf'/'Battle Arena — герои и противники.pdf'
D=ROOT/'game-tables/live-balance'
def read(p): return json.loads(p.read_text(encoding='utf-8-sig'))
units=read(D/'units.json'); skills={a['id']:a for a in read(D/'skills.json')}
by_id={unit['id']:unit for unit in units}
groups={a['id']:a['groups'] for a in read(D/'skill_slots.json')}; loc=read(D/'localization-ru.json')
reg=read(TMP/'enemy-appearances.json')
registries=list(reg)
enemy_ranks=read(TMP/'enemy-ranks.json')
enc_details=read(TMP/'encounter-data.json')
bm=read(TMP/'boss-mode-data.json')
boss_levels=bm['clanwar_boss_levels']
boss_abilities=read(TMP/'boss-abilities.json');ability_pages=[[1,2,3,4,5],[6,7,8,9,10],[12,13,14,15],[16,17,18]]
assert boss_levels==bm['guild_boss_levels']
registry_short={'battles':'Б', 'boss_battles':'БС','special_battles':'С'}
labels=read(TMP/'growth-labels.json')
faction=FactionAppendix(groups,skills,loc,labels,ROOT.parent/'HVMRework')
names_path=TMP/'extra-names.json'
extra=read(names_path) if names_path.exists() else {}
allied=AlliedAppendix(groups,skills,loc,extra,labels,ROOT.parent/'HVMRework')
tagged_pets=TaggedPetAppendix(groups,skills,loc,extra,ROOT.parent/'HVMRework')
notes_path=TMP/'encounters.json'
notes=read(notes_path) if notes_path.exists() else {}
sections={1:('Герои','Герои','На странице каждого героя указаны базовые характеристики, рост атрибутов и все способности из его списка.'),
2:('Противники','Противники и призывы','Здесь собраны обычные монстры, боссы, учебные варианты и призываемые существа. В клиенте все они имеют тип monster.'),
4:('Питомцы','Приложение А  /  Питомцы','Питомцы выделены в собственную группу клиента. В карточке приведены их параметры и навыки поддержки или связи, когда они назначены.'),
5:('Титаны','Приложение Б  /  Титаны','Титаны выделены в собственную группу клиента. Карточки содержат их базовые параметры, основные и вспомогательные способности.')}
secColor={1:'#00665D',2:'#993D2B',4:'#436728',5:'#56408A'}
grid={t:[u for u in units if u['unit_type']==t] for t in sections}
portraits=ROOT.parent/'HVMRework/Assets/BattleArena/Resources/BattleArena/Portraits'
fighter_art=read(portraits.parent/'Fighters.battlefighters')['fighters']
combat_portraits={u['unitId'] for u in fighter_art if u['portraitPath'].startswith('Resources/BattleArena/Portraits/')}
assert len(combat_portraits)==34
icons={}
for pack in ('main','additional'):
 for p in (ROOT/'port-assets'/pack/'gamedata/art/skill_icon').glob('*.jpg'): icons[p.stem]=p
W,H=A4; L=41; R=W-41; CW=R-L; BOTTOM=792
ink='#172F3B'; mute='#425C67'; faint='#D7E2E0'; field='#EAF3F0'; paper='#FFFFFF'; teal=secColor[1]
for alias,filename in [('Regular','segoeui.ttf'),('Bold','segoeuib.ttf'),('Semi','seguisb.ttf')]:
 pdfmetrics.registerFont(TTFont(alias,str(Path('C:/Windows/Fonts')/filename)))
def fmt(x):
 if x is None or x=='':return '—'
 if isinstance(x,float): z=f'{x:.7f}'.rstrip('0').rstrip('.')
 else:z=str(x)
 return z.replace('.',',') if isinstance(x,(int,float)) else z
def clean(x):return re.sub(r'#[0-9a-fA-F]{6}', '', str(x or '')).replace('\u00a0',' ').replace('\r','').strip()
def title(u):return clean(loc.get(f"hero.{u['id']}.name") or extra.get(str(u['id'])) or u['name'])
@lru_cache(maxsize=80000)
def width(s,font,size): return pdfmetrics.stringWidth(s,font,size)
def lines(s,lim,font,size):
 out=[]
 for paragraph in str(s).splitlines():
  cur=''
  for w in paragraph.split():
   if cur and width(cur+' '+w,font,size)>lim:out.append(cur);cur=''
   while width(w,font,size)>lim:
    j=1
    while j<len(w) and width(w[:j+1],font,size)<=lim:j+=1
    out.append(w[:j]);w=w[j:]
   cur=(cur+' '+w).strip()
  if cur:out.append(cur)
 return out
def txt(x,y,s,size=9,font='Regular',color=ink,right=False):
 c.setFillColor(HexColor(color));c.setFont(font,size)
 (c.drawRightString if right else c.drawString)(x,H-y,s)
def box(x,y,w,h,col):
 c.setFillColor(HexColor(col));c.rect(x,H-y-h,w,h,fill=1,stroke=0)
def line(x,y,x2,color=faint):
 c.setLineWidth(.55);c.setStrokeColor(HexColor(color));c.line(x,H-y,x2,H-y)
def para(x,y,s,w,sz=9.1,lead=13,font='Regular',color=ink):
 for t in lines(s,w,font,sz):txt(x,y,t,sz,font,color);y+=lead
 return y
def link(key,x,y,w,h):
 c.linkRect('',key,(x,H-y-h,x+w,H-y),relative=0,thickness=0)
def photo(path,x,y,size):
 if path and path.is_file():c.drawImage(str(path),x,H-y-size,width=size,height=size,preserveAspectRatio=True,anchor='c',mask='auto');return True
 return False
def side(m):
 return {1:'союзная сторона',-1:'противник',0:'обе стороны'}.get(m,'')
ATTR={'HP':'здоровье','MP':'энергия','STRENGTH':'сила','INTELLIGENCE':'интеллект','AGILITY':'ловкость','PHYSICAL_DAMAGE':'физ. атака','MAGIC_STRENGTH':'маг. сила','PHYSICAL_ARMOR':'броня','MAGIC_RESISTANCE':'маг. защита','QUICKNESS':'QUICKNESS','INGENUITY':'INGENUITY','SPIRIT':'SPIRIT','PHYSICAL_CRIT':'физ. крит','MAGICAL_CRIT':'маг. крит','HIT':'точность','DODGE':'уклонение','HEAL':'лечение','HEAL_MOD':'модификатор лечения','VAMPIREV':'вампиризм','HASTEV':'ускорение','PHYSICAL_ARMOR_PENETRATION':'пробивание брони','IGNORE_MAGIC_RESISTANCE':'игнор. маг. защиты','PHYSICAL_IMMUNE':'физ. иммунитет','MAGICAL_IMMUNE':'маг. иммунитет','TENACITYATT':'TENACITYATT','HEALTH_SUPPLY':'HEALTH_SUPPLY','ENERGY_SUPPLY':'ENERGY_SUPPLY'}
attr=lambda k:ATTR.get(k,k or '—')
role={2:'танк',3:'убийца',4:'поддержка',5:'лекарь'}
pos={2:'задняя линия',3:'средняя линия',4:'передняя линия'}
act={1:'активная',2:'пассивная',3:'аура',4:'отрицательная аура',5:'поддержка',6:'связь'}
dmg={1:'физический урон',2:'магический урон',3:'лечение',4:'святой урон'}
target={1:'текущая цель',2:'случайная цель',3:'ближайшая цель',4:'самая дальняя цель',5:'сильнейшая цель',6:'сам юнит',7:'слабейшая цель',8:'максимум энергии',9:'минимум энергии',10:'максимум интеллекта',11:'максимум физ. атаки',12:'минимум маг. защиты',13:'минимум здоровья',14:'vMaxad',15:'роль «убийца»',16:'роль «танк»',17:'роль «поддержка»',18:'роль «лекарь»',19:'метка unholy',20:'герой',21:'максимум маг. силы'}
def skillname(sk,u):
 name=clean(loc.get(f"skill.{sk['id']}.name"))
 if name:return name
 if sk['id']==u['basic_skill_id']:return 'Базовая атака'
 tail=sk['name'].rsplit('_',1)[-1]
 if re.fullmatch('atk[0-9]*',tail):return 'Атака'+(' '+tail[3:] if tail[3:] else '')
 if tail=='ult':return 'Ультимативная способность'
 if re.fullmatch('pasv[0-9]*',tail):return 'Пассивная способность'+(' '+tail[4:] if tail[4:] else '')
 return sk['name']
def skill_data(u,g,n):
 sk=skills[g['skill_id']]; st=u['unit_type']; basic=(sk['id']==u['basic_skill_id']); col=secColor[st]
 nm=skillname(sk,u); parts=[]
 def add(t,f='Regular',sz=8.7,color=ink,leading=12.3):
  for v in lines(t,CW-58,f,sz): parts.append((v,f,sz,color,leading))
 desc=clean(loc.get(f"skill.{sk['id']}.descr"))
 ds=desc.splitlines()
 type_in_desc=''
 if ds and ds[0].lower().startswith('тип:'):
  type_in_desc=ds.pop(0).split(':',1)[1].strip()
  desc=' '.join(ds).strip()
 active=act.get(sk.get('active_type'),''); damage=dmg.get(sk.get('damage_type'),'')
 tags=[f"Слот {n}",('базовая атака' if basic else '')]
 matches={'физическая':'физический урон','магическая':'магический урон','лечение':'лечение','святая':'святой урон','пассивная':'пассивная'}
 shown=type_in_desc and matches.get(type_in_desc.lower()) not in (active,damage)
 if shown:tags.extend(['тип в игре: '+type_in_desc,'режим: '+active,damage])
 else:tags.extend([active,damage])
 if nm!=sk['name']:tags.append(sk['name'])
 add('  ·  '.join(filter(None,tags)),'Semi',7.9,mute,11.8)
 if desc:add(desc,'Regular',10.1,ink,14.4)
 a=sk.get('plus_attr'); m=sk.get('plus_mul'); base=sk.get('base_value')
 expr=f"База {fmt(base)}"
 if m not in (None,0) and a:expr+=f"  {'+' if m>=0 else '−'}  {fmt(abs(m))} × {attr(a)}"
 elif m is not None:expr+=f"  ·  множитель {fmt(m)}"+(f" ({attr(a)})" if m else '')
 details=[expr,f"КД {fmt(sk.get('cd'))} с",f"энергия {fmt(sk.get('cost_mp'))}"]
 if sk['id'] in faction.rows:
  _,_,_,_,_,lvl,tag,_,own,other=faction.rows[sk['id']]
  details=[f"При открытии ({tag}) +{fmt(own.at(lvl))}",f"остальные союзники +{fmt(other.at(lvl))}"]
 if sk['id'] in allied.rows:
  e=allied.rows[sk['id']]
  details=[allied.labels[e.attribute],f"{allied.tag_names[e.tag]} +{fmt(e.at(e.level))} при открытии"]
  if e.tag:details.append("другие союзники +0")
 if sk.get('init_cd'):details.append('нач. КД '+fmt(sk['init_cd'])+' с')
 if sk.get('global_cd'):details.append('общий КД '+fmt(sk['global_cd'])+' с')
 add('   /   '.join(details),'Semi',9.25,ink,13.5)
 tr=[];gt=target.get(sk.get('target_type')); camp=side(sk.get('affected_camp'));ao=sk.get('aoe_form')
 if sk['id'] in faction.rows:camp='союзники'
 if sk['id'] in allied.rows:camp=allied.tag_names[allied.rows[sk['id']].tag]
 if gt:tr.append('Выбор: '+gt)
 if camp:tr.append('действие: '+camp)
 if (sk.get('min_range') or sk.get('max_range')) or not desc:tr.append('дальность '+fmt(sk.get('min_range'))+'–'+fmt(sk.get('max_range')))
 if ao:tr.append({'circle':'круг','halfcircle':'полукруг'}.get(ao,ao)+' R '+fmt(sk.get('aoe_radius')))
 if sk.get('buff_id') and isinstance(sk.get('buff'),dict):tr.append('эффект '+str(sk['buff'].get('name',sk['buff_id'])))
 if tr:add('  ·  '.join(tr),'Regular',9.0,mute,13.1)
 gr=[]
 for v in g['growths']:
  if v.get('value') is not None and v.get('field'):
   z=v['value'];gr.append(f"{v['field']} {('+' if z>=0 else '')}{fmt(z)}")
 rules=[('порог NPC ' +fmt(g['unlock_monster']) if st==2 else 'ранг '+fmt(g['unlock'])), 'нач. ур. '+fmt(g['init_level'])]
 if g.get('subordinate_to'):rules+=['subordinate_to '+fmt(g['subordinate_to'])]
 add(('Рост за уровень: '+', '.join(gr)+'   /   ' if gr else '')+'  ·  '.join(rules),'Regular',8.9,mute,12.8)
 terms=[]
 for v in g['growths']:
  display=labels.get(v.get('descr_type'))
  if not display or not v.get('value') or not v.get('mul') or not v.get('field') or '${growth}' in display:continue
  k=v.get('mul',1);k=1 if k is None else k
  delta=v['value']*k
  if '${add}' in display:
   display=display.replace('${add}',('+' if delta>0 else '')+fmt(delta))
  if display.strip() and display not in terms:terms.append(display.strip().rstrip('.'))
 if terms:add('Подпись роста в игре: '+'  /  '.join(terms),'Regular',8.6,mute,12.1)
 if not desc and (sk.get('actions') or any(sk.get('script_args',[]))):
  acts=', '.join(sk.get('actions') or []);args=', '.join(map(fmt,sk.get('script_args') or []))
  row='  ·  '.join(filter(None,[('Анимация '+acts) if acts else '',('аргументы ['+args+']') if any(sk.get('script_args') or []) else '']))
  if row:add(row,'Regular',8.6,mute,12)
 titles=lines(nm,CW-142,'Bold',12.6)
 h=16+len(titles)*15+sum(x[4] for x in parts)+7
 return {'uid':u['id'],'h':h,'title':titles,'rows':parts,'id':sk['id'],'icon':icons.get(str(g.get('icon')))}
def paint_skill(z,y,t):
 periodic.mark_card(sys.modules[__name__],z["uid"],z["id"],y)
 if z["id"] in appendix.death_skills:
  c.bookmarkHorizontalAbsolute("death-skill"+str(z["id"]),H-y+3)
 line(L,y,R); pic=z['icon']
 if not photo(pic,L,y+9,32):box(L,y+9,3,32,secColor[t])
 baseline=y+18
 for s in z['title']:txt(L+43,baseline,s,12.6,'Bold');baseline+=15
 if z['id'] in faction.sections:
  c.bookmarkHorizontalAbsolute('faction-skill-'+str(z['id']),H-y+3)
  txt(R,y+17.5,'№'+str(z['id'])+' · Аура v16 →',8.1,'Semi',secColor[t],True)
  link(faction.sections[z['id']],R-100,y+3,100,22)
 elif z['id'] in allied.sections:
  c.bookmarkHorizontalAbsolute('allied-skill-'+str(z['id']),H-y+3)
  txt(R,y+17.5,'№'+str(z['id'])+' · Аура v17 →',8.1,'Semi',secColor[t],True)
  link(allied.sections[z['id']],R-100,y+3,100,22)
 elif z['uid']==4 and z['id']==45:
  c.bookmarkHorizontalAbsolute('raven-wounds-card',H-y+3)
  txt(R,y+17.5,'№45 · Усиление v21 →',8.1,'Semi',secColor[t],True)
  link('raven-wounds',R-105,y+3,105,22)
 elif z['id'] in tagged_pets.sections:
  c.bookmarkHorizontalAbsolute('pet-aura-'+str(z['id']),H-y+3)
  version=20 if tagged_pets.sections[z['id']]==tagged_pets.defense_key else 19
  txt(R,y+17.5,f"№{z['id']} · Аура v{version} →",8.1,'Semi',secColor[t],True)
  link(tagged_pets.sections[z['id']],R-100,y+3,100,22)
 elif (z['uid'],z['id']) in combat_v22_appendix.SECTIONS:
  c.bookmarkHorizontalAbsolute(f"v22-source-{z['uid']}-{z['id']}",H-y+3)
  txt(R,y+17.5,f"№{z['id']} · Бой v22 →",8.1,'Semi',secColor[t],True)
  link(combat_v22_appendix.SECTIONS[z['uid'],z['id']],R-100,y+3,100,22)
 elif z['id'] in combat_v23_appendix.PET_SKILLS:
  c.bookmarkHorizontalAbsolute(f"v23-source-{z['id']}",H-y+3)
  txt(R,y+17.5,f"№{z['id']} · Аура v23 →",8.1,'Semi',secColor[t],True)
  link('v23-utility',R-100,y+3,100,22)
 elif (z['uid'],z['id']) in combat_v24_appendix.SECTIONS:
  c.bookmarkHorizontalAbsolute(f"v24-source-{z['id']}",H-y+3)
  txt(R,y+17.5,f"№{z['id']} · Бой v24 →",8.1,'Semi',secColor[t],True)
  link(combat_v24_appendix.SECTIONS[z['uid'],z['id']],R-100,y+3,100,22)
 elif (z['uid'],z['id']) in combat_v25_appendix.ASSIGNMENTS:
  c.bookmarkHorizontalAbsolute(f"v25-source-{z['id']}",H-y+3)
  txt(R,y+17.5,f"№{z['id']} · Бой v25 →",8.1,'Semi',secColor[t],True)
  link('v25-injuries',R-100,y+3,100,22)
 elif (z['uid'],z['id']) in combat_v26_appendix.CARDS:
  c.bookmarkHorizontalAbsolute(f"v26-source-{z['id']}",H-y+3)
  txt(R,y+17.5,f"№{z['id']} · Бой v26 →",8.1,'Semi',secColor[t],True)
  link('v26-bypass',R-100,y+3,100,22)
 elif (z['uid'],z['id']) in combat_v26_appendix.LIVE_CARDS:
  c.bookmarkHorizontalAbsolute(f"v26-live-{z['id']}",H-y+3)
  txt(R,y+17.5,f"№{z['id']} · Бой v26 →",8.1,'Semi',secColor[t],True)
  link('v26-volley',R-100,y+3,100,22)
 elif (z['uid'],z['id']) in vampire_touch_appendix.CARDS:
  c.bookmarkHorizontalAbsolute(f"v25-preview-source-{z['id']}",H-y+3)
  txt(R,y+17.5,f"№{z['id']} · Подробнее →",8.1,'Semi',secColor[t],True)
  link('v25-vampire-touch',R-106,y+3,106,22)
 else:txt(R,y+17.5,'ID навыка '+str(z['id']),8.1,'Semi',secColor[t],True)
 for v,f,size,color,lead in z['rows']:
  txt(L+43,baseline-2,v,size,f,color);baseline+=lead
 return y+z['h']
def section_name(u):return sections[u['unit_type']][0]
def image_for(u):
 return portraits/(u['name']+'.jpg')
def running(t=None):
 txt(L,28,'BATTLE ARENA',9,'Bold',ink)
 txt(L+77,28,'/    СПРАВОЧНИК БОЙЦОВ',8,'Semi',mute)
 if c.getPageNumber()==card_start[1]:
  txt(263,28,'Зал магии →',8,'Semi',teal);link('magic-hall',258,16,68,18)
 for hero,key in tagged_pets.hero_links.items():
  if c.getPageNumber()==card_start[hero]:
   txt(263,28,'Аура питомца →',8,'Semi',teal);link(key,258,16,90,18)
 txt(R,28,sections[t][1] if t else 'Состав и навигация',8.4,'Semi',secColor[t] if t else mute,True)
 line(L,37,R)
def end(t=None):
 line(L,805,R);txt(L,821,'К указателю',8,'Semi',secColor.get(t,teal));link('toc'+str(t or 1),L,807,70,19)
 appendix.card_link(sys.modules[__name__],c.getPageNumber())
 txt(W/2,821,'Battle Arena  /  184531',7.9,'Regular',mute)
 txt(R,821,f'{c.getPageNumber()}   /   {total}',8,'Semi',ink,True);c.showPage()
def note_for(u):
 obj=notes.get(str(u['id']),{})
 return (obj.get('text',''),obj.get('source','')) if isinstance(obj,dict) else ('','')
def statpairs(u):
 keys=['HP','MP','PHYSICAL_DAMAGE','MAGIC_STRENGTH','PHYSICAL_ARMOR','STRENGTH','INTELLIGENCE','AGILITY','MAGIC_RESISTANCE','PHYSICAL_CRIT']
 if u['unit_type']==4:keys[5:8]=['SPIRIT','QUICKNESS','INGENUITY']
 return [(attr(k),fmt(u.get(k))) for k in keys]
def intro(u,draw=False):
 t=u['unit_type']; col=secColor[t]; un=title(u); ky=u['name']
 y=56; portrait=image_for(u);has=portrait.exists();x=L+76 if has else L
 if draw:
  running(t);txt(x,y,sections[t][0].upper(),8.4,'Bold',col)
  extra_crit={550:('critical-cartridge','Пробивающий патрон v14 →'),582:('critical-fire','Воспламенение v14 →'),5:('critical-rules','Магический крит v14 →'),12:('supply-abilities','Восстановление v15 →'),536:('supply-abilities','Восстановление v15 →'),555:('supply-abilities','Восстановление v15 →'),19:('life-steal','Вампиризм v15 →'),700:('life-steal','Летучие мыши v15 →'),7:('wave-recovery','После волны v15 →'),45:('cast-healing','Исцеление v15 →'),545:('cast-healing','Исцеление v15 →'),553:('cast-healing','Исцеление v15 →'),696:('cast-healing','Исцеление v15 →')}.get(u['id'])
  if u['id']==4:extra_crit=('raven-wounds','Энергетические раны v21 →')
  if extra_crit:
   key,label=extra_crit
   txt(x+64,y,label,8.1,'Semi',col);link(key,x+60,y-10,158,14)
  if t==4:
   txt(x+65,y,'Личные кванты и связь с хозяином →',8.1,'Semi',col);link('pet-row-'+str(u['id']),x+61,y-10,169,14)
  if has:photo(portrait,L,48,63)
  if u['id'] in combat_portraits:
   txt(x+88,y,'Портрет из первой позы боевой анимации',7.7,'Semi',mute)
  txt(R,y,'ID юнита '+str(u['id']),8.6,'Semi',col,True)
 yy=y+25
 for a in lines(un,R-x-5,'Bold',23):
  if draw:txt(x,yy,a,23,'Bold')
  yy+=26
 parts=[ky,role.get(u.get('role')),pos.get(u.get('position'))]
 if u.get('main_attrib'):parts.append('осн. атрибут: '+attr(u['main_attrib']))
 for a in lines('  ·  '.join(filter(None,parts)),R-x,'Regular',9):
  if draw:txt(x,yy-7,a,9,'Regular',mute)
  yy+=12
 y=max(118,yy)
 if draw:txt(L,y+9,'Базовые характеристики',12,'Bold')
 start='Старт: '+fmt(u.get('initial_stars'))+' зв.  /  ранг '+fmt(u.get('initial_rank'))
 if draw:txt(R,y+8,start,8.4,'Semi',mute,True)
 y+=17
 if draw:box(L,y,CW,63,field if t!=2 else '#F8EFEB')
 for idx,(nm,v) in enumerate(statpairs(u)):
  xx=L+9+(idx%5)*CW/5; top=y+(idx//5)*30
  if draw:txt(xx,top+12,nm.capitalize(),8,'Regular',mute);txt(xx,top+26,v,11,'Bold')
 y+=70
 extra_info=[]
 if u.get('HP')==0:
  extra_info.append('В шаблоне HP = 0. Здоровье в конкретном бою зависит от параметров встречи.' if t==2 else 'В шаблоне питомца HP = 0. Для него указаны собственные атрибуты SPIRIT, QUICKNESS и INGENUITY.')
 if not extra_info and t==1:
  extra_info.append('Unity: '+ky+'.prefab  ·  базовая атака ID '+str(u['basic_skill_id']))
 if extra_info:
  for v in lines('   '.join(extra_info),CW,'Regular',8.3):
   if draw:txt(L,y+6,v,8.3,'Regular',mute)
   y+=11
 vals=[[u.get(f'INC_{k}{i}') for i in range(1,16)] for k in ('STRENGTH','INTELLIGENCE','AGILITY')]
 if any(any(row) for row in vals):
  if draw:txt(L,y+13,'Рост атрибутов по числу звёзд',10.1,'Semi')
  y+=18
  labw=67; sw=(CW-labw)/15
  for j,(key,arr) in enumerate([('Звёзды',list(range(1,16))),('Сила',vals[0]),('Интеллект',vals[1]),('Ловкость',vals[2])]):
   if draw:
    if j in [0,2]:box(L,y,CW,13,'#F2F5F5')
    txt(L+4,y+9.5,key,7.9,'Semi' if j==0 else 'Regular',mute)
    for jj,n in enumerate(arr):
     txt(L+labw+(jj+.9)*sw,y+9.5,fmt(n),7.7,'Semi' if j==0 else 'Regular',ink,True)
   y+=13
 if t==2:
  rankrows=enemy_ranks[str(u['id'])]
  if draw:txt(L,y+15,'Вклад ранга в характеристики',10.5,'Semi',secColor[t])
  y+=21
  ratios=[.12,.185,.18,.185,.16,.17]; xvals=[L+sum(ratios[:k])*CW for k in range(6)]
  for j,(key,val) in enumerate([('',None),*rankrows.items()]):
   if draw:
    if j%2==0:box(L,y,CW,15,'#F7F0ED')
    data=['Ранг','Здоровье','Физ. атака','Маг. сила','Броня','Маг. защита'] if j==0 else [str(key)]+[fmt(val.get(n)) for n in ('E.HP','E.PHYSICAL_DAMAGE','E.MAGIC_STRENGTH','E.PHYSICAL_ARMOR','E.MAGIC_RESISTANCE')]
    for xx,st in zip(xvals,data):txt(xx+4,y+10.5,st,8.2,'Semi' if j==0 else 'Regular',ink)
   y+=15
 if u['id'] in (15001,15002,15003):
  if draw:txt(L,y+15,'Параметры режима · обычная война кланов',10.5,'Semi',secColor[t])
  y+=21
  sample='Ур. 1: HP 60 000, броня 10, маг. защита 10.  Ур. 10: HP 780 000, обе защиты 350.'
  if draw:txt(L,y+7,sample,8.9,'Regular',ink)
  y+=14
  if draw:
   txt(L,y+6,'Таблица 39 уровней →',8.8,'Semi',secColor[t]);link('boss_levels',L,y-4,110,15)
   txt(L+142,y+6,'Режимные способности →',8.8,'Semi',secColor[t]);link('mode3' if u['id']==15003 else 'mode0',L+142,y-4,150,15)
  y+=14
 v,src=note_for(u)
 if v:
  if draw:txt(L,y+14,'Механика из боевого скрипта',10.2,'Semi',secColor[t])
  y+=20
  for a in lines(v,CW,'Regular',9):
   if draw:txt(L,y+7,a,9)
   y+=12.5
  if src:
   if draw:txt(L,y+6,src,7.8,'Regular',mute)
   y+=12
 y=enemy_context(u,y,draw)
 if draw:txt(L,y+18,'Способности',12,'Bold');txt(R,y+17,'Всего '+str(len(groups[u['id']])),8.7,'Semi',col,True)
 return y+24
def continuation(u,n):
 t=u['unit_type'];running(t)
 txt(L,61,title(u),16,'Bold')
 txt(L,80,u['name']+'  /  способности, продолжение',9,'Regular',mute)
 txt(R,60,'ID юнита '+str(u['id']),8.6,'Semi',secColor[t],True)
 return 92
def breakpoints(cards,firsty):
 # Choose the minimum number of pages and balance occupied height across them.
 size=len(cards); heights=[a['h'] for a in cards]
 for n in range(1,size+1):
  choices=[]
  for cuts in itertools.combinations(range(1,size),n-1):
   bounds=(0,)+cuts+(size,)
   load=[(firsty if i==0 else 92)+sum(heights[bounds[i]:bounds[i+1]]) for i in range(n)]
   if max(load)<=BOTTOM:
    score=sum((v-sum(load)/n)**2 for v in load)
    choices.append((score,bounds))
  if choices:return min(choices)[1]
 raise RuntimeError(('skill too long',heights,firsty))
def encounters(u):
 return [(k,reg[k]['units'][str(u['id'])]) for k in registries if str(u['id']) in reg[k]['units']]
def choose_fight(items):
 return next(((k,a['firstBoss']) for k,a in items if a.get('firstBoss')), (items[0][0],items[0][1]['first']))
def example(k,f):
 idtext=registry_short[k]+' '+str(f['id'])
 props=[idtext,'волна '+str(f['wave']),'место '+str(f['slot']),'ур. '+fmt(f.get('level')),fmt(f.get('stars'))+' зв.']
 if f.get('boss'):props.append('босс')
 return '  ·  '.join(props)
def enemy_context(u,y,draw):
 items=encounters(u)
 if not items:return y
 cnt=sum(a['appearances'] for k,a in items);boss=sum(a['boss'] for k,a in items)
 k,f=choose_fight(items)
 if draw:txt(L,y+15,'Участие во вражеских волнах',10.5,'Semi',secColor[2])
 y+=21
 text1='Встреч: '+str(enc_details[str(u['id'])]['encounters'])+'  ·  мест в волнах: '+str(cnt)+'  ·  из них в позиции босса: '+str(boss)
 sample=example(k,f)
 def mul(v):return '×'+fmt((v or 100)/100)
 mods='Множитель HP '+mul(f.get('hp_mod'))+'   /   физ. атаки '+mul(f.get('pd_mod'))
 for row in (text1,'Пример: '+sample,mods):
  for z in lines(row,CW,'Regular',8.9):
   if draw:txt(L,y+7,z,8.9,'Regular',mute)
   y+=12.2
 return y+2
def reg_units(t):
 return sorted([u for u in grid[t] if encounters(u)],key=lambda u:(title(u).lower().replace('ё','е'),u['id']))
REGSIZE=26
regcounts={t:ceil(len(reg_units(t))/REGSIZE) for t in (1,2)}
reg_npg=sum(regcounts.values())
profiles={}
for u in units:
 cards=[skill_data(u,g,n) for n,g in enumerate(groups[u['id']],1)]
 profiles[u['id']]=(cards,breakpoints(cards,intro(u)))
def eachrange(u):
 index=profiles[u['id']][1];return list(zip(index,index[1:]))
INDEX_CAP=56
indexcount={t:ceil(len(arr)/INDEX_CAP) for t,arr in grid.items()}
first_index={};p=3
for t,arr in grid.items():first_index[t]=p;p+=indexcount[t]
card_start={}
for t,arr in grid.items():
 if t==2:
  reg_start=p;p+=reg_npg+1+len(ability_pages)
 for u in arr:
  card_start[u['id']]=p;p+=len(eachrange(u))
appendix=PortalAppendix(ROOT.parent/'HVMRework',p,units)
periodic=PeriodicAppendix(ROOT.parent/'HVMRework',p+appendix.pages)
pets=PetAppendix(ROOT.parent/'HVMRework',p+appendix.pages+periodic.pages)
accuracy=AccuracyAppendix(ROOT.parent/'HVMRework')
critical=CriticalAppendix(ROOT.parent/'HVMRework')
recovery=RecoveryAppendix(ROOT.parent/'HVMRework')
dungeon=DungeonEnemiesAppendix(ROOT.parent/'HVMRework',TMP)
total=p-1+appendix.pages+periodic.pages+pets.pages+accuracy.pages+critical.pages+recovery.pages+faction.pages+allied.pages+2+tagged_pets.pages+dungeon.pages+combat_v22_appendix.PAGES+combat_v23_appendix.PAGES+combat_v24_appendix.PAGES+combat_v25_appendix.PAGES+vampire_touch_appendix.PAGES+combat_v26_appendix.PAGES
def index_page(t,arr,n):
 running(t)
 key='toc'+str(t)
 if n==0:c.bookmarkPage(key);c.addOutlineEntry('Указатель · '+sections[t][0],key,level=1,closed=True)
 if t==1 and n==0:
  txt(263,28,'Боевые навыки v22 →',8,'Semi',teal);link('v22-casts',258,16,105,18)
 if t==1 and n==1:
  txt(263,28,'Боевые навыки v24 →',8,'Semi',teal);link('v24-stuns',258,16,105,18)
 if t==1 and n==2:
  txt(263,28,'Ранящие навыки v25 →',8,'Semi',teal);link('v25-injuries',258,16,109,18)
 if t==1 and n==3:
  txt(263,28,'Лечение Мрака →',8,'Semi',teal);link('v25-vampire-touch',258,16,105,18)
 if t==1 and n==4:
  txt(263,28,'Обход защиты v26 →',8,'Semi',teal);link('v26-bypass',258,16,108,18)
 if t==4 and n==0:
  txt(263,28,'Фракционные ауры v23 →',8,'Semi',secColor[t]);link('v23-utility',258,16,115,18)
 if t==5 and n==0:
  txt(263,28,'Коллекция по стихиям →',8,'Semi',secColor[t]);link('titans-city-index',258,16,118,18)
 if t==2 and n==0:
  txt(263,28,'Противники Подземелья →',8,'Semi',secColor[t]);link('dungeon-enemies-1',258,16,132,18)
 y=69;txt(L,y,'Указатель  /  '+sections[t][0],20,'Bold');txt(R,y,str(n+1)+' из '+str(indexcount[t]),9,'Semi',secColor[t],True)
 if t==2:
  txt(L,90,'Вражеские герои и монстры в конкретных боях → стр. '+str(reg_start),9,'Bold',secColor[2]);link('register',L,75,CW,21)
 elif t==4:
  txt(L,90,'Как получить питомца и связать его с хозяином → стр. '+str(pets.first),9,'Bold',secColor[4]);link('pet-system',L,75,CW,21)
 else:txt(L,90,'Выберите имя для перехода к карточке. Число в середине строки — ID юнита.',9,'Regular',mute)
 rows=28; tracks=(CW-21)/2
 for z in range(2):
  x=L+z*(tracks+21);box(x,107,tracks,19,secColor[t])
  txt(x+5,120,'Имя в игре или ключ',8.1,'Semi',paper)
  txt(x+tracks-31,120,'ID',8.1,'Semi',paper,True);txt(x+tracks-4,120,'Стр.',8.1,'Semi',paper,True)
 for k,u in enumerate(arr):
  col=k//rows;j=k%rows;x=L+col*(tracks+21);y=128+j*22.7
  if j%2==0:box(x,y,tracks,22.7,'#F1F5F4')
  name=title(u);sz=8.35
  while width(name,'Semi',sz)>tracks-84 and sz>6.5:sz-=.25
  ln=lines(name,tracks-80,'Semi',sz)
  for m,q in enumerate(ln):txt(x+5,y+(10 if len(ln)>1 else 14)+m*9,q,sz,'Semi')
  txt(x+tracks-31,y+14,str(u['id']),7.8,'Regular',mute,True)
  txt(x+tracks-4,y+14,str(card_start[u['id']]),8.25,'Bold',secColor[t],True)
  link('u'+str(u['id']),x,y,tracks,22)
 end(t)
def registry_page(t,chunk,pg):
 running(2)
 txt(L,64,'Противники в составах волн',19,'Bold')
 subtitle='Герои на стороне противника' if t==1 else 'Монстры в составах противника'
 txt(L,85,subtitle,11,'Semi',secColor[2]);txt(R,85,str(pg)+' из '+str(reg_npg),9,'Regular',mute,True)
 para(L,107,'Проверены 626 обычных боёв (Б), 1 580 боёв с боссами (БС) и 940 особых боёв (С). Показаны число мест в волнах, число мест босса и один пример размещения. Имя ведёт к характеристикам и навыкам.',CW,8.8,12.5)
 bx=[L+5,L+172,L+210,L+248,L+268,R-5]
 box(L,143,CW,20,secColor[2])
 for j,s in enumerate(['Имя или ключ','ID','Мест','Босс','Пример: реестр / бой / волна','Стр.']):
  txt(bx[j],157,s,8.0,'Semi',paper,j in (1,2,3,5))
 for j,u in enumerate(chunk):
  y=165+j*23.9;items=encounters(u);k,f=choose_fight(items)
  if j%2==0:box(L,y,CW,23.9,'#F7F0ED')
  name=title(u);size=8.5
  while width(name,'Semi',size)>137 and size>6.5:size-=.3
  for j2,piece in enumerate(lines(name,137,'Semi',size)):txt(bx[0],y+(9 if len(lines(name,137,'Semi',size))>1 else 15)+9*j2,piece,size,'Semi')
  for x,st in [(1,str(u['id'])),(2,str(sum(a['appearances'] for _,a in items))),(3,str(sum(a['boss'] for _,a in items))),(5,str(card_start[u['id']]))]:
   txt(bx[x],y+15,st,8.4,'Semi' if x==5 else 'Regular',secColor[2] if x==5 else mute,True)
  txt(bx[4],y+15,registry_short[k]+' '+str(f['id'])+'  /  волна '+str(f['wave']),8.5)
  link('u'+str(u['id']),L,y,CW,23.7)
 end(2)
def spaced(v):
 if isinstance(v,int) and abs(v)>=10000:return format(v,',').replace(',',' ')
 return fmt(v)
def draw_boss_levels():
 running(2);c.bookmarkPage('boss_levels');c.addOutlineEntry('Боссы · характеристики 39 уровней','boss_levels',level=1,closed=False)
 txt(L,67,'Гидра, Страж острова и Прядильщица теней',18.5,'Bold')
 yy=para(L,89,'Характеристики уровней в обычной войне кланов. Для Гидры таблица также действует в гильдейском бою с боссом. Параметр damage используется логикой режима. К здоровью применяется множитель конкретного боя.',CW,9,13)
 xs=[L+6,L+52,L+134,L+207,L+262,L+328,L+381,R-6]
 labels0=['Ур.','Ур. умения','HP','damage','Броня','Маг. защ.','Множ. эффектов','Облик']
 y=yy+5;box(L,y,CW,18,secColor[2])
 for j,tx in enumerate(labels0):txt(xs[j],y+12,tx,8.25,'Semi',paper,j in (2,3,7))
 y+=19
 for j,row in enumerate(boss_levels):
  if j%2==0:box(L,y,CW,15.8,'#F7F0ED')
  keys=['level','ability_level','HP','damage','PHYSICAL_ARMOR','MAGIC_RESISTANCE','abilities_mod','skin']
  for idx,k in enumerate(keys):txt(xs[idx],y+11,spaced(row[k]),8.4,'Semi' if idx==0 else 'Regular',ink,idx in (2,3,7))
  y+=15.8
 assert y<780,y
 txt(L,y+14,'Далее: режимные способности боссов →',8.8,'Semi',secColor[2]);link('mode0',L,y,CW,18)
 end(2)
def draw_boss_abilities(rows,ix):
 running(2);key='mode'+str(ix);c.bookmarkPage(key)
 title0='Прядильщица теней' if ix==3 else 'Гидра и Страж острова'
 c.addOutlineEntry('Способности режима · '+title0+' ('+str(rows[0])+'–'+str(rows[-1])+')',key,level=1,closed=False)
 txt(L,64,'Режимные способности боссов',20,'Bold')
 txt(L,86,title0,13,'Semi',secColor[2]);txt(R,85,str(ix+1)+' из '+str(len(ability_pages)),9,'Semi',mute,True)
 y=para(L,110,'В конфигурации босса перечислены допустимые способности. Их порог открытия — уровень босса 1. Рабочий уровень способности задаёт таблица режима. Описание и коэффициенты ниже относятся к исходному навыку героя; применение определяет боевой скрипт босса.',CW,9.3,13.2)
 y+=10
 for v in rows:
  a=boss_abilities[str(v)];line(L,y,R)
  txt(L,y+19,a['ru_name'],13,'Bold');txt(R,y+18,'ID режима '+str(v),8.8,'Semi',secColor[2],True);y+=36
  y=para(L,y,'Исходный навык '+str(a['skill_id'])+'  ·  '+a['source_hero_name']+'  ·  '+a['skill_key'],CW,8.8,12.5,'Semi',mute)
  des=' '.join(z for z in clean(a['ru_description']).splitlines() if not z.lower().startswith('тип:'))
  y=para(L,y,des,CW,10,14.1)
  m=a.get('plus_mul') or 0
  formula='База '+fmt(a['base_value'])+'  '+('+' if m>=0 else '−')+'  '+fmt(abs(m))+' × '+attr(a.get('plus_attr'))
  y=para(L,y,formula+'   /   КД исходного навыка '+fmt(a['cd'])+' с',CW,9.1,13,'Semi')
  changes=', '.join(q['field']+' '+('+' if q['value']>=0 else '')+fmt(q['value']) for q in a.get('growths',[]) if q.get('field') and q.get('value') is not None)
  y=para(L,y,'Скрипт '+(a['script'] or '—')+('  ·  рост за уровень: '+changes if changes else ''),CW,8.7,12.2,'Regular',mute)+12
 if ix==2:
  y+=10
  y=para(L,y,'В реестре есть также «Кольцо удержания» (ID режима 11). Эта способность отсутствует в конфигурациях трёх перечисленных боссов.',CW,9.3,13.5,'Regular',mute)
 assert y<=BOTTOM,(ix,y)
 end(2)
def cover():
 c.bookmarkPage('front');c.addOutlineEntry('Обложка','front',level=0,closed=False)
 box(0,0,W,H,'#17343D')
 txt(L,56,'BATTLE ARENA',13,'Bold','#E4F3EB')
 txt(R,56,'ЯНДЕКС ИГРЫ  /  184531',8.6,'Semi','#B5D1CC',True)
 line(L,73,R,'#537478')
 txt(L,138,'Герои',47,'Bold',paper);txt(L,193,'и противники',47,'Bold',paper)
 txt(L,232,'Характеристики, способности и коэффициенты роста',14,'Regular','#D7EBE7')
 # Artwork comes from the game's shipped portrait collection.
 coverids=[1,2,45,3,4,5,148,149,15001,15002,15003,6001,6002,5101]
 spacing=6;sz=(CW-6*spacing)/7
 for j,ident in enumerate(coverids):
  u=next(u for u in units if u['id']==ident);x=L+(j%7)*(sz+spacing);yt=271+(j//7)*(sz+spacing)
  if not photo(image_for(u),x,yt,sz):
   box(x,yt,sz,sz,'#294951');txt(x+6,yt+sz/2,'ID '+str(ident),9,'Semi',paper)
 txt(L,468,'Содержание',15,'Semi',paper)
 for j,(t,arr) in enumerate(grid.items()):
  yy=490+j*48;line(L,yy,R,'#537478')
  name=sections[t][1];txt(L,yy+25,name,13,'Semi',paper)
  txt(R-58,yy+24,str(len(arr))+' карточек' if t!=1 else '272 карточки',9,'Regular','#CBDFDA',True)
  txt(R,yy+24,str(first_index[t]),11,'Bold',paper,True);link('toc'+str(t),L,yy,CW,43)
 line(L,683,R,'#537478')
 txt(L,701,'Питомцы · поручения, призыв и связь с героем',10.5,'Semi',paper);txt(R,701,str(pets.first),10,'Bold',paper,True);link('pet-system',L,684,CW,22)
 txt(L,724,'Как читать карточки',12,'Semi',paper);txt(R,724,'2',11,'Bold',paper,True);link('guide',L,707,CW,30)
 txt(L,754,'Противники порталов и навыки при гибели',10.5,'Semi',paper);txt(R,754,str(appendix.first),10,'Bold',paper,True);link('portal-index',L,738,CW,26)
 txt(L,777,'Периодические эффекты · база, рост и длительность',9.5,'Semi',paper);txt(R,777,str(periodic.first),10,'Bold',paper,True);link('periodic-index',L,765,CW,19)
 txt(L,791,'Снимок веб-клиента  /  30 ноября 2026',9,'Regular','#CBDFDA')
 txt(R,791,'477 карточек',9,'Semi','#CBDFDA',True);c.showPage()
def guide():
 running();c.bookmarkPage('guide');c.addOutlineEntry('Как читать справочник','guide',level=0,closed=True)
 txt(L,80,'Как читать карточки',25,'Bold')
 y=115
 def block(name,s):
  nonlocal y
  txt(L,y,name,13,'Bold',teal);y+=19
  y=para(L,y,s,CW,10,15.3);y+=16
 block('Найти бойца','В содержании и алфавитных указателях можно нажать на имя. Внутри разделов карточки идут по ID. Закладки PDF ведут прямо к разделу и бойцу. Ссылка внизу любой карточки возвращает к указателю её раздела.')
 block('Состав справочника','В данных клиента 272 героя, 98 монстров, 68 питомцев и 39 титанов. Раздел противников включает боссов, учебные варианты и призванных существ. Отдельный указатель состава вражеских волн ведёт к 192 героям и 55 монстрам, подтверждённым в трёх реестрах встреч. У каждого юнита перечислены все назначенные слоты, включая базовую атаку.')
 block('Характеристики','Показаны исходные значения шаблона до применения уровня, экипировки, усилений и настроек встречи. Таблица роста показывает коэффициенты основных атрибутов для каждой звёздности. У монстров выделен вклад ранга (поля E.*) до поправок боя. Ноль означает значение в таблице, прочерк — отсутствие поля.')
 block('Мощность и прокачка','В общей функции силы к базе прибавляется произведение множителя на текущий боевой атрибут. При росте одноимённого поля за уровень прибавляется (уровень навыка − 1) × шаг. Для щитов, аур, контроля и индивидуальных скриптов способ применения числа задаёт их собственная логика. Перезарядка навыка и общая перезарядка приведены раздельно.')
 block('Пример расчёта','У Грома «Шаровая молния» (ID 10) имеет базу 75 и множитель 1,25 от магической силы. При магической силе 49 исходная мощность равна 136,25 на первом уровне и 151,25 на втором. Отдельно на каждом уровне растёт script_arg6, связанный с оглушением.')
 block('Имена и технические поля','Описания взяты из русской локализации игры. Когда перевода нет, карточка приводит исходный ключ и параметры выбора цели, радиуса, эффектов или анимации. Помета «Подпись роста в игре» учитывает множитель отображения интерфейса. Порядок слотов соответствует клиенту. «Порог NPC» сохраняет unlock_monster: при обычной проверке используется ранг монстра, для гильдейского босса — уровень. R обозначает радиус в координатах игры.')
 block('Источник','Определения units, skills и skill_slots запущенного клиента, русская локализация, реестр рангов ranks, три реестра встреч, схемы и боевые Lua-модули. Версия пакета баланса (MD5): a4afa4c808303338e109f1c194739e11.')
 assert y<BOTTOM+25,y
 end()
def run():
 global c
 tempout=OUT.with_suffix('.draft.pdf')
 c=Canvas(str(tempout),pagesize=A4,pageCompression=1)
 c.setTitle('Battle Arena. Герои и противники');c.setAuthor('Battle Arena · материалы для переноса в Unity')
 c.setSubject('Базовые характеристики и способности всех 477 юнитов веб-клиента')
 cover();guide()
 c.bookmarkPage('index');c.addOutlineEntry('Алфавитные указатели','index',level=0,closed=False)
 for t,arr in grid.items():
  ordered=sorted(arr,key=lambda u:(title(u).lower().replace('ё','е'),u['id']))
  for n in range(indexcount[t]):index_page(t,ordered[n*INDEX_CAP:(n+1)*INDEX_CAP],n)
 for t,arr in grid.items():
  key='section'+str(t);c.bookmarkPage(key);c.addOutlineEntry(sections[t][1],key,level=0,closed=True)
  if t==2:
   assert c.getPageNumber()==reg_start
   c.bookmarkPage('register');c.addOutlineEntry('Участники вражеских волн','register',level=1,closed=False)
   ix=0
   for kind in (1,2):
    ru=reg_units(kind)
    for o in range(regcounts[kind]):
     ix+=1;registry_page(kind,ru[o*REGSIZE:(o+1)*REGSIZE],ix)
   draw_boss_levels()
   for ix,rows in enumerate(ability_pages):draw_boss_abilities(rows,ix)
  for u in arr:
   uid=u['id'];pages=eachrange(u);cards=profiles[uid][0];dest='u'+str(uid)
   assert c.getPageNumber()==card_start[uid]
   c.bookmarkPage(dest);c.addOutlineEntry(f'{title(u)} · {uid}',dest,level=1,closed=False)
   for k,(a,b) in enumerate(pages):
    y=intro(u,True) if k==0 else continuation(u,k)
    for z in cards[a:b]:y=paint_skill(z,y,t)
    assert y<=BOTTOM+.03,(uid,y)
    end(t)
 appendix.draw(sys.modules[__name__])
 periodic.draw(sys.modules[__name__])
 pets.draw(sys.modules[__name__])
 accuracy.draw(sys.modules[__name__])
 critical.draw(sys.modules[__name__])
 recovery.draw(sys.modules[__name__])
 faction.draw(sys.modules[__name__])
 allied.draw(sys.modules[__name__])
 enchantment_appendix.draw(sys.modules[__name__],ROOT.parent/'HVMRework')
 tagged_pets.draw(sys.modules[__name__])
 raven_wounds_appendix.draw(sys.modules[__name__],ROOT.parent/'HVMRework')
 dungeon.draw(sys.modules[__name__])
 combat_v22_appendix.draw(sys.modules[__name__],ROOT.parent/'HVMRework')
 combat_v23_appendix.draw(sys.modules[__name__],ROOT.parent/'HVMRework')
 combat_v24_appendix.draw(sys.modules[__name__],ROOT.parent/'HVMRework')
 combat_v25_appendix.draw(sys.modules[__name__],ROOT.parent/'HVMRework')
 vampire_touch_appendix.draw(sys.modules[__name__],ROOT.parent/'HVMRework')
 combat_v26_appendix.draw(sys.modules[__name__],ROOT.parent/'HVMRework')
 assert c.getPageNumber()==total+1;c.save();tempout.replace(OUT)
 if os.environ.get('BA_GUIDE_PAGE_MAP'):
  Path(os.environ['BA_GUIDE_PAGE_MAP']).write_text(json.dumps({u['id']:{'page':card_start[u['id']],'length':len(eachrange(u)),'title':title(u),'key':u['name'],'type':u['unit_type']} for u in units},ensure_ascii=False),encoding='utf-8')
 print(total,OUT.stat().st_size,Counter(len(eachrange(u)) for u in units),flush=True)
if __name__=='__main__':run()

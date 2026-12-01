using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public void ShowEnchantment(string profile,FighterCard[] heroes,EquipmentCell[] worn,EquipmentEnchantQuote q,
            long gold,string message,Func<ItemDefinition,Texture2D> icon,Action<int> chooseHero,Action<int> chooseSlot,
            Action<int,int> chooseMaterial,Action pay)
        {
            HeroBackdrop("Enchantment","Зал магии",profile);
            var roster=Box(screen,"EnchantRoster",30,110,252,655,Navy).rectTransform;
            Label(roster,"Title","Герои",15,8,222,45,28,Paper,bold:true);
            var heroList=Scroll(roster,"EnchantHeroes",10,64,232,566,heroes.Length*71);
            for(int i=0;i<heroes.Length;i++)
            {
                var h=heroes[i];
                var row=Box(heroList.content,"EnchantHero"+h.Id,0,i*71,219,64,h.Selected?Teal:PanelLight);
                Picture(row.rectTransform,"Portrait",4,5,48,54,h.Portrait,true);
                Label(row.rectTransform,"Name",h.Name,58,3,151,58,19,Paper,bold:true);
                ActionOn(row,()=>chooseHero(h.Id),true);
            }
            var gear=Box(screen,"EnchantGear",298,110,536,655,Navy).rectTransform;
            Label(gear,"Heading","Надетое снаряжение",18,9,500,49,28,Paper,bold:true);
            for(int i=0;i<worn.Length;i++)
            {
                var cell=worn[i];
                var tile=Box(gear,"EnchantPickSlot"+cell.Slot,13+(i%2)*254,67+(i/2)*76,246,69,
                    cell.Slot==q.Slot?Teal:PanelLight);
                Picture(tile.rectTransform,"Icon",6,7,53,53,cell.Icon,true);
                Label(tile.rectTransform,"Name",cell.Worn?cell.Name:"Пустая ячейка",66,4,174,60,17,cell.Worn?Paper:Muted);
                ActionOn(tile,()=>chooseSlot(cell.Slot),true);
            }
            if(q.Item!=null)
            {
                Label(gear,"EnchantItem",q.Item.Name,20,309,500,53,28,Gold,bold:true);
                if(q.Grade!=null && q.Grade.Capacity>0)
                {
                    string preview=q.NewStars>q.Stars ? $" → {q.NewStars}★" : "";
                    Label(gear,"EnchantStars",$"{q.Stars}★{preview}   ·   максимум {q.Grade.Points.Length}★",21,365,496,39,23,Paper);
                    string progress=q.Stars==q.Grade.Points.Length ? "Достигнут предел" :
                        $"Прогресс звезды · {q.Points-q.Grade.Points.Take(q.Stars).Sum()}/{q.Grade.Points[q.Stars]}";
                    Label(gear,"EnchantPoints",progress,21,404,496,40,20,Muted);
                    int projected=q.NewStars>q.Stars ? q.NewStars : Math.Min(q.Stars+1,q.Grade.Points.Length);
                    var stats=(q.Item.Stats??Array.Empty<ItemStat>()).Where(s=>s.EnhancementGrowth!=0).ToArray();
                    var list=Scroll(gear,"EnchantmentStats",19,459,499,169,Math.Max(169,stats.Length*42));
                    for(int i=0;i<stats.Length;i++)
                    {
                        var s=stats[i];
                        float now=q.Item.GetStat(s.Key,q.Stars);
                        float next=q.Item.GetStat(s.Key,projected);
                        string line=StatLabel(s.Key)+"   "+now.ToString("0.##")+(projected>q.Stars?" → "+next.ToString("0.##"):"");
                        Label(list.content,"EnchantStat"+s.Key,line,0,i*42,478,39,19,Paper);
                    }
                }
            }
            var right=Box(screen,"EnchantSelection",850,110,557,655,Navy).rectTransform;
            Label(right,"Heading","Материалы из рюкзака",18,9,520,49,27,Paper,bold:true);
            var materials=Scroll(right,"EnchantMaterials",15,67,526,310,Math.Max(310,q.Materials.Length*65));
            for(int i=0;i<q.Materials.Length;i++)
            {
                var m=q.Materials[i];
                var row=Box(materials.content,"EnchantMaterial"+m.Item.Id,0,i*65,508,60,
                    m.Item.Id==q.MaterialId?Teal:PanelLight);
                Picture(row.rectTransform,"Icon",4,4,50,50,icon(m.Item),true);
                Label(row.rectTransform,"Name",m.Item.Name,60,1,310,57,19,Paper);
                Label(row.rectTransform,"Value",$"+{m.Value}   ×{m.Owned}",369,3,128,55,18,Gold,TextAnchor.MiddleRight);
                ActionOn(row,()=>chooseMaterial(m.Item.Id,1),true);
            }
            var current=q.Materials.FirstOrDefault(m=>m.Item.Id==q.MaterialId);
            if(current!=null)
            {
                int max=(int)Math.Min(current.Owned,(q.Grade.Capacity-q.Points+current.Value-1)/current.Value);
                ActionButton(right,"EnchantMinus","−",22,390,54,49,()=>chooseMaterial(q.MaterialId,q.Quantity-1),q.Quantity>1);
                Label(right,"EnchantCount","×"+q.Quantity,77,390,86,49,24,Paper,TextAnchor.MiddleCenter);
                ActionButton(right,"EnchantPlus","+",166,390,54,49,()=>chooseMaterial(q.MaterialId,q.Quantity+1),q.Quantity<max);
                Label(right,"EnchantCost",$"Золото   {q.Gold:N0} / {gold:N0}",228,389,309,52,19,Gold,TextAnchor.MiddleRight);
            }
            string info=!string.IsNullOrEmpty(message)?message : !q.CanApply?q.Reason :
                $"+{q.Gain} очк. зачарования"+(q.Excess>0?$" · Излишек {q.Excess} очк. не переносится":"");
            if(q.Materials.Length==0 && q.Grade!=null && q.Points<q.Grade.Capacity && q.Item!=null)
                info=string.IsNullOrEmpty(message)?"Нет подходящих материалов в рюкзаке.":message;
            Label(right,"EnchantStatus",info,23,460,512,77,21,Paper,TextAnchor.MiddleCenter);
            ActionButton(right,"ApplyEnchant","Зачаровать",70,554,418,66,pay,q.CanApply,q.CanApply);
        }

        static string StatLabel(string key)=>key switch
        {
            "HP"=>"Здоровье","HP_RECOVERY"=>"Здоровье между волнами","ENERGY_RECOVERY"=>"Энергия между волнами",
            "STRENGTH"=>"Сила","INTELLIGENCE"=>"Интеллект","AGILITY"=>"Ловкость","PHYSICAL_ARMOR"=>"Броня",
            "MAGIC_RESISTANCE"=>"Защита от магии","PHYSICAL_DAMAGE"=>"Физическая атака","MAGIC_STRENGTH"=>"Магическая сила",
            "MAGICAL_CRIT"=>"Магический крит","PHYSICAL_CRIT"=>"Физический крит","HIT"=>"Меткость","DODGE"=>"Уклонение",
            "PHYSICAL_ARMOR_PENETRATION"=>"Пробивание брони","IGNORE_MAGIC_RESISTANCE"=>"Пробивание маг. защиты",
            "HEAL"=>"Бонус исцеления","VAMPIREV"=>"Кража здоровья","REDUCE_ENERGY_CONSUMPTION"=>"Экономия энергии",
            "SILENCE_RESISTANCE_RATE"=>"Сопротивление молчанию","SKILL_LEVEL"=>"Уровень навыка","TENACITYATT"=>"Стойкость",_=>key
        };
    }
}

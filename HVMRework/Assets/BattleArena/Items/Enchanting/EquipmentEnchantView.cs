using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class EquipmentEnchantView
    {

        readonly CampaignView core;
        internal EquipmentEnchantView(CampaignView core) => this.core = core;
        public void ShowEnchantment(string profile,FighterCard[] heroes,EquipmentCell[] worn,EquipmentEnchantQuote q,
            long gold,string message,Func<ItemDefinition,Texture2D> icon,Action<int> chooseHero,Action<int> chooseSlot,
            Action<int,int> chooseMaterial,Action pay)
        {
            core.HeroDetailsView.HeroBackdrop("Enchantment","Зал магии",profile);
            var roster=CampaignView.Box(core.screen,"EnchantRoster",30,110,252,655,CampaignView.Navy).rectTransform;
            core.Label(roster,"Title","Герои",15,8,222,45,28,CampaignView.Paper,bold:true);
            var heroList=core.Scroll(roster,"EnchantHeroes",10,64,232,566,heroes.Length*71);
            for(int i=0;i<heroes.Length;i++)
            {
                var h=heroes[i];
                var row=CampaignView.Box(heroList.content,"EnchantHero"+h.Id,0,i*71,219,64,h.Selected?CampaignView.Teal:CampaignView.PanelLight);
                CampaignView.Picture(row.rectTransform,"Portrait",4,5,48,54,h.Portrait,true);
                core.Label(row.rectTransform,"Name",h.Name,58,3,151,58,19,CampaignView.Paper,bold:true);
                CampaignView.ActionOn(row,()=>chooseHero(h.Id),true);
            }
            var gear=CampaignView.Box(core.screen,"EnchantGear",298,110,536,655,CampaignView.Navy).rectTransform;
            core.Label(gear,"Heading","Надетое снаряжение",18,9,500,49,28,CampaignView.Paper,bold:true);
            for(int i=0;i<worn.Length;i++)
            {
                var cell=worn[i];
                var tile=CampaignView.Box(gear,"EnchantPickSlot"+cell.Slot,13+(i%2)*254,67+(i/2)*76,246,69,
                    cell.Slot==q.Slot?CampaignView.Teal:CampaignView.PanelLight);
                CampaignView.Picture(tile.rectTransform,"Icon",6,7,53,53,cell.Icon,true);
                core.Label(tile.rectTransform,"Name",cell.Worn?cell.Name:"Пустая ячейка",66,4,174,60,17,cell.Worn?CampaignView.Paper:CampaignView.Muted);
                CampaignView.ActionOn(tile,()=>chooseSlot(cell.Slot),true);
            }
            if(q.Item!=null)
            {
                core.Label(gear,"EnchantItem",q.Item.Name,20,309,500,53,28,CampaignView.Gold,bold:true);
                if(q.Grade!=null && q.Grade.Capacity>0)
                {
                    string preview=q.NewStars>q.Stars ? $" → {q.NewStars}★" : "";
                    core.Label(gear,"EnchantStars",$"{q.Stars}★{preview}   ·   максимум {q.Grade.Points.Length}★",21,365,496,39,23,CampaignView.Paper);
                    string progress=q.Stars==q.Grade.Points.Length ? "Достигнут предел" :
                        $"Прогресс звезды · {q.Points-q.Grade.Points.Take(q.Stars).Sum()}/{q.Grade.Points[q.Stars]}";
                    core.Label(gear,"EnchantPoints",progress,21,404,496,40,20,CampaignView.Muted);
                    int projected=q.NewStars>q.Stars ? q.NewStars : Math.Min(q.Stars+1,q.Grade.Points.Length);
                    var stats=(q.Item.Stats??Array.Empty<ItemStat>()).Where(s=>s.EnhancementGrowth!=0).ToArray();
                    var list=core.Scroll(gear,"EnchantmentStats",19,459,499,169,Math.Max(169,stats.Length*42));
                    for(int i=0;i<stats.Length;i++)
                    {
                        var s=stats[i];
                        float now=q.Item.GetStat(s.Key,q.Stars);
                        float next=q.Item.GetStat(s.Key,projected);
                        string line=StatLabel(s.Key)+"   "+now.ToString("0.##")+(projected>q.Stars?" → "+next.ToString("0.##"):"");
                        core.Label(list.content,"EnchantStat"+s.Key,line,0,i*42,478,39,19,CampaignView.Paper);
                    }
                }
            }
            var right=CampaignView.Box(core.screen,"EnchantSelection",850,110,557,655,CampaignView.Navy).rectTransform;
            core.Label(right,"Heading","Материалы из рюкзака",18,9,520,49,27,CampaignView.Paper,bold:true);
            var materials=core.Scroll(right,"EnchantMaterials",15,67,526,310,Math.Max(310,q.Materials.Length*65));
            for(int i=0;i<q.Materials.Length;i++)
            {
                var m=q.Materials[i];
                var row=CampaignView.Box(materials.content,"EnchantMaterial"+m.Item.Id,0,i*65,508,60,
                    m.Item.Id==q.MaterialId?CampaignView.Teal:CampaignView.PanelLight);
                CampaignView.Picture(row.rectTransform,"Icon",4,4,50,50,icon(m.Item),true);
                core.Label(row.rectTransform,"Name",m.Item.Name,60,1,310,57,19,CampaignView.Paper);
                core.Label(row.rectTransform,"Value",$"+{m.Value}   ×{m.Owned}",369,3,128,55,18,CampaignView.Gold,TextAnchor.MiddleRight);
                CampaignView.ActionOn(row,()=>chooseMaterial(m.Item.Id,1),true);
            }
            var current=q.Materials.FirstOrDefault(m=>m.Item.Id==q.MaterialId);
            if(current!=null)
            {
                int max=(int)Math.Min(current.Owned,(q.Grade.Capacity-q.Points+current.Value-1)/current.Value);
                core.ActionButton(right,"EnchantMinus","−",22,390,54,49,()=>chooseMaterial(q.MaterialId,q.Quantity-1),q.Quantity>1);
                core.Label(right,"EnchantCount","×"+q.Quantity,77,390,86,49,24,CampaignView.Paper,TextAnchor.MiddleCenter);
                core.ActionButton(right,"EnchantPlus","+",166,390,54,49,()=>chooseMaterial(q.MaterialId,q.Quantity+1),q.Quantity<max);
                core.Label(right,"EnchantCost",$"Золото   {q.Gold:N0} / {gold:N0}",228,389,309,52,19,CampaignView.Gold,TextAnchor.MiddleRight);
            }
            string info=!string.IsNullOrEmpty(message)?message : !q.CanApply?q.Reason :
                $"+{q.Gain} очк. зачарования"+(q.Excess>0?$" · Излишек {q.Excess} очк. не переносится":"");
            if(q.Materials.Length==0 && q.Grade!=null && q.Points<q.Grade.Capacity && q.Item!=null)
                info=string.IsNullOrEmpty(message)?"Нет подходящих материалов в рюкзаке.":message;
            core.Label(right,"EnchantStatus",info,23,460,512,77,21,CampaignView.Paper,TextAnchor.MiddleCenter);
            core.ActionButton(right,"ApplyEnchant","Зачаровать",70,554,418,66,pay,q.CanApply,q.CanApply);
        }

        internal 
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

using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Items;

namespace BattleArena.Progression
{
    [Serializable]
    public sealed class WornEnchantment
    {
        public int rank,slot,itemId,points;
    }

    public sealed partial class HeroProgress
    {
        public List<WornEnchantment> wornEnchantments;
        public int EnchantmentPoints(int slot)
        {
            if(equipment==null || slot<0 || slot>=equipment.Length || equipment[slot]<=0) return 0;
            return wornEnchantments?.Find(r=>r!=null && r.rank==rank && r.slot==slot && r.itemId==equipment[slot])?.points ?? 0;
        }

        public int[] GetEnchantmentLevels()
        {
            if (wornEnchantments==null || wornEnchantments.Count==0) return Array.Empty<int>();
            var result=new int[6];
            for (int i=0;i<result.Length;i++)
            {
                int points=EnchantmentPoints(i);
                if(points>0 && ItemCatalog.Load().TryGetItem(equipment[i],out var item))
                    result[i]=EquipmentEnchantmentCatalog.Load().Grade(item.Quality)?.Stars(points) ?? 0;
            }
            return result;
        }

        internal int PromotionDustPoints()
        {
            if(wornEnchantments==null || wornEnchantments.Count==0) return 0;
            var levels=GetEnchantmentLevels();
            int sum=0;
            for(int slot=0;slot<levels.Length;slot++)
                if(levels[slot]>0 && ItemCatalog.Load().TryGetItem(equipment[slot],out var item))
                    sum+=EquipmentEnchantmentCatalog.Load().Grade(item.Quality).Return.Take(levels[slot]).Sum();
            return sum;
        }
    }

    public sealed class EnchantMaterial
    {
        public ItemDefinition Item;
        public int Value;
        public long Owned;
    }

    public sealed class EquipmentEnchantQuote
    {
        public int HeroId,Rank,Slot,ItemId,MaterialId,Quantity,Points,Gain,Excess,Gold,Stars,NewStars;
        public ItemDefinition Item;
        public EnchantmentGrade Grade;
        public EnchantMaterial[] Materials=Array.Empty<EnchantMaterial>();
        public string Reason;
        public bool CanApply => string.IsNullOrEmpty(Reason);
    }

    public sealed partial class CampaignProgress
    {
        public EquipmentEnchantQuote GetEquipmentEnchantment(int heroId,int slot,int materialId=0,int quantity=1)
        {
            Profile=store.Load();
            return EquipmentEnchantment(Profile,heroId,slot,materialId,quantity);
        }

        static EquipmentEnchantQuote EquipmentEnchantment(PlayerJourney p,int heroId,int slot,int materialId,int quantity)
        {
            var rules=EquipmentEnchantmentCatalog.Load();
            var q=new EquipmentEnchantQuote {HeroId=heroId,Slot=slot,MaterialId=materialId,Quantity=quantity};
            EquipmentEnchantQuote Block(string reason) { q.Reason=reason; return q; }
            var hero=p.Hero(heroId);
            if(p.teamLevel<rules.OpenLevel) return Block($"Зал магии откроется на уровне команды {rules.OpenLevel}.");
            if(Pending(p)) return Block("Сначала завершите бой.");
            if(hero==null) return Block("Герой ещё не открыт.");
            q.Rank=hero.rank;
            var items=ItemCatalog.Load();
            if(slot<0 || slot>=6 || hero.equipment==null || slot>=hero.equipment.Length ||
                !items.TryGetEquipment(heroId,hero.rank,out var row) || slot>=row.ItemIds.Length || row.ItemIds[slot]!=hero.equipment[slot] ||
                !items.TryGetItem(hero.equipment[slot],out q.Item)) return Block("Сначала наденьте снаряжение в эту ячейку.");
            q.ItemId=q.Item.Id;
            q.Grade=rules.Grade(q.Item.Quality);
            if(q.Grade==null || q.Grade.Points.Length==0) return Block("Белые предметы не могут быть зачарованы.");
            q.Points=hero.EnchantmentPoints(slot);
            q.Stars=q.NewStars=q.Grade.Stars(q.Points);
            if(q.Points>=q.Grade.Capacity) return Block("Снаряжение полностью зачаровано.");
            q.Materials=p.items.Where(i=>i.count>0 && rules.MaterialPoints(i.id)>0).Select(i=>i.id).Distinct()
                .OrderBy(id=>items.TryGetItem(id,out var def) && def.Category==9?0:1).ThenBy(id=>id)
                .Select(id=>{items.TryGetItem(id,out var def);return new EnchantMaterial {Item=def,Value=rules.MaterialPoints(id),Owned=p.GetItemCount(id)};})
                .Where(m=>m.Item!=null).ToArray();
            if(materialId<=0) return Block("Выберите материал из рюкзака.");
            var material=q.Materials.FirstOrDefault(m=>m.Item.Id==materialId);
            if(material==null || quantity<=0 || quantity>material.Owned) return Block("В рюкзаке недостаточно материалов.");
            int remaining=q.Grade.Capacity-q.Points;
            int maxCopies=(remaining+material.Value-1)/material.Value;
            if(quantity>maxCopies) return Block("Для этого предмета уже достаточно меньшего количества.");
            int offered=checked(quantity*material.Value);
            q.Gain=Math.Min(offered,remaining);
            q.Excess=offered-q.Gain;
            q.NewStars=q.Grade.Stars(q.Points+q.Gain);
            q.Gold=checked(q.Gain*q.Grade.GoldPrice);
            if(p.coins<q.Gold) return Block("Недостаточно золота.");
            return q;
        }

        public EquipmentEnchantQuote EnchantEquipment(EquipmentEnchantQuote expected)
        {
            if(expected==null) throw new ArgumentNullException(nameof(expected));
            EquipmentEnchantQuote paid=null;
            Profile=store.Change(p=>
            {
                var q=EquipmentEnchantment(p,expected.HeroId,expected.Slot,expected.MaterialId,expected.Quantity);
                if(q.Rank!=expected.Rank || q.ItemId!=expected.ItemId || q.Points!=expected.Points)
                    throw new InvalidOperationException("Снаряжение уже изменилось. Обновите расчёт.");
                if(!q.CanApply) throw new InvalidOperationException(q.Reason);
                if(q.Gold!=expected.Gold || q.Gain!=expected.Gain) throw new InvalidOperationException("Изменилась смета зачарования.");
                if(!p.TrySpendItem(q.MaterialId,q.Quantity)) throw new InvalidOperationException("Материал закончился.");
                p.coins=checked(p.coins-q.Gold);
                p.RecordIntroSpend(14,q.Gold);
                var hero=p.Hero(q.HeroId);
                var all=hero.wornEnchantments??=new List<WornEnchantment>();
                var record=all.Find(r=>r!=null && r.rank==q.Rank && r.itemId==q.ItemId && r.slot==q.Slot);
                if(record==null) all.Add(record=new WornEnchantment {rank=q.Rank,slot=q.Slot,itemId=q.ItemId});
                record.points=checked(q.Points+q.Gain);
                if(q.NewStars>q.Stars) p.RecordDailyQuestEvent(Quests.DailyQuestCatalog.EnchantEquipment);
                paid=q;
            });
            return paid;
        }
    }
}

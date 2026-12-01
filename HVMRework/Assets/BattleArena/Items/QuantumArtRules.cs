using System.Collections.Generic;
using BattleArena.Combat;

namespace BattleArena.Items
{
    public static class QuantumArtRules
    {
        static Dictionary<int,int> ownerClasses;

        public static int OwnerClass(ItemDefinition item)
        {
            if(item==null || item.Category is not (4 or 14 or 16)) return 0;
            if(ownerClasses==null)
            {
                var classes=new Dictionary<int,int>();
                foreach(var fighter in FighterCatalog.Load().Fighters)
                {
                    if(fighter.UnitType is not (1 or 4 or 5) ||
                        !fighter.UnitFields.TryGetNumber("soul_stone_id",out double stoneId) || stoneId<=0) continue;
                    classes.Add((int)stoneId,(int)fighter.UnitFields.Number("class_type"));
                }
                ownerClasses=classes;
            }
            return ownerClasses.TryGetValue(item.Id,out int ownerClass)?ownerClass:0;
        }
    }
}

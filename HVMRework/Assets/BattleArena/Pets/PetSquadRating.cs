using System;
using BattleArena.Campaign;
using UnityEngine;

namespace BattleArena.Pets
{
    internal static class PetSquadRating
    {
        [Serializable] sealed class Points
        {
            public int PerLevel;
            public int[] Gear,Rank,Stars,Skill,RankByLevel,TeamForStars;
        }
        static Points points;

        internal static CampaignSquadMemberRating Measure(PetProgress pet,int teamLevel)
        {
            if(points==null) points=JsonUtility.FromJson<Points>(Resources.Load<TextAsset>("BattleArena/PetSquadRatings").text);
            var catalog=PetCatalog.Load();
            var definition=catalog.Get(pet.id);
            int maxLevel=catalog.MaxLevel(teamLevel);
            int maxRank=Math.Min(catalog.MaxRank,points.RankByLevel[maxLevel]);
            int maxStars=1;
            while(maxStars+1<points.TeamForStars.Length && points.TeamForStars[maxStars+1]<=teamLevel) maxStars++;

            int Score(int level,int rank,int stars,bool ideal)
            {
                int total=(level-1)*points.PerLevel;
                for(int i=1;i<=stars;i++) total+=points.Stars[i];
                for(int i=1;i<=rank;i++)
                {
                    total+=points.Rank[i];
                    for(int slot=0;slot<6;slot++)
                    {
                        var item=catalog.Equipment(definition,i,slot);
                        if(i<rank || (ideal ? item.RequiredLevel<=level : (pet.equippedMask&(1<<slot))!=0))
                            total+=points.Gear[item.Id];
                    }
                }
                for(int i=0;i<definition.SkillIds.Length;i++)
                {
                    if(i is 1 or 2 || rank<definition.SkillUnlockRanks[i]) continue;
                    int learned=ideal?level:pet.SkillLevel(definition,i);
                    // The final pet level is 351. Skill GS has rows through
                    // 350, and the source treats an absent row as zero.
                    if(learned>0 && learned<points.Skill.Length) total+=points.Skill[learned];
                }
                return total;
            }
            return new CampaignSquadMemberRating(pet.id,pet.level,Score(pet.level,pet.rank,pet.stars,false),
                Score(maxLevel,maxRank,maxStars,true));
        }
    }
}

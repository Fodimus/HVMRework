using UnityEngine;

namespace BattleArena.Presentation
{
    internal static class HeroRankStyle
    {
        // Published rank intervals and colours in client/utils, lines 31–51.
        static readonly (int First,string Name,Color32 Colour)[] Grades={
            (1,"Белый",new(0x96,0x96,0x96,255)),(2,"Зелёный",new(0x91,0xff,0x1c,255)),
            (4,"Синий",new(0x43,0xd1,0xff,255)),(7,"Фиолетовый",new(0xff,0x42,0xff,255)),
            (12,"Оранжевый",new(0xff,0x86,0x1a,255)),(19,"Красный",new(0xff,0x24,0x00,255)),
            (24,"Золотой",new(0xff,0xd7,0x00,255)),(28,"Мифический",new(0xf1,0x8b,0xf6,255))
        };

        public static (string Name,Color32 Colour) At(int rank)
        {
            if(rank<1 || rank>30) return ("Ранг "+rank,Color.white);
            for(int i=Grades.Length-1;i>=0;i--)
            {
                var grade=Grades[i];
                if(rank>=grade.First)
                    return (rank==grade.First?grade.Name:grade.Name+"+"+(rank-grade.First),grade.Colour);
            }
            return ("",Color.white);
        }
    }
}

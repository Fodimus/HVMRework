#nullable enable
using System;
using System.Collections.Generic;
using System.Linq;

namespace BattleArena.CityEvents
{
    // A flight occupies an eight-row slice of the published landscape. Groups grow outwards
    // from spaced cells. Numbering follows adjacency from the player's starting corner.
    public sealed class SpaceportTerritories
    {
        public const int Height=8;
        public readonly int Width;
        public readonly int[] Owners;
        public readonly int[] Markers;
        public readonly bool[] Reachable;
        public readonly bool[] Cleared;

        public IEnumerable<int> Neighbours(int cell)
        {
            int col=cell%Width, row=cell/Width;
            if(col>0) yield return cell-1;
            if(col+1<Width) yield return cell+1;
            int slant=row%2==0?-1:1;
            foreach(int nextRow in new[]{row-1,row+1})
            {
                if(nextRow<0 || nextRow>=Height) continue;
                yield return nextRow*Width+col;
                if(col+slant>=0 && col+slant<Width) yield return nextRow*Width+col+slant;
            }
        }

        public SpaceportTerritories(int width,int count,int seed,IEnumerable<int>? cleared=null)
        {
            Width=width;
            Owners=Enumerable.Repeat(-1,width*Height).ToArray();
            var random=new Random(seed);
            int corner=(random.Next(2)==1?width-1:0)+(random.Next(2)==1?(Height-1)*width:0);
            var cells=Enumerable.Range(0,Owners.Length).OrderBy(_=>random.Next()).ToArray();
            var starts=new List<int>{corner};
            for(int region=1;region<=count;region++)
            {
                int Spread(int cell) => starts.Min(s=>
                {
                    int dy=s/width-cell/width;
                    int dx=2*(s%width-cell%width)+(s/width%2-cell/width%2);
                    return dx*dx+3*dy*dy;
                });
                int next=cells.OrderByDescending(Spread).First();
                starts.Add(next);
            }
            var queue=new Queue<int>();
            for(int i=0;i<starts.Count;i++){Owners[starts[i]]=i;queue.Enqueue(starts[i]);}
            while(queue.Count>0)
            {
                int cell=queue.Dequeue();
                foreach(int next in Neighbours(cell).OrderBy(_=>random.Next()))
                {
                    if(Owners[next]!=-1) continue;
                    Owners[next]=Owners[cell];queue.Enqueue(next);
                }
            }
            var adjacent=Enumerable.Range(0,starts.Count).Select(_=>new SortedSet<int>()).ToArray();
            foreach(int cell in cells)
                foreach(int next in Neighbours(cell))
                    if(Owners[cell]!=Owners[next]) adjacent[Owners[cell]].Add(Owners[next]);
            var order=new List<int>{0};
            var seen=new HashSet<int>{0};
            for(int i=0;i<order.Count;i++)
                foreach(int next in adjacent[order[i]]) if(seen.Add(next)) order.Add(next);
            var identity=new int[starts.Count];
            for(int i=0;i<order.Count;i++) identity[order[i]]=i;
            Reachable=new bool[starts.Count];
            Cleared=new bool[starts.Count];
            Cleared[0]=true;
            if(cleared!=null) foreach(int sector in cleared)
                if(sector>0 && sector<starts.Count) Cleared[sector]=true;
            for(int i=0;i<order.Count;i++)
                if(Cleared[i]) foreach(int next in adjacent[order[i]]) Reachable[identity[next]]=true;
            for(int i=0;i<Owners.Length;i++) Owners[i]=identity[Owners[i]];
            Markers=order.Select(i=>starts[i]).ToArray();
        }
    }
}

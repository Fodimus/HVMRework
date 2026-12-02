using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Titans;
using UnityEngine;

namespace BattleArena
{
    internal sealed class CampaignTitans
    {

        readonly CampaignScene core;
        internal CampaignTitans(CampaignScene core) => this.core = core;
        internal TitanCollectionCatalog titanCatalog;
        internal string titanElement;
        internal int titanListPage;
        internal TitanEntry selectedTitan;
        internal TitanPlace titanPlace;
        internal TitanMapCatalog titanMaps;
        internal int titanHomeSelection, titanPoint, titanMapZoom;
        internal Vector2 titanMapCenter=new Vector2(.5f,.5f);

        internal void OpenTitanCollection()
        {
            core.current=CampaignScreen.TitanCollection;
            titanElement="";
            titanListPage=0;
            selectedTitan=null;
            if (core.progress.Profile.teamLevel<TitanCollectionCatalog.OpenLevel)
            {
                titanPlace=TitanPlace.Gate;
                core.view.TitanCollectionView.ShowTitanGate(core.CampaignFlow.ProfileText(),TitanCollectionCatalog.OpenLevel);
                return;
            }
            titanCatalog??=new TitanCollectionCatalog(core.fighters);
            titanMaps??=TitanMapCatalog.Load();
            ShowTitanHome();
        }

        internal void ShowTitanHome()
        {
            core.current=CampaignScreen.TitanCollection;
            titanPlace=TitanPlace.Home;
            core.view.TitanMapView.ShowTitanHome(core.CampaignFlow.ProfileText(),titanMaps.Home,titanHomeSelection,id=>{
                titanHomeSelection=id;
                switch (id)
                {
                    case 1: ShowTitans(); break;
                    case 3: ShowTitanMap(); break;
                    case 4: ShowTitanStock(false,false); break;
                    default:
                        titanPlace=TitanPlace.Unavailable;
                        core.view.TitanMapView.ShowTitanUnavailable(core.CampaignFlow.ProfileText(),id);
                        break;
                }
            });
        }

        internal void ShowTitanMap()
        {
            core.current=CampaignScreen.TitanCollection;
            titanPlace=TitanPlace.Pve;
            core.view.TitanMapView.ShowTitanMap(core.CampaignFlow.ProfileText(),titanMaps,titanPoint,titanMapZoom,titanMapCenter,
                id=>{titanPoint=id; ShowTitanMap();}, z=>{titanMapZoom=z; ShowTitanMap();},
                center=>titanMapCenter=center);
        }

        internal void ShowTitanStock(bool potions,bool includeEmpty)
        {
            titanPlace=TitanPlace.Inventory;
            var items=ItemCatalog.Load();
            TitanStockItem Row(int id,Texture2D icon,int experience)
            {
                if (!items.TryGetItem(id,out var item)) throw new InvalidOperationException("Нет предмета "+id);
                return new TitanStockItem {Id=id,Name=item.Name,Count=core.progress.Profile.GetItemCount(id),
                    Icon=icon?icon:core.HeroCards.ItemIcon(item),Experience=experience};
            }
            var rows=potions ? titanMaps.Potions.Select(x=>Row(x.ItemId,null,x.Experience)) :
                titanCatalog.All.Select(t=>{
                    if (!t.Fighter.UnitFields.TryGetNumber("soul_stone_id",out double id))
                        throw new InvalidOperationException("Нет кванта титана "+t.Id);
                    return Row((int)id,t.Fighter.LoadPortrait(),0);
                });
            core.view.TitanMapView.ShowTitanStock(core.CampaignFlow.ProfileText(),rows.Where(x=>includeEmpty || x.Count>0).ToArray(),
                potions,includeEmpty,ShowTitanStock);
        }

        internal void ShowTitans()
        {
            core.current=CampaignScreen.TitanCollection;
            titanPlace=TitanPlace.Collection;
            core.view.TitanCollectionView.ShowTitanList(core.CampaignFlow.ProfileText(),titanCatalog.Filter(titanElement),titanElement,titanListPage,
                key=>{titanElement=key; titanListPage=0; ShowTitans();},
                page=>{titanListPage=page; ShowTitans();},
                titan=>{selectedTitan=titan; ShowTitanCard(-1);});
        }

        internal void ShowTitanCard(int skill)
        {
            core.current=CampaignScreen.TitanCard;
            core.view.TitanCollectionView.ShowTitanCard(core.CampaignFlow.ProfileText(),selectedTitan,skill,titanCatalog.Fighters,core.CampaignSkillDetails.AssignedSkillIcon,ShowTitanCard);
        }

        internal bool BackFromTitans()
        {
            if (core.current==CampaignScreen.TitanCard) { ShowTitans(); return true; }
            if (core.current!=CampaignScreen.TitanCollection) return false;
            if (titanPlace==TitanPlace.Gate || titanPlace==TitanPlace.Home) core.CampaignNavigation.ShowCity();
            else if (titanPlace==TitanPlace.Pve && titanPoint!=0) {titanPoint=0; ShowTitanMap();}
            else ShowTitanHome();
            return true;
        }
    }

    internal enum TitanPlace { Gate, Home, Collection, Pve, Inventory, Unavailable }
}

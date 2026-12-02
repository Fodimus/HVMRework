using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Titans;
using UnityEngine;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        TitanCollectionCatalog titanCatalog;
        string titanElement;
        int titanListPage;
        TitanEntry selectedTitan;
        enum TitanPlace { Gate, Home, Collection, Pve, Inventory, Unavailable }
        TitanPlace titanPlace;
        TitanMapCatalog titanMaps;
        int titanHomeSelection, titanPoint, titanMapZoom;
        Vector2 titanMapCenter=new Vector2(.5f,.5f);

        void OpenTitanCollection()
        {
            current=Screen.TitanCollection;
            titanElement="";
            titanListPage=0;
            selectedTitan=null;
            if (progress.Profile.teamLevel<TitanCollectionCatalog.OpenLevel)
            {
                titanPlace=TitanPlace.Gate;
                view.TitanCollectionView.ShowTitanGate(ProfileText(),TitanCollectionCatalog.OpenLevel);
                return;
            }
            titanCatalog??=new TitanCollectionCatalog(fighters);
            titanMaps??=TitanMapCatalog.Load();
            ShowTitanHome();
        }

        void ShowTitanHome()
        {
            current=Screen.TitanCollection;
            titanPlace=TitanPlace.Home;
            view.TitanMapView.ShowTitanHome(ProfileText(),titanMaps.Home,titanHomeSelection,id=>{
                titanHomeSelection=id;
                switch (id)
                {
                    case 1: ShowTitans(); break;
                    case 3: ShowTitanMap(); break;
                    case 4: ShowTitanStock(false,false); break;
                    default:
                        titanPlace=TitanPlace.Unavailable;
                        view.TitanMapView.ShowTitanUnavailable(ProfileText(),id);
                        break;
                }
            });
        }

        void ShowTitanMap()
        {
            current=Screen.TitanCollection;
            titanPlace=TitanPlace.Pve;
            view.TitanMapView.ShowTitanMap(ProfileText(),titanMaps,titanPoint,titanMapZoom,titanMapCenter,
                id=>{titanPoint=id; ShowTitanMap();}, z=>{titanMapZoom=z; ShowTitanMap();},
                center=>titanMapCenter=center);
        }

        void ShowTitanStock(bool potions,bool includeEmpty)
        {
            titanPlace=TitanPlace.Inventory;
            var items=ItemCatalog.Load();
            TitanStockItem Row(int id,Texture2D icon,int experience)
            {
                if (!items.TryGetItem(id,out var item)) throw new InvalidOperationException("Нет предмета "+id);
                return new TitanStockItem {Id=id,Name=item.Name,Count=progress.Profile.GetItemCount(id),
                    Icon=icon?icon:ItemIcon(item),Experience=experience};
            }
            var rows=potions ? titanMaps.Potions.Select(x=>Row(x.ItemId,null,x.Experience)) :
                titanCatalog.All.Select(t=>{
                    if (!t.Fighter.UnitFields.TryGetNumber("soul_stone_id",out double id))
                        throw new InvalidOperationException("Нет кванта титана "+t.Id);
                    return Row((int)id,t.Fighter.LoadPortrait(),0);
                });
            view.TitanMapView.ShowTitanStock(ProfileText(),rows.Where(x=>includeEmpty || x.Count>0).ToArray(),
                potions,includeEmpty,ShowTitanStock);
        }

        void ShowTitans()
        {
            current=Screen.TitanCollection;
            titanPlace=TitanPlace.Collection;
            view.TitanCollectionView.ShowTitanList(ProfileText(),titanCatalog.Filter(titanElement),titanElement,titanListPage,
                key=>{titanElement=key; titanListPage=0; ShowTitans();},
                page=>{titanListPage=page; ShowTitans();},
                titan=>{selectedTitan=titan; ShowTitanCard(-1);});
        }

        void ShowTitanCard(int skill)
        {
            current=Screen.TitanCard;
            view.TitanCollectionView.ShowTitanCard(ProfileText(),selectedTitan,skill,titanCatalog.Fighters,AssignedSkillIcon,ShowTitanCard);
        }

        bool BackFromTitans()
        {
            if (current==Screen.TitanCard) { ShowTitans(); return true; }
            if (current!=Screen.TitanCollection) return false;
            if (titanPlace==TitanPlace.Gate || titanPlace==TitanPlace.Home) ShowCity();
            else if (titanPlace==TitanPlace.Pve && titanPoint!=0) {titanPoint=0; ShowTitanMap();}
            else ShowTitanHome();
            return true;
        }
    }
}

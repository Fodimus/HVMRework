using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Collection;
using BattleArena.Combat;
using BattleArena.Items;
using BattleArena.Pets;
using BattleArena.Presentation;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        enum PetRoom { Map, Dispatch, Collection, Detail, Skills, Owners, Spheres, Confirm }
        PetRoom petRoom, petConfirmationOrigin;
        int petId, petPage, petLeague, petRequest;
        long petNextBoundary;
        float petClockRefresh;
        string petNotice, petTicket, petLeagueStatus;
        readonly List<int> petDispatchHeroes = new List<int>();
        string PetWallet => $"Золото {progress.Profile.coins:N0}   ·   Камни {progress.Profile.pets.summonStones:N0}   ·   Свитки {progress.Profile.pets.powerScrolls:N0}";
        string PetHeroName(int id) => fighters.TryGetFighter(id,out var f) ? f.DisplayName : $"№{id}";
        static string PetItemName(int id) => ItemCatalog.Load().TryGetItem(id,out var item) ? item.Name : $"№{id}";

        void OpenPetBuilding()
        {
            windowOrigins.Forget(Screen.Pets);
            current = Screen.Pets;
            petRoom = PetRoom.Map;
            petNotice=""; petId=petPage=petLeague=0;
            petNextBoundary=0;
            if (progress.Profile.teamLevel < PetCatalog.Load().OpenLevel)
            {
                view.PetAssignmentView.ShowPetLocked(ProfileText(),PetCatalog.Load().OpenLevel);
                return;
            }
            progress.OpenPets();
            DrawPetBuilding();
        }

        void BackFromPets()
        {
            petNotice="";
            switch (petRoom)
            {
                case PetRoom.Dispatch: petRoom=PetRoom.Map; break;
                case PetRoom.Detail: petRoom=PetRoom.Collection; break;
                case PetRoom.Owners: case PetRoom.Skills: petRoom=PetRoom.Detail; break;
                case PetRoom.Confirm: petRoom=petConfirmationOrigin; break;
                default: petRequest++; if(!TryReturnFromWindow()) ShowCity(); return;
            }
            DrawPetBuilding();
        }

        void SelectPetTab(PetTab tab)
        {
            petRequest++;
            petNotice="";
            if (tab==PetTab.Spheres)
            {
                petRoom=PetRoom.Spheres;
                FetchPetLeague();
                return;
            }
            petRoom=tab==PetTab.Map ? PetRoom.Map : PetRoom.Collection;
            DrawPetBuilding();
        }

        void DrawPetBuilding()
        {
            petNextBoundary=0;
            switch (petRoom)
            {
                case PetRoom.Map: case PetRoom.Dispatch:
                    DrawPetAssignments();
                    break;
                case PetRoom.Collection: DrawPetRoster(); break;
                case PetRoom.Detail: DrawPetDetail(); break;
                case PetRoom.Owners: DrawPetOwners(); break;
                case PetRoom.Skills: DrawPetSkills(); break;
                case PetRoom.Spheres: DrawPetSpheres(); break;
            }
        }

        void UpdatePetTimers()
        {
            if (petNextBoundary==0 || Time.unscaledTime<petClockRefresh) return;
            petClockRefresh=Time.unscaledTime+0.5f;
            long now=PetAssignmentClock.Now;
            if (now>=petNextBoundary) DrawPetBuilding();
            else view.PetAssignmentView.RefreshPetClocks(now);
        }

        void DrawPetAssignments()
        {
            var board=progress.GetPetAssignmentBoard();
            var times=new List<long> {board.ResetsAt,board.NextKeyAt};
            foreach (var offer in board.Offers)
            {
                if (offer.Status=="open") times.Add(offer.ExpiresAt);
                if (offer.Status=="running") times.Add(offer.EndsAt);
            }
            petNextBoundary=times.Where(t=>t>board.Now).DefaultIfEmpty(0).Min();
            var job=petRoom==PetRoom.Dispatch ? Array.Find(board.Offers,j=>j.Id==petTicket) : null;
            if (job==null || job.Status=="expired" || job.Status=="claimed")
            {
                petRoom=PetRoom.Map;
                view.PetAssignmentView.ShowPetMap(PetWallet,petNotice,board,SelectPetTab,id=>{
                    petTicket=id; petRoom=PetRoom.Dispatch; petNotice=""; petDispatchHeroes.Clear(); DrawPetBuilding();
                });
                return;
            }
            int[] selected=job.Status=="open" ? petDispatchHeroes.ToArray() : job.HeroIds;
            var heroes=progress.Profile.heroes.Select(h=>new global::BattleArena.Presentation.PetHeroCard {
                Id=h.unitId,Name=PetHeroName(h.unitId),Portrait=Portrait(h.unitId),Selected=selected.Contains(h.unitId),
                Power=progress.PetAssignmentPower(new[]{h.unitId}),Busy=progress.PetAssignmentHeroBusy(h.unitId)
            }).OrderByDescending(h=>h.Power).ThenBy(h=>h.Id).ToArray();
            view.PetAssignmentView.ShowPetDispatch(PetWallet,petNotice,job,board,PetPayout(job.Scrolls,job.Stones,job.Items),heroes,
                progress.PetAssignmentPower(selected),progress.PetAssignmentRequirement(job.Id,selected),SelectPetTab,id=>{
                    if (!petDispatchHeroes.Remove(id) && petDispatchHeroes.Count<job.RequiredHeroes) petDispatchHeroes.Add(id);
                    DrawPetBuilding();
                },()=>{
                    petNotice=progress.TryStartPetAssignment(job.Id,selected) ? "Отряд отправлен." : progress.PetAssignmentRequirement(job.Id,selected);
                    DrawPetBuilding();
                },()=>{
                    if (progress.TryClaimPetAssignment(job.Id,out var receipt))
                        petNotice="Получено · "+PetPayout(receipt.Scrolls,receipt.Stones,receipt.Items);
                    petRoom=PetRoom.Map; DrawPetBuilding();
                });
        }

        static string PetPayout(int scrolls,int stones,PetAssignmentDrop[] items)
        {
            var names=new List<string> {$"Свитки силы ×{scrolls}"};
            if (stones>0) names.Add($"Камни призыва ×{stones}");
            foreach (var item in items) names.Add($"{PetItemName(item.ItemId)} ×{item.Amount}");
            return string.Join(" · ",names);
        }

        void DrawPetRoster()
        {
            const int pageSize=12;
            var profile=progress.Profile;
            var catalog=PetCatalog.Load();
            var ordered=catalog.All.OrderByDescending(d=>profile.GetPet(d.Id)!=null)
                .ThenByDescending(d=>profile.GetItemCount(d.StoneItemId)).ThenBy(d=>d.Id).ToArray();
            int pages=(ordered.Length+pageSize-1)/pageSize;
            petPage=Mathf.Clamp(petPage,0,pages-1);
            var tiles=ordered.Skip(petPage*pageSize).Take(pageSize).Select(d=>{
                var record=profile.GetPet(d.Id);
                return new global::BattleArena.Presentation.PetTile {Id=d.Id,Name=d.Name,Portrait=Portrait(d.Id),Selected=profile.pets.activePetId==d.Id,
                    Detail=record==null ? $"Кванты {profile.GetItemCount(d.StoneItemId)} / {catalog.Star(d.InitialStars).RecruitStones}" :
                    $"{record.stars}★ · Ур. {record.level} · Ранг {record.rank}"};
            }).ToArray();
            view.PetCollectionView.ShowPetRoster(PetWallet,petNotice,SelectPetTab,tiles,petPage,pages,profile.pets.roster.Count,
                id=>{petId=id; petNotice=""; petRoom=PetRoom.Detail; DrawPetBuilding();},
                page=>{petPage=page; DrawPetBuilding();});
        }

        void PetTransaction(Action command,string success)
        {
            try { command(); petNotice=success; }
            catch (InvalidOperationException e) { petNotice=e.Message; }
            DrawPetBuilding();
        }

        void ConfirmPetChoice(string title,string detail,Action command)
        {
            petConfirmationOrigin=petRoom;
            petRoom=PetRoom.Confirm;
            view.PetCollectionView.ShowPetConfirmation(PetWallet,SelectPetTab,title,detail,()=>{
                petRoom=petConfirmationOrigin; command();
            },BackFromPets);
        }

        void DrawPetDetail()
        {
            var quote=progress.GetPetOptions(petId);
            var pet=quote.Record;
            bool active=progress.Profile.pets.activePetId==petId;
            int id=petId;
            long revision=quote.Revision;
            string owner=pet!=null && pet.ownerHeroId>0 ? PetHeroName(pet.ownerHeroId) : "";
            view.PetCollectionView.ShowPetDetail(PetWallet,petNotice,SelectPetTab,quote,Portrait(id),active,owner,
                quote.TrainItemId==0 ? "" : PetItemName(quote.TrainItemId),action=>{
                    switch (action)
                    {
                        case global::BattleArena.Presentation.PetAction.Recruit:
                            PetTransaction(()=>progress.RecruitPet(id,revision),quote.Definition.Name+" в коллекции."); break;
                        case global::BattleArena.Presentation.PetAction.Active:
                            PetTransaction(()=>progress.SelectActivePet(active ? 0 : id,revision),active ? "Выбор снят." : "Питомец выбран."); break;
                        case global::BattleArena.Presentation.PetAction.Train:
                            PetTransaction(()=>progress.TrainPet(id,revision),"Опыт начислен."); break;
                        case global::BattleArena.Presentation.PetAction.Evolve:
                            ConfirmPetChoice("Эволюция",$"Повысить число звёзд до {pet.stars+1} за {quote.EvolutionStones} личных квантов и {quote.EvolutionGold:N0} золота?",
                                ()=>PetTransaction(()=>progress.EvolvePet(id,revision),"Эволюция завершена.")); break;
                        case global::BattleArena.Presentation.PetAction.Promote:
                            ConfirmPetChoice("Слияние",$"Потратить шесть предметов снаряжения и повысить питомца до ранга {pet.rank+1}?",
                                ()=>PetTransaction(()=>progress.PromotePet(id,revision),"Ранг повышен.")); break;
                        case global::BattleArena.Presentation.PetAction.TrainBond:
                            PetTransaction(()=>progress.TrainPetConnection(id,revision),"Уровень связи повышен."); break;
                        case global::BattleArena.Presentation.PetAction.Owners: petNotice=""; petRoom=PetRoom.Owners; DrawPetBuilding(); break;
                        case global::BattleArena.Presentation.PetAction.Skills: petNotice=""; petRoom=PetRoom.Skills; DrawPetBuilding(); break;
                    }
                },slot=>PetTransaction(()=>progress.EquipPet(id,slot,revision),"Снаряжение создано."));
        }

        void DrawPetOwners()
        {
            var quote=progress.GetPetOptions(petId);
            var pet=quote.Record;
            var tiles=progress.Profile.heroes.Where(h=>quote.Definition.CanHaveOwner(h.unitId)).Select(h=>{
                var other=progress.Profile.pets.roster.Find(p=>p.ownerHeroId==h.unitId);
                return new global::BattleArena.Presentation.PetTile {Id=h.unitId,Name=PetHeroName(h.unitId),Portrait=Portrait(h.unitId),
                    Selected=h.unitId==pet.ownerHeroId,Enabled=other==null,
                    Detail=other==null ? "Можно назначить" : other.id==petId ? "Текущий хозяин" : PetCatalog.Load().Get(other.id).Name};
            }).ToArray();
            view.PetCollectionView.ShowPetOwners(PetWallet,petNotice,SelectPetTab,quote.Definition.Name,tiles,pet.ownerHeroId>0,hero=>{
                void Apply()
                {
                    petRoom=PetRoom.Detail;
                    PetTransaction(()=>progress.BindPetOwner(quote.Definition.Id,hero,quote.Revision),
                        hero==0 ? "Связь снята." : "Хозяин · "+PetHeroName(hero));
                }
                if (pet.ownerHeroId==0) Apply();
                else ConfirmPetChoice(hero==0 ? "Снять связь" : "Сменить хозяина",
                    $"Текущий хозяин · {PetHeroName(pet.ownerHeroId)}. Уровень связи вернётся к начальному.",Apply);
            });
        }

        void DrawPetSkills()
        {
            var def=PetCatalog.Load().Get(petId);
            var pet=progress.Profile.GetPet(petId);
            long revision=progress.Profile.pets.revision;
            if (!fighters.TryGetFighter(petId,out var fighter)) throw new InvalidOperationException("Нет карточки питомца №"+petId);
            var cards=new global::BattleArena.Presentation.PetSkillCard[def.SkillIds.Length];
            for (int i=0;i<cards.Length;i++)
            {
                fighters.TryGetSkill(def.SkillIds[i],out var skill);
                bool open=pet!=null && pet.rank>=def.SkillUnlockRanks[i];
                int level=pet?.SkillLevel(def,i) ?? def.SkillInitialLevels[i];
                int price=PetCatalog.Load().SkillPrice(level);
                bool needsOwner=i==4 && pet?.ownerHeroId==0;
                string description=skill==null ? "" : HeroSkillDetails.ReadDescription(skill);
                if (i==3 && open && CampaignPetLoadout.SupportsTaggedAura(petId) && skill!=null)
                {
                    var loadout=pet.BattleLoadout(def);
                    string Power(int atLevel)
                    {
                        var aura=new BattleAbility(skill,fighter.AssignedSkills[3],3,atLevel);
                        return BattleSession.TaggedPetAuraPower(loadout,fighter,aura).ToString("0.##",
                            System.Globalization.CultureInfo.GetCultureInfo("ru-RU"));
                    }
                    string group=HeroSkillDetails.TagName(skill.Fields.Text("aura_tag"));
                    description+="\n"+HeroSkillDetails.AuraParameter(skill.Fields.Text("passive_attr"),group)+"   +"+Power(level);
                    if (level<pet.level) description+="   →   +"+Power(level+1);
                }
                cards[i]=new global::BattleArena.Presentation.PetSkillCard {
                    Title=(skill?.DisplayName ?? $"№{def.SkillIds[i]}")+" · ранг "+def.SkillUnlockRanks[i]+(open ? $" · ур. {level}" : ""),
                    Icon=AssignedSkillIcon(fighter.AssignedSkills[i]),
                    Description=description,
                    ButtonText=!open ? "" : needsOwner ? "Нужен хозяин" : pet.level<=level || price<=0 ? "Предел уровня" : $"Улучшить · {price} св.",
                    CanTrain=open && !needsOwner && level<pet.level && price>0 && progress.Profile.pets.powerScrolls>=price
                };
            }
            view.PetCollectionView.ShowPetSkills(PetWallet,petNotice,SelectPetTab,def.Name,cards,slot=>PetTransaction(()=>{
                if (slot==4) progress.TrainPetConnection(petId,revision);
                else progress.TrainPetSkill(petId,slot,revision);
            },"Уровень способности повышен."));
        }

        async void FetchPetLeague()
        {
            int request=++petRequest;
            petLeague=0;
            bool identity=OnlineClient.HasIdentity;
            petLeagueStatus=identity ? "Проверка лиги Арены…" : "Войдите в профиль на Арене для призыва.";
            DrawPetSpheres();
            if (!identity) return;
            try
            {
                var history=await OnlineClient.ArenaHistory();
                if (!this || current!=Screen.Pets || petRoom!=PetRoom.Spheres || request!=petRequest) return;
                petLeague=history?.self?.league ?? 0;
                petLeagueStatus="Лига пока не присвоена. Откройте Арену.";
            }
            catch (Exception)
            {
                if (!this || current!=Screen.Pets || petRoom!=PetRoom.Spheres || request!=petRequest) return;
                petLeagueStatus="Связь с Ареной недоступна. Обновите лигу.";
            }
            DrawPetSpheres();
        }

        void DrawPetSpheres()
        {
            var ledger=progress.Profile.pets;
            long revision=ledger.revision;
            view.PetCollectionView.ShowPetSpheres(PetWallet,petNotice,SelectPetTab,petLeague,ledger.summonStones,petLeagueStatus,id=>{
                try
                {
                    var items=progress.OpenPetSphere(id,petLeague,revision);
                    var labels=items.Select(i=>{
                        var pet=PetCatalog.Load().All.FirstOrDefault(p=>p.StoneItemId==i.id);
                        return (pet?.Name ?? PetItemName(i.id))+" ×"+i.count;
                    });
                    petNotice="Кванты · "+string.Join(", ",labels);
                }
                catch (InvalidOperationException e) { petNotice=e.Message; }
                DrawPetSpheres();
            },FetchPetLeague,()=>{petRequest++; tournamentOpen=false; OpenArena();});
        }
    }
}

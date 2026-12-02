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
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignPetBuilding
    {

        readonly CampaignScene core;
        internal CampaignPetBuilding(CampaignScene core) => this.core = core;
        internal PetRoom petRoom, petConfirmationOrigin;
        internal int petId, petPage, petLeague, petRequest;
        internal long petNextBoundary;
        internal float petClockRefresh;
        internal string petNotice, petTicket, petLeagueStatus;
        internal         readonly List<int> petDispatchHeroes = new List<int>();
        internal string PetWallet => $"Золото {core.progress.Profile.coins:N0}   ·   Камни {core.progress.Profile.pets.summonStones:N0}   ·   Свитки {core.progress.Profile.pets.powerScrolls:N0}";
        internal string PetHeroName(int id) => core.fighters.TryGetFighter(id,out var f) ? f.DisplayName : $"№{id}";
        internal         static string PetItemName(int id) => ItemCatalog.Load().TryGetItem(id,out var item) ? item.Name : $"№{id}";

        internal void OpenPetBuilding()
        {
            core.CampaignWindowNavigation.windowOrigins.Forget(CampaignScreen.Pets);
            core.current = CampaignScreen.Pets;
            petRoom = PetRoom.Map;
            petNotice=""; petId=petPage=petLeague=0;
            petNextBoundary=0;
            if (core.progress.Profile.teamLevel < PetCatalog.Load().OpenLevel)
            {
                core.view.PetAssignmentView.ShowPetLocked(core.CampaignFlow.ProfileText(),PetCatalog.Load().OpenLevel);
                return;
            }
            core.progress.PetProgressComponent.OpenPets();
            DrawPetBuilding();
        }

        internal void BackFromPets()
        {
            petNotice="";
            switch (petRoom)
            {
                case PetRoom.Dispatch: petRoom=PetRoom.Map; break;
                case PetRoom.Detail: petRoom=PetRoom.Collection; break;
                case PetRoom.Owners: case PetRoom.Skills: petRoom=PetRoom.Detail; break;
                case PetRoom.Confirm: petRoom=petConfirmationOrigin; break;
                default: petRequest++; if(!core.CampaignWindowNavigation.TryReturnFromWindow()) core.CampaignNavigation.ShowCity(); return;
            }
            DrawPetBuilding();
        }

        internal void SelectPetTab(PetTab tab)
        {
            petRequest++;
            petNotice="";
            if (tab==PetTab.Spheres)
            {
                petRoom=PetRoom.Spheres;
                FetchPetLeague().Forget();
                return;
            }
            petRoom=tab==PetTab.Map ? PetRoom.Map : PetRoom.Collection;
            DrawPetBuilding();
        }

        internal void DrawPetBuilding()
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

        internal void UpdatePetTimers()
        {
            if (petNextBoundary==0 || Time.unscaledTime<petClockRefresh) return;
            petClockRefresh=Time.unscaledTime+0.5f;
            long now=PetAssignmentClock.At(core.progress.UnixNow);
            if (now>=petNextBoundary) DrawPetBuilding();
            else core.view.PetAssignmentView.RefreshPetClocks(now);
        }

        internal void DrawPetAssignments()
        {
            var board=core.progress.AssignmentsProgress.GetPetAssignmentBoard();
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
                core.view.PetAssignmentView.ShowPetMap(PetWallet,petNotice,board,SelectPetTab,id=>{
                    petTicket=id; petRoom=PetRoom.Dispatch; petNotice=""; petDispatchHeroes.Clear(); DrawPetBuilding();
                });
                return;
            }
            int[] selected=job.Status=="open" ? petDispatchHeroes.ToArray() : job.HeroIds;
            var heroes=core.progress.Profile.heroes.Select(h=>new global::BattleArena.Presentation.PetHeroCard {
                Id=h.unitId,Name=PetHeroName(h.unitId),Portrait=core.HeroCards.Portrait(h.unitId),Selected=selected.Contains(h.unitId),
                Power=core.progress.AssignmentsProgress.PetAssignmentPower(new[]{h.unitId}),Busy=core.progress.AssignmentsProgress.PetAssignmentHeroBusy(h.unitId)
            }).OrderByDescending(h=>h.Power).ThenBy(h=>h.Id).ToArray();
            core.view.PetAssignmentView.ShowPetDispatch(PetWallet,petNotice,job,board,PetPayout(job.Scrolls,job.Stones,job.Items),heroes,
                core.progress.AssignmentsProgress.PetAssignmentPower(selected),core.progress.AssignmentsProgress.PetAssignmentRequirement(job.Id,selected),SelectPetTab,id=>{
                    if (!petDispatchHeroes.Remove(id) && petDispatchHeroes.Count<job.RequiredHeroes) petDispatchHeroes.Add(id);
                    DrawPetBuilding();
                },()=>{
                    petNotice=core.progress.AssignmentsProgress.TryStartPetAssignment(job.Id,selected) ? "Отряд отправлен." : core.progress.AssignmentsProgress.PetAssignmentRequirement(job.Id,selected);
                    DrawPetBuilding();
                },()=>{
                    if (core.progress.AssignmentsProgress.TryClaimPetAssignment(job.Id,out var receipt))
                        petNotice="Получено · "+PetPayout(receipt.Scrolls,receipt.Stones,receipt.Items);
                    petRoom=PetRoom.Map; DrawPetBuilding();
                });
        }

        internal 
        static string PetPayout(int scrolls,int stones,PetAssignmentDrop[] items)
        {
            var names=new List<string> {$"Свитки силы ×{scrolls}"};
            if (stones>0) names.Add($"Камни призыва ×{stones}");
            foreach (var item in items) names.Add($"{PetItemName(item.ItemId)} ×{item.Amount}");
            return string.Join(" · ",names);
        }

        internal void DrawPetRoster()
        {
            const int pageSize=12;
            var profile=core.progress.Profile;
            var catalog=PetCatalog.Load();
            var ordered=catalog.All.OrderByDescending(d=>profile.PlayerJourneyPetProgress.GetPet(d.Id)!=null)
                .ThenByDescending(d=>profile.GetItemCount(d.StoneItemId)).ThenBy(d=>d.Id).ToArray();
            int pages=(ordered.Length+pageSize-1)/pageSize;
            petPage=Mathf.Clamp(petPage,0,pages-1);
            var tiles=ordered.Skip(petPage*pageSize).Take(pageSize).Select(d=>{
                var record=profile.PlayerJourneyPetProgress.GetPet(d.Id);
                return new global::BattleArena.Presentation.PetTile {Id=d.Id,Name=d.Name,Portrait=core.HeroCards.Portrait(d.Id),Selected=profile.pets.activePetId==d.Id,
                    Detail=record==null ? $"Кванты {profile.GetItemCount(d.StoneItemId)} / {catalog.Star(d.InitialStars).RecruitStones}" :
                    $"{record.stars}★ · Ур. {record.level} · Ранг {record.rank}"};
            }).ToArray();
            core.view.PetCollectionView.ShowPetRoster(PetWallet,petNotice,SelectPetTab,tiles,petPage,pages,profile.pets.roster.Count,
                id=>{petId=id; petNotice=""; petRoom=PetRoom.Detail; DrawPetBuilding();},
                page=>{petPage=page; DrawPetBuilding();});
        }

        internal void PetTransaction(Action command,string success)
        {
            try { command(); petNotice=success; }
            catch (InvalidOperationException e) { petNotice=e.Message; }
            DrawPetBuilding();
        }

        internal void ConfirmPetChoice(string title,string detail,Action command)
        {
            petConfirmationOrigin=petRoom;
            petRoom=PetRoom.Confirm;
            core.view.PetCollectionView.ShowPetConfirmation(PetWallet,SelectPetTab,title,detail,()=>{
                petRoom=petConfirmationOrigin; command();
            },BackFromPets);
        }

        internal void DrawPetDetail()
        {
            var quote=core.progress.PetProgressComponent.GetPetOptions(petId);
            var pet=quote.Record;
            bool active=core.progress.Profile.pets.activePetId==petId;
            int id=petId;
            long revision=quote.Revision;
            string owner=pet!=null && pet.ownerHeroId>0 ? PetHeroName(pet.ownerHeroId) : "";
            core.view.PetCollectionView.ShowPetDetail(PetWallet,petNotice,SelectPetTab,quote,core.HeroCards.Portrait(id),active,owner,
                quote.TrainItemId==0 ? "" : PetItemName(quote.TrainItemId),action=>{
                    switch (action)
                    {
                        case global::BattleArena.Presentation.PetAction.Recruit:
                            PetTransaction(()=>core.progress.PetProgressComponent.RecruitPet(id,revision),quote.Definition.Name+" в коллекции."); break;
                        case global::BattleArena.Presentation.PetAction.Active:
                            PetTransaction(()=>core.progress.PetProgressComponent.SelectActivePet(active ? 0 : id,revision),active ? "Выбор снят." : "Питомец выбран."); break;
                        case global::BattleArena.Presentation.PetAction.Train:
                            PetTransaction(()=>core.progress.PetDevelopmentComponent.TrainPet(id,revision),"Опыт начислен."); break;
                        case global::BattleArena.Presentation.PetAction.Evolve:
                            ConfirmPetChoice("Эволюция",$"Повысить число звёзд до {pet.stars+1} за {quote.EvolutionStones} личных квантов и {quote.EvolutionGold:N0} золота?",
                                ()=>PetTransaction(()=>core.progress.PetDevelopmentComponent.EvolvePet(id,revision),"Эволюция завершена.")); break;
                        case global::BattleArena.Presentation.PetAction.Promote:
                            ConfirmPetChoice("Слияние",$"Потратить шесть предметов снаряжения и повысить питомца до ранга {pet.rank+1}?",
                                ()=>PetTransaction(()=>core.progress.PetDevelopmentComponent.PromotePet(id,revision),"Ранг повышен.")); break;
                        case global::BattleArena.Presentation.PetAction.TrainBond:
                            PetTransaction(()=>core.progress.PetDevelopmentComponent.TrainPetConnection(id,revision),"Уровень связи повышен."); break;
                        case global::BattleArena.Presentation.PetAction.Owners: petNotice=""; petRoom=PetRoom.Owners; DrawPetBuilding(); break;
                        case global::BattleArena.Presentation.PetAction.Skills: petNotice=""; petRoom=PetRoom.Skills; DrawPetBuilding(); break;
                    }
                },slot=>PetTransaction(()=>core.progress.PetDevelopmentComponent.EquipPet(id,slot,revision),"Снаряжение создано."));
        }

        internal void DrawPetOwners()
        {
            var quote=core.progress.PetProgressComponent.GetPetOptions(petId);
            var pet=quote.Record;
            var tiles=core.progress.Profile.heroes.Where(h=>quote.Definition.CanHaveOwner(h.unitId)).Select(h=>{
                var other=core.progress.Profile.pets.roster.Find(p=>p.ownerHeroId==h.unitId);
                return new global::BattleArena.Presentation.PetTile {Id=h.unitId,Name=PetHeroName(h.unitId),Portrait=core.HeroCards.Portrait(h.unitId),
                    Selected=h.unitId==pet.ownerHeroId,Enabled=other==null,
                    Detail=other==null ? "Можно назначить" : other.id==petId ? "Текущий хозяин" : PetCatalog.Load().Get(other.id).Name};
            }).ToArray();
            core.view.PetCollectionView.ShowPetOwners(PetWallet,petNotice,SelectPetTab,quote.Definition.Name,tiles,pet.ownerHeroId>0,hero=>{
                void Apply()
                {
                    petRoom=PetRoom.Detail;
                    PetTransaction(()=>core.progress.PetProgressComponent.BindPetOwner(quote.Definition.Id,hero,quote.Revision),
                        hero==0 ? "Связь снята." : "Хозяин · "+PetHeroName(hero));
                }
                if (pet.ownerHeroId==0) Apply();
                else ConfirmPetChoice(hero==0 ? "Снять связь" : "Сменить хозяина",
                    $"Текущий хозяин · {PetHeroName(pet.ownerHeroId)}. Уровень связи вернётся к начальному.",Apply);
            });
        }

        internal void DrawPetSkills()
        {
            var def=PetCatalog.Load().Get(petId);
            var pet=core.progress.Profile.PlayerJourneyPetProgress.GetPet(petId);
            long revision=core.progress.Profile.pets.revision;
            if (!core.fighters.TryGetFighter(petId,out var fighter)) throw new InvalidOperationException("Нет карточки питомца №"+petId);
            var cards=new global::BattleArena.Presentation.PetSkillCard[def.SkillIds.Length];
            for (int i=0;i<cards.Length;i++)
            {
                core.fighters.TryGetSkill(def.SkillIds[i],out var skill);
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
                        return global::BattleArena.Combat.CompanionPart.TaggedPetAuraPower(loadout,fighter,aura).ToString("0.##",
                            System.Globalization.CultureInfo.GetCultureInfo("ru-RU"));
                    }
                    string group=HeroSkillDetails.TagName(skill.Fields.Text("aura_tag"));
                    description+="\n"+HeroSkillDetails.AuraParameter(skill.Fields.Text("passive_attr"),group)+"   +"+Power(level);
                    if (level<pet.level) description+="   →   +"+Power(level+1);
                }
                cards[i]=new global::BattleArena.Presentation.PetSkillCard {
                    Title=(skill?.DisplayName ?? $"№{def.SkillIds[i]}")+" · ранг "+def.SkillUnlockRanks[i]+(open ? $" · ур. {level}" : ""),
                    Icon=core.CampaignSkillDetails.AssignedSkillIcon(fighter.AssignedSkills[i]),
                    Description=description,
                    ButtonText=!open ? "" : needsOwner ? "Нужен хозяин" : pet.level<=level || price<=0 ? "Предел уровня" : $"Улучшить · {price} св.",
                    CanTrain=open && !needsOwner && level<pet.level && price>0 && core.progress.Profile.pets.powerScrolls>=price
                };
            }
            core.view.PetCollectionView.ShowPetSkills(PetWallet,petNotice,SelectPetTab,def.Name,cards,slot=>PetTransaction(()=>{
                if (slot==4) core.progress.PetDevelopmentComponent.TrainPetConnection(petId,revision);
                else core.progress.PetDevelopmentComponent.TrainPetSkill(petId,slot,revision);
            },"Уровень способности повышен."));
        }

        internal 
        async UniTaskVoid FetchPetLeague()
        {
            int request=++petRequest;
            petLeague=0;
            bool identity=core.CampaignArena.OnlineClient.HasIdentity;
            petLeagueStatus=identity ? "Проверка лиги Арены…" : "Войдите в профиль на Арене для призыва.";
            DrawPetSpheres();
            if (!identity) return;
            try
            {
                var history=await core.CampaignArena.OnlineClient.ArenaServiceClient.ArenaHistory();
                if (!core || core.current!=CampaignScreen.Pets || petRoom!=PetRoom.Spheres || request!=petRequest) return;
                petLeague=history?.self?.league ?? 0;
                petLeagueStatus="Лига пока не присвоена. Откройте Арену.";
            }
            catch (Exception)
            {
                if (!core || core.current!=CampaignScreen.Pets || petRoom!=PetRoom.Spheres || request!=petRequest) return;
                petLeagueStatus="Связь с Ареной недоступна. Обновите лигу.";
            }
            DrawPetSpheres();
        }

        internal void DrawPetSpheres()
        {
            var ledger=core.progress.Profile.pets;
            long revision=ledger.revision;
            core.view.PetCollectionView.ShowPetSpheres(PetWallet,petNotice,SelectPetTab,petLeague,ledger.summonStones,petLeagueStatus,id=>{
                try
                {
                    var items=core.progress.PetProgressComponent.OpenPetSphere(id,petLeague,revision);
                    var labels=items.Select(i=>{
                        var pet=PetCatalog.Load().All.FirstOrDefault(p=>p.StoneItemId==i.id);
                        return (pet?.Name ?? PetItemName(i.id))+" ×"+i.count;
                    });
                    petNotice="Кванты · "+string.Join(", ",labels);
                }
                catch (InvalidOperationException e) { petNotice=e.Message; }
                DrawPetSpheres();
            },()=>FetchPetLeague().Forget(),()=>{petRequest++; core.CampaignTournament.tournamentOpen=false; core.CampaignArena.OpenArena();});
        }
    }

    internal enum PetRoom { Map, Dispatch, Collection, Detail, Skills, Owners, Spheres, Confirm }
}

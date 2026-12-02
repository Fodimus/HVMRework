using System;
using System.Linq;
using BattleArena.Combat;
using BattleArena.Online;
using BattleArena.Presentation;
using BattleArena.Progression;
using Cysharp.Threading.Tasks;

namespace BattleArena
{
    internal sealed class CampaignHiredParty
    {

        readonly CampaignGame core;
        internal CampaignHiredParty(CampaignGame core) => this.core = core;
        internal bool submittingCampaignHire;

        internal long CampaignHireQuote(CampaignMercenaryOffer offer) => offer.price;

        internal string CampaignHireReason(CampaignMercenaryOffer offer)
        {
            if(offer?.hero==null || !offer.available)
                return string.IsNullOrEmpty(offer?.unavailableReason) ? "Этот герой недоступен." : offer.unavailableReason;
            if(core.progress.Profile.CampaignMercenaryProgressComponent.ActiveCampaignHire!=null) return "У вас уже есть наёмник.";
            if(core.progress.Profile.CampaignMercenaryProgressComponent.PendingCampaignHire!=null) return "Подтверждается предыдущий наём.";
            if(core.CampaignFirstEpisode.episodeSelection.Contains(offer.hero.unitId)) return "Этот герой уже в отряде.";
            if(core.CampaignFirstEpisode.episodeSelection.Count>=5) return "В отряде нет свободного места.";
            return core.progress.Profile.coins<offer.price ? "Недостаточно золота." : null;
        }

        internal void ConfirmCampaignHire(CampaignMercenaryOffer offer)
        {
            if(core.current!=CampaignGameScreen.Squad || !core.CampaignFirstEpisode.episodeTeamVisible || submittingCampaignHire) return;
            try
            {
                string reason=CampaignHireReason(offer);
                if(reason!=null) { core.CampaignMercenarySelection.CampaignHireFailure(reason); return; }
                core.progress.CampaignMercenaryProgress.ReserveCampaignHire(core.CampaignMercenarySelection.hireGuestId,offer);
                ResumeCampaignHire().Forget();
            }
            catch(Exception error) { core.CampaignMercenarySelection.CampaignHireFailure(error.Message); }
        }

        internal 
        async UniTaskVoid ResumeCampaignHire()
        {
            var order=core.progress.Profile.CampaignMercenaryProgressComponent.PendingCampaignHire;
            if(order==null || submittingCampaignHire) return;
            submittingCampaignHire=true;
            try
            {
                var receipt=await core.CampaignArena.OnlineClient.CampaignMercenariesPart.HireCampaignMercenary(order.guildId,order.postingId,order.requestId,
                    order.teamLevel,order.price);
                core.progress.CampaignMercenaryProgress.SettleCampaignHire(receipt);
                core.CampaignMercenarySelection.ReturnFromCampaignHire();
            }
            catch(GuildServiceFailure failure) when((failure.Code??"").StartsWith("hire_",StringComparison.Ordinal))
            {
                core.progress.CampaignMercenaryProgress.RefundCampaignHire(order.requestId);
                core.CampaignMercenarySelection.CampaignHireFailure(failure.Message);
            }
            catch(Exception)
            {
                core.CampaignMercenarySelection.CampaignHireFailure("Не удалось подтвердить наём. Откройте отряд ещё раз для сверки оплаты.");
            }
            finally { submittingCampaignHire=false; }
        }

        internal EpisodePortrait HiredPortrait(CampaignHiredHero hire)
        {
            var item=core.CampaignFirstEpisode.EpisodeUnit(hire.hero.unitId,hire.hero.level,hire.hero.stars);
            item.Id=-item.Id;
            item.Hired=true;
            return item;
        }

        internal BattleSession LoadBattleParty(StageAttempt ticket)
        {
            var hire=ticket.HasHiredHero ? ticket.campaignHire.hero : null;
            var party=ticket.team.ToDictionary(id=>id,id=>hire?.unitId==id ? hire :
                NetworkArenaHero.FromProfile(core.progress.Profile.Hero(id),core.CampaignArena.PetBondFor(id)));
            return new BattleSession(core.fighters,core.campaign,core.stage,ticket.team,
                id=>party[id].level,id=>party[id].equipment,id=>party[id].rank,
                (id,skill)=>party[id].skills?.FirstOrDefault(s=>s.skillId==skill)?.level??-1,
                id=>party[id].stars,petBondByHero:id=>party[id].ToPetBond(),
                companion:core.progress.Profile.PlayerJourneyPetProgress.SelectedCampaignPet(),enchantmentLevels:id=>party[id].enchantments,
                introductoryEpisode:ticket.Kind==StageAttemptKind.Campaign && !core.progress.Profile.introductoryBattleWon,
                borrowedHeroId:hire?.unitId??0);
        }
    }
}

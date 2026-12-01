using System;
using System.Linq;
using BattleArena.Combat;
using BattleArena.Online;
using BattleArena.Presentation;
using BattleArena.Progression;

namespace BattleArena
{
    public sealed partial class CampaignGame
    {
        bool submittingCampaignHire;

        long CampaignHireQuote(CampaignMercenaryOffer offer) => offer.price;

        string CampaignHireReason(CampaignMercenaryOffer offer)
        {
            if(offer?.hero==null || !offer.available)
                return string.IsNullOrEmpty(offer?.unavailableReason) ? "Этот герой недоступен." : offer.unavailableReason;
            if(progress.Profile.ActiveCampaignHire!=null) return "У вас уже есть наёмник.";
            if(progress.Profile.PendingCampaignHire!=null) return "Подтверждается предыдущий наём.";
            if(episodeSelection.Contains(offer.hero.unitId)) return "Этот герой уже в отряде.";
            if(episodeSelection.Count>=5) return "В отряде нет свободного места.";
            return progress.Profile.coins<offer.price ? "Недостаточно золота." : null;
        }

        void ConfirmCampaignHire(CampaignMercenaryOffer offer)
        {
            if(current!=Screen.Squad || !episodeTeamVisible || submittingCampaignHire) return;
            try
            {
                string reason=CampaignHireReason(offer);
                if(reason!=null) { CampaignHireFailure(reason); return; }
                progress.ReserveCampaignHire(hireGuestId,offer);
                ResumeCampaignHire();
            }
            catch(Exception error) { CampaignHireFailure(error.Message); }
        }

        async void ResumeCampaignHire()
        {
            var order=progress.Profile.PendingCampaignHire;
            if(order==null || submittingCampaignHire) return;
            submittingCampaignHire=true;
            try
            {
                var receipt=await OnlineClient.HireCampaignMercenary(order.guildId,order.postingId,order.requestId,
                    order.teamLevel,order.price);
                progress.SettleCampaignHire(receipt);
                ReturnFromCampaignHire();
            }
            catch(GuildServiceFailure failure) when((failure.Code??"").StartsWith("hire_",StringComparison.Ordinal))
            {
                progress.RefundCampaignHire(order.requestId);
                CampaignHireFailure(failure.Message);
            }
            catch(Exception)
            {
                CampaignHireFailure("Не удалось подтвердить наём. Откройте отряд ещё раз для сверки оплаты.");
            }
            finally { submittingCampaignHire=false; }
        }

        EpisodePortrait HiredPortrait(CampaignHiredHero hire)
        {
            var item=EpisodeUnit(hire.hero.unitId,hire.hero.level,hire.hero.stars);
            item.Id=-item.Id;
            item.Hired=true;
            return item;
        }

        BattleSession LoadBattleParty(StageAttempt ticket)
        {
            var hire=ticket.HasHiredHero ? ticket.campaignHire.hero : null;
            var party=ticket.team.ToDictionary(id=>id,id=>hire?.unitId==id ? hire :
                NetworkArenaHero.FromProfile(progress.Profile.Hero(id),PetBondFor(id)));
            return new BattleSession(fighters,campaign,stage,ticket.team,
                id=>party[id].level,id=>party[id].equipment,id=>party[id].rank,
                (id,skill)=>party[id].skills?.FirstOrDefault(s=>s.skillId==skill)?.level??-1,
                id=>party[id].stars,petBondByHero:id=>party[id].ToPetBond(),
                companion:progress.Profile.SelectedCampaignPet(),enchantmentLevels:id=>party[id].enchantments,
                introductoryEpisode:ticket.Kind==StageAttemptKind.Campaign && !progress.Profile.introductoryBattleWon,
                borrowedHeroId:hire?.unitId??0);
        }
    }
}

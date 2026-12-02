using System;
using System.Net.Http;
using System.Threading;
using System.Threading.Tasks;
using BattleArena.Presentation;
using BattleArena.Progression;
using Cysharp.Threading.Tasks;

namespace BattleArena.Online
{
    public sealed partial class GuildScreenFlow : IDisposable
    {
        readonly CampaignView view;
        readonly LocalGuildClient client;
        readonly CampaignProgress progress;
        GuildRecruitmentFeed feed;
        float feedReadAt;
        GuestIdentity player;
        GuildInfo membership;
        GuildInfo[] found = Array.Empty<GuildInfo>();
        string searchTerm="";
        GuildChatEntry[] chat = Array.Empty<GuildChatEntry>();
        CancellationTokenSource chatSession;
        bool visible, busy;
        int generation, chatRead;

        public GuildScreenFlow(CampaignView view, LocalGuildClient client, CampaignProgress progress,
            Func<HeroProgress,NetworkArenaHero> snapshot)
        {
            this.view = view;
            this.client = client;
            this.progress = progress;
            this.snapshot = snapshot;
            view.GuildExpeditionShopView.GuildShopProfile=progress.ReadGuildShopProfile;
            view.GuildExpeditionShopView.GuildShopBuy=(batch,offer)=>visible && membership!=null && player?.guildId==membership.id &&
                progress.BuyGuildExpeditionOffer(batch,offer);
            view.GuildMercenaryView.GuildCampRequested+=RefreshCamp;
            view.GuildMercenaryView.GuildSendMercenary+=PostHero;
            view.GuildMercenaryView.GuildRecallMercenary+=RecallHero;
            view.GuildRecruitmentView.GuildRecruitmentRequested += FetchRecruitment;
            view.GuildRecruitmentView.GuildPublishRequested += Publish;
            view.GuildView.GuestRequested += Register;
            view.GuildView.GuildSearchRequested += Search;
            view.GuildEntryView.GuildPreviewRequested += Preview;
            view.GuildEntryView.GuildApplicationReviewed += ReviewApplication;
            view.GuildEntryView.GuildEdited += EditGuild;
            view.GuildView.GuildCreateRequested += Create;
            view.GuildView.GuildJoinRequested += Join;
            view.GuildView.GuildLeave += Leave;
            view.GuildView.GuildRefresh += Refresh;
            view.GuildView.GuildSendRequested += SendChat;
            view.GuildView.GuildChatRequested += RequestChat;
        }

        public void Open()
        {
            chatSession?.Cancel();
            chatSession?.Dispose();
            chatSession=new CancellationTokenSource();
            visible = true;
            searchTerm="";
            view.GuildEntryView.ResetGuildEntry();
            Refresh();
            PollChat(chatSession.Token).Forget();
        }
        public void Close() { visible = false; generation++; busy = false; chatSession?.Cancel(); chatSession?.Dispose(); chatSession=null; }

        async UniTaskVoid PollChat(CancellationToken cancel)
        {
            try
            {
                while(!cancel.IsCancellationRequested)
                {
                    await UniTask.Delay(4000,DelayType.Realtime,cancellationToken:cancel);
                    if(!busy && visible && view.GuildView.IsGuildChatOpen && membership!=null)
                        await LoadChat(membership.id,cancel);
                }
            }
            catch(OperationCanceledException) { }
        }

        async Task LoadChat(string id,CancellationToken cancel)
        {
            GuildChatHistory reply;
            int read=++chatRead;
            try { reply=await client.History(id); }
            catch(Exception error) when(error is HttpRequestException || error is TaskCanceledException || error is GuildServiceFailure)
            {
                if(read==chatRead && !cancel.IsCancellationRequested && visible && !busy && membership?.id==id && view.GuildView.IsGuildChatOpen)
                    view.GuildChatView.GuildChatStatus(error is GuildServiceFailure ? error.Message : "Не удалось загрузить сообщения.");
                return;
            }
            if(read!=chatRead || cancel.IsCancellationRequested || !visible || busy || membership?.id!=id || !view.GuildView.IsGuildChatOpen) return;
            var latest=reply.messages??Array.Empty<GuildChatEntry>();
            bool changed=latest.Length!=chat.Length;
            for(int i=0; !changed && i<latest.Length; i++)
                changed=latest[i].id!=chat[i].id || latest[i].applicantId!=chat[i].applicantId || latest[i].text!=chat[i].text;
            chat=latest;
            if(changed) view.GuildChatView.UpdateGuildChat(chat);
            view.GuildChatView.GuildChatStatus("");
        }

        void RequestChat() => FetchChat().Forget();

        async UniTaskVoid FetchChat()
        {
            if(visible && membership!=null && chatSession!=null) await LoadChat(membership.id,chatSession.Token);
        }

        void SendChat(string requestId,string text) => Request(async ()=>
        {
            var guild=membership;
            if(guild==null) return;
            await client.PostMessage(guild.id,requestId,text);
            view.GuildView.ClearGuildChatDraft(requestId);
            chat=(await client.History(guild.id)).messages;
        }).Forget();

        async Task LoadMembership()
        {
            player = await client.Me();
            if(membership?.id!=player.guildId) chat=Array.Empty<GuildChatEntry>();
            if (string.IsNullOrEmpty(player.guildId))
            {
                membership = null;
                found = (await client.Search(searchTerm)).guilds;
                if(view.GuildEntryView.PendingGuildPreview is string id) view.GuildEntryView.CompleteGuildPreview(await client.Details(id));
            }
            else membership = await client.Details(player.guildId);
            var order = progress.Profile.guildRecruitmentOrder;
            if (!string.IsNullOrEmpty(order?.requestId) && order.guestId == player.id) await Submit(order);
            if (view.GuildRecruitmentView.IsGuildRecruitmentOpen) await LoadRecruitment();
            if(view.GuildMercenaryView.IsCampOpen && membership!=null) await LoadCamp();
        }

        async Task LoadRecruitment()
        {
            feed = await client.Recruitment();
            feedReadAt = UnityEngine.Time.realtimeSinceStartup;
        }

        void FetchRecruitment() => Request(LoadRecruitment).Forget();

        async Task Submit(GuildRecruitmentOrder order)
        {
            try
            {
                var receipt = await client.Publish(order);
                if (receipt.requestId != order.requestId || receipt.publisherId != order.guestId || receipt.guildId != order.guildId)
                    throw new InvalidOperationException("Сервер прислал неподходящее подтверждение. Обновите окно.");
                progress.SettleRecruitment(order.requestId, false);
            }
            catch (GuildServiceFailure error) when (error.Code == "guild_not_found" ||
                (error.Code ?? "").StartsWith("recruitment_", StringComparison.Ordinal))
            {
                progress.SettleRecruitment(order.requestId, true);
                throw;
            }
        }

        void Publish(string[] tags) => Request(async () =>
        {
            if (player == null || membership?.leaderId != player.id) return;
            var order = progress.ReserveRecruitment(player.id, membership.id, tags);
            await Submit(order);
            view.GuildRecruitmentView.FinishGuildRecruitment();
            await LoadRecruitment();
        }).Forget();

        void Refresh() => Request(async () =>
        {
            if (client.HasIdentity) await LoadMembership();
        }).Forget();
        void Register(string name) => Request(async () =>
        {
            if (string.IsNullOrWhiteSpace(name)) throw new InvalidOperationException("Введите имя игрока.");
            await client.Register(name.Trim());
            await LoadMembership();
        }).Forget();
        void Search(string term) => Request(async () =>
        {
            searchTerm=term??"";
            found=(await client.Search(searchTerm)).guilds;
        }).Forget();
        void Preview(string id) => Request(async () => view.GuildEntryView.CompleteGuildPreview(await client.Details(id))).Forget();
        void ReviewApplication(string requestId,bool accept) => Request(async () =>
        {
            if(membership==null || membership.leaderId!=player?.id) return;
            membership=await client.ReviewApplication(membership.id,requestId,accept);
            chat=(await client.History(membership.id)).messages;
        }).Forget();
        void Create(string name,string description,int background,int emblem,string region,int entryType,int minFame) => Request(async () =>
        {
            if (string.IsNullOrWhiteSpace(name)) throw new InvalidOperationException("Введите название гильдии.");
            await client.Create(name.Trim(),description,background,emblem,region,entryType,minFame);
            await LoadMembership();
        }).Forget();
        void EditGuild(string name,string description,int background,int emblem,string region,int entryType,int minFame) => Request(async () =>
        {
            if(membership==null || membership.leaderId!=player?.id) return;
            membership=await client.EditGuild(membership.id,name,description,background,emblem,region,entryType,minFame);
            view.GuildEntryView.EndGuildEditor();
        }).Forget();
        void Join(string id) => Request(async () =>
        {
            var reply=await client.Join(id);
            view.GuildEntryView.CompleteGuildPreview(reply);
            await LoadMembership();
        }).Forget();
        void Leave() => Request(async () =>
        {
            if (membership == null) return;
            await client.Leave(membership.id);
            await LoadMembership();
        }).Forget();

        async UniTaskVoid Request(Func<Task> work)
        {
            if (busy || !visible) return;
            busy = true;
            chatRead++;
            int request = ++generation;
            Draw("Загрузка…",true);
            string message = "";
            try { await work(); }
            catch (HttpRequestException) { message = "Сервис недоступен. Запустите локальный сервер гильдий и нажмите «Обновить»."; }
            catch (TaskCanceledException) { message = "Сервер не ответил вовремя. Повторите запрос."; }
            catch (Exception failure) { message = failure.Message; }
            if (request != generation || !visible) return;
            busy = false;
            Draw(message,false);
        }

        void Draw(string message, bool loading) =>
            view.GuildView.ShowGuilds(player, membership, found, chat, feed, feedReadAt, progress.Profile.gems, message, loading);

        public void Dispose()
        {
            Close();
            view.GuildExpeditionShopView.GuildShopProfile=null;
            view.GuildExpeditionShopView.GuildShopBuy=null;
            view.GuildMercenaryView.GuildCampRequested-=RefreshCamp;
            view.GuildMercenaryView.GuildSendMercenary-=PostHero;
            view.GuildMercenaryView.GuildRecallMercenary-=RecallHero;
            view.GuildRecruitmentView.GuildRecruitmentRequested -= FetchRecruitment;
            view.GuildRecruitmentView.GuildPublishRequested -= Publish;
            view.GuildView.GuestRequested -= Register;
            view.GuildView.GuildSearchRequested -= Search;
            view.GuildEntryView.GuildPreviewRequested -= Preview;
            view.GuildEntryView.GuildApplicationReviewed -= ReviewApplication;
            view.GuildEntryView.GuildEdited -= EditGuild;
            view.GuildView.GuildCreateRequested -= Create;
            view.GuildView.GuildJoinRequested -= Join;
            view.GuildView.GuildLeave -= Leave;
            view.GuildView.GuildRefresh -= Refresh;
            view.GuildView.GuildSendRequested -= SendChat;
            view.GuildView.GuildChatRequested -= RequestChat;
        }
    }
}

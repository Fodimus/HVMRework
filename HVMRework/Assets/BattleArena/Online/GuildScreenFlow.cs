using System;
using System.Net.Http;
using System.Threading;
using System.Threading.Tasks;
using BattleArena.Presentation;
using BattleArena.Progression;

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
            view.GuildShopProfile=progress.ReadGuildShopProfile;
            view.GuildShopBuy=(batch,offer)=>visible && membership!=null && player?.guildId==membership.id &&
                progress.BuyGuildExpeditionOffer(batch,offer);
            view.GuildCampRequested+=RefreshCamp;
            view.GuildSendMercenary+=PostHero;
            view.GuildRecallMercenary+=RecallHero;
            view.GuildRecruitmentRequested += FetchRecruitment;
            view.GuildPublishRequested += Publish;
            view.GuestRequested += Register;
            view.GuildSearchRequested += Search;
            view.GuildPreviewRequested += Preview;
            view.GuildApplicationReviewed += ReviewApplication;
            view.GuildEdited += EditGuild;
            view.GuildCreateRequested += Create;
            view.GuildJoinRequested += Join;
            view.GuildLeave += Leave;
            view.GuildRefresh += Refresh;
            view.GuildSendRequested += SendChat;
            view.GuildChatRequested += FetchChat;
        }

        public void Open()
        {
            chatSession?.Cancel();
            chatSession?.Dispose();
            chatSession=new CancellationTokenSource();
            visible = true;
            searchTerm="";
            view.ResetGuildEntry();
            Refresh();
            PollChat(chatSession.Token);
        }
        public void Close() { visible = false; generation++; busy = false; chatSession?.Cancel(); chatSession?.Dispose(); chatSession=null; }

        async void PollChat(CancellationToken cancel)
        {
            try
            {
                while(!cancel.IsCancellationRequested)
                {
                    await Task.Delay(4000,cancel);
                    if(!busy && visible && view.IsGuildChatOpen && membership!=null)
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
                if(read==chatRead && !cancel.IsCancellationRequested && visible && !busy && membership?.id==id && view.IsGuildChatOpen)
                    view.GuildChatStatus(error is GuildServiceFailure ? error.Message : "Не удалось загрузить сообщения.");
                return;
            }
            if(read!=chatRead || cancel.IsCancellationRequested || !visible || busy || membership?.id!=id || !view.IsGuildChatOpen) return;
            var latest=reply.messages??Array.Empty<GuildChatEntry>();
            bool changed=latest.Length!=chat.Length;
            for(int i=0; !changed && i<latest.Length; i++)
                changed=latest[i].id!=chat[i].id || latest[i].applicantId!=chat[i].applicantId || latest[i].text!=chat[i].text;
            chat=latest;
            if(changed) view.UpdateGuildChat(chat);
            view.GuildChatStatus("");
        }

        async void FetchChat()
        {
            if(visible && membership!=null && chatSession!=null) await LoadChat(membership.id,chatSession.Token);
        }

        void SendChat(string requestId,string text) => Request(async ()=>
        {
            var guild=membership;
            if(guild==null) return;
            await client.PostMessage(guild.id,requestId,text);
            view.ClearGuildChatDraft(requestId);
            chat=(await client.History(guild.id)).messages;
        });

        async Task LoadMembership()
        {
            player = await client.Me();
            if(membership?.id!=player.guildId) chat=Array.Empty<GuildChatEntry>();
            if (string.IsNullOrEmpty(player.guildId))
            {
                membership = null;
                found = (await client.Search(searchTerm)).guilds;
                if(view.PendingGuildPreview is string id) view.CompleteGuildPreview(await client.Details(id));
            }
            else membership = await client.Details(player.guildId);
            var order = progress.Profile.guildRecruitmentOrder;
            if (!string.IsNullOrEmpty(order?.requestId) && order.guestId == player.id) await Submit(order);
            if (view.IsGuildRecruitmentOpen) await LoadRecruitment();
            if(view.IsCampOpen && membership!=null) await LoadCamp();
        }

        async Task LoadRecruitment()
        {
            feed = await client.Recruitment();
            feedReadAt = UnityEngine.Time.realtimeSinceStartup;
        }

        void FetchRecruitment() => Request(LoadRecruitment);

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
            view.FinishGuildRecruitment();
            await LoadRecruitment();
        });

        void Refresh() => Request(async () =>
        {
            if (client.HasIdentity) await LoadMembership();
        });
        void Register(string name) => Request(async () =>
        {
            if (string.IsNullOrWhiteSpace(name)) throw new InvalidOperationException("Введите имя игрока.");
            await client.Register(name.Trim());
            await LoadMembership();
        });
        void Search(string term) => Request(async () =>
        {
            searchTerm=term??"";
            found=(await client.Search(searchTerm)).guilds;
        });
        void Preview(string id) => Request(async () => view.CompleteGuildPreview(await client.Details(id)));
        void ReviewApplication(string requestId,bool accept) => Request(async () =>
        {
            if(membership==null || membership.leaderId!=player?.id) return;
            membership=await client.ReviewApplication(membership.id,requestId,accept);
            chat=(await client.History(membership.id)).messages;
        });
        void Create(string name,string description,int background,int emblem,string region,int entryType,int minFame) => Request(async () =>
        {
            if (string.IsNullOrWhiteSpace(name)) throw new InvalidOperationException("Введите название гильдии.");
            await client.Create(name.Trim(),description,background,emblem,region,entryType,minFame);
            await LoadMembership();
        });
        void EditGuild(string name,string description,int background,int emblem,string region,int entryType,int minFame) => Request(async () =>
        {
            if(membership==null || membership.leaderId!=player?.id) return;
            membership=await client.EditGuild(membership.id,name,description,background,emblem,region,entryType,minFame);
            view.EndGuildEditor();
        });
        void Join(string id) => Request(async () =>
        {
            var reply=await client.Join(id);
            view.CompleteGuildPreview(reply);
            await LoadMembership();
        });
        void Leave() => Request(async () =>
        {
            if (membership == null) return;
            await client.Leave(membership.id);
            await LoadMembership();
        });

        async void Request(Func<Task> work)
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
            view.ShowGuilds(player, membership, found, chat, feed, feedReadAt, progress.Profile.gems, message, loading);

        public void Dispose()
        {
            Close();
            view.GuildShopProfile=null;
            view.GuildShopBuy=null;
            view.GuildCampRequested-=RefreshCamp;
            view.GuildSendMercenary-=PostHero;
            view.GuildRecallMercenary-=RecallHero;
            view.GuildRecruitmentRequested -= FetchRecruitment;
            view.GuildPublishRequested -= Publish;
            view.GuestRequested -= Register;
            view.GuildSearchRequested -= Search;
            view.GuildPreviewRequested -= Preview;
            view.GuildApplicationReviewed -= ReviewApplication;
            view.GuildEdited -= EditGuild;
            view.GuildCreateRequested -= Create;
            view.GuildJoinRequested -= Join;
            view.GuildLeave -= Leave;
            view.GuildRefresh -= Refresh;
            view.GuildSendRequested -= SendChat;
            view.GuildChatRequested -= FetchChat;
        }
    }
}

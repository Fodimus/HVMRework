using System;
using System.Collections;
using BattleArena.Campaign;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Tables;
using BattleArena.Ports;
using System.Threading;
using Cysharp.Threading.Tasks;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class SecretBookPart
    {

        readonly CampaignView core;
        internal SecretBookPart(CampaignView core) => this.core = core;
        internal RectTransform bookSurface, bookSpread, bookClose;
        internal RawImage bookRoom;
        internal Vector2 bookViewport;

        public void ShowSecretBook(int chapter,int stars,Action<int> rememberChapter,Action close)
        {
            int number = StoryBookCatalog.Load().CanOpen(chapter,stars) ? chapter : 1;
            DrawSecretBook(number,stars,rememberChapter,close,number,"Open");
        }

        internal void DrawSecretBook(int number,int stars,Action<int> rememberChapter,Action close,int lowerChapter,string clip)
        {
            core.Open("SecretBook");
            bookSurface = CampaignView.Area(core.screen,"BookViewport",0,0,1,1);
            bookSurface.anchorMin = bookSurface.anchorMax = bookSurface.pivot = new Vector2(.5f,.5f);
            bookRoom = CampaignView.Picture(bookSurface,"ReadingRoom",0,0,1,1,core.Art("SecretBook/Room"));
            CampaignView.Stretch(bookRoom.rectTransform);
            bookSpread = CampaignView.Area(bookSurface,number==1?"FirstSpread":number==2?"SecondSpread":"Spread"+number,0,0,480,320);
            bookSpread.anchorMin = bookSpread.anchorMax = bookSpread.pivot = new Vector2(.5f,.5f);
            var pages = CampaignView.Area(bookSpread,"PrintedPages",0,0,480,320);
            var cover = core.Art("SecretBook/BindingHalf");
            CampaignView.Picture(pages,"LeftBinding",34,13,206,269,cover);
            var right = CampaignView.Picture(pages,"RightBinding",240,13,206,269,cover);
            right.uvRect = new Rect(1,0,-1,1);

            string path = "SecretBook/Chapter"+number;
            var leftPage = CampaignView.Picture(pages,"BookPage1",63,24,166,232,core.Art(path+"Page1"));
            var rightPage = CampaignView.Picture(pages,"BookPage2",249,24,166,232,core.Art(path+"Page2"));
            var chapter = GameData.Read<BookChapter>("BattleArena/Presentation/"+path);
            foreach (var bubble in chapter.left) BookCaption(leftPage,bubble);
            foreach (var bubble in chapter.right) BookCaption(rightPage,bubble);

            void Turn(int target)
            {
                if (!pages || !pages.gameObject.activeInHierarchy) return;
                rememberChapter(target);
                DrawSecretBook(target,stars,rememberChapter,close,Math.Min(number,target),target>number ? "Forward" : "Backward");
            }
            int last = StoryBookCatalog.Load().LastChapterForArrows(stars);
            void Arrow(bool forward)
            {
                int x = forward ? 450 : 2;
                var face = CampaignView.Picture(bookSpread,"Arrow",x,122,28,36,core.Art(forward?"SecretBook/Next":"SecretBook/Previous"));
                core.FirstEpisodePart.EpisodeClick(bookSpread,forward?"BookNext":"BookPrevious",x,122,28,36,()=>Turn(number+(forward?1:-1)),face:face);
            }
            if (last>1)
            {
                float firstDot=(480-(last*18-10))/2f;
                for (int dot=1;dot<=last;dot++)
                    CampaignView.Picture(bookSpread,"PageDot"+dot,firstDot+18*(dot-1),300,8,8,core.Art(dot==number?"SecretBook/DotSelected":"SecretBook/Dot"));
                if (number>1) Arrow(false);
                if (number<last) Arrow(true);
            }
            if (number>=last)
            {
                var arrow = CampaignView.Picture(bookSpread,"BookNextUnavailable",450,122,28,36,core.Art("SecretBook/NextLocked"));
                var next = arrow.gameObject.AddComponent<Button>();
                next.targetGraphic = arrow;
                next.transition = Selectable.Transition.None;
                next.interactable = false;
            }
            bookClose = CampaignView.Area(bookSurface,"BookCloseControl",0,0,25,26);
            var closeFace = core.FirstEpisodePart.EpisodeArt(bookClose,"CloseButton",0,0,25,26);
            core.FirstEpisodePart.EpisodeArt(bookClose,"Cross",5,4,15,16);
            core.FirstEpisodePart.EpisodeClick(bookClose,"BookClose",0,0,25,26,close,face:closeFace);
            bookViewport = Vector2.zero;
            LayoutSecretBook();
            var opening=CampaignView.Area(bookSpread,"BookOpening",21,-7,433,298).gameObject.AddComponent<IllustrationMotionGraphic>();
            var motion=GameAssets.Load<TextAsset>("BattleArena/Presentation/SecretBook/"+clip+"Motion");
            opening.Play(motion,core.Art("SecretBook/MotionAtlas"),(lowerChapter-1)*2,false,clip=="Open"?"Opening"+number:clip);
            PlayBookMotion(opening,pages, cancel: core.destroyCancellationToken).Forget();
        }

        internal 
        static async UniTask PlayBookMotion(IllustrationMotionGraphic image,RectTransform printedPages, CancellationToken cancel)
        {
            printedPages.gameObject.SetActive(false);
            while (image && image.isActiveAndEnabled && !image.Finished) await Frames.Next(cancel);
            if (printedPages) printedPages.gameObject.SetActive(true);
            if (image) global::UnityEngine.Object.Destroy(image.gameObject);
        }

        internal void BookCaption(RawImage page,BookSpeech bubble)
        {
            const float precision = 3, horizontalScale = .84f;
            var area = page.rectTransform.rect;
            var text = core.Label(page.rectTransform,"Caption",bubble.text,bubble.x*area.width,bubble.y*area.height,
                bubble.w*area.width*precision/horizontalScale,bubble.h*area.height*precision,
                24,new Color32(91,47,23,255),TextAnchor.MiddleCenter,true);
            text.rectTransform.localScale = new Vector3(horizontalScale/precision,1/precision,1);
            text.resizeTextMinSize = 17;
        }

        internal void LayoutSecretBook()
        {
            var size = core.canvasRect.rect.size / core.screen.localScale.x;
            if (size == bookViewport || size.x <= 0 || size.y <= 0) return;
            bookViewport = size;
            bookSurface.sizeDelta = size;
            float scale = Mathf.Min(size.y/320,size.x/480);
            bookSpread.localScale = Vector3.one*scale;
            bookClose.localScale = Vector3.one*scale;
            bookClose.anchoredPosition = new Vector2(size.x-70*scale,-5*scale);
            var room = bookRoom.texture;
            float ratio = size.x/size.y, source = (float)room.width/room.height;
            float u = Mathf.Min(1,ratio/source), v = Mathf.Min(1,source/ratio);
            bookRoom.uvRect = new Rect((1-u)/2,(1-v)/2,u,v);
        }
    }

    [Serializable] internal sealed class BookSpeech
        {
            public string text = "";
            public float x = 0, y = 0, w = 1, h = 1;
        }

    [Serializable] internal sealed class BookChapter
        {
            public BookSpeech[] left = Array.Empty<BookSpeech>(), right = Array.Empty<BookSpeech>();
        }
}

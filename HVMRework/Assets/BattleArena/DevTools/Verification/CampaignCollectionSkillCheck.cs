#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.IO;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    internal sealed class CampaignCollectionSkillCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignCollectionSkillCheck(CampaignPlayerCheck core) => this.core = core;
        internal IEnumerator CollectionSkillScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("Collection");
            var save = Path.Combine(core.folder, "campaign-v1.json");
            string original = File.ReadAllText(save);
            CampaignPlayerCheck.Click("Collection"); yield return null;
            CampaignPlayerCheck.Click("CollectionHero1"); yield return null;
            CampaignPlayerCheck.Click("InspectSkill10"); yield return null;
            CampaignPlayerCheck.Require(SkillDetailText("SkillName") == "Шаровая молния" && SkillDetailText("SkillState").Contains("уровень навыка 1") &&
                GameObject.Find("Parameter0").transform.Find("AtNext").GetComponent<Text>().text == "90", "Starter skill preview");
            yield return InspectCastPreview(10,null);
            CampaignPlayerCheck.Click("Back"); yield return null;
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CollectionHero39");
            CampaignPlayerCheck.Click("CollectionHero39"); yield return null;
            CampaignPlayerCheck.Click("InspectSkill390"); yield return null;
            yield return InspectCastPreview(390,"preview-alchemist-ultimate.png",true);
            CampaignPlayerCheck.Click("InspectSkill392"); yield return null;
            CampaignPlayerCheck.Require(SkillDetailText("SkillName") == "Восполнение" && SkillDetailText("SkillId").Contains("392") &&
                SkillDetailText("Opening").Contains("Ранг открытия 2") && SkillDetailText("SkillState").Contains("Герой не получен") &&
                SkillDetailText("Description").Contains("энергию союзнику"), "Published Alchemist skill or lock status");
            var parameter = GameObject.Find("Parameter0").transform;
            CampaignPlayerCheck.Require(parameter.Find("AtLevel").GetComponent<Text>().text == "51" && parameter.Find("AtNext").GetComponent<Text>().text == "53" &&
                parameter.Find("Step").GetComponent<Text>().text == "+2" && !CampaignPlayerCheck.ButtonNamed("PurchaseHero") && !CampaignPlayerCheck.ButtonNamed("Train1"),
                "Read-only closed hero or energy coefficients");
            yield return new WaitForEndOfFrame();
            core.Capture("collection-skill-alchemist.png");
            CampaignPlayerCheck.Click("Back"); yield return null;
            CampaignPlayerCheck.Require(GameObject.Find("CollectionHero/Window/Name").GetComponent<Text>().text == "Алхимик" &&
                CampaignPlayerCheck.ButtonNamed("InspectSkill392"), "Lost selected hero or page on returning");
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CollectionHero1");
            CampaignPlayerCheck.Click("CollectionHero1"); yield return CampaignPlayerCheck.AwaitButton("HeroEquipment");
            CampaignPlayerCheck.Click("HeroEquipment"); yield return CampaignPlayerCheck.AwaitButton("Skills");
            CampaignPlayerCheck.Click("Skills"); yield return null;
            CampaignPlayerCheck.Click("Skill0"); yield return null;
            CampaignPlayerCheck.Require(SkillDetailText("SkillName") == "Шаровая молния", "Training did not reuse the shared skill page");
            CampaignPlayerCheck.Click("Back"); yield return null;
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Skill0") && File.ReadAllText(save) == original, "Viewing skills changed the profile or return destination");
        }

        internal 
        static string SkillDetailText(string name) => GameObject.Find(name).GetComponent<Text>().text;

        internal IEnumerator CollectionInjuryScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("Collection"); CampaignPlayerCheck.Click("Collection"); yield return null;
            var save=Path.Combine(core.folder,"campaign-v1.json");
            string original=File.ReadAllText(save);
            foreach (var example in new[]{(unit:9,skill:95,loss:"1700",next:"1715",seconds:4),
                                          (unit:609,skill:6095,loss:"1820",next:"1850",seconds:4),
                                          (unit:642,skill:6425,loss:"7230",next:"7350",seconds:5)})
            {
                if (!CampaignPlayerCheck.ButtonNamed("CollectionHero"+example.unit)) { CampaignPlayerCheck.Click("Back"); yield return null; }
                CampaignPlayerCheck.Click("CollectionHero"+example.unit); yield return null;
                CampaignPlayerCheck.Click("InspectSkill"+example.skill); yield return null;
                var details=GameObject.Find("SkillDetail").transform;
                var names=details.GetComponentsInChildren<Text>(true);
                var periodic=names.Single(t=>t.text=="Урон за секунду ранения").transform.parent;
                CampaignPlayerCheck.Require(periodic.Find("AtLevel").GetComponent<Text>().text==example.loss &&
                    periodic.Find("AtNext").GetComponent<Text>().text==example.next &&
                    names.Any(t=>t.text.StartsWith("Базовая длительность эффекта") && t.text.Contains(example.seconds+" с")),
                    "Injury card has incorrect numbers "+example.skill);
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("PreviewAction") &&
                    names.Any(t=>t.text=="Добавочный урон ультимейта")==(example.unit!=9) &&
                    (GameObject.Find("Attribute")!=null)==(example.unit==642),
                    "Injury incorrectly displayed its own cast or direct bonus "+example.skill);
                var scroll=GameObject.Find("SkillBody").GetComponent<ScrollRect>();
                scroll.verticalNormalizedPosition=0; yield return new WaitForEndOfFrame();
                core.Capture("injury-card-"+example.skill+".png");
                CampaignPlayerCheck.Click("Back"); yield return null;
            }
            CampaignPlayerCheck.Require(File.ReadAllText(save)==original,"Reading injury powers mutated the roster");
        }

        internal IEnumerator CollectionBypassScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("Collection"); CampaignPlayerCheck.Click("Collection"); yield return null;
            var save = Path.Combine(core.folder,"campaign-v1.json");
            string original = File.ReadAllText(save);
            var cases = new[] {
                (616,0,0,18010,300,"К урону в обход защиты · Физическая атака × 1"),
                (649,21010,350,18100,300,""), (653,22210,370,16200,270,""),
                (686,36001,600,30100,500,"К урону в обход защиты · Физическая атака × 3"),
                (692,29410,490,27010,450,"К урону в обход защиты · Магическая сила × 1,3"),
                (697,36100,600,30100,500,"К урону в обход защиты · Магическая сила × 5"),
                (699,31000,500,22000,350,"К урону в обход защиты · Магическая сила × 1,5"),
                (719,33000,550,27100,450,"К урону до защиты · Физическая атака × 10"),
                (720,42000,700,39300,650,"К урону до защиты · Физическая атака × 12") };
            foreach (var (unit, ordinary, ordinaryStep, bypass, bypassStep, attribute) in cases)
            {
                int pages = 0, skill = unit*10+5;
                while (!CampaignPlayerCheck.ButtonNamed("CollectionHero" + unit) && CampaignPlayerCheck.ButtonNamed("NextPage") && pages++ < 40)
                { CampaignPlayerCheck.Click("NextPage"); yield return null; }
                CampaignPlayerCheck.Click("CollectionHero" + unit); yield return null;
                CampaignPlayerCheck.Click("InspectSkill" + skill); yield return null;
                var detail = GameObject.Find("SkillDetail").transform;
                var labels = detail.GetComponentsInChildren<Text>(true);
                void CheckRow(string caption, int at61, int growth)
                {
                    var label = labels.SingleOrDefault(t => t.name == "Name" && t.text == caption);
                    if (growth == 0) { CampaignPlayerCheck.Require(!label, "Unexpected ordinary damage on " + skill); return; }
                    CampaignPlayerCheck.Require(label, "Missing " + caption + " on " + skill);
                    var row = label.transform.parent;
                    CampaignPlayerCheck.Require(row.Find("AtLevel").GetComponent<Text>().text == at61.ToString() &&
                        row.Find("AtNext").GetComponent<Text>().text == (at61+growth).ToString() &&
                        row.Find("Step").GetComponent<Text>().text == "+"+growth, "Wrong formula on " + skill + ": " + caption);
                }
                CheckRow("Добавка до защиты", ordinary, ordinaryStep);
                CheckRow("Добавка в обход защиты", bypass, bypassStep);
                CampaignPlayerCheck.Require((labels.SingleOrDefault(t => t.name == "Attribute")?.text ?? "") == attribute &&
                    !CampaignPlayerCheck.ButtonNamed("PreviewAction"), "Wrong attribute, channel, or independent cast on " + skill);
                if (unit == 649 || unit == 653 || unit == 692)
                {
                    GameObject.Find("SkillBody").GetComponent<ScrollRect>().verticalNormalizedPosition = 0;
                    yield return new WaitForEndOfFrame(); core.Capture("bypass-card-" + skill + ".png");
                }
                CampaignPlayerCheck.Click("Back"); yield return null;
            }
            CampaignPlayerCheck.Require(File.ReadAllText(save) == original, "Reading ultimate modifiers changed the profile");
        }

        internal IEnumerator InspectCastPreview(int skillId, string capture, bool changeScale=false)
        {
            yield return CampaignPlayerCheck.AwaitButton("PreviewAction");
            CampaignPlayerCheck.Click("PreviewAction"); yield return null;
            RawImage FigureImage() => GameObject.Find("CastPreview")?.transform
                .Find("PreviewPanel/PreviewStage/AnimatedFigure")?.GetComponent<RawImage>();
            var figure=FigureImage();
            CampaignPlayerCheck.Require(figure && figure.texture && figure.texture.name==skillId.ToString(),"Wrong skill preview for "+skillId);
            if (changeScale)
            {
                float large=figure.rectTransform.sizeDelta.x;
                CampaignPlayerCheck.Click("ScaleCast"); yield return null;
                figure=FigureImage();
                CampaignPlayerCheck.Require(figure && figure.rectTransform.sizeDelta.x<large && figure.texture.name==skillId.ToString(),
                    "Full view did not preserve the skill or reduce its scale");
                CampaignPlayerCheck.Click("ScaleCast"); yield return null;
                figure=FigureImage();
                CampaignPlayerCheck.Require(figure && Mathf.Abs(figure.rectTransform.sizeDelta.x-large)<.1f,"Close-up did not restore the scale");
            }
            Rect first=figure.uvRect;
            float until=Time.realtimeSinceStartup+1.5f;
            while (figure.uvRect==first && Time.realtimeSinceStartup<until) yield return null;
            CampaignPlayerCheck.Require(figure.uvRect!=first,"Preview remained on its first frame");
            if (capture!=null)
            {
                yield return new WaitForSeconds(skillId==60010 ? .95f : .55f);
                core.Capture(capture);
            }
            CampaignPlayerCheck.Click("ReplayCast");
            CampaignPlayerCheck.Require(figure.texture && figure.texture.name==skillId.ToString(),"Replay lost the selected action");
            var sheet=figure.texture;
            CampaignPlayerCheck.Click("CloseCastPreview"); yield return null;
            CampaignPlayerCheck.Require(!GameObject.Find("CastPreview") && !sheet && CampaignPlayerCheck.ButtonNamed("PreviewAction"),
                "Close failed to release the sheet and return to the same card");
        }
    }
}
#endif

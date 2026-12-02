#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.IO;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        IEnumerator CollectionSkillScenario()
        {
            yield return AwaitButton("Collection");
            var save = Path.Combine(folder, "campaign-v1.json");
            string original = File.ReadAllText(save);
            Click("Collection"); yield return null;
            Click("CollectionHero1"); yield return null;
            Click("InspectSkill10"); yield return null;
            Require(SkillDetailText("SkillName") == "Шаровая молния" && SkillDetailText("SkillState").Contains("уровень навыка 1") &&
                GameObject.Find("Parameter0").transform.Find("AtNext").GetComponent<Text>().text == "90", "Starter skill preview");
            yield return InspectCastPreview(10,null);
            Click("Back"); yield return null;
            Click("Back"); yield return AwaitButton("CollectionHero39");
            Click("CollectionHero39"); yield return null;
            Click("InspectSkill390"); yield return null;
            yield return InspectCastPreview(390,"preview-alchemist-ultimate.png",true);
            Click("InspectSkill392"); yield return null;
            Require(SkillDetailText("SkillName") == "Восполнение" && SkillDetailText("SkillId").Contains("392") &&
                SkillDetailText("Opening").Contains("Ранг открытия 2") && SkillDetailText("SkillState").Contains("Герой не получен") &&
                SkillDetailText("Description").Contains("энергию союзнику"), "Published Alchemist skill or lock status");
            var parameter = GameObject.Find("Parameter0").transform;
            Require(parameter.Find("AtLevel").GetComponent<Text>().text == "51" && parameter.Find("AtNext").GetComponent<Text>().text == "53" &&
                parameter.Find("Step").GetComponent<Text>().text == "+2" && !ButtonNamed("PurchaseHero") && !ButtonNamed("Train1"),
                "Read-only closed hero or energy coefficients");
            yield return new WaitForEndOfFrame();
            Capture("collection-skill-alchemist.png");
            Click("Back"); yield return null;
            Require(GameObject.Find("CollectionHero/Window/Name").GetComponent<Text>().text == "Алхимик" &&
                ButtonNamed("InspectSkill392"), "Lost selected hero or page on returning");
            Click("Back"); yield return AwaitButton("CollectionHero1");
            Click("CollectionHero1"); yield return AwaitButton("HeroEquipment");
            Click("HeroEquipment"); yield return AwaitButton("Skills");
            Click("Skills"); yield return null;
            Click("Skill0"); yield return null;
            Require(SkillDetailText("SkillName") == "Шаровая молния", "Training did not reuse the shared skill page");
            Click("Back"); yield return null;
            Require(ButtonNamed("Skill0") && File.ReadAllText(save) == original, "Viewing skills changed the profile or return destination");
        }

        static string SkillDetailText(string name) => GameObject.Find(name).GetComponent<Text>().text;

        IEnumerator CollectionInjuryScenario()
        {
            yield return AwaitButton("Collection"); Click("Collection"); yield return null;
            var save=Path.Combine(folder,"campaign-v1.json");
            string original=File.ReadAllText(save);
            foreach (var example in new[]{(unit:9,skill:95,loss:"1700",next:"1715",seconds:4),
                                          (unit:609,skill:6095,loss:"1820",next:"1850",seconds:4),
                                          (unit:642,skill:6425,loss:"7230",next:"7350",seconds:5)})
            {
                if (!ButtonNamed("CollectionHero"+example.unit)) { Click("Back"); yield return null; }
                Click("CollectionHero"+example.unit); yield return null;
                Click("InspectSkill"+example.skill); yield return null;
                var details=GameObject.Find("SkillDetail").transform;
                var names=details.GetComponentsInChildren<Text>(true);
                var periodic=names.Single(t=>t.text=="Урон за секунду ранения").transform.parent;
                Require(periodic.Find("AtLevel").GetComponent<Text>().text==example.loss &&
                    periodic.Find("AtNext").GetComponent<Text>().text==example.next &&
                    names.Any(t=>t.text.StartsWith("Базовая длительность эффекта") && t.text.Contains(example.seconds+" с")),
                    "Injury card has incorrect numbers "+example.skill);
                Require(!ButtonNamed("PreviewAction") &&
                    names.Any(t=>t.text=="Добавочный урон ультимейта")==(example.unit!=9) &&
                    (GameObject.Find("Attribute")!=null)==(example.unit==642),
                    "Injury incorrectly displayed its own cast or direct bonus "+example.skill);
                var scroll=GameObject.Find("SkillBody").GetComponent<ScrollRect>();
                scroll.verticalNormalizedPosition=0; yield return new WaitForEndOfFrame();
                Capture("injury-card-"+example.skill+".png");
                Click("Back"); yield return null;
            }
            Require(File.ReadAllText(save)==original,"Reading injury powers mutated the roster");
        }

        IEnumerator CollectionBypassScenario()
        {
            yield return AwaitButton("Collection"); Click("Collection"); yield return null;
            var save = Path.Combine(folder,"campaign-v1.json");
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
                while (!ButtonNamed("CollectionHero" + unit) && ButtonNamed("NextPage") && pages++ < 40)
                { Click("NextPage"); yield return null; }
                Click("CollectionHero" + unit); yield return null;
                Click("InspectSkill" + skill); yield return null;
                var detail = GameObject.Find("SkillDetail").transform;
                var labels = detail.GetComponentsInChildren<Text>(true);
                void CheckRow(string caption, int at61, int growth)
                {
                    var label = labels.SingleOrDefault(t => t.name == "Name" && t.text == caption);
                    if (growth == 0) { Require(!label, "Unexpected ordinary damage on " + skill); return; }
                    Require(label, "Missing " + caption + " on " + skill);
                    var row = label.transform.parent;
                    Require(row.Find("AtLevel").GetComponent<Text>().text == at61.ToString() &&
                        row.Find("AtNext").GetComponent<Text>().text == (at61+growth).ToString() &&
                        row.Find("Step").GetComponent<Text>().text == "+"+growth, "Wrong formula on " + skill + ": " + caption);
                }
                CheckRow("Добавка до защиты", ordinary, ordinaryStep);
                CheckRow("Добавка в обход защиты", bypass, bypassStep);
                Require((labels.SingleOrDefault(t => t.name == "Attribute")?.text ?? "") == attribute &&
                    !ButtonNamed("PreviewAction"), "Wrong attribute, channel, or independent cast on " + skill);
                if (unit == 649 || unit == 653 || unit == 692)
                {
                    GameObject.Find("SkillBody").GetComponent<ScrollRect>().verticalNormalizedPosition = 0;
                    yield return new WaitForEndOfFrame(); Capture("bypass-card-" + skill + ".png");
                }
                Click("Back"); yield return null;
            }
            Require(File.ReadAllText(save) == original, "Reading ultimate modifiers changed the profile");
        }

        IEnumerator InspectCastPreview(int skillId, string capture, bool changeScale=false)
        {
            yield return AwaitButton("PreviewAction");
            Click("PreviewAction"); yield return null;
            RawImage FigureImage() => GameObject.Find("CastPreview")?.transform
                .Find("PreviewPanel/PreviewStage/AnimatedFigure")?.GetComponent<RawImage>();
            var figure=FigureImage();
            Require(figure && figure.texture && figure.texture.name==skillId.ToString(),"Wrong skill preview for "+skillId);
            if (changeScale)
            {
                float large=figure.rectTransform.sizeDelta.x;
                Click("ScaleCast"); yield return null;
                figure=FigureImage();
                Require(figure && figure.rectTransform.sizeDelta.x<large && figure.texture.name==skillId.ToString(),
                    "Full view did not preserve the skill or reduce its scale");
                Click("ScaleCast"); yield return null;
                figure=FigureImage();
                Require(figure && Mathf.Abs(figure.rectTransform.sizeDelta.x-large)<.1f,"Close-up did not restore the scale");
            }
            Rect first=figure.uvRect;
            float until=Time.realtimeSinceStartup+1.5f;
            while (figure.uvRect==first && Time.realtimeSinceStartup<until) yield return null;
            Require(figure.uvRect!=first,"Preview remained on its first frame");
            if (capture!=null)
            {
                yield return new WaitForSeconds(skillId==60010 ? .95f : .55f);
                Capture(capture);
            }
            Click("ReplayCast");
            Require(figure.texture && figure.texture.name==skillId.ToString(),"Replay lost the selected action");
            var sheet=figure.texture;
            Click("CloseCastPreview"); yield return null;
            Require(!GameObject.Find("CastPreview") && !sheet && ButtonNamed("PreviewAction"),
                "Close failed to release the sheet and return to the same card");
        }
    }
}
#endif

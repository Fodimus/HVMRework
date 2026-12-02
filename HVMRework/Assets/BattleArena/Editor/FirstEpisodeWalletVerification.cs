using System;
using System.IO;
using BattleArena.Campaign;
using BattleArena.Progression;
using UnityEditor;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Editor
{
    public static class FirstEpisodeWalletVerification
    {
        [MenuItem("Tools/Battle Arena/Verify opening wallet")]
        public static void Run()
        {
            var root=Path.Combine(Path.GetTempPath(),"ba-opening-wallet-"+Guid.NewGuid().ToString("N"));
            try
            {
                var catalog=CampaignCatalog.Load();
                Require(catalog.TryGetStage(1,out var stage),"Missing Windy Peak.");
                var fresh=ProfileStores.OpenProgress(catalog,root);
                Require(fresh.Profile.coins==100 && fresh.Profile.introductoryGoldDue,"Opening balance.");
                var lost=fresh.Enter(stage);
                fresh.Finish(stage,lost.token,false);
                Require(fresh.Profile.coins==100 && fresh.Profile.introductoryGoldDue && fresh.Profile.GetItemCount(102)==0,"Failed attempt.");
                var attempt=fresh.Enter(stage);
                var resumed=ProfileStores.OpenProgress(catalog,root);
                Require(resumed.Enter(stage).token==attempt.token,"Restored ticket.");
                var receipt=resumed.Finish(stage,attempt.token,true,3);
                Require(receipt.Gold==900 && resumed.Profile.coins==1000 && !resumed.Profile.introductoryGoldDue,"Fresh payment.");
                RejectDuplicate(fresh,stage,attempt.token);
                var after=ProfileStores.OpenProgress(catalog,root);
                Require(after.Profile.coins==1000 && after.Profile.GetItemCount(102)==1,"Replay after settlement.");
                var repeat=after.Enter(stage);
                var repeated=after.Finish(stage,repeat.token,true,3);
                Require(!repeated.Introductory && repeated.Gold==292 && after.Profile.coins==1292,"Ordinary replay reward.");

                var legacyDir=Path.Combine(root,"prepaid");
                var legacy=ProfileStores.OpenProgress(catalog,legacyDir);
                var legacyTicket=legacy.Enter(stage);
                legacy.Profile.coins=287; // The previous guest has already spent some of their 1,000.
                legacy.Profile.Hero(1).level=8;
                legacy.Profile.AddItem(169,3);
                var saved=JsonUtility.ToJson(legacy.Profile).Replace("\"introductoryGoldDue\":true,","");
                Require(!saved.Contains("introductoryGoldDue"),"Fixture still has the new field.");
                File.WriteAllText(Path.Combine(legacyDir,"campaign-v1.json"),saved);
                var migrated=ProfileStores.OpenProgress(catalog,legacyDir);
                Require(migrated.Profile.coins==287 && migrated.Profile.Hero(1).level==8 &&
                    migrated.Profile.GetItemCount(169)==3 && migrated.Enter(stage).token==legacyTicket.token,"Existing save changed.");
                receipt=migrated.Finish(stage,legacyTicket.token,true,3);
                RejectDuplicate(legacy,stage,legacyTicket.token);
                var settled=ProfileStores.OpenProgress(catalog,legacyDir).Profile;
                Require(receipt.Gold==0 && settled.coins==287 && settled.GetItemCount(102)==1 &&
                    settled.GetItemCount(169)==3 && settled.Hero(1).level==8,"Prepaid settlement.");
                Debug.Log("Opening wallet passed: 100 + 900, loss, resumption, duplicate, ordinary replay, legacy prepayment.");
            }
            finally {if(Directory.Exists(root)) Directory.Delete(root,true);}
        }

        static void RejectDuplicate(CampaignProgress game,CampaignStage stage,string token)
        {
            try {game.Finish(stage,token,true);}
            catch(InvalidOperationException) {return;}
            throw new InvalidOperationException("Accepted a settled introductory token.");
        }

        static void Require(bool value,string reason)
        {
            if(!value) throw new InvalidOperationException(reason);
        }
    }
}

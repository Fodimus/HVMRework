using System;
using System.Collections.Generic;
using System.IO;

namespace BattleArena.Combat
{
    // Each side can bring one active companion. A charmed fighter may at different times
    // receive the effects of both. Keep their expiry and contribution independent.
    internal sealed class OctopusContact
    {
        internal BattleFighter Target;
        internal long Expires;
        internal float MovementFactor, ArmorDelta, ResistanceDelta;
    }

    public sealed partial class BattleFighter
    {
        internal OctopusContact LeftOctopus, RightOctopus;
        public float OctopusMovementFactor => Math.Min(LeftOctopus?.MovementFactor ?? 1f, RightOctopus?.MovementFactor ?? 1f);
        public float OctopusArmorDelta => (LeftOctopus?.ArmorDelta ?? 0) + (RightOctopus?.ArmorDelta ?? 0);
        public float OctopusResistanceDelta => (LeftOctopus?.ResistanceDelta ?? 0) + (RightOctopus?.ResistanceDelta ?? 0);
    }

    public sealed partial class BattleSession
    {
        sealed partial class CompanionState
        {
            internal List<OctopusContact> OctopusContacts;
            internal OctopusValues Octopus;
        }

        sealed class OctopusValues
        {
            internal readonly int BuffId;
            internal readonly float Seconds, Radius, Loss, MovementFactor, ArmorDelta, ResistanceDelta;

            internal OctopusValues(BattleSession session, CompanionState pet)
            {
                var primary=session.CompanionAbility(pet,0,pet.Loadout.PrimaryLevel);
                BuffId=(int)primary.Number("buff_id");
                if (!PeriodicEffectCatalog.TryGetBuff(BuffId,out var buff))
                    throw new InvalidOperationException("Missing periodic buff for Octopus.");
                Seconds=buff.DurationSeconds;
                Radius=primary.Number("aoe_radius");
                Loss=Math.Max(0,-(buff.BaseHealthSupply+primary.Number("HEALTH_SUPPLY")+primary.Number("plus_mul")*pet.Ingenuity));
                MovementFactor=Math.Max(0,Math.Min(1,1+primary.Number("script_args[2]")/100f));

                float Support(int slot,int level,string attribute,float petAttribute)
                {
                    var value=session.CompanionAbility(pet,slot,level);
                    if (value==null) return 0;
                    // The public skill row has a zero base. The separate buff's starting
                    // value was absent from the available reference extract.
                    return Math.Min(0,value.Number("base_value")+value.Number(attribute)+value.Number("plus_mul")*petAttribute);
                }
                ArmorDelta=Support(1,pet.Loadout.SupportLevel,"PHYSICAL_ARMOR",pet.Spirit);
                ResistanceDelta=Support(2,pet.Loadout.ThirdLevel,"MAGIC_RESISTANCE",pet.Quickness);
            }
        }

        private void CastOctopus(CompanionState pet,List<BattleFighter> opponents)
        {
            var values=pet.Octopus ??= new OctopusValues(this,pet);
            var contacts=pet.OctopusContacts ??= new List<OctopusContact>();
            long end=stepNumber+(long)Math.Round(values.Seconds*ArenaTicksPerSecond);
            foreach (var target in opponents)
            {
                if (!target.IsAlive || target.CombatEnemySide==pet.Actor.CombatEnemySide) continue;
                float dx=target.PositionX-pet.Actor.PositionX,dy=target.PositionY-pet.Actor.PositionY;
                if (dx*dx+dy*dy>values.Radius*values.Radius) continue;
                var contact=pet.Actor.IsEnemy ? target.RightOctopus : target.LeftOctopus;
                if (contact==null)
                {
                    contact=new OctopusContact {Target=target};
                    contacts.Add(contact);
                    if (pet.Actor.IsEnemy) target.RightOctopus=contact;
                    else target.LeftOctopus=contact;
                }
                contact.Expires=end;
                contact.MovementFactor=values.MovementFactor;
                contact.ArmorDelta=values.ArmorDelta;
                contact.ResistanceDelta=values.ResistanceDelta;
                SchedulePeriodicEffect(pet.Actor,target,pet.Skill.Id,values.BuffId,4,values.Loss,values.Seconds);
                Emit(BattleEventKind.PetPulse,pet.Actor,target,skillId:pet.Skill.Id);
                Emit(BattleEventKind.Slow,pet.Actor,target,values.Seconds,pet.Skill.Id);
            }
        }

        static void RemoveOctopusContact(CompanionState pet,int index)
        {
            var contact=pet.OctopusContacts[index];
            if (pet.Actor.IsEnemy) contact.Target.RightOctopus=null;
            else contact.Target.LeftOctopus=null;
            pet.OctopusContacts.RemoveAt(index);
        }

        private void AdvanceOctopus(CompanionState pet,List<BattleFighter> opponents)
        {
            var contacts=pet.OctopusContacts;
            if (contacts==null) return;
            for (int i=contacts.Count-1;i>=0;i--)
                if (!contacts[i].Target.IsAlive || stepNumber>=contacts[i].Expires) RemoveOctopusContact(pet,i);
        }

        private void ClearOctopusWave(CompanionState pet)
        {
            var contacts=pet.OctopusContacts;
            if (contacts==null) return;
            for (int i=contacts.Count-1;i>=0;i--) RemoveOctopusContact(pet,i);
        }

        private void WriteOctopusState(BinaryWriter writer,CompanionState pet)
        {
            var contacts=pet.OctopusContacts;
            writer.Write(contacts?.Count ?? 0);
            if (contacts==null) return;
            foreach (var entry in contacts)
            {
                writer.Write(entry.Target.IsEnemy); writer.Write(entry.Target.Slot); writer.Write(entry.Target.UnitId);
                writer.Write(entry.Expires); writer.Write(entry.MovementFactor);
                writer.Write(entry.ArmorDelta); writer.Write(entry.ResistanceDelta);
            }
        }
    }
}

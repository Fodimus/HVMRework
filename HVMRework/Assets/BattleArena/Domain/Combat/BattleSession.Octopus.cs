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

    internal sealed class BattleSessionOctopus
    {

        readonly BattleFighter core;
        internal BattleSessionOctopus(BattleFighter core) => this.core = core;
        public float OctopusMovementFactor => Math.Min(core.LeftOctopus?.MovementFactor ?? 1f, core.RightOctopus?.MovementFactor ?? 1f);
        public float OctopusArmorDelta => (core.LeftOctopus?.ArmorDelta ?? 0) + (core.RightOctopus?.ArmorDelta ?? 0);
        public float OctopusResistanceDelta => (core.LeftOctopus?.ResistanceDelta ?? 0) + (core.RightOctopus?.ResistanceDelta ?? 0);
    }

    internal sealed class OctopusPart
    {

        readonly BattleSession core;
        internal OctopusPart(BattleSession core) => this.core = core;

        internal void CastOctopus(CompanionState pet,List<BattleFighter> opponents)
        {
            var values=pet.Octopus ??= new OctopusValues(core,pet);
            var contacts=pet.OctopusContacts ??= new List<OctopusContact>();
            long end=core.stepNumber+(long)Math.Round(values.Seconds*BattleSession.ArenaTicksPerSecond);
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
                core.PeriodicPart.SchedulePeriodicEffect(pet.Actor,target,pet.Skill.Id,values.BuffId,4,values.Loss,values.Seconds);
                core.Emit(BattleEventKind.PetPulse,pet.Actor,target,skillId:pet.Skill.Id);
                core.Emit(BattleEventKind.Slow,pet.Actor,target,values.Seconds,pet.Skill.Id);
            }
        }

        internal 
        static void RemoveOctopusContact(CompanionState pet,int index)
        {
            var contact=pet.OctopusContacts[index];
            if (pet.Actor.IsEnemy) contact.Target.RightOctopus=null;
            else contact.Target.LeftOctopus=null;
            pet.OctopusContacts.RemoveAt(index);
        }

        internal void AdvanceOctopus(CompanionState pet,List<BattleFighter> opponents)
        {
            var contacts=pet.OctopusContacts;
            if (contacts==null) return;
            for (int i=contacts.Count-1;i>=0;i--)
                if (!contacts[i].Target.IsAlive || core.stepNumber>=contacts[i].Expires) RemoveOctopusContact(pet,i);
        }

        internal void ClearOctopusWave(CompanionState pet)
        {
            var contacts=pet.OctopusContacts;
            if (contacts==null) return;
            for (int i=contacts.Count-1;i>=0;i--) RemoveOctopusContact(pet,i);
        }

        internal void WriteOctopusState(BinaryWriter writer,CompanionState pet)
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

    internal sealed class BattleSessionOctopusComponent
        {

        readonly CompanionState core;
        internal BattleSessionOctopusComponent(CompanionState core) => this.core = core;
        }

    internal 
        sealed class OctopusValues
        {
            internal readonly int BuffId;
            internal readonly float Seconds, Radius, Loss, MovementFactor, ArmorDelta, ResistanceDelta;

            internal OctopusValues(BattleSession session, CompanionState pet)
            {
                var primary=session.CompanionPart.CompanionAbility(pet,0,pet.Loadout.PrimaryLevel);
                BuffId=(int)primary.Number("buff_id");
                if (!PeriodicEffectCatalog.TryGetBuff(BuffId,out var buff))
                    throw new InvalidOperationException("Missing periodic buff for Octopus.");
                Seconds=buff.DurationSeconds;
                Radius=primary.Number("aoe_radius");
                Loss=Math.Max(0,-(buff.BaseHealthSupply+primary.Number("HEALTH_SUPPLY")+primary.Number("plus_mul")*pet.Ingenuity));
                MovementFactor=Math.Max(0,Math.Min(1,1+primary.Number("script_args[2]")/100f));

                float Support(int slot,int level,string attribute,float petAttribute)
                {
                    var value=session.CompanionPart.CompanionAbility(pet,slot,level);
                    if (value==null) return 0;
                    // The public skill row has a zero base. The separate buff's starting
                    // value was absent from the available reference extract.
                    return Math.Min(0,value.Number("base_value")+value.Number(attribute)+value.Number("plus_mul")*petAttribute);
                }
                ArmorDelta=Support(1,pet.Loadout.SupportLevel,"PHYSICAL_ARMOR",pet.Spirit);
                ResistanceDelta=Support(2,pet.Loadout.ThirdLevel,"MAGIC_RESISTANCE",pet.Quickness);
            }
        }
}

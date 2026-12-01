local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 4141
L2_1 = require
L3_1 = "model.battle.buffs.retract"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = relic
  L5_2 = L5_2.active_in_battle
  if not L5_2 then
    L5_2 = relic
    L5_2 = L5_2.def
    L5_2 = L5_2.skill
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    if L4_2 <= L5_2 then
      L5_2 = relic
      L5_2.cast_after_death = true
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.unheal_affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.unheal_affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.damage_affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.damage_affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if L3_2 <= 0 then
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
    return
  end
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.affected_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = Engine
    L7_2 = L7_2.calc_distance_sq
    L8_2 = L6_2.position
    L9_2 = A1_2.position
    L7_2 = L7_2(L8_2, L9_2)
    L7_2 = L7_2 ^ 0.5
    L8_2 = A1_2.aoe
    if L7_2 < L8_2 then
      L8_2 = A1_2.unheal_affected_unit
      L8_2 = L8_2[L6_2]
      if not L8_2 then
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = A1_2.buff_unheal
        L10_2 = L6_2
        L11_2 = A1_2.unit
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L8_2.area = A1_2
        L9_2 = override_method
        L10_2 = L8_2.on_added
        L11_2 = L5_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_added = L9_2
        L9_2 = override_method
        L10_2 = L8_2.on_removed
        L11_2 = L6_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_removed = L9_2
        L10_2 = L6_2
        L9_2 = L6_2.add_buff
        L11_2 = L8_2
        L12_2 = A1_2.unit
        L9_2(L10_2, L11_2, L12_2)
      end
      L8_2 = A1_2.damage_affected_unit
      L8_2 = L8_2[L6_2]
      if not L8_2 then
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = A1_2.buff_dmg
        L10_2 = L6_2
        L11_2 = A1_2.unit
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L8_2.area = A1_2
        L9_2 = override_method
        L10_2 = L8_2.on_added
        L11_2 = L7_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_added = L9_2
        L9_2 = override_method
        L10_2 = L8_2.on_removed
        L11_2 = L8_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_removed = L9_2
        L10_2 = L6_2
        L9_2 = L6_2.add_buff
        L11_2 = L8_2
        L12_2 = A1_2.unit
        L9_2(L10_2, L11_2, L12_2)
      end
    else
      L8_2 = A1_2.unheal_affected_unit
      L8_2 = L8_2[L6_2]
      if L8_2 then
        L9_2 = L6_2
        L8_2 = L6_2.remove_buff
        L10_2 = A1_2.unheal_affected_unit
        L10_2 = L10_2[L6_2]
        L8_2(L9_2, L10_2)
      end
      L8_2 = A1_2.damage_affected_unit
      L8_2 = L8_2[L6_2]
      if L8_2 then
        L9_2 = L6_2
        L8_2 = L6_2.remove_buff
        L10_2 = A1_2.damage_affected_unit
        L10_2 = L10_2[L6_2]
        L8_2(L9_2, L10_2)
      end
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.unheal_affected_unit
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = pairs
  L3_2 = A1_2.damage_affected_unit
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L3_2 = L1_2.opp_camp
  L2_2.affect_camp = L3_2
  L3_2 = {}
  L4_2 = L1_2.position
  L4_2 = L4_2[1]
  L5_2 = L1_2.position
  L5_2 = L5_2[2]
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.position = L3_2
  L2_2.effect_scale = 0.14
  L2_2.effect = "HeroBrat_epic_13#animation_HeroBrat_epic_13_sp1_area"
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[3]
  L3_2 = L3_2 + 1
  L2_2.interval = L3_2
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[3]
  L2_2.time = L3_2
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = assert
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[4]
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L6_2 = -L6_2
  L5_2.HEALTH_SUPPLY = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L4_2.aoe = L5_2
  L5_2 = L1_2.opp_camp
  L4_2.affect_camp = L5_2
  L5_2 = L1_2.opp_camp
  L4_2.affected_camp = L5_2
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L4_2.buff_unheal = L5_2
  L4_2.buff_dmg = L3_2
  L4_2.source_relic = A0_2
  L5_2 = {}
  L4_2.damage_affected_unit = L5_2
  L5_2 = {}
  L4_2.unheal_affected_unit = L5_2
  L5_2 = L0_1.create
  L6_2 = L1_2
  L7_2 = L2_2
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = override_method
  L7_2 = L5_2.update
  L8_2 = L9_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.update = L6_2
  L6_2 = override_method
  L7_2 = L5_2.terminate
  L8_2 = L10_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.terminate = L6_2
  L6_2 = L1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.add_area
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  return L5_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L11_1
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.is_invulnerable
    L10_2 = L10_2(L11_2)
    if not L10_2 then
      L10_2 = L9_2.def
      L10_2 = L10_2.no_retraction
      if not L10_2 then
        L10_2 = L2_1.create
        L11_2 = Defs
        L11_2 = L11_2.buffs
        L11_2 = L11_2.by_id
        L12_2 = L1_1
        L11_2 = L11_2[L12_2]
        L12_2 = L9_2
        L13_2 = L2_2
        L14_2 = 70
        L15_2 = L4_2
        L16_2 = 5
        L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
        L12_2 = L9_2
        L11_2 = L9_2.add_buff
        L13_2 = L10_2
        L14_2 = L2_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroBrat_epic_13_sp1_area
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroMoonWitch_ring
  L3_2(L4_2, L5_2)
end

L14_1 = relic
L15_1 = override_method
L16_1 = relic
L16_1 = L16_1.preload_resources
L17_1 = L13_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.preload_resources = L15_1
L14_1 = relic
L15_1 = override_method
L16_1 = relic
L16_1 = L16_1.apply_start_change
L17_1 = L4_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.apply_start_change = L15_1
L14_1 = relic
L15_1 = {}
L16_1 = {}
L16_1.time = 0.5
L16_1.name = "wait"
L17_1 = {}
L17_1.time = 0
L17_1.name = "activate"
L17_1.on_start = L12_1
L15_1[1] = L16_1
L15_1[2] = L17_1
L14_1.stages = L15_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = relic
    L4_2 = L4_2.active_in_battle
    if L4_2 then
      L4_2 = true
      return L4_2
    end
    L4_2 = A2_2
    L5_2 = A2_2.is_a
    if L5_2 then
      L5_2 = A2_2.is_a
      L6_2 = Buff
      L5_2 = L5_2[L6_2]
      if L5_2 then
        goto lbl_29
      end
    end
    L5_2 = Buff
    L6_2 = A2_2
    L7_2 = A1_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L5_2
    ::lbl_29::
    L6_2 = L4_2
    L5_2 = L4_2.has_negative_controll_effect
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
    L5_2 = true
    return L5_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.add_buff
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
    A1_2.active_in_battle = false
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Engine
  L2_2 = L2_2.calc_distance_linear
  L3_2 = A1_2.triggered_unit
  L3_2 = L3_2.position
  L4_2 = A1_2.position
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.aoe
  if L2_2 <= L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.take_effect_on
    L5_2 = A1_2.triggered_unit
    L3_2(L4_2, L5_2)
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.source_relic
    L5_2 = L4_2.def
    L5_2 = L5_2.skill
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L5_2 = L5_2 * 0.01
    L6_2 = math
    L6_2 = L6_2.abs
    L7_2 = A2_2.orig_attribs
    L7_2 = L7_2.PHYSICAL_ARMOR
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2 * L5_2
    L7_2 = math
    L7_2 = L7_2.abs
    L8_2 = A2_2.orig_attribs
    L8_2 = L8_2.MAGIC_RESISTANCE
    L7_2 = L7_2(L8_2)
    L7_2 = L7_2 * L5_2
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = assert
    L10_2 = L4_2.def
    L10_2 = L10_2.skill
    L10_2 = L10_2.buff
    L9_2 = L9_2(L10_2)
    L10_2 = {}
    L11_2 = -L6_2
    L10_2.PHYSICAL_ARMOR = L11_2
    L11_2 = -L7_2
    L10_2.MAGIC_RESISTANCE = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = L8_2
    L11_2 = A2_2
    L12_2 = A1_2.caster
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = A2_2
    L10_2 = A2_2.add_buff
    L12_2 = L9_2
    L13_2 = A1_2.caster
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = {}
    L11_2 = Constants
    L11_2 = L11_2.damage_type
    L11_2 = L11_2.holy
    L10_2.damage_type = L11_2
    L10_2.field = "hp"
    L11_2 = A1_2.caster
    L10_2.source = L11_2
    L12_2 = L4_2
    L11_2 = L4_2.get_arg0
    L11_2 = L11_2(L12_2)
    L10_2.amount = L11_2
    L12_2 = A2_2
    L11_2 = A2_2.take_damage
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
    L11_2 = common
    L11_2 = L11_2.wraptable
    L12_2 = assert
    L13_2 = L4_2.def
    L13_2 = L13_2.skill
    L13_2 = L13_2.buff
    L12_2 = L12_2(L13_2)
    L13_2 = {}
    L13_2.PHYSICAL_ARMOR = L6_2
    L13_2.MAGIC_RESISTANCE = L7_2
    L13_2.effect_name = "Druid_shield"
    L11_2 = L11_2(L12_2, L13_2)
    L8_2 = L11_2
    L11_2 = Buff
    L11_2 = L11_2.create
    L12_2 = L8_2
    L13_2 = A1_2.caster
    L14_2 = A1_2.caster
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = A1_2.caster
    L13_2 = L12_2
    L12_2 = L12_2.add_buff
    L14_2 = L11_2
    L15_2 = A1_2.caster
    L12_2(L13_2, L14_2, L15_2)
  end
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.battle
  L4_2 = L1_2
  L3_2 = L1_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L1_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = nil
  L5_2 = nil
  L6_2 = #L3_2
  if 0 < L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L3_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L5_2 = L7_2
    L4_2 = L6_2
  else
    L7_2 = A0_2
    L6_2 = A0_2.search_camp_targets
    L8_2 = L1_2.opp_camp
    L9_2 = {}
    L9_2.enchanted = true
    L9_2.is_boss = true
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A0_2
    L7_2 = A0_2.get_random_target
    L9_2 = L6_2
    L7_2, L8_2 = L7_2(L8_2, L9_2)
    L5_2 = L8_2
    L4_2 = L7_2
  end
  if not L4_2 then
    return
  end
  if L4_2 then
    L6_2 = L1_2.position
    L6_2 = L6_2[2]
    L7_2 = L4_2.position
    L7_2 = L7_2[2]
    L6_2 = L6_2 + L7_2
    L6_2 = L6_2 * 0.5
    L7_2 = {}
    L8_2 = L1_2.position
    L8_2 = L8_2[1]
    L9_2 = L6_2 - 30
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = {}
    L9_2 = L4_2.position
    L9_2 = L9_2[1]
    L10_2 = L6_2
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L9_2 = {}
    L10_2 = L1_2.opp_camp
    L9_2.affected_camp = L10_2
    L9_2.position = L7_2
    L9_2.effect = "animation_Werewolf_bullet_3"
    L9_2.interval = 0
    L9_2.time = 4
    L9_2.z = 5
    L10_2 = 600
    L11_2 = L1_2.position
    L11_2 = L11_2[1]
    L12_2 = L4_2.position
    L12_2 = L12_2[1]
    if L11_2 > L12_2 then
      L9_2.reflection = false
      L10_2 = -600
    else
      L9_2.reflection = true
    end
    L11_2 = {}
    L12_2 = {}
    L13_2 = L10_2
    L14_2 = 0
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L11_2.velocity = L12_2
    L11_2.start_position = L7_2
    L11_2.end_position = L8_2
    L11_2.aoe = 50
    L11_2.caster = L1_2
    L11_2.source_relic = A0_2
    L12_2 = L0_1.create
    L13_2 = L1_2
    L14_2 = L9_2
    L15_2 = L11_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = override_method
    L14_2 = L12_2.take_effect_at
    L15_2 = L3_1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.take_effect_at = L13_2
    L13_2 = override_method
    L14_2 = L12_2.take_effect_on
    L15_2 = L4_1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.take_effect_on = L13_2
    L12_2.triggered_unit = L4_2
    L14_2 = L2_2
    L13_2 = L2_2.add_area
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L5_1
  L4_2 = A0_2
  L3_2(L4_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_Werewolf_bullet_3"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSeaWolf_shield
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Druid_shield
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.apply_start_change
L11_1 = L2_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1

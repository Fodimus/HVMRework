local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  if L2_2 then
    L2_2 = relic
    L2_2 = L2_2.active_in_battle
    if not L2_2 then
      L2_2 = relic
      L3_2 = L2_2
      L2_2 = L2_2.activate
      L2_2(L3_2)
      return
    end
  end
end

function L2_1(A0_2, A1_2)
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

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.take_damage
    L6_2 = A1_2.damage
    L4_2(L5_2, L6_2)
    L4_2 = Buff
    L4_2 = L4_2.create
    L5_2 = A1_2.buff
    L6_2 = A2_2
    L7_2 = A1_2.caster
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = A2_2
    L5_2 = A2_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2.caster
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = A2_2
    L5_2 = A2_2.add_effect
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.hit
    L7_2.def = L8_2
    L5_2(L6_2, L7_2)
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    L4_2 = override_method
    L5_2 = L2_2.manual_skill
    L5_2 = L5_2.finish
    L6_2 = L1_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.position
  L3_2 = L3_2[2]
  L4_2 = A1_2.position
  L4_2 = L4_2[2]
  L3_2 = L3_2 + L4_2
  L3_2 = L3_2 * 0.5
  L4_2 = {}
  L5_2 = L2_2.position
  L5_2 = L5_2[1]
  L6_2 = L3_2 - 30
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = {}
  L6_2 = A1_2.position
  L6_2 = L6_2[1]
  L7_2 = L3_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = L2_2.opp_camp
  L6_2.affected_camp = L7_2
  L6_2.position = L4_2
  L6_2.effect = "animation_HeroEagle_sp3_bullet"
  L6_2.interval = 0
  L6_2.time = 4
  L6_2.z = 5
  L7_2 = 600
  L8_2 = L2_2.position
  L8_2 = L8_2[1]
  L9_2 = A1_2.position
  L9_2 = L9_2[1]
  if L8_2 > L9_2 then
    L6_2.reflection = false
    L7_2 = -600
  else
    L6_2.reflection = true
  end
  L8_2 = {}
  L9_2 = Constants
  L9_2 = L9_2.damage_type
  L9_2 = L9_2.holy
  L8_2.damage_type = L9_2
  L8_2.field = "hp"
  L8_2.source = L2_2
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2 = L9_2(L10_2)
  L8_2.amount = L9_2
  L9_2 = {}
  L10_2 = {}
  L11_2 = L7_2
  L12_2 = 0
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.velocity = L10_2
  L9_2.start_position = L4_2
  L9_2.end_position = L5_2
  L9_2.aoe = 50
  L9_2.caster = L2_2
  L9_2.damage = L8_2
  L10_2 = A0_2.def
  L10_2 = L10_2.skill
  L10_2 = L10_2.buff
  L9_2.buff = L10_2
  L10_2 = L0_1.create
  L11_2 = L2_2
  L12_2 = L6_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = override_method
  L12_2 = L10_2.take_effect_at
  L13_2 = L2_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.take_effect_at = L11_2
  L11_2 = override_method
  L12_2 = L10_2.take_effect_on
  L13_2 = L3_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.take_effect_on = L11_2
  L10_2.triggered_unit = A1_2
  L11_2 = L2_2.battle
  L12_2 = L11_2
  L11_2 = L11_2.add_area
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.search_camp_targets
  L6_2 = L2_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L7_2.is_boss = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L6_2 = 1
  L7_2 = L5_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L11_2 = A0_2
    L10_2 = A0_2.get_random_target
    L12_2 = L3_2
    L10_2, L11_2 = L10_2(L11_2, L12_2)
    if not L10_2 then
      L13_2 = A0_2
      L12_2 = A0_2.get_random_target
      L14_2 = L4_2
      L12_2, L13_2 = L12_2(L13_2, L14_2)
      L11_2 = L13_2
      L10_2 = L12_2
      if not L10_2 then
        return
      else
        L12_2 = table
        L12_2 = L12_2.remove
        L13_2 = L4_2
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
      end
    else
      L12_2 = table
      L12_2 = L12_2.remove
      L13_2 = L3_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
    L12_2 = L5_1
    L13_2 = A0_2
    L14_2 = L10_2
    L12_2(L13_2, L14_2)
  end
end

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroFrozenHeart_epic_6_Sp1_Field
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
L11_1 = L4_1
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

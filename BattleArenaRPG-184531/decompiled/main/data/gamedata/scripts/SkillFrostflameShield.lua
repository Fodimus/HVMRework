local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 0.25
L1_1 = require
L2_1 = "model.battle.area"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.config
  L4_2 = L4_2.is_summoned
  if L4_2 then
    return L3_2
  end
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L4_1(A0_2, A1_2)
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

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.take_damage
    L6_2 = A1_2.dmg_data
    L4_2(L5_2, L6_2)
    L5_2 = A2_2
    L4_2 = A2_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.BattleMage_explosion
    L6_2.def = L7_2
    L4_2(L5_2, L6_2)
  end
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  if not A0_2 then
    return
  end
  L1_2 = A0_2.unit
  L2_2 = L1_2.battle
  L4_2 = L1_2
  L3_2 = L1_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_all_targets
  L5_2 = L1_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.holy
  L6_2.damage_type = L7_2
  L6_2.field = "hp"
  L6_2.source = L1_2
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.amount = L7_2
  L7_2 = L1_2.position
  L7_2 = L7_2[2]
  L8_2 = L4_2.position
  L8_2 = L8_2[2]
  L7_2 = L7_2 + L8_2
  L7_2 = L7_2 * 0.5
  L8_2 = {}
  L9_2 = L1_2.position
  L9_2 = L9_2[1]
  L10_2 = L7_2 - 30
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = {}
  L10_2 = L4_2.position
  L10_2 = L10_2[1]
  L11_2 = L7_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = {}
  L11_2 = L1_2.opp_camp
  L10_2.affected_camp = L11_2
  L10_2.position = L8_2
  L10_2.effect = "animation_BattleMage_bullet"
  L10_2.interval = 0
  L10_2.time = 4
  L10_2.z = 5
  L11_2 = 600
  L12_2 = L1_2.position
  L12_2 = L12_2[1]
  L13_2 = L4_2.position
  L13_2 = L13_2[1]
  if L12_2 > L13_2 then
    L10_2.reflection = false
    L11_2 = -600
  else
    L10_2.reflection = true
  end
  L12_2 = {}
  L13_2 = {}
  L14_2 = L11_2
  L15_2 = 0
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.velocity = L13_2
  L12_2.start_position = L8_2
  L12_2.end_position = L9_2
  L12_2.aoe = 50
  L12_2.caster = L1_2
  L12_2.dmg_data = L6_2
  L13_2 = L1_1.create
  L14_2 = L1_2
  L15_2 = L10_2
  L16_2 = L12_2
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L14_2 = override_method
  L15_2 = L13_2.take_effect_at
  L16_2 = L4_1
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.take_effect_at = L14_2
  L14_2 = override_method
  L15_2 = L13_2.take_effect_on
  L16_2 = L5_1
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.take_effect_on = L14_2
  L13_2.triggered_unit = L4_2
  L15_2 = L2_2
  L14_2 = L2_2.add_area
  L16_2 = L13_2
  L14_2(L15_2, L16_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L6_1
  L3_2 = A1_2.source_relic
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L5_2 = L2_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L3_2.source_relic = A0_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L7_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.add_buff
  L6_2 = L3_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_BattleMage_bullet"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.BattleMage_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Shield_universal
  L3_2(L4_2, L5_2)
end

L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.apply_start_change
L13_1 = L3_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply_start_change = L11_1
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "apply"
L13_1.on_start = L8_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1

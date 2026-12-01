local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 3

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
    L7_2 = L7_2.MonsImp_sp_explosion
    L6_2.def = L7_2
    L4_2(L5_2, L6_2)
  end
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.battle
  L4_2 = L1_2
  L3_2 = L1_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L6_2 = L1_2
  L5_2 = L1_2.get_affected_camp
  L7_2 = L1_2.opp_camp
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = #L5_2
  if L6_2 == 0 then
    return
  end
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = common
    L11_2 = L11_2.is_element_in_table
    L12_2 = L10_2.def
    L12_2 = L12_2.tags
    L13_2 = "light"
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L6_2 = nil
  L7_2 = #L3_2
  if 0 < L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.get_random_target
    L9_2 = L3_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
    L4_2 = L4_2 * 2
  else
    L8_2 = A0_2
    L7_2 = A0_2.get_random_target
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
  end
  if not L6_2 then
    return
  end
  L7_2 = {}
  L8_2 = Constants
  L8_2 = L8_2.damage_type
  L8_2 = L8_2.holy
  L7_2.damage_type = L8_2
  L7_2.field = "hp"
  L7_2.source = L1_2
  L7_2.amount = L4_2
  L8_2 = L1_2.position
  L8_2 = L8_2[2]
  L9_2 = L6_2.position
  L9_2 = L9_2[2]
  L8_2 = L8_2 + L9_2
  L8_2 = L8_2 * 0.5
  L9_2 = {}
  L10_2 = L1_2.position
  L10_2 = L10_2[1]
  L11_2 = L8_2 - 30
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = {}
  L11_2 = L6_2.position
  L11_2 = L11_2[1]
  L12_2 = L8_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L11_2 = {}
  L12_2 = L1_2.opp_camp
  L11_2.affected_camp = L12_2
  L11_2.position = L9_2
  L11_2.effect = "animation_MonsImp_sp_bullet"
  L11_2.interval = 0
  L11_2.time = 4
  L11_2.z = 5
  L12_2 = 600
  L13_2 = L1_2.position
  L13_2 = L13_2[1]
  L14_2 = L6_2.position
  L14_2 = L14_2[1]
  if L13_2 > L14_2 then
    L11_2.reflection = false
    L12_2 = -600
  else
    L11_2.reflection = true
  end
  L13_2 = {}
  L14_2 = {}
  L15_2 = L12_2
  L16_2 = 0
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L13_2.velocity = L14_2
  L13_2.start_position = L9_2
  L13_2.end_position = L10_2
  L13_2.aoe = 50
  L13_2.caster = L1_2
  L13_2.dmg_data = L7_2
  L14_2 = L0_1.create
  L15_2 = L1_2
  L16_2 = L11_2
  L17_2 = L13_2
  L14_2 = L14_2(L15_2, L16_2, L17_2)
  L15_2 = override_method
  L16_2 = L14_2.take_effect_at
  L17_2 = L2_1
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.take_effect_at = L15_2
  L15_2 = override_method
  L16_2 = L14_2.take_effect_on
  L17_2 = L3_1
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.take_effect_on = L15_2
  L14_2.triggered_unit = L6_2
  L16_2 = L2_2
  L15_2 = L2_2.add_area
  L17_2 = L14_2
  L15_2(L16_2, L17_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = relic
  L3_2 = L3_2.active_in_battle
  if not L3_2 then
    L3_2 = relic
    L4_2 = L3_2
    L3_2 = L3_2.activate
    L3_2(L4_2)
    L3_2 = relic
    L3_2.trigger_counter = 1
    return
  end
  L3_2 = relic
  L3_2 = L3_2.trigger_counter
  L4_2 = L1_1
  if not (L3_2 >= L4_2) then
    L4_2 = L2_2
    L3_2 = L2_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_25
    end
  end
  do return end
  ::lbl_25::
  L3_2 = L4_1
  L4_2 = relic
  L3_2(L4_2)
  L3_2 = relic
  L4_2 = relic
  L4_2 = L4_2.trigger_counter
  L4_2 = L4_2 + 1
  L3_2.trigger_counter = L4_2
end

function L6_1(A0_2, A1_2)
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
    L6_2 = L5_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L4_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_MonsImp_sp_bullet"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.MonsImp_sp_explosion
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.apply_start_change
L12_1 = L6_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_change = L10_1
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0
L12_1.name = "activate"
L12_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.stages = L10_1

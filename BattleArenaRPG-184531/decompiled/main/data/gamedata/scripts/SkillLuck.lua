local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.self_camp
  L4_2 = A2_2.self_camp
  if L3_2 ~= L4_2 then
    L3_2 = relic
    if L3_2 then
      L3_2 = relic
      L3_2 = L3_2.active_in_battle
      if not L3_2 then
        L3_2 = relic
        L4_2 = L3_2
        L3_2 = L3_2.activate
        L3_2(L4_2)
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.handle_unit_ult_casting_event
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.handle_unit_ult_casting_event = L3_2
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.source_relic
    if L4_2 then
      L4_2 = A1_2.source_relic
      L5_2 = L4_2
      L4_2 = L4_2.do_heal
      L6_2 = A1_2.caster
      L7_2 = A1_2.heal
      L8_2 = "hp"
      L4_2(L5_2, L6_2, L7_2, L8_2)
      L4_2 = A1_2.caster
      L5_2 = L4_2
      L4_2 = L4_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.heal_plus
      L6_2.def = L7_2
      L4_2(L5_2, L6_2)
    end
  end
  return L3_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.affected_unit
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = A1_2.delegate
    L2_2 = L2_2._show_end
    if L2_2 then
      return
    else
      L2_2 = A1_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.show_end_anim
      L2_2(L3_2)
      return
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = -L5_2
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
      L8_2 = A1_2.affected_unit
      L8_2 = L8_2[L6_2]
      if not L8_2 then
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = A1_2.buff
        L10_2 = L6_2
        L11_2 = A1_2.caster
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L8_2.area = A1_2
        L9_2 = override_method
        L10_2 = L8_2.on_added
        L11_2 = L4_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_added = L9_2
        L9_2 = override_method
        L10_2 = L8_2.on_removed
        L11_2 = L5_1
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.on_removed = L9_2
        L10_2 = L6_2
        L9_2 = L6_2.add_buff
        L11_2 = L8_2
        L12_2 = A1_2.unit
        L9_2(L10_2, L11_2, L12_2)
        L9_2 = A1_2.affected_unit
        L9_2[L6_2] = L8_2
      end
    else
      L8_2 = A1_2.affected_unit
      L8_2 = L8_2[L6_2]
      if L8_2 then
        L9_2 = L6_2
        L8_2 = L6_2.remove_buff
        L10_2 = A1_2.affected_unit
        L10_2 = L10_2[L6_2]
        L8_2(L9_2, L10_2)
      end
    end
  end
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L3_2 = L1_2.opp_camp
  L3_2 = -L3_2
  L2_2.affected_camp = L3_2
  L2_2.interval = 1
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L2_2.time = L3_2
  L3_2 = common
  L3_2 = L3_2.copy
  L4_2 = L1_2.position
  L3_2 = L3_2(L4_2)
  L2_2.position = L3_2
  L2_2.effect = "TitanTree#animation_TitanTree_area"
  L2_2.effect_scale = 0.1
  L3_2 = {}
  L3_2.caster = L1_2
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L3_2.aoe = L4_2
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L3_2.buff = L4_2
  L4_2 = {}
  L3_2.affected_unit = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.heal = L4_2
  L4_2 = L1_2.opp_camp
  L4_2 = -L4_2
  L3_2.affected_camp = L4_2
  L4_2 = L0_1.create
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = {}
  L4_2.affected_units = L5_2
  L4_2.source_relic = A0_2
  L5_2 = override_method
  L6_2 = L4_2.update
  L7_2 = L7_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L5_2 = override_method
  L6_2 = L4_2.take_effect_on
  L7_2 = L3_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.take_effect_on = L5_2
  L5_2 = override_method
  L6_2 = L4_2.terminate
  L7_2 = L6_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.terminate = L5_2
  L5_2 = L1_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.add_area
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L8_1
  L4_2 = A0_2
  L3_2(L4_2)
end

function L10_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.TitanTree_area
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroHeartbreaker_heart
  L3_2(L4_2, L5_2)
end

L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.preload_resources
L14_1 = L10_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.preload_resources = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.apply_start_change
L14_1 = L2_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.apply_start_change = L12_1
L11_1 = relic
L12_1 = {}
L13_1 = {}
L13_1.time = 0.5
L13_1.name = "wait"
L14_1 = {}
L14_1.time = 0
L14_1.name = "activate"
L14_1.on_start = L9_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.stages = L12_1

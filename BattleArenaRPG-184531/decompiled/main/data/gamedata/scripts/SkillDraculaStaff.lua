local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 6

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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L5_2 = L1_1
    L4_2 = L4_2[L5_2]
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = L4_2
    L7_2 = A2_2
    L8_2 = A1_2.caster
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_buff
    L8_2 = L5_2
    L9_2 = A1_2.caster
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L4_1(A0_2)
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
    L6_2 = A0_2.search_all_targets
    L8_2 = L1_2.opp_camp
    L9_2 = {}
    L9_2.enchanted = true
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
    L9_2.effect = "animation_MonsImp_sp_bullet"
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
    L12_2 = L0_1.create
    L13_2 = L1_2
    L14_2 = L9_2
    L15_2 = L11_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = override_method
    L14_2 = L12_2.take_effect_at
    L15_2 = L2_1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.take_effect_at = L13_2
    L13_2 = override_method
    L14_2 = L12_2.take_effect_on
    L15_2 = L3_1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.take_effect_on = L13_2
    L12_2.triggered_unit = L4_2
    L14_2 = L2_2
    L13_2 = L2_2.add_area
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = relic
    L4_2 = L4_2.triggered_counter
    L5_2 = relic
    L6_2 = L5_2
    L5_2 = L5_2.get_arg0
    L5_2 = L5_2(L6_2)
    if L4_2 >= L5_2 then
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
        goto lbl_32
      end
    end
    L5_2 = Buff
    L6_2 = A2_2
    L7_2 = A1_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L5_2
    ::lbl_32::
    L6_2 = L4_2
    L5_2 = L4_2.has_negative_controll_effect
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = relic
      L6_2 = L6_2.control_effects
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    end
    L5_2 = true
    return L5_2
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = {}
    A1_2.control_effects = L3_2
    A1_2.triggered_counter = 0
    L3_2 = override_method
    L4_2 = L2_2.add_buff
    L5_2 = L5_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A1_2.triggered_counter
    L6_2 = A1_2
    L5_2 = A1_2.get_arg0
    L5_2 = L5_2(L6_2)
    if not (L4_2 >= L5_2) then
      goto lbl_17
    end
  end
  A1_2.update_all_time = false
  do return end
  ::lbl_17::
  L4_2 = A1_2.active_in_battle
  if L4_2 then
    L4_2 = A1_2.control_effects
    L4_2 = #L4_2
    L5_2 = 1
    L6_2 = -1
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = A1_2.triggered_counter
      L10_2 = A1_2
      L9_2 = A1_2.get_arg0
      L9_2 = L9_2(L10_2)
      if L8_2 < L9_2 then
        L9_2 = L3_2
        L8_2 = L3_2.remove_buff
        L10_2 = A1_2.control_effects
        L10_2 = L10_2[L7_2]
        L8_2(L9_2, L10_2)
        L8_2 = L4_1
        L9_2 = A1_2
        L8_2(L9_2)
        L8_2 = table
        L8_2 = L8_2.remove
        L9_2 = A1_2.control_effects
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
        L8_2 = A1_2.triggered_counter
        L8_2 = L8_2 + 1
        A1_2.triggered_counter = L8_2
      else
        return
      end
    end
  end
  L4_2 = A1_2.control_effects
  L4_2 = L4_2[1]
  if L4_2 then
    L4_2 = A1_2.active_in_battle
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.activate
      L4_2(L5_2)
      L4_2 = A1_2.active_in_battle
      if L4_2 then
        A1_2.triggered_counter = 1
      end
    end
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.control_effects
  L3_2 = L3_2[1]
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.remove_buff
    L5_2 = A0_2.control_effects
    L5_2 = L5_2[1]
    L3_2(L4_2, L5_2)
    L3_2 = table
    L3_2 = L3_2.remove
    L4_2 = A0_2.control_effects
    L5_2 = 1
    L3_2(L4_2, L5_2)
    L3_2 = L4_1
    L4_2 = A0_2
    L3_2(L4_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_MonsImp_sp_bullet"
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
L12_1 = L12_1.update
L13_1 = L7_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.update = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.apply_start_change
L13_1 = L6_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply_start_change = L11_1
L10_1 = relic
L10_1.update_all_time = true
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "activate"
L13_1.on_start = L8_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1

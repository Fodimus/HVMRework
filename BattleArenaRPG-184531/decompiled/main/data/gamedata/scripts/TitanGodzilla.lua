local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = 35

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 2
  L3_2 = -10
  L4_2 = A1_2.buff_def
  L4_2 = L4_2.HEALTH_SUPPLY
  L4_2 = L4_2 * L3_2
  L4_2 = L4_2 * L2_2
  return L4_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = {}
  A1_2.hs_targets = L4_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A1_2.hs_targets
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.remove_buff
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L5_2 = A0_2
  L4_2 = A0_2.get_element_coeff
  L6_2 = A0_2.unit
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2 * L4_2
  L3_2 = L5_2 * A2_2
  L6_2 = A1_2
  L5_2 = A1_2.take_damage
  L7_2 = {}
  L7_2.amount = L3_2
  L8_2 = Constants
  L8_2 = L8_2.damage_type
  L8_2 = L8_2.holy
  L7_2.damage_type = L8_2
  L7_2.field = "mp"
  L8_2 = A0_2.unit
  L7_2.source = L8_2
  L5_2(L6_2, L7_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A1_2.attack_counter
  if L4_2 == 1 then
    L4_2 = A1_2.unit
    L5_2 = L4_2.support_skills
    L5_2 = L5_2.TitanGodzilla_ult_support
    L7_2 = A1_2
    L6_2 = A1_2.base_take_effect_on
    L8_2 = A1_2.target
    L9_2 = A3_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      L7_2 = L4_1
      L8_2 = A1_2
      L9_2 = A1_2.target
      L10_2 = 1
      L7_2(L8_2, L9_2, L10_2)
      if L5_2 then
        L7_2 = common
        L7_2 = L7_2.wraptable
        L8_2 = assert
        L9_2 = Defs
        L9_2 = L9_2.buffs
        L9_2 = L9_2.by_id
        L10_2 = L0_1
        L9_2 = L9_2[L10_2]
        L8_2 = L8_2(L9_2)
        L9_2 = {}
        L9_2.time = 999
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = L7_2
        L10_2 = A1_2.target
        L11_2 = L4_2
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L9_2 = A1_2.target
        L10_2 = L9_2
        L9_2 = L9_2.add_buff
        L11_2 = L8_2
        L12_2 = L4_2
        L9_2(L10_2, L11_2, L12_2)
        L9_2 = A1_2.hs_targets
        L10_2 = A1_2.target
        L9_2[L8_2] = L10_2
      end
    end
    if not A2_2 then
      L7_2 = A1_2.target
      if L7_2 then
        L7_2 = A1_2.target
        A2_2 = L7_2.position
      end
    end
    if not A2_2 then
      return
    end
    L7_2 = A1_2.buff_def
    L7_2 = L7_2.HEALTH_SUPPLY
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[2]
    L7_2 = L7_2 * L8_2
    L7_2 = L7_2 * 0.01
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = assert
    L10_2 = A1_2.buff_def
    L9_2 = L9_2(L10_2)
    L10_2 = {}
    L10_2.HEALTH_SUPPLY = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L4_2
    L9_2 = L4_2.get_affected_camp
    L11_2 = L4_2.opp_camp
    L12_2 = {}
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = ipairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = Engine
      L15_2 = L15_2.calc_distance_linear
      L16_2 = L14_2.position
      L17_2 = A2_2
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = A1_2.def
      L16_2 = L16_2.aoe_radius
      if L15_2 <= L16_2 then
        L16_2 = A1_2.target
        if L14_2 ~= L16_2 then
          L16_2 = Buff
          L16_2 = L16_2.create
          L17_2 = L8_2
          L18_2 = L14_2
          L19_2 = L4_2
          L16_2 = L16_2(L17_2, L18_2, L19_2)
          L18_2 = L14_2
          L17_2 = L14_2.add_buff
          L19_2 = L16_2
          L20_2 = L4_2
          L17_2(L18_2, L19_2, L20_2)
          L17_2 = A1_2.hs_targets
          if L17_2 then
            L17_2 = A1_2.hs_targets
            L17_2[L16_2] = L14_2
          end
          L17_2 = L4_1
          L18_2 = A1_2
          L19_2 = A1_2.target
          L20_2 = A1_2.def
          L20_2 = L20_2.script_args
          L20_2 = L20_2[2]
          L20_2 = L20_2 * 0.01
          L17_2(L18_2, L19_2, L20_2)
        end
      end
    end
  else
    L4_2 = pairs
    L5_2 = A1_2.hs_targets
    if not L5_2 then
      L5_2 = {}
    end
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = L8_2
      L9_2 = L8_2.remove_buff
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    end
    L4_2 = {}
    A1_2.hs_targets = L4_2
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hs_targets
  L4_2[L3_2] = A2_2
  return L3_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.used_passive_in_battle
  if L2_2 then
    A1_2.need_use_passive = true
    A1_2.used_passive_in_battle = nil
  end
  L2_2 = A1_2.skills
  L2_2 = L2_2.TitanGodzilla_atk
  L3_2 = A1_2.support_skills
  L3_2 = L3_2.TitanGodzilla_atk_support
  if L2_2 then
    if L3_2 then
      L5_2 = L3_2
      L4_2 = L3_2.build_phase_list
      L6_2 = A1_2.def
      L6_2 = L6_2.skelet
      L4_2(L5_2, L6_2)
      L4_2 = common
      L4_2 = L4_2.wraptable
      L5_2 = assert
      L6_2 = L2_2.def
      L5_2 = L5_2(L6_2)
      L6_2 = {}
      L7_2 = L3_2.def
      L7_2 = L7_2.track_type
      L6_2.track_type = L7_2
      L7_2 = L3_2.def
      L7_2 = L7_2.chain_effect
      L6_2.chain_effect = L7_2
      L7_2 = L3_2.def
      L7_2 = L7_2.chain_gap
      L6_2.chain_gap = L7_2
      L7_2 = L3_2.def
      L7_2 = L7_2.chain_jumps
      L6_2.chain_jumps = L7_2
      L7_2 = L3_2.def
      L7_2 = L7_2.actions
      L6_2.actions = L7_2
      L4_2 = L4_2(L5_2, L6_2)
      L2_2.def = L4_2
      L4_2 = L3_2.phase_list
      L2_2.phase_list = L4_2
    else
      L4_2 = common
      L4_2 = L4_2.wraptable
      L5_2 = L2_2.def
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.TitanGodzilla_atk
      L6_2.impact_effect = L7_2
      L6_2.impact_effect_name = "TitanGodzilla_atk"
      L4_2 = L4_2(L5_2, L6_2)
      L2_2.def = L4_2
    end
  end
  L4_2 = A1_2.skills
  L4_2 = L4_2.TitanGodzilla_ult
  L5_2 = A1_2.support_skills
  L5_2 = L5_2.TitanGodzilla_ult_support
  if L4_2 and L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = assert
    L8_2 = L4_2.buff_def
    L7_2 = L7_2(L8_2)
    L8_2 = {}
    L9_2 = L4_2.buff_def
    L9_2 = L9_2.HEALTH_SUPPLY
    L10_2 = L5_2.def
    L10_2 = L10_2.base_value
    L9_2 = L9_2 + L10_2
    L8_2.HEALTH_SUPPLY = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.buff_def = L6_2
    L6_2 = common
    L6_2 = L6_2.copy
    L7_2 = L4_2.def
    L7_2 = L7_2.script_args
    L6_2 = L6_2(L7_2)
    L7_2 = L6_2[1]
    L8_2 = L5_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L7_2 = L7_2 + L8_2
    L6_2[1] = L7_2
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = assert
    L9_2 = L4_2.def
    L8_2 = L8_2(L9_2)
    L9_2 = {}
    L9_2.script_args = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L4_2.def = L7_2
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_use_passive
  if L3_2 then
    A1_2.need_use_passive = nil
    L3_2 = A1_2.skills
    L3_2 = L3_2.TitanGodzilla_pasv1
    L5_2 = L3_2
    L4_2 = L3_2.select_target
    L6_2 = nil
    L4_2(L5_2, L6_2)
    L4_2 = L3_2.target
    if L4_2 then
      L6_2 = L4_2
      L5_2 = L4_2.is_alive
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = A1_2.delegate
        if L5_2 then
          L5_2 = A1_2.delegate
          L6_2 = L5_2
          L5_2 = L5_2.show_skill
          L7_2 = L3_2.def
          L7_2 = L7_2.id
          L8_2 = nil
          L5_2(L6_2, L7_2, L8_2)
        end
        L6_2 = L3_2
        L5_2 = L3_2.take_effect_on
        L7_2 = L4_2
        L8_2 = A1_2
        L5_2(L6_2, L7_2, L8_2)
      end
    end
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.unit
  L4_2 = nil
  L6_2 = L3_2
  L5_2 = L3_2.get_affected_camp
  L7_2 = L3_2.self_camp
  L8_2 = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = common
  L6_2 = L6_2.filter
  L7_2 = L5_2
  
  function L8_2(A0_3)
    local L1_3
    L1_3 = L3_2
    L1_3 = A0_3 ~= L1_3
    return L1_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = L5_2[1]
  if L6_2 then
    L6_2 = L3_2.battle
    L6_2 = L6_2.rand
    L7_2 = L6_2
    L6_2 = L6_2.random_element
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2 = L6_2
  else
    L4_2 = L3_2
  end
  A1_2.target = L4_2
  L6_2 = A1_2.target
  return L6_2
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = 0
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.TitanGodzilla_atk
  if not L3_2 then
    return L2_2
  end
  L5_2 = L3_2
  L4_2 = L3_2.gs_by_damage_type
  L4_2 = L4_2(L5_2)
  L2_2 = L4_2
  L5_2 = A1_2
  L4_2 = A1_2.calc_track_multiplier
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2 - 1
  L2_2 = L2_2 * L4_2
  return L2_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 2
  L3_2 = -10
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L4_2 = L4_2 * L3_2
  L4_2 = L4_2 * L2_2
  L5_2 = 100
  L6_2 = 10 * L2_2
  L6_2 = L6_2 - 1
  L6_2 = L6_2 * 0.04
  L2_2 = 1 + L6_2
  L6_2 = A1_2.level
  L6_2 = L6_2 * L5_2
  L6_2 = L6_2 * L2_2
  L4_2 = L4_2 + L6_2
  return L4_2
end

L13_1 = titan
L14_1 = override_method
L15_1 = titan
L15_1 = L15_1.reset
L16_1 = L7_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.reset = L14_1
L13_1 = titan
L13_1 = L13_1.skills
L13_1 = L13_1.TitanGodzilla_ult
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.take_effect_at
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_at = L14_1
  L14_1 = override_method
  L15_1 = L13_1.create_buff
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.create_buff = L14_1
  L14_1 = override_method
  L15_1 = L13_1.start
  L16_1 = L2_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.start = L14_1
  L14_1 = override_method
  L15_1 = L13_1.finish
  L16_1 = L3_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.finish = L14_1
  L14_1 = override_method
  L15_1 = L13_1.gs_by_buff
  L16_1 = L1_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.gs_by_buff = L14_1
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_buff
  L16_1 = L0_1
  L14_1(L15_1, L16_1)
end
L14_1 = titan
L14_1 = L14_1.skills
L14_1 = L14_1.TitanGodzilla_pasv1
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.select_target
  L17_1 = L9_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.select_target = L15_1
  L15_1 = titan
  L15_1.used_passive_in_battle = true
  L15_1 = titan
  L16_1 = override_method
  L17_1 = titan
  L17_1 = L17_1.update
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.update = L16_1
  L15_1 = override_method
  L16_1 = L14_1.calc_events_multiplier
  L17_1 = L10_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.calc_events_multiplier = L15_1
end
L15_1 = titan
L15_1 = L15_1.support_skills
L15_1 = L15_1.TitanGodzilla_atk_support
if L15_1 then
  L16_1 = override_method
  L17_1 = L15_1.calc_support_gs
  L18_1 = L11_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.calc_support_gs = L16_1
end
L16_1 = titan
L16_1 = L16_1.support_skills
L16_1 = L16_1.TitanGodzilla_ult_support
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.gs_by_buff
  L19_1 = L12_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.gs_by_buff = L17_1
end

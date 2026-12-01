local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = {}
L1_1 = {}
L1_1.sp3_goal = "HeroCrowbar_sp3_goal"
L1_1.sp1_goal = "HeroCrowbar_sp1_goal"
L0_1.HeroCrowbar = L1_1
L1_1 = {}
L1_1.sp3_goal = "HeroCrowbar_epic_1_sp3_goal"
L1_1.sp1_goal = "HeroCrowbar_epic_1_sp1_goal"
L0_1.HeroCrowbar_epic_1 = L1_1
L1_1 = {}
L1_1.sp3_goal = "HeroCrowbar_sp3_goal"
L1_1.sp1_goal = "HeroCrowbar_sp1_goal"
L0_1.HeroCrowbar_heroic_1 = L1_1
L1_1 = {}
L1_1.sp3_goal = "HeroCrowbar_epic_2_sp3_goal"
L1_1.sp1_goal = "HeroCrowbar_sp1_goal"
L0_1.HeroCrowbar_epic_2 = L1_1
L1_1 = {}
L1_1.sp3_goal = "HeroCrowbar_epic_1_sp3_goal"
L1_1.sp1_goal = "HeroCrowbar_heroic_2_sp1_goal"
L0_1.HeroCrowbar_heroic_2 = L1_1
L1_1 = {}
L1_1.sp3_goal = "HeroCrowbar_epic_2_sp3_goal"
L1_1.sp1_goal = "HeroCrowbar_sp1_goal"
L0_1.HeroCrowbar_epic_3 = L1_1
L1_1 = {}
L1_1.sp3_goal = "HeroCrowbar_epic_4_sp3_goal"
L1_1.sp1_goal = "HeroCrowbar_epic_4_sp1_goal"
L0_1.HeroCrowbar_epic_4 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroCrowbar_atk3
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroCrowbar_ult
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp3_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = 5
  return L2_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L6_2 = A1_2
  L5_2 = A1_2.affected_camp
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L8_2 = A1_2
    L7_2 = A1_2.take_effect_on
    L9_2 = L6_2
    L10_2 = A1_2.unit
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L10_2 = L6_2
      L9_2 = L6_2.is_alive
      L9_2 = L9_2(L10_2)
      if not L9_2 then
        A1_2.need_phis_ult = true
      end
    end
  end
  L3_2 = A1_2.need_phis_ult
  if L3_2 then
    L3_2 = A1_2.def
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2
    L6_2 = {}
    L7_2 = Constants
    L7_2 = L7_2.damage_type
    L7_2 = L7_2.phisical
    L6_2.damage_type = L7_2
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L6_2.base_value = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    A1_2.def = L4_2
    L4_2 = A1_2.unit
    L4_2 = L4_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.foreach_alive_unit
    L7_2 = A1_2
    L6_2 = A1_2.affected_camp
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    for L7_2 in L4_2, L5_2, L6_2 do
      L9_2 = A1_2
      L8_2 = A1_2.take_effect_on
      L10_2 = L7_2
      L11_2 = A1_2.unit
      L8_2(L9_2, L10_2, L11_2)
    end
    A1_2.def = L3_2
    A1_2.need_phis_ult = false
  end
end

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.buff_def
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = L3_2
  L6_2 = {}
  L7_2 = A2_2.attribs
  L7_2 = L7_2.MAGIC_STRENGTH
  L7_2 = -L7_2
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L7_2 = L7_2 * L8_2
  L6_2.MAGIC_STRENGTH = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Buff
  L6_2 = L4_2
  L7_2 = A2_2
  L8_2 = A1_2.unit
  return L5_2(L6_2, L7_2, L8_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = -65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  else
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A1_2.position
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = #L3_2
  if L4_2 < 1 then
    return
  end
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 > L5_2 then
    L6_2 = L2_2.battle
    L6_2 = L6_2.rand
    L7_2 = 1
    L8_2 = L5_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L12_2 = L6_2
      L11_2 = L6_2.random
      L13_2 = 1
      L14_2 = #L3_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = L3_2[L11_2]
      A1_2.target = L12_2
      L12_2 = A0_2
      L13_2 = A1_2
      L12_2(L13_2)
      L12_2 = table
      L12_2 = L12_2.remove
      L13_2 = L3_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  else
    L6_2 = ipairs
    L7_2 = L3_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      A1_2.target = L10_2
      L11_2 = A0_2
      L12_2 = A1_2
      L11_2(L12_2)
    end
    L5_2 = L5_2 - L4_2
    L6_2 = L2_2.battle
    L6_2 = L6_2.rand
    L7_2 = 1
    L8_2 = L5_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L12_2 = L6_2
      L11_2 = L6_2.random
      L13_2 = 1
      L14_2 = #L3_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = L3_2[L11_2]
      A1_2.target = L12_2
      L12_2 = A0_2
      L13_2 = A1_2
      L12_2(L13_2)
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.pasv_triggered = nil
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.pasv_triggered
  if not L3_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.HeroCrowbar_pasv
    if L3_2 then
      L4_2 = A1_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.foreach_alive_unit
      L6_2 = A1_2.opp_camp
      L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
      for L7_2 in L4_2, L5_2, L6_2 do
        L9_2 = L3_2
        L8_2 = L3_2.take_effect_on
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
      end
    end
    A1_2.pasv_triggered = true
  end
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroCrowbar_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.plus_mul
    L8_2 = A1_2.unit
    L8_2 = L8_2.attribs
    L9_2 = L6_2.def
    L9_2 = L9_2.plus_attr
    L8_2 = L8_2[L9_2]
    if not L8_2 then
      L8_2 = 0
    end
    L9_2 = A1_2.need_phis_ult
    if L9_2 then
      L9_2 = L6_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      if L9_2 then
        goto lbl_31
      end
    end
    L9_2 = L6_2.def
    L9_2 = L9_2.base_value
    ::lbl_31::
    L10_2 = L7_2 * L8_2
    L10_2 = L10_2 + L9_2
    L4_2 = L4_2 + L10_2
    L11_2 = A3_2.def
    L11_2 = L11_2.role
    L12_2 = Constants
    L12_2 = L12_2.unit_role
    L12_2 = L12_2.doctor
    if L11_2 == L12_2 then
      L11_2 = L6_2.def
      L11_2 = L11_2.script_args
      L11_2 = L11_2[2]
      L4_2 = L4_2 * L11_2
    end
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.reset
L15_1 = L1_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.reset = L13_1
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroCrowbar_ult
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L0_1[L16_1]
  L16_1 = L16_1.sp1_goal
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.calc_events_multiplier
  L15_1 = L2_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.calc_events_multiplier = L13_1
  L13_1 = override_method
  L14_1 = L12_1.take_effect_at
  L15_1 = L3_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_at = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroCrowbar_atk2
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.calc_events_multiplier
  L16_1 = L4_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.calc_events_multiplier = L14_1
  L14_1 = override_method
  L15_1 = L13_1.create_buff
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.create_buff = L14_1
  L14_1 = override_method
  L15_1 = L13_1.take_effect_at
  L16_1 = L7_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_at = L14_1
  L14_1 = override_method
  L15_1 = L13_1.select_target
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.select_target = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroCrowbar_atk3
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L18_1 = hero
  L18_1 = L18_1.def
  L18_1 = L18_1.skelet
  L18_1 = L0_1[L18_1]
  L18_1 = L18_1.sp3_goal
  L17_1 = L17_1[L18_1]
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.do_attack
  L17_1 = L8_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.do_attack = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroCrowbar_pasv
if L15_1 then
  L16_1 = hero
  L17_1 = override_method
  L18_1 = hero
  L18_1 = L18_1.update
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.update = L17_1
  L16_1 = hero
  L17_1 = override_method
  L18_1 = hero
  L18_1 = L18_1.reset
  L19_1 = L9_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.reset = L17_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroCrowbar_pasv2
if L16_1 then
  L17_1 = override_method
  L18_1 = L12_1.power
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L12_1.power = L17_1
end

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_goal = "HeroGraverobber_sp1_goal"
L1_1.sp2_goal = "HeroKerrigan_epic_2_Sp2_Explosion"
L0_1.HeroGraverobber = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroGraverobber_epic_1_sp1_goal"
L1_1.sp2_goal = "HeroKerrigan_Sp2_Explosion"
L0_1.HeroGraverobber_epic_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroGraverobber_epic_2_sp1_goal"
L1_1.sp2_goal = "HeroKerrigan_epic_2_Sp2_Explosion"
L0_1.HeroGraverobber_epic_2 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroGraverobber_epic_1_sp1_goal"
L1_1.sp2_goal = "HeroKerrigan_epic_2_Sp2_Explosion"
L0_1.HeroGraverobber_epic_3 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroGraverobber_epic_4_sp1_goal"
L1_1.sp2_goal = "HeroKerrigan_Sp2_Explosion"
L0_1.HeroGraverobber_epic_4 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroGraverobber_heroic_1_sp1_goal"
L1_1.sp2_goal = "HeroKerrigan_epic_2_Sp2_Explosion"
L0_1.HeroGraverobber_heroic_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroGraverobber_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroGraverobber_atk2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2.impact_effect_name = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp2_goal
    L7_2.impact_effect_name = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp2_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroGraverobber_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = A3_2.def
  L7_2 = L7_2.role
  L8_2 = Constants
  L8_2 = L8_2.unit_role
  L8_2 = L8_2.tank
  if L7_2 == L8_2 then
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    if L7_2 then
      goto lbl_27
    end
  end
  L7_2 = 1
  ::lbl_27::
  L8_2 = L4_2 * L7_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if A2_2 then
    L4_2 = A2_2.direction
    L5_2 = A1_2.unit
    L5_2 = L5_2.direction
  end
  L4_2 = L4_2 == L5_2 or L4_2
  A1_2.need_effect_reflection = L4_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroGraverobber_pasv2
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.create_buff
      L9_2 = A2_2
      L7_2 = L7_2(L8_2, L9_2)
      L9_2 = A2_2
      L8_2 = A2_2.add_buff
      L10_2 = L7_2
      L11_2 = A1_2.unit
      L8_2(L9_2, L10_2, L11_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L4_1(A0_2, A1_2)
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

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L4_2 = L4_2.rand
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L6_2 = A1_2.affected_list
  L6_2 = #L6_2
  if L6_2 < 1 then
    return
  end
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = L5_2
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L5_2 = L7_2
  L7_2 = 1
  L8_2 = L5_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = L4_2
    L11_2 = L4_2.random
    L13_2 = 1
    L14_2 = A1_2.affected_list
    L14_2 = #L14_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = A1_2.affected_list
    L12_2 = L12_2[L11_2]
    L13_2 = Defs
    L13_2 = L13_2.buffs
    L13_2 = L13_2.by_id
    L14_2 = A1_2.def
    L14_2 = L14_2.script_args
    L14_2 = L14_2[2]
    L13_2 = L13_2[L14_2]
    L14_2 = Buff
    L14_2 = L14_2.check_add_buff
    L15_2 = A1_2.unit
    L15_2 = L15_2.battle
    L15_2 = L15_2.rand
    L16_2 = L13_2
    L17_2 = A1_2.level
    L18_2 = L12_2
    L14_2, L15_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    if L14_2 then
      L16_2 = Buff
      L16_2 = L16_2.create
      L17_2 = L13_2
      L18_2 = L12_2
      L19_2 = A1_2.unit
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L18_2 = L12_2
      L17_2 = L12_2.add_buff
      L19_2 = L16_2
      L20_2 = A1_2.unit
      L17_2(L18_2, L19_2, L20_2)
    end
    L16_2 = table
    L16_2 = L16_2.remove
    L17_2 = A1_2.affected_list
    L18_2 = L11_2
    L16_2(L17_2, L18_2)
  end
  L7_2 = {}
  A1_2.affected_list = L7_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A1_2.affected_list
    L8_2 = A2_2
    L6_2(L7_2, L8_2)
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroGraverobber_pasv
    if L6_2 then
      L7_2 = common
      L7_2 = L7_2.is_element_in_table
      L8_2 = A2_2.def
      L8_2 = L8_2.tags
      L9_2 = "unholy"
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.take_effect_on
        L9_2 = A2_2
        L10_2 = A1_2.unit
        L7_2(L8_2, L9_2, L10_2)
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroGraverobber_pasv
    if L6_2 then
      L7_2 = common
      L7_2 = L7_2.is_element_in_table
      L8_2 = A2_2.def
      L8_2 = L8_2.tags
      L9_2 = "unholy"
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.take_effect_on
        L9_2 = A2_2
        L10_2 = A1_2.unit
        L7_2(L8_2, L9_2, L10_2)
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L8_1 = hero
L9_1 = override_method
L10_1 = hero
L10_1 = L10_1.reset
L11_1 = L1_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.reset = L9_1
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroGraverobber_ult
if L8_1 then
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_effect
  L11_1 = Defs
  L11_1 = L11_1.effects
  L11_1 = L11_1.by_name
  L12_1 = hero
  L12_1 = L12_1.def
  L12_1 = L12_1.skelet
  L12_1 = L0_1[L12_1]
  L12_1 = L12_1.sp1_goal
  L11_1 = L11_1[L12_1]
  L9_1(L10_1, L11_1)
  L9_1 = override_method
  L10_1 = L8_1.power
  L11_1 = L2_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.power = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroGraverobber_atk2
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_effect
  L12_1 = Defs
  L12_1 = L12_1.effects
  L12_1 = L12_1.by_name
  L13_1 = hero
  L13_1 = L13_1.def
  L13_1 = L13_1.skelet
  L13_1 = L0_1[L13_1]
  L13_1 = L13_1.sp2_goal
  L12_1 = L12_1[L13_1]
  L10_1(L11_1, L12_1)
  L10_1 = override_method
  L11_1 = L9_1.do_attack
  L12_1 = L4_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.do_attack = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroGraverobber_atk3
if L10_1 then
  L11_1 = {}
  L10_1.affected_list = L11_1
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L6_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
  L11_1 = override_method
  L12_1 = L10_1.take_effect_at
  L13_1 = L5_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_at = L11_1
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroGraverobber_pasv2
if L11_1 then
  L12_1 = override_method
  L13_1 = L9_1.take_effect_on
  L14_1 = L7_1
  L12_1 = L12_1(L13_1, L14_1)
  L9_1.take_effect_on = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroGraverobber_pasv2
if L12_1 then
  L13_1 = override_method
  L14_1 = L8_1.power
  L15_1 = L2_1
  L13_1 = L13_1(L14_1, L15_1)
  L8_1.power = L13_1
  L13_1 = override_method
  L14_1 = L8_1.take_effect_on
  L15_1 = L3_1
  L13_1 = L13_1(L14_1, L15_1)
  L8_1.take_effect_on = L13_1
end

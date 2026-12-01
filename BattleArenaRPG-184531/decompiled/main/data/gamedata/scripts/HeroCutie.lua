local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 657
L1_1 = {}
L2_1 = {}
L2_1.sp2_goal = "HeroCutie_sp2_goal"
L1_1.HeroCutie = L2_1
L2_1 = {}
L2_1.sp2_goal = "HeroCutie_epic_1_sp2_goal"
L1_1.HeroCutie_epic_1 = L2_1
L2_1 = {}
L2_1.sp2_goal = "HeroCutie_sp2_goal"
L1_1.HeroCutie_epic_2 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroCutie_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.sp2_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L1_1[L2_2]
    L7_2 = L7_2.sp2_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroCutie_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.unit
    L6_2 = A2_2
    L5_2 = A2_2.take_damage
    L7_2 = {}
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L7_2.amount = L8_2
    L8_2 = Constants
    L8_2 = L8_2.damage_type
    L8_2 = L8_2.holy
    L7_2.damage_type = L8_2
    L7_2.field = "mp"
    L8_2 = A1_2.unit
    L7_2.source = L8_2
    L5_2(L6_2, L7_2)
    L5_2 = A1_2.unit
    L5_2 = L5_2.skills
    L5_2 = L5_2.HeroCutie_pasv2
    if L5_2 then
      L6_2 = Defs
      L6_2 = L6_2.buffs
      L6_2 = L6_2.by_id
      L7_2 = L0_1
      L6_2 = L6_2[L7_2]
      L7_2 = Buff
      L7_2 = L7_2.create
      L8_2 = L6_2
      L9_2 = A2_2
      L10_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = A2_2
      L8_2 = A2_2.add_buff
      L10_2 = L7_2
      L11_2 = L4_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L3_2
    L5_2 = L3_2.take_heal
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L8_2 = "hp"
    L9_2 = L3_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
end

L6_1 = hero
L7_1 = override_method
L8_1 = hero
L8_1 = L8_1.reset
L9_1 = L2_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.reset = L7_1
L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.HeroCutie_ult
L7_1 = override_method
L8_1 = L6_1.take_effect_on
L9_1 = L4_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.take_effect_on = L7_1
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroCutie_atk2
if L7_1 then
  L9_1 = L7_1
  L8_1 = L7_1.register_additional_effect
  L10_1 = Defs
  L10_1 = L10_1.effects
  L10_1 = L10_1.by_name
  L11_1 = hero
  L11_1 = L11_1.def
  L11_1 = L11_1.skelet
  L11_1 = L1_1[L11_1]
  L11_1 = L11_1.sp2_goal
  L10_1 = L10_1[L11_1]
  L8_1(L9_1, L10_1)
  L8_1 = override_method
  L9_1 = L7_1.take_effect_on
  L10_1 = L5_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_on = L8_1
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroCutie_pasv2
if L6_1 and L8_1 then
  L10_1 = L6_1
  L9_1 = L6_1.register_additional_buff
  L11_1 = L0_1
  L9_1(L10_1, L11_1)
  L9_1 = override_method
  L10_1 = L6_1.power
  L11_1 = L3_1
  L9_1 = L9_1(L10_1, L11_1)
  L6_1.power = L9_1
end

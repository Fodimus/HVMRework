local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)
L1_1 = 4010
L2_1 = {}
L3_1 = {}
L3_1.sp1_goal = "HeroRoke_ult"
L2_1.HeroRoke = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroRoke_ult"
L2_1.HeroRoke_epic_1 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroRoke_epic_2_ult"
L2_1.HeroRoke_epic_2 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroRoke_epic_3_ult"
L2_1.HeroRoke_epic_3 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroRoke_epic_2_ult"
L2_1.HeroRoke_epic_4 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroRoke_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroRoke_atk
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroRoke_pasv
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.buff_def
    L8_2 = {}
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2.effect_name = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L2_1[L2_2]
    L10_2 = L10_2.sp1_goal
    L9_2 = L9_2[L10_2]
    L8_2.effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.buff_def = L6_2
  end
  if L4_2 and L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
    L8_2.aoe_origin = "target"
    L8_2.aoe_form = "circle"
    L9_2 = L5_2.def
    L9_2 = L9_2.aoe_radius
    L8_2.aoe_radius = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
    L7_2 = L4_2
    L6_2 = L4_2.set_aoe_shape_function
    L6_2(L7_2)
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroRoke_pasv
  L7_2 = L6_2.def
  L7_2 = L7_2.base_value
  L4_2 = L4_2 + L7_2
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroRoke_pasv2
  L4_2 = A1_2.buff_def
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = L4_2
  L7_2 = {}
  L8_2 = A1_2.buff_def
  L8_2 = L8_2.HEALTH_SUPPLY
  L9_2 = L3_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[1]
  L8_2 = L8_2 + L9_2
  L7_2.HEALTH_SUPPLY = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.buff_def = L5_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.buff_def = L4_2
  return L5_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.unit
      L4_2 = L4_2.skills
      L4_2 = L4_2.HeroRoke_pasv2
      L5_2 = common
      L5_2 = L5_2.wraptable
      L6_2 = Defs
      L6_2 = L6_2.buffs
      L6_2 = L6_2.by_id
      L7_2 = L1_1
      L6_2 = L6_2[L7_2]
      L7_2 = {}
      L8_2 = L4_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[2]
      L7_2.time = L8_2
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L0_1.create
      L7_2 = L5_2
      L8_2 = A2_2
      L9_2 = A1_2.unit
      L10_2 = A2_2.direction
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      L8_2 = A2_2
      L7_2 = A2_2.add_buff
      L9_2 = L6_2
      L10_2 = A1_2.unit
      L7_2(L8_2, L9_2, L10_2)
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[6]
  L3_2 = 1 * L2_2
  return L3_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = -10
  L5_2 = L3_2 < 0 and L5_2
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroRoke_ult
  L7_2 = 5
  if L6_2 then
    L8_2 = L6_2.buff_def
    L7_2 = L8_2.time
  end
  L5_2 = L5_2 * L7_2
  L2_2 = L2_2 + L5_2
  return L2_2
end

L9_1 = hero
L10_1 = override_method
L11_1 = hero
L11_1 = L11_1.reset
L12_1 = L3_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.reset = L10_1
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroRoke_ult
L11_1 = L9_1
L10_1 = L9_1.register_additional_effect
L12_1 = Defs
L12_1 = L12_1.effects
L12_1 = L12_1.by_name
L13_1 = hero
L13_1 = L13_1.def
L13_1 = L13_1.skelet
L13_1 = L2_1[L13_1]
L13_1 = L13_1.sp1_goal
L12_1 = L12_1[L13_1]
L10_1(L11_1, L12_1)
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroRoke_pasv2
if L9_1 and L10_1 then
  L12_1 = L9_1
  L11_1 = L9_1.register_additional_buff
  L13_1 = L1_1
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L9_1.create_buff
  L13_1 = L5_1
  L11_1 = L11_1(L12_1, L13_1)
  L9_1.create_buff = L11_1
  L11_1 = override_method
  L12_1 = L9_1.take_effect_on
  L13_1 = L6_1
  L11_1 = L11_1(L12_1, L13_1)
  L9_1.take_effect_on = L11_1
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroRoke_atk
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroRoke_pasv
if L11_1 and L12_1 then
  L13_1 = override_method
  L14_1 = L11_1.power
  L15_1 = L4_1
  L13_1 = L13_1(L14_1, L15_1)
  L11_1.power = L13_1
  L13_1 = override_method
  L14_1 = L12_1.calc_events_multiplier
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.calc_events_multiplier = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroRoke_pasv2
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.calc_events_multiplier
  L16_1 = L7_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.calc_events_multiplier = L14_1
  L14_1 = override_method
  L15_1 = L13_1.gs_by_buff
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.gs_by_buff = L14_1
end

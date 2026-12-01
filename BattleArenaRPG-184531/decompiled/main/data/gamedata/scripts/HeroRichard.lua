local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
L0_1 = 4018
L1_1 = require
L2_1 = "model.battle.area"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.sp1_goal = "HeroRichard_sp1"
L2_1.HeroRichard = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroRichard_epic_1_sp1"
L2_1.HeroRichard_epic_1 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroRichard_epic_2_sp1"
L2_1.HeroRichard_epic_2 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroRichard_sp1"
L2_1.HeroRichard_epic_3 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroRichard_epic_4_sp1"
L2_1.HeroRichard_epic_4 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroRichard_ult
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L2_1[L2_2]
    L7_2 = L7_2.sp1_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L6_2 = #L5_2
  if L6_2 < 1 then
    return
  end
  L7_2 = L4_2.battle
  L7_2 = L7_2.rand
  L8_2 = math
  L8_2 = L8_2.min
  L9_2 = A1_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[1]
  L10_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = common
  L9_2 = L9_2.wraptable
  L10_2 = Defs
  L10_2 = L10_2.buffs
  L10_2 = L10_2.by_id
  L11_2 = L0_1
  L10_2 = L10_2[L11_2]
  L11_2 = {}
  L12_2 = A1_2.def
  L12_2 = L12_2.script_args
  L12_2 = L12_2[2]
  L11_2.time = L12_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = 1
  L11_2 = L8_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L15_2 = L7_2
    L14_2 = L7_2.random
    L16_2 = 1
    L17_2 = L6_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L15_2 = L5_2[L14_2]
    L16_2 = table
    L16_2 = L16_2.remove
    L17_2 = L5_2
    L18_2 = L14_2
    L16_2(L17_2, L18_2)
    L6_2 = L6_2 - 1
    L16_2 = Buff
    L16_2 = L16_2.create
    L17_2 = L9_2
    L18_2 = L15_2
    L19_2 = L4_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L18_2 = L15_2
    L17_2 = L15_2.add_buff
    L19_2 = L16_2
    L20_2 = L4_2
    L17_2(L18_2, L19_2, L20_2)
  end
  L10_2 = ipairs
  L11_2 = L5_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L16_2 = A1_2
    L15_2 = A1_2.take_effect_on
    L17_2 = L14_2
    L18_2 = L4_2
    L15_2(L16_2, L17_2, L18_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = 4
  return L2_2
end

L6_1 = {}
L7_1 = {}
L8_1 = "HeroRichard_sp3_black"
L9_1 = "HeroRichard_sp3_blue"
L10_1 = "HeroRichard_sp3_red"
L11_1 = "HeroRichard_sp3_yellow"
L7_1[1] = L8_1
L7_1[2] = L9_1
L7_1[3] = L10_1
L7_1[4] = L11_1
L6_1.HeroRichard = L7_1
L7_1 = {}
L8_1 = "HeroRichard_epic_1_sp3_black"
L9_1 = "HeroRichard_epic_1_sp3_blue"
L10_1 = "HeroRichard_epic_1_sp3_red"
L11_1 = "HeroRichard_epic_1_sp3_yellow"
L7_1[1] = L8_1
L7_1[2] = L9_1
L7_1[3] = L10_1
L7_1[4] = L11_1
L6_1.HeroRichard_epic_1 = L7_1
L7_1 = {}
L8_1 = "HeroRichard_epic_2_sp3_black"
L9_1 = "HeroRichard_epic_2_sp3_blue"
L10_1 = "HeroRichard_epic_2_sp3_red"
L11_1 = "HeroRichard_epic_2_sp3_yellow"
L7_1[1] = L8_1
L7_1[2] = L9_1
L7_1[3] = L10_1
L7_1[4] = L11_1
L6_1.HeroRichard_epic_2 = L7_1
L7_1 = {}
L8_1 = "HeroRichard_epic_3_sp3_black"
L9_1 = "HeroRichard_epic_3_sp3_blue"
L10_1 = "HeroRichard_epic_3_sp3_red"
L11_1 = "HeroRichard_epic_3_sp3_yellow"
L7_1[1] = L8_1
L7_1[2] = L9_1
L7_1[3] = L10_1
L7_1[4] = L11_1
L6_1.HeroRichard_epic_3 = L7_1
L7_1 = {}
L8_1 = "HeroRichard_epic_4_sp3_black"
L9_1 = "HeroRichard_epic_4_sp3_blue"
L10_1 = "HeroRichard_epic_4_sp3_red"
L11_1 = "HeroRichard_epic_4_sp3_yellow"
L7_1[1] = L8_1
L7_1[2] = L9_1
L7_1[3] = L10_1
L7_1[4] = L11_1
L6_1.HeroRichard_epic_4 = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.damage_skill
    if L4_2 then
      L4_2 = A1_2.damage_skill
      L5_2 = L4_2
      L4_2 = L4_2.take_effect_on
      L6_2 = A2_2
      L7_2 = A1_2.unit
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = A1_2.holy_skill
      if L4_2 then
        L4_2 = A1_2.holy_skill
        L5_2 = L4_2
        L4_2 = L4_2.take_effect_on
        L6_2 = A2_2
        L7_2 = A1_2.unit
        L4_2(L5_2, L6_2, L7_2)
      end
    end
  end
  return L3_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.time
  if L2_2 <= 0 then
    L3_2 = A1_2
    L2_2 = A1_2.take_effect_at
    L2_2(L3_2)
    A1_2.damage_skill = nil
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

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  if not A0_2 then
    return
  end
  L4_2 = A2_2[A0_2]
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = A3_2.unit
  L6_2 = L5_2.def
  L6_2 = L6_2.skelet
  L7_2 = {}
  L8_2 = L5_2.opp_camp
  L7_2.affected_camp = L8_2
  L8_2 = L6_2
  L9_2 = "#animation_"
  L10_2 = A1_2
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.effect = L8_2
  L8_2 = A3_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L7_2.time = L8_2
  L8_2 = L7_2.time
  L7_2.interval = L8_2
  L8_2 = -35
  L9_2 = 1
  if L4_2 == 1 then
    L8_2 = -20
    L9_2 = 20
  elseif L4_2 == 2 then
    L8_2 = -20
    L9_2 = -20
  elseif L4_2 == 3 then
    L8_2 = -35
    L9_2 = 1
  end
  L11_2 = L5_2
  L10_2 = L5_2.get_position_near_target
  L12_2 = A0_2.position
  L13_2 = L5_2.direction
  L14_2 = L8_2
  L15_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L7_2.position = L10_2
  L10_2 = L5_2.direction
  L10_2 = L10_2 == -1
  L7_2.reflection = L10_2
  L10_2 = L5_2.skelet_scale
  if not L10_2 then
    L10_2 = 0.1
  end
  L7_2.effect_scale = L10_2
  L10_2 = {}
  L11_2 = L5_2.direction
  L10_2.direction = L11_2
  L11_2 = A3_2.def
  L11_2 = L11_2.aoe_radius
  L10_2.aoe = L11_2
  L10_2.damage_skill = A3_2
  L11_2 = L5_2.skills
  L11_2 = L11_2.HeroRichard_pasv
  L10_2.holy_skill = L11_2
  L11_2 = L1_1.create
  L12_2 = L5_2
  L13_2 = L7_2
  L14_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = override_method
  L13_2 = L11_2.take_effect_on
  L14_2 = L7_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.take_effect_on = L12_2
  L12_2 = override_method
  L13_2 = L11_2.terminate
  L14_2 = L8_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.terminate = L12_2
  L11_2.target = A0_2
  L12_2 = L5_2.battle
  L13_2 = L12_2
  L12_2 = L12_2.add_area
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
  L12_2 = A2_2[A0_2]
  if not L12_2 then
    L12_2 = 0
  end
  L12_2 = L12_2 + 1
  A2_2[A0_2] = L12_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L6_2 = L5_2[1]
  if not L6_2 then
    return
  end
  L6_2 = L4_2.battle
  L6_2 = L6_2.rand
  L7_2 = {}
  L8_2 = 1
  L9_2 = 4
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L5_2[1]
    if not L12_2 then
      L13_2 = L6_2
      L12_2 = L6_2.random_element
      L14_2 = L7_2
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L7_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    else
      L13_2 = L6_2
      L12_2 = L6_2.random
      L14_2 = 1
      L15_2 = #L5_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = L5_2[L12_2]
      L14_2 = table
      L14_2 = L14_2.remove
      L15_2 = L5_2
      L16_2 = L12_2
      L14_2(L15_2, L16_2)
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L7_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
  L8_2 = {}
  L9_2 = ipairs
  L10_2 = L4_2.def
  L10_2 = L10_2.skelet
  L10_2 = L6_1[L10_2]
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L9_1
    L15_2 = L7_2[L12_2]
    L16_2 = L13_2
    L17_2 = L8_2
    L18_2 = A1_2
    L14_2(L15_2, L16_2, L17_2, L18_2)
  end
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroRichard_pasv2
  L7_2 = L6_2.def
  L7_2 = L7_2.base_value
  L4_2 = L4_2 + L7_2
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroRichard_pasv2
      if L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.take_effect_on
        L9_2 = A2_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[6]
  L3_2 = 4 * L2_2
  return L3_2
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[6]
  L3_2 = 1 * L2_2
  return L3_2
end

L15_1 = hero
L16_1 = override_method
L17_1 = hero
L17_1 = L17_1.reset
L18_1 = L3_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.reset = L16_1
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroRichard_ult
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L2_1[L19_1]
  L19_1 = L19_1.sp1_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroRichard_atk2
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_buff
  L19_1 = L0_1
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L4_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroRichard_atk3
if L17_1 then
  L18_1 = ipairs
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L6_1[L19_1]
  L18_1, L19_1, L20_1 = L18_1(L19_1)
  for L21_1, L22_1 in L18_1, L19_1, L20_1 do
    L24_1 = L17_1
    L23_1 = L17_1.register_additional_effect
    L25_1 = Defs
    L25_1 = L25_1.effects
    L25_1 = L25_1.by_name
    L25_1 = L25_1[L22_1]
    L23_1(L24_1, L25_1)
  end
  L18_1 = override_method
  L19_1 = L17_1.take_effect_at
  L20_1 = L10_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
  L18_1 = override_method
  L19_1 = L16_1.calc_events_multiplier
  L20_1 = L5_1
  L18_1 = L18_1(L19_1, L20_1)
  L16_1.calc_events_multiplier = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroRichard_pasv2
if L18_1 and L15_1 then
  L19_1 = override_method
  L20_1 = L15_1.power
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L15_1.power = L19_1
  L19_1 = override_method
  L20_1 = L15_1.take_effect_on
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L15_1.take_effect_on = L19_1
  L19_1 = override_method
  L20_1 = L18_1.calc_events_multiplier
  L21_1 = L14_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.calc_events_multiplier = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroRichard_pasv
if L19_1 then
  L20_1 = override_method
  L21_1 = L19_1.calc_events_multiplier
  L22_1 = L13_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.calc_events_multiplier = L20_1
end

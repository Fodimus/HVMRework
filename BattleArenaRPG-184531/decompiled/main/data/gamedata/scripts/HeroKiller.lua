local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.sp2_goal = "HeroKiller_sp2_goal"
L3_1.sp2_mark = "HeroKiller_sp2_mark"
L3_1.sp3_goal = "HeroKiller_sp3_goal"
L2_1.HeroKiller = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroKiller_epic_1_sp2_goal"
L3_1.sp2_mark = "HeroKiller_epic_1_sp2_mark"
L3_1.sp3_goal = "HeroKiller_epic_1_sp3_goal"
L2_1.HeroKiller_epic_1 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroKiller_epic_2_sp2_goal"
L3_1.sp2_mark = "HeroKiller_epic_2_sp2_mark"
L3_1.sp3_goal = "HeroKiller_epic_2_sp3_goal"
L2_1.HeroKiller_epic_2 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroKiller_epic_2_sp2_goal"
L3_1.sp2_mark = "HeroKiller_epic_2_sp2_mark"
L3_1.sp3_goal = "HeroKiller_epic_3_sp3_goal"
L2_1.HeroKiller_epic_3 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroKiller_epic_4_sp2_goal"
L3_1.sp2_mark = "HeroKiller_epic_4_sp2_mark"
L3_1.sp3_goal = "HeroKiller_epic_4_sp3_goal"
L2_1.HeroKiller_epic_4 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroKiller_epic_1_sp2_goal"
L3_1.sp2_mark = "HeroKiller_epic_1_sp2_mark"
L3_1.sp3_goal = "HeroKiller_epic_1_sp3_goal"
L2_1.HeroKiller_epic_5 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroKiller_sp2_goal"
L3_1.sp2_mark = "HeroKiller_sp2_mark"
L3_1.sp3_goal = "HeroKiller_epic_1_sp3_goal"
L2_1.HeroKiller_epic_6 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroKiller_epic_2_sp2_goal"
L3_1.sp2_mark = "HeroKiller_epic_2_sp2_mark"
L3_1.sp3_goal = "HeroKiller_epic_3_sp3_goal"
L2_1.HeroKiller_epic_7 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroKiller_sp2_goal"
L3_1.sp2_mark = "HeroKiller_sp2_mark"
L3_1.sp3_goal = "HeroKiller_sp3_goal"
L2_1.HeroKiller_epic_8 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroKiller_sp2_goal"
L3_1.sp2_mark = "HeroKiller_sp2_mark"
L3_1.sp3_goal = "HeroKiller_sp3_goal"
L2_1.HeroKiller_epic_9 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroKiller_epic_4_sp2_goal"
L3_1.sp2_mark = "HeroKiller_epic_4_sp2_mark"
L3_1.sp3_goal = "HeroKiller_epic_1_sp3_goal"
L2_1.HeroKiller_heroic_1 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroKiller_atk2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroKiller_atk3
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.sp2_goal
    L8_2 = L8_2[L9_2]
    L7_2.point_effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.sp3_goal
    L7_2.impact_effect_name = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.remove_positive_buffs
    L6_2(L7_2)
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroKiller_pasv2
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_on
      L9_2 = A2_2
      L10_2 = A3_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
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

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.attack_counter
  if L2_2 == 1 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.def
    L2_2 = L2_2.skelet
    L3_2 = A1_2.target
    L4_2 = L3_2
    L3_2 = L3_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L7_2 = L2_1[L2_2]
    L7_2 = L7_2.sp2_mark
    L6_2 = L6_2[L7_2]
    L5_2.def = L6_2
    L5_2.loop_off = true
    L6_2 = A1_2.unit
    L6_2 = L6_2.direction
    L6_2 = L6_2 == 1
    L5_2.reflection = L6_2
    L3_2(L4_2, L5_2)
  else
    L2_2 = A0_2
    L3_2 = A1_2
    L2_2(L3_2)
    A1_2.attack_counter = 0
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = L0_1
  L4_2 = L4_2[L5_2]
  L5_2 = L1_1.create
  L6_2 = L4_2
  L7_2 = L3_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.pasv_enchanced
  L3_2 = not L3_2
  A1_2.pasv_enchanced = L3_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A1_2.pasv_enchanced
    if L6_2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroKiller_pasv
      if L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.take_effect_on
        L9_2 = A2_2
        L10_2 = A3_2
        L7_2(L8_2, L9_2, L10_2)
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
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
  L6_2 = L6_2.HeroKiller_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.reset
L15_1 = L3_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.reset = L13_1
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroKiller_ult
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.take_effect_on
  L15_1 = L4_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_on = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroKiller_pasv
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroKiller_atk2
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L18_1 = hero
  L18_1 = L18_1.def
  L18_1 = L18_1.skelet
  L18_1 = L2_1[L18_1]
  L18_1 = L18_1.sp2_goal
  L17_1 = L17_1[L18_1]
  L15_1(L16_1, L17_1)
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L18_1 = hero
  L18_1 = L18_1.def
  L18_1 = L18_1.skelet
  L18_1 = L2_1[L18_1]
  L18_1 = L18_1.sp2_mark
  L17_1 = L17_1[L18_1]
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.do_attack
  L17_1 = L6_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.do_attack = L15_1
  L15_1 = override_method
  L16_1 = L14_1.select_target
  L17_1 = L5_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.select_target = L15_1
  if L13_1 then
    L14_1.pasv_enchanced = false
    L15_1 = override_method
    L16_1 = L14_1.finish
    L17_1 = L9_1
    L15_1 = L15_1(L16_1, L17_1)
    L14_1.finish = L15_1
    L15_1 = override_method
    L16_1 = L14_1.take_effect_on
    L17_1 = L10_1
    L15_1 = L15_1(L16_1, L17_1)
    L14_1.take_effect_on = L15_1
  end
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroKiller_atk3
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
  L19_1 = L19_1.sp3_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_buff
  L18_1 = L0_1
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.start
  L18_1 = L7_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.start = L16_1
  L16_1 = override_method
  L17_1 = L15_1.finish
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.finish = L16_1
  if L13_1 then
    L15_1.pasv_enchanced = false
    L16_1 = override_method
    L17_1 = L15_1.finish
    L18_1 = L9_1
    L16_1 = L16_1(L17_1, L18_1)
    L15_1.finish = L16_1
    L16_1 = override_method
    L17_1 = L15_1.take_effect_on
    L18_1 = L10_1
    L16_1 = L16_1(L17_1, L18_1)
    L15_1.take_effect_on = L16_1
  end
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroKiller_pasv2
if L16_1 then
  L17_1 = override_method
  L18_1 = L12_1.power
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L12_1.power = L17_1
end

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.sp2_goal = "HeroAlice_sp2_goal"
L2_1.HeroAlice = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroAlice_epic_1_sp2_goal"
L2_1.HeroAlice_epic_1 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroAlice_epic_1_sp2_goal"
L2_1.HeroAlice_epic_2 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroAlice_sp2_goal"
L2_1.HeroAlice_epic_3 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroAlice_sp2_goal"
L2_1.HeroAlice_epic_4 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroAlice_sp2_goal"
L2_1.HeroAlice_epic_5 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroAlice_epic_6_sp2_goal"
L2_1.HeroAlice_epic_6 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroAlice_epic_7_sp2_goal"
L2_1.HeroAlice_epic_7 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroAlice_epic_1_sp2_goal"
L2_1.HeroAlice_epic_8 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroAlice_epic_7_sp2_goal"
L2_1.HeroAlice_epic_9 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroAlice_epic_7_sp2_goal"
L2_1.HeroAlice_epic_10 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroAlice_epic_11_sp2_goal"
L2_1.HeroAlice_epic_11 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroAlice_sp2_goal"
L2_1.HeroAlice_epic_12 = L3_1
L3_1 = {}
L3_1.sp2_goal = "HeroAlice_epic_7_sp2_goal"
L2_1.HeroAlice_epic_13 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroAlice_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L2_1[L2_2]
    L7_2 = L7_2.sp2_goal
    L6_2.impact_effect_name = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.sp2_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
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
  L6_2 = L6_2.HeroAlice_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroAlice_pasv2
  L7_2 = L4_2 or L7_2
  if L4_2 then
    L7_2 = A1_2.target
    L7_2 = A2_2 == L7_2 or L7_2
  end
  if L7_2 then
    L9_2 = L6_2
    L8_2 = L6_2.take_effect_on
    L10_2 = A2_2
    L8_2(L9_2, L10_2)
  end
  L8_2 = L4_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = {}
  L8_2 = L4_2.position
  L8_2 = L8_2[1]
  L9_2 = L4_2.position
  L9_2 = L9_2[2]
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L4_2.orig_position = L7_2
  L7_2 = L4_2.direction
  A1_2.init_dir = L7_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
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
  elseif L6_2 == 3 then
    L7_2 = A1_2.init_dir
    if not L7_2 then
      L7_2 = L4_2.direction
    end
    L4_2.direction = L7_2
    L7_2 = L4_2.orig_position
    L4_2.position = L7_2
    A1_2.init_dir = nil
  else
    L7_2 = nil
    if L5_2 then
      L7_2 = L5_2.position
    end
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L2_2.ult_cast = true
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.target = nil
  A1_2.attack_counter = 0
end

function L10_1(A0_2, A1_2, A2_2)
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

function L11_1(A0_2, A1_2)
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

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.attack_counter
  if L4_2 == 1 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  else
    L5_2 = A1_2
    L4_2 = A1_2.get_damage
    L6_2 = A2_2
    L8_2 = A1_2
    L7_2 = A1_2.power
    L9_2 = A3_2
    L10_2 = A2_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = A1_2.def
    L8_2 = L8_2.damage_type
    L9_2 = "hp"
    L10_2 = A1_2.unit
    L11_2 = A1_2.def
    L11_2 = L11_2.crit
    L11_2 = L11_2 / 100
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  end
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.def
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = L6_2
  L9_2 = {}
  L9_2.HASTEV = L3_2
  L9_2.MAGIC_SPEEDER = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.def = L7_2
  return L5_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.ult_cast
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = A1_2.skills
      L3_2 = L3_2.HeroAlice_pasv
      if L3_2 then
        L4_2 = L3_2.triggers
        L5_2 = L3_2.def
        L5_2 = L5_2.script_args
        L5_2 = L5_2[2]
        if L4_2 < L5_2 then
          L5_2 = A1_2
          L4_2 = A1_2.is_alive
          L4_2 = L4_2(L5_2)
          if L4_2 then
            L5_2 = L3_2
            L4_2 = L3_2.take_effect_at
            L6_2 = A1_2.position
            L7_2 = A1_2
            L4_2(L5_2, L6_2, L7_2)
            L4_2 = L3_2.triggers
            L4_2 = L4_2 + 1
            L3_2.triggers = L4_2
          end
        end
      end
    end
  end
  A1_2.ult_cast = nil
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
L15_1 = L15_1.HeroAlice_ult
if L15_1 then
  L16_1 = override_method
  L17_1 = L15_1.calc_events_multiplier
  L18_1 = L6_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.calc_events_multiplier = L16_1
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
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.finish = L16_1
  L16_1 = override_method
  L17_1 = L15_1.take_effect_at
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_at = L16_1
  L16_1 = override_method
  L17_1 = L15_1.select_target
  L18_1 = L10_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.select_target = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroAlice_atk2
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L2_1[L20_1]
  L20_1 = L20_1.sp2_goal
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.do_attack
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.do_attack = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroAlice_atk3
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L12_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroAlice_pasv
if L18_1 then
  L18_1.triggers = 0
  L19_1 = override_method
  L20_1 = L18_1.create_buff
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.create_buff = L19_1
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.do_delay_damage
  L22_1 = L14_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.do_delay_damage = L20_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroAlice_pasv2
if L19_1 then
  L20_1 = override_method
  L21_1 = L15_1.power
  L22_1 = L4_1
  L20_1 = L20_1(L21_1, L22_1)
  L15_1.power = L20_1
  L20_1 = override_method
  L21_1 = L15_1.take_effect_on
  L22_1 = L5_1
  L20_1 = L20_1(L21_1, L22_1)
  L15_1.take_effect_on = L20_1
end

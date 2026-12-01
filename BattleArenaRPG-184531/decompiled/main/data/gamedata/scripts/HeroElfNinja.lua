local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.sp1_goal = "HeroElfNinja_sp1_goal"
L3_1.sp2_goal = "HeroElfNinja_sp2_goal"
L3_1.sp3_goal = "HeroElfNinja_sp3_goal"
L2_1.HeroElfNinja = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroElfNinja_sp1_goal"
L3_1.sp2_goal = "HeroElfNinja_sp2_goal"
L3_1.sp3_goal = "HeroElfNinja_sp3_goal"
L2_1.HeroElfNinja_epic_1 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroElfNinja_sp1_goal"
L3_1.sp2_goal = "HeroElfNinja_sp2_goal"
L3_1.sp3_goal = "HeroElfNinja_sp3_goal"
L2_1.HeroElfNinja_epic_2 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroElfNinja_e_3_sp1_goal"
L3_1.sp2_goal = "HeroElfNinja_e_3_sp2_goal"
L3_1.sp3_goal = "HeroElfNinja_e_3_sp3_goal"
L2_1.HeroElfNinja_epic_3 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroElfNinja_e_3_sp1_goal"
L3_1.sp2_goal = "HeroElfNinja_e_3_sp2_goal"
L3_1.sp3_goal = "HeroElfNinja_e_3_sp3_goal"
L2_1.HeroElfNinja_epic_4 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroElfNinja_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroElfNinja_atk2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.sp1_goal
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
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.sp2_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.sp2_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroElfNinja_pasv2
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
    L9_2 = L7_2 * L8_2
    L10_2 = L6_2.def
    L10_2 = L10_2.script_args
    L10_2 = L10_2[1]
    L9_2 = L9_2 + L10_2
    L4_2 = L4_2 + L9_2
  end
  L7_2 = pairs
  L8_2 = A3_2.buff_list
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = L11_2
    L12_2 = L11_2.has_negative_controll_effect
    L12_2 = L12_2(L13_2)
    if L12_2 then
      L12_2 = A1_2.def
      L12_2 = L12_2.script_args
      L12_2 = L12_2[1]
      L4_2 = L4_2 * L12_2
      break
    end
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A1_2.target = nil
  A1_2.attack_counter = 0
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
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    L7_2 = A1_2.unit
    L7_2 = L7_2.def
    L7_2 = L7_2.skelet
    L9_2 = L5_2
    L8_2 = L5_2.add_effect
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L12_2 = L2_1[L7_2]
    L12_2 = L12_2.sp3_goal
    L11_2 = L11_2[L12_2]
    L10_2.def = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    A1_2.atk3_effect = L8_2
  elseif L6_2 == 2 then
    if L5_2 then
      L8_2 = L5_2
      L7_2 = L5_2.is_stable
      L7_2 = L7_2(L8_2)
      if not L7_2 then
        L7_2 = L5_2.config
        L7_2 = L7_2.is_boss
        if not L7_2 then
          L7_2 = common
          L7_2 = L7_2.copy
          L8_2 = L4_2.position
          L7_2 = L7_2(L8_2)
          L8_2 = L5_2.position
          L4_2.position = L8_2
          L5_2.position = L7_2
        end
      end
    end
  elseif L6_2 == 3 and L5_2 then
    L8_2 = L5_2
    L7_2 = L5_2.is_alive
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = A1_2
      L7_2 = A1_2.take_effect_on
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.atk3_effect
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.atk3_effect
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
    L2_2 = A1_2.unit
    L2_2.atk3_effect = nil
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  A1_2.attack_counter = 0
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 0 < L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.current_skill
  if L2_2 then
    L2_2 = A1_2.current_skill
    L2_2 = L2_2.name
    if L2_2 == "HeroElfNinja_atk3" then
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = false
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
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
      L6_2 = L6_2.HeroElfNinja_pasv2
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

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroElfNinja_pasv
  if L4_2 and L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.take_effect_on
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L13_1 = hero
L14_1 = override_method
L15_1 = hero
L15_1 = L15_1.reset
L16_1 = L3_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.reset = L14_1
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroElfNinja_ult
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.power
  L16_1 = L4_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.power = L14_1
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L2_1[L17_1]
  L17_1 = L17_1.sp1_goal
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroElfNinja_atk2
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
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroElfNinja_atk3
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_buff
  L18_1 = L0_1
  L16_1(L17_1, L18_1)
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
  L16_1 = override_method
  L17_1 = L15_1.start
  L18_1 = L5_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.start = L16_1
  L16_1 = override_method
  L17_1 = L15_1.take_effect_at
  L18_1 = L6_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_at = L16_1
  L16_1 = override_method
  L17_1 = L15_1.finish
  L18_1 = L7_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.finish = L16_1
  L16_1 = override_method
  L17_1 = L15_1.calc_events_multiplier
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.calc_events_multiplier = L16_1
  L16_1 = override_method
  L17_1 = L15_1.select_target
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.select_target = L16_1
  L16_1 = hero
  L16_1 = L16_1.skip_camera_controll
  if L16_1 then
    L16_1 = hero
    L17_1 = override_method
    L18_1 = hero
    L18_1 = L18_1.skip_camera_controll
    L19_1 = L10_1
    L17_1 = L17_1(L18_1, L19_1)
    L16_1.skip_camera_controll = L17_1
  end
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroElfNinja_pasv
if L16_1 and L15_1 then
  L17_1 = override_method
  L18_1 = L15_1.take_effect_on
  L19_1 = L12_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.take_effect_on = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroElfNinja_pasv2
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L20_1 = L20_1.HeroBladesKing_ult
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L13_1.take_effect_on
  L20_1 = L11_1
  L18_1 = L18_1(L19_1, L20_1)
  L13_1.take_effect_on = L18_1
end

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.sp1_goal = "HeroSteampunk_sp1_goal"
L3_1.sp3_goal = "HeroSteampunk_sp3_goal"
L2_1.HeroSteampunk = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroSteampunk_epic_1_sp1_goal"
L3_1.sp3_goal = "HeroSteampunk_epic_1_sp3_goal"
L2_1.HeroSteampunk_epic_1 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroSteampunk_epic_2_sp1_goal"
L3_1.sp3_goal = "HeroSteampunk_epic_2_sp3_goal"
L2_1.HeroSteampunk_epic_2 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroSteampunk_epic_2_sp1_goal"
L3_1.sp3_goal = "HeroSteampunk_epic_2_sp3_goal"
L2_1.HeroSteampunk_epic_3 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroSteampunk_e_4_sp1_goal"
L3_1.sp3_goal = "HeroSteampunk_e_4_sp3_goal"
L2_1.HeroSteampunk_epic_4 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSteampunk_ult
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
      L7_2 = A2_2
      L6_2 = A2_2.take_damage
      L8_2 = {}
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      L8_2.amount = L9_2
      L9_2 = Constants
      L9_2 = L9_2.damage_type
      L9_2 = L9_2.holy
      L8_2.damage_type = L9_2
      L8_2.field = "mp"
      L9_2 = A1_2.unit
      L8_2.source = L9_2
      L6_2(L7_2, L8_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = Constants
  L7_2 = L7_2.camp
  L7_2 = L7_2.both
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L4_2.self_camp
    L10_2 = L8_2.self_camp
    if L9_2 == L10_2 then
      L9_2 = L4_2.skills
      L9_2 = L9_2.HeroSteampunk_pasv2
      if L9_2 then
        L11_2 = L9_2
        L10_2 = L9_2.take_effect_on
        L12_2 = L8_2
        L10_2(L11_2, L12_2)
      end
    else
      L10_2 = A1_2
      L9_2 = A1_2.take_effect_on
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[5]
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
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
  L7_2 = common
  L7_2 = L7_2.copy
  L8_2 = L4_2.position
  L7_2 = L7_2(L8_2)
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
  elseif L6_2 == 2 then
    if L5_2 then
      L8_2 = L5_2
      L7_2 = L5_2.is_alive
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = A0_2
        L8_2 = A1_2
        L9_2 = A1_2.target
        L9_2 = L9_2.position
        L10_2 = A3_2
        L7_2(L8_2, L9_2, L10_2)
        L8_2 = L4_2
        L7_2 = L4_2.take_heal
        L9_2 = A1_2.def
        L9_2 = L9_2.script_args
        L9_2 = L9_2[1]
        L10_2 = "hp"
        L11_2 = L4_2
        L7_2(L8_2, L9_2, L10_2, L11_2)
        L8_2 = L4_2
        L7_2 = L4_2.add_effect
        L9_2 = {}
        L10_2 = Defs
        L10_2 = L10_2.effects
        L10_2 = L10_2.by_name
        L10_2 = L10_2.heal_plus
        L9_2.def = L10_2
        L7_2(L8_2, L9_2)
      end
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
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2)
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

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.unit
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = L4_2.battle
    L8_2 = L7_2.delegate
    if L8_2 then
      L8_2 = {}
      L9_2 = Defs
      L9_2 = L9_2.effects
      L9_2 = L9_2.by_name
      L10_2 = L4_2.def
      L10_2 = L10_2.skelet
      L10_2 = L2_1[L10_2]
      L10_2 = L10_2.sp3_goal
      L9_2 = L9_2[L10_2]
      L8_2.def = L9_2
      L9_2 = A2_2.position
      L8_2.origin = L9_2
      L9_2 = L7_2.delegate
      L10_2 = L9_2
      L9_2 = L9_2.add_effect
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
    L9_2 = A2_2
    L8_2 = A2_2.is_stable
    L8_2 = L8_2(L9_2)
    if not L8_2 then
      L8_2 = {}
      L9_2 = 1
      L10_2 = 0
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L9_2 = A2_2.position
      L9_2 = L9_2[1]
      L10_2 = L4_2.position
      L10_2 = L10_2[1]
      if L9_2 == L10_2 then
        L9_2 = Engine
        L9_2 = L9_2.vec_normalize
        L10_2 = {}
        L11_2 = L4_2.direction
        L12_2 = 0
        L10_2[1] = L11_2
        L10_2[2] = L12_2
        L9_2 = L9_2(L10_2)
        L8_2 = L9_2
      else
        L9_2 = Engine
        L9_2 = L9_2.vec_normalize
        L10_2 = Engine
        L10_2 = L10_2.vec_comp_mult
        L11_2 = {}
        L12_2 = 1
        L13_2 = 0
        L11_2[1] = L12_2
        L11_2[2] = L13_2
        L12_2 = Engine
        L12_2 = L12_2.vec_sub
        L13_2 = A2_2.position
        L14_2 = L4_2.position
        L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2, L14_2)
        L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
        L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
        L8_2 = L9_2
      end
      L9_2 = L4_2.battle
      L9_2 = L9_2.stage_rect
      L9_2 = L9_2.maxX
      L10_2 = L8_2[1]
      if L10_2 == 1 then
        L10_2 = A2_2.position
        L10_2 = L10_2[1]
        L10_2 = L9_2 - L10_2
        if L10_2 then
          goto lbl_80
        end
      end
      L10_2 = A2_2.position
      L10_2 = L10_2[1]
      ::lbl_80::
      L10_2 = L10_2 - 75
      L12_2 = A2_2
      L11_2 = A2_2.knock_up
      L13_2 = A1_2.def
      L13_2 = L13_2.script_args
      L13_2 = L13_2[1]
      L14_2 = Engine
      L14_2 = L14_2.vec_mult
      L15_2 = L8_2
      L16_2 = L10_2
      L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
      L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
    end
  end
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroSteampunk_pasv2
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
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.hp
  L4_2 = A2_2.attribs
  L4_2 = L4_2.HP
  if L3_2 == L4_2 then
    L4_2 = A2_2
    L3_2 = A2_2.take_heal
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[2]
    L6_2 = "mp"
    L7_2 = A1_2.unit
    L3_2(L4_2, L5_2, L6_2, L7_2)
  else
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0
  L3_2 = 40
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L4_2 = L4_2 * L3_2
  L2_2 = L2_2 + L4_2
  L3_2 = 30
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L4_2 = L4_2 * L3_2
  L2_2 = L2_2 + L4_2
  return L2_2
end

function L16_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[5]
  return L2_2
end

L17_1 = hero
L18_1 = override_method
L19_1 = hero
L19_1 = L19_1.reset
L20_1 = L3_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.reset = L18_1
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroSteampunk_ult
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L21_1 = hero
  L21_1 = L21_1.def
  L21_1 = L21_1.skelet
  L21_1 = L2_1[L21_1]
  L21_1 = L21_1.sp1_goal
  L20_1 = L20_1[L21_1]
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.calc_events_multiplier
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.calc_events_multiplier = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L4_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroSteampunk_atk2
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = L0_1
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.start
  L21_1 = L7_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.start = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_at
  L21_1 = L8_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_at = L19_1
  L19_1 = override_method
  L20_1 = L18_1.finish
  L21_1 = L9_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.finish = L19_1
  L19_1 = override_method
  L20_1 = L18_1.calc_events_multiplier
  L21_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.calc_events_multiplier = L19_1
  L19_1 = override_method
  L20_1 = L18_1.select_target
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.select_target = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroSteampunk_atk3
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L23_1 = hero
  L23_1 = L23_1.def
  L23_1 = L23_1.skelet
  L23_1 = L2_1[L23_1]
  L23_1 = L23_1.sp3_goal
  L22_1 = L22_1[L23_1]
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.take_effect_on
  L22_1 = L12_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_on = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroSteampunk_pasv2
if L20_1 then
  L21_1 = override_method
  L22_1 = L17_1.power
  L23_1 = L13_1
  L21_1 = L21_1(L22_1, L23_1)
  L17_1.power = L21_1
  L21_1 = override_method
  L22_1 = L17_1.take_effect_at
  L23_1 = L5_1
  L21_1 = L21_1(L22_1, L23_1)
  L17_1.take_effect_at = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L14_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
  L21_1 = override_method
  L22_1 = L20_1.gs_by_damage_type
  L23_1 = L15_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.gs_by_damage_type = L21_1
  L21_1 = override_method
  L22_1 = L20_1.calc_events_multiplier
  L23_1 = L16_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.calc_events_multiplier = L21_1
end

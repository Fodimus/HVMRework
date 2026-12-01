local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.buffs.fear"
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = {}
L4_1.sp1_goal = "HeroSpy_sp1_goal"
L4_1.sp1_bullet = "animation_HeroSpy_sp1_bullet"
L4_1.atk_goal = "HeroSpy_atk_goal"
L3_1.HeroSpy = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroSpy_sp1_goal"
L4_1.sp1_bullet = "animation_HeroSpy_sp1_bullet"
L4_1.atk_goal = "HeroSpy_atk_goal"
L3_1.HeroSpy_epic_1 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroSpy_epic_2_sp1_goal"
L4_1.sp1_bullet = "animation_HeroSpy_epic_2_sp1_bullet"
L4_1.atk_goal = "HeroSpy_epic_2_atk_goal"
L3_1.HeroSpy_epic_2 = L4_1
L4_1 = {}
L4_1.sp1_goal = "HeroSpy_sp1_goal"
L4_1.sp1_bullet = "animation_HeroSpy_sp1_bullet"
L4_1.atk_goal = "HeroSpy_atk_goal"
L3_1.HeroSpy_epic_33 = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSpy_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroSpy_atk
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.sp1_bullet
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L3_1[L2_2]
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
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.atk_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.atk_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  return L2_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A1_2.target = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  A1_2.attack_counter = 0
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

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.hurt
    L5_2(L6_2)
    L5_2 = A1_2.unit
    L5_2 = L5_2.skills
    L5_2 = L5_2.HeroSpy_pasv
    if L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.take_effect_on
      L8_2 = A2_2
      L6_2(L7_2, L8_2)
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 2 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = 65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  elseif L6_2 == 3 then
    L7_2 = A1_2.unit
    L8_2 = L7_2
    L7_2 = L7_2.get_affected_camp
    L10_2 = A1_2
    L9_2 = A1_2.affected_camp
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L9_2(L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = Engine
      L13_2 = L13_2.calc_distance_sq
      L14_2 = L12_2.position
      L15_2 = L4_2.position
      L13_2 = L13_2(L14_2, L15_2)
      L13_2 = L13_2 ^ 0.5
      L14_2 = A1_2.def
      L14_2 = L14_2.aoe_radius
      if L13_2 < L14_2 then
        L15_2 = L12_2
        L14_2 = L12_2.take_damage
        L16_2 = {}
        L17_2 = A1_2.def
        L17_2 = L17_2.script_args
        L17_2 = L17_2[1]
        L16_2.amount = L17_2
        L17_2 = Constants
        L17_2 = L17_2.damage_type
        L17_2 = L17_2.holy
        L16_2.damage_type = L17_2
        L16_2.field = "mp"
        L17_2 = A1_2.unit
        L16_2.source = L17_2
        L14_2(L15_2, L16_2)
      end
    end
  elseif L6_2 == 5 then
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
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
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

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L10_2 == L4_2 then
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = L5_2
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
      break
    end
  end
  L6_2 = #L5_2
  if L6_2 < 1 then
    return
  end
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2.battle
  L8_2 = L8_2.rand
  L9_2 = 1
  L10_2 = L7_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = L8_2
    L13_2 = L8_2.random
    L15_2 = 1
    L16_2 = #L5_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L5_2[L13_2]
    L16_2 = A1_2
    L15_2 = A1_2.take_effect_on
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
    L15_2 = Defs
    L15_2 = L15_2.buffs
    L15_2 = L15_2.by_id
    L16_2 = A1_2.def
    L16_2 = L16_2.script_args
    L16_2 = L16_2[2]
    L15_2 = L15_2[L16_2]
    L16_2 = L2_1.create
    L17_2 = L15_2
    L18_2 = L14_2
    L19_2 = A1_2.unit
    L20_2 = L14_2.direction
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L18_2 = L14_2
    L17_2 = L14_2.add_buff
    L19_2 = L16_2
    L20_2 = A1_2.unit
    L17_2(L18_2, L19_2, L20_2)
    L17_2 = table
    L17_2 = L17_2.remove
    L18_2 = L5_2
    L19_2 = L13_2
    L17_2(L18_2, L19_2)
  end
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = nil
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroSpy_pasv2
  if L4_2 then
    L5_2 = A1_2.buff_def
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L9_2 = L4_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[1]
    L8_2.HEALTH_SUPPLY = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    A1_2.buff_def = L6_2
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2 = L6_2
    A1_2.buff_def = L5_2
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2 = L5_2
  end
  return L3_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroSpy_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L5_2 = A2_2
  L4_2 = A2_2.load_art
  L6_2 = L3_1[L3_2]
  L6_2 = L6_2.sp1_bullet
  L4_2(L5_2, L6_2)
end

L15_1 = hero
L16_1 = override_method
L17_1 = hero
L17_1 = L17_1.reset
L18_1 = L4_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.reset = L16_1
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroSpy_ult
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L3_1[L19_1]
  L19_1 = L19_1.sp1_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.preload_resources
  L18_1 = L14_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.preload_resources = L16_1
  L16_1 = override_method
  L17_1 = L15_1.create_projectile
  L18_1 = L5_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.create_projectile = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroSpy_atk
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L3_1[L20_1]
  L20_1 = L20_1.atk_goal
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroSpy_atk2
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = L0_1
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.start
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.start = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_at
  L20_1 = L8_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L7_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
  L18_1 = override_method
  L19_1 = L17_1.finish
  L20_1 = L9_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.finish = L18_1
  L18_1 = override_method
  L19_1 = L17_1.select_target
  L20_1 = L10_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.select_target = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroSpy_atk3
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = L18_1.def
  L21_1 = L21_1.script_args
  L21_1 = L21_1[2]
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.take_effect_at
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_at = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroSpy_pasv2
if L15_1 and L19_1 then
  L20_1 = override_method
  L21_1 = L15_1.create_buff
  L22_1 = L12_1
  L20_1 = L20_1(L21_1, L22_1)
  L15_1.create_buff = L20_1
  L20_1 = override_method
  L21_1 = L15_1.power
  L22_1 = L13_1
  L20_1 = L20_1(L21_1, L22_1)
  L15_1.power = L20_1
end

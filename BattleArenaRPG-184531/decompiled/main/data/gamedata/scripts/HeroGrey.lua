local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
L0_1 = 5019
L1_1 = 602
L2_1 = 603
L3_1 = require
L4_1 = "model.battle.buffs.defend"
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.sp2_bullet = "animation_HeroGrey_bullet_sp2"
L5_1.sp2_explosion = "HeroGrey_explosion_sp2"
L4_1.HeroGrey = L5_1
L5_1 = {}
L5_1.sp2_bullet = "animation_HeroGrey_bullet_sp2"
L5_1.sp2_explosion = "HeroGrey_explosion_sp2"
L4_1.HeroGrey_rare_1 = L5_1
L5_1 = {}
L5_1.sp2_bullet = "animation_HeroGrey_bullet_sp2"
L5_1.sp2_explosion = "HeroGrey_explosion_sp2"
L4_1.HeroGrey_epic_1 = L5_1
L5_1 = {}
L5_1.sp2_bullet = "animation_HeroGrey_epic_2_bullet_sp2"
L5_1.sp2_explosion = "HeroGrey_explosion_sp2"
L4_1.HeroGrey_epic_2 = L5_1
L5_1 = {}
L5_1.sp2_bullet = "animation_HeroGrey_epic_3_bullet_sp2"
L5_1.sp2_explosion = "HeroGrey_epic_3_explosion_sp2"
L4_1.HeroGrey_epic_3 = L5_1
L5_1 = {}
L5_1.sp2_bullet = "animation_HeroGrey_epic_4_bullet_sp2"
L5_1.sp2_explosion = "HeroGrey_epic_4_explosion_sp2"
L4_1.HeroGrey_epic_4 = L5_1
L5_1 = {}
L5_1.sp2_bullet = "animation_HeroGrey_bullet_sp2"
L5_1.sp2_explosion = "HeroGrey_explosion_sp2"
L4_1.HeroGrey_epic_5 = L5_1
L5_1 = {}
L5_1.sp2_bullet = "animation_HeroGrey_epic_6_bullet_sp2"
L5_1.sp2_explosion = "HeroGrey_epic_6_explosion_sp2"
L4_1.HeroGrey_epic_6 = L5_1
L5_1 = {}
L5_1.sp2_bullet = "animation_HeroGrey_bullet_sp2"
L5_1.sp2_explosion = "HeroGrey_explosion_sp2"
L4_1.HeroGrey_epic_7 = L5_1
L5_1 = {}
L5_1.sp2_bullet = "animation_HeroGrey_epic_8_bullet_sp2"
L5_1.sp2_explosion = "HeroGrey_explosion_sp2"
L4_1.HeroGrey_epic_8 = L5_1
L5_1 = {}
L5_1.sp2_bullet = "animation_HeroGrey_bullet_sp2"
L5_1.sp2_explosion = "HeroGrey_explosion_sp2"
L4_1.HeroGrey_epic_9 = L5_1
L5_1 = {}
L5_1.sp2_bullet = "animation_HeroGrey_bullet_sp2"
L5_1.sp2_explosion = "HeroGrey_explosion_sp2"
L4_1.HeroGrey_epic_10 = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroGrey_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L4_1[L2_2]
    L7_2 = L7_2.sp2_bullet
    L6_2.tile_art = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L4_1[L2_2]
    L8_2 = L8_2.sp2_explosion
    L7_2 = L7_2[L8_2]
    L6_2.point_effect = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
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
  L6_2 = L3_1.create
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

function L8_1(A0_2, A1_2, A2_2)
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

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroGrey_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroGrey_pasv2
  L4_2 = L3_2.affected_debuff_list
  L5_2 = A1_2.unit
  L4_2 = L4_2[L5_2]
  if L4_2 and 0 < L4_2 then
    L5_2 = L3_2.affected_debuff_list
    L6_2 = A1_2.unit
    L7_2 = L4_2 - 1
    L5_2[L6_2] = L7_2
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroGrey_pasv2
  L4_2 = L3_2.affected_debuff_list
  L5_2 = A1_2.unit
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2.affected_debuff_list
  L6_2 = A1_2.unit
  L7_2 = L4_2 + 1
  L5_2[L6_2] = L7_2
  L5_2 = A0_2
  L6_2 = A1_2
  return L5_2(L6_2)
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroGrey_pasv2
  if L3_2 then
    L4_2 = L3_2.affected_debuff_list
    L4_2 = L4_2[A1_2]
    if not L4_2 then
      L4_2 = 0
    end
    L5_2 = L3_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[2]
    if L4_2 < L5_2 then
      L6_2 = L3_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L7_2 = common
      L7_2 = L7_2.wraptable
      L8_2 = Defs
      L8_2 = L8_2.buffs
      L8_2 = L8_2.by_id
      L9_2 = L2_1
      L8_2 = L8_2[L9_2]
      L9_2 = {}
      L10_2 = -L6_2
      L9_2.DODGE = L10_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = Buff
      L8_2 = L8_2.create
      L9_2 = L7_2
      L10_2 = A1_2
      L11_2 = L2_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L9_2 = override_method
      L10_2 = L8_2.on_removed
      L11_2 = L10_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.on_removed = L9_2
      L9_2 = override_method
      L10_2 = L8_2.on_added
      L11_2 = L11_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.on_added = L9_2
      L10_2 = A1_2
      L9_2 = A1_2.add_buff
      L11_2 = L8_2
      L12_2 = L2_2
      L9_2(L10_2, L11_2, L12_2)
    end
  end
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = L12_1
      L6_2 = A1_2
      L7_2 = A2_2
      L5_2(L6_2, L7_2)
    end
  end
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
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
    L8_2 = L8_2(L9_2, L10_2, L11_2)
  end
end

function L15_1(A0_2, A1_2)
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

function L16_1(A0_2, A1_2)
  local L2_2
  L2_2 = 2
  return L2_2
end

function L17_1(A0_2, A1_2, A2_2, A3_2)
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
  L6_2 = L1_1
  L5_2 = L5_2[L6_2]
  L6_2 = Buff
  L6_2 = L6_2.create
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

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L1_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L19_1(A0_2, A1_2, A2_2)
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

function L20_1(A0_2, A1_2, A2_2)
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
  L6_2 = L4_1[L3_2]
  L6_2 = L6_2.sp2_bullet
  L4_2(L5_2, L6_2)
end

L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroGrey_ult
if L21_1 then
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_buff
  L24_1 = L0_1
  L22_1(L23_1, L24_1)
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L24_1 = L24_1.HeroMoonWitch_ring
  L22_1(L23_1, L24_1)
  L22_1 = override_method
  L23_1 = L21_1.start
  L24_1 = L7_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.start = L22_1
  L22_1 = override_method
  L23_1 = L21_1.calc_events_multiplier
  L24_1 = L6_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.calc_events_multiplier = L22_1
  L22_1 = override_method
  L23_1 = L21_1.finish
  L24_1 = L15_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.finish = L22_1
  L22_1 = override_method
  L23_1 = L21_1.take_effect_at
  L24_1 = L14_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_at = L22_1
  L22_1 = override_method
  L23_1 = L21_1.select_target
  L24_1 = L8_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.select_target = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroGrey_atk2
if L22_1 then
  L23_1 = hero
  L24_1 = override_method
  L25_1 = hero
  L25_1 = L25_1.reset
  L26_1 = L5_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.reset = L24_1
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_effect
  L25_1 = Defs
  L25_1 = L25_1.effects
  L25_1 = L25_1.by_name
  L26_1 = hero
  L26_1 = L26_1.def
  L26_1 = L26_1.skelet
  L26_1 = L4_1[L26_1]
  L26_1 = L26_1.sp2_explosion
  L25_1 = L25_1[L26_1]
  L23_1(L24_1, L25_1)
  L23_1 = override_method
  L24_1 = L22_1.preload_resources
  L25_1 = L20_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.preload_resources = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroGrey_atk3
if L23_1 then
  L25_1 = L23_1
  L24_1 = L23_1.register_additional_buff
  L26_1 = L0_1
  L24_1(L25_1, L26_1)
  L24_1 = override_method
  L25_1 = L23_1.start
  L26_1 = L17_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.start = L24_1
  L24_1 = override_method
  L25_1 = L23_1.calc_events_multiplier
  L26_1 = L16_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.calc_events_multiplier = L24_1
  L24_1 = override_method
  L25_1 = L23_1.finish
  L26_1 = L18_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.finish = L24_1
  L24_1 = override_method
  L25_1 = L23_1.select_target
  L26_1 = L19_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.select_target = L24_1
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroGrey_pasv2
if L24_1 then
  L25_1 = {}
  L24_1.affected_debuff_list = L25_1
  L26_1 = L24_1
  L25_1 = L24_1.register_additional_buff
  L27_1 = L2_1
  L25_1(L26_1, L27_1)
  L25_1 = override_method
  L26_1 = L21_1.power
  L27_1 = L9_1
  L25_1 = L25_1(L26_1, L27_1)
  L21_1.power = L25_1
  L25_1 = override_method
  L26_1 = L21_1.take_effect_on
  L27_1 = L13_1
  L25_1 = L25_1(L26_1, L27_1)
  L21_1.take_effect_on = L25_1
end

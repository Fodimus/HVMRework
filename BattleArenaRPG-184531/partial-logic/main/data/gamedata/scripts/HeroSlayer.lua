-- Partial decompilation of the published client. See the omissions in this file.
-- Verified full bytecode listing: ../../../../../decompiled/disassembly/main/data/gamedata/scripts/HeroSlayer.lua.disasm

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 5019
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_atk_bullet"
L4_1.atk_bullet_scale = nil
L4_1.sp2_area = "HeroWanderer#animation_HeroWanderer_sp3_tornado"
L4_1.sp2_area_effect = "HeroWanderer_sp3_tornado"
L3_1.HeroSlayer = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_atk_bullet"
L4_1.atk_bullet_scale = nil
L4_1.sp2_area = "HeroWanderer#animation_HeroWanderer_sp3_tornado"
L4_1.sp2_area_effect = "HeroWanderer_sp3_tornado"
L3_1.HeroSlayer_rare_1 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_atk_bullet"
L4_1.atk_bullet_scale = nil
L4_1.sp2_area = "HeroWanderer#animation_HeroWanderer_sp3_tornado"
L4_1.sp2_area_effect = "HeroWanderer_sp3_tornado"
L3_1.HeroSlayer_epic_1 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_atk_bullet"
L4_1.atk_bullet_scale = nil
L4_1.sp2_area = "HeroWanderer_epic_5#animation_HeroWanderer_epic_5_sp3_tornado"
L4_1.sp2_area_effect = "HeroWanderer_epic_5_sp3_tornado"
L3_1.HeroSlayer_epic_2 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_epic_3_atk_bullet"
L4_1.atk_bullet_scale = 0.2
L4_1.sp2_area = "HeroWanderer#animation_HeroWanderer_sp3_tornado"
L4_1.sp2_area_effect = "HeroWanderer_sp3_tornado"
L3_1.HeroSlayer_epic_3 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_epic_4_atk_bullet"
L4_1.atk_bullet_scale = 0.2
L4_1.sp2_area = "HeroSlayer_epic_4#animation_HeroSlayer_epic_4_sp2_tornado"
L4_1.sp2_area_effect = "HeroSlayer_epic_4_sp2_tornado"
L3_1.HeroSlayer_epic_4 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_atk_bullet"
L4_1.atk_bullet_scale = nil
L4_1.sp2_area = "HeroSlayer_epic_5#animation_HeroSlayer_epic_5_sp2_tornado"
L4_1.sp2_area_effect = "HeroSlayer_epic_5_sp2_tornado"
L3_1.HeroSlayer_epic_5 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_epic_6_atk_bullet"
L4_1.atk_bullet_scale = 0.2
L4_1.sp2_area = "HeroSlayer_epic_4#animation_HeroSlayer_epic_4_sp2_tornado"
L4_1.sp2_area_effect = "HeroSlayer_epic_4_sp2_tornado"
L3_1.HeroSlayer_epic_6 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_atk_bullet"
L4_1.atk_bullet_scale = nil
L4_1.sp2_area = "HeroSlayer_heroic_1#animation_HeroSlayer_heroic_1_sp2_tornado"
L4_1.sp2_area_effect = "HeroSlayer_heroic_1_sp2_tornado"
L3_1.HeroSlayer_heroic_1 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_epic_4_atk_bullet"
L4_1.atk_bullet_scale = 0.2
L4_1.sp2_area = "HeroSlayer_epic_4#animation_HeroSlayer_epic_4_sp2_tornado"
L4_1.sp2_area_effect = "HeroSlayer_epic_4_sp2_tornado"
L3_1.HeroSlayer_epic_7 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_atk_bullet"
L4_1.atk_bullet_scale = nil
L4_1.sp2_area = "HeroSlayer_epic_4#animation_HeroSlayer_epic_4_sp2_tornado"
L4_1.sp2_area_effect = "HeroSlayer_epic_4_sp2_tornado"
L3_1.HeroSlayer_epic_8 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_atk_bullet"
L4_1.atk_bullet_scale = nil
L4_1.sp2_area = "HeroWanderer#animation_HeroWanderer_sp3_tornado"
L4_1.sp2_area_effect = "HeroWanderer_sp3_tornado"
L3_1.HeroSlayer_epic_9 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_epic_4_atk_bullet"
L4_1.atk_bullet_scale = 0.2
L4_1.sp2_area = "HeroSlayer_epic_4#animation_HeroSlayer_epic_4_sp2_tornado"
L4_1.sp2_area_effect = "HeroSlayer_epic_4_sp2_tornado"
L3_1.HeroSlayer_heroic_2 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_epic_4_atk_bullet"
L4_1.atk_bullet_scale = 0.2
L4_1.sp2_area = "HeroWanderer_epic_5#animation_HeroWanderer_epic_5_sp3_tornado"
L4_1.sp2_area_effect = "HeroWanderer_epic_5_sp3_tornado"
L3_1.HeroSlayer_epic_10 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_atk_bullet"
L4_1.atk_bullet_scale = nil
L4_1.sp2_area = "HeroWanderer#animation_HeroWanderer_sp3_tornado"
L4_1.sp2_area_effect = "HeroWanderer_sp3_tornado"
L3_1.HeroSlayer_epic_11 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_epic_12_atk_bullet"
L4_1.atk_bullet_scale = nil
L4_1.sp2_area = "HeroWanderer#animation_HeroWanderer_sp3_tornado"
L4_1.sp2_area_effect = "HeroWanderer_sp3_tornado"
L3_1.HeroSlayer_epic_12 = L4_1
L4_1 = {}
L4_1.atk_bullet = "animation_HeroSlayer_epic_4_atk_bullet"
L4_1.atk_bullet_scale = 0.2
L4_1.sp2_area = "HeroSlayer_epic_4#animation_HeroSlayer_epic_4_sp2_tornado"
L4_1.sp2_area_effect = "HeroSlayer_epic_4_sp2_tornado"
L3_1.HeroSlayer_heroic_3 = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroSlayer_pasv2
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
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroSlayer_pasv2
  L7_2 = L4_2 or L7_2
  if L4_2 then
    L7_2 = A1_2.target
    L7_2 = A2_2 == L7_2 or L7_2
  end
  if L7_2 then
    L9_2 = A2_2
    L8_2 = A2_2.take_damage
    L10_2 = {}
    L11_2 = A1_2.def
    L11_2 = L11_2.script_args
    L11_2 = L11_2[1]
    L10_2.amount = L11_2
    L11_2 = Constants
    L11_2 = L11_2.damage_type
    L11_2 = L11_2.holy
    L10_2.damage_type = L11_2
    L10_2.field = "hp"
    L11_2 = A1_2.unit
    L10_2.source = L11_2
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
  L4_2 = {}
  A1_2.affected_units = L4_2
  A1_2.attack_counter = 0
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L1_1
  L5_2 = L5_2[L6_2]
  L6_2 = L2_1.create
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
      L10_2 = 65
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
  L4_2 = L1_1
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

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = 4
  return L2_2
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.skill_atk2_affected_units
    L4_2 = L4_2[A2_2]
    if not L4_2 then
      L6_2 = A2_2
      L5_2 = A2_2.take_damage
      L7_2 = A1_2.damage
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L7_2 = A2_2
        L6_2 = A2_2.hurt
        L6_2(L7_2)
        L7_2 = A2_2
        L6_2 = A2_2.add_effect
        L8_2 = {}
        L9_2 = Defs
        L9_2 = L9_2.effects
        L9_2 = L9_2.by_name
        L9_2 = L9_2.hit_snd_magic_dmg_3
        L8_2.def = L9_2
        L6_2(L7_2, L8_2)
        L6_2 = A1_2.skill_atk2_affected_units
        L6_2[A2_2] = true
      end
    end
  end
  return L3_2
end

function L13_1(A0_2, A1_2, A2_2)
  -- The decompiler could not reconstruct this function. Refer to the full listing above.
  -- Original prototype main/f9, listing line 724, source lines 212-221.
  error("Unrecovered function: L13_1 (unluac line 317)", 2)
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L6_2 = common
  L6_2 = L6_2.copy
  L7_2 = L4_2.position
  L6_2 = L6_2(L7_2)
  L7_2 = L4_2.direction
  L7_2 = L7_2 * L5_2
  L8_2 = L6_2[1]
  L7_2 = L7_2 + L8_2
  L8_2 = {}
  L9_2 = L4_2.opp_camp
  L8_2.affected_camp = L9_2
  L8_2.position = L6_2
  L8_2.effect_scale = 0.14
  L9_2 = A1_2.unit
  L9_2 = L9_2.def
  L9_2 = L9_2.skelet
  L9_2 = L3_1[L9_2]
  L9_2 = L9_2.sp2_area
  L8_2.effect = L9_2
  L8_2.interval = 0.1
  L8_2.time = 10
  L8_2.z = 1
  L9_2 = L4_2.direction
  L9_2 = L9_2 == -1
  L8_2.reflection = L9_2
  L9_2 = {}
  L10_2 = Constants
  L10_2 = L10_2.damage_type
  L10_2 = L10_2.magic
  L9_2.damage_type = L10_2
  L9_2.field = "hp"
  L10_2 = A1_2.def
  L10_2 = L10_2.script_args
  L10_2 = L10_2[1]
  L9_2.amount = L10_2
  L9_2.source = L4_2
  L10_2 = {}
  L10_2.caster = L4_2
  L11_2 = A1_2.unit
  L11_2 = L11_2.direction
  L10_2.direction = L11_2
  L11_2 = {}
  L12_2 = A1_2.unit
  L12_2 = L12_2.direction
  L12_2 = L12_2 * 400
  L13_2 = 0
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.velocity = L11_2
  L10_2.end_x = L7_2
  L10_2.aoe = 80
  L10_2.step = 0
  L11_2 = {}
  L10_2.skill_atk2_affected_units = L11_2
  L10_2.damage = L9_2
  L11_2 = L0_1.create
  L12_2 = L4_2
  L13_2 = L8_2
  L14_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = override_method
  L13_2 = L11_2.update
  L14_2 = L13_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.update = L12_2
  L12_2 = override_method
  L13_2 = L11_2.take_effect_on
  L14_2 = L12_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.take_effect_on = L12_2
  L12_2 = L4_2.battle
  L13_2 = L12_2
  L12_2 = L12_2.add_area
  L14_2 = L11_2
  L12_2(L13_2, L14_2)
end

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = 2
  return L2_2
end

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = {}
  A1_2.affected_units = L4_2
  L4_2 = {}
  A1_2.target_list = L4_2
  A1_2.attack_counter = 0
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L1_1
  L5_2 = L5_2[L6_2]
  L6_2 = L2_1.create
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

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 or L6_2 == 3 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = 65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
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
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    A1_2.target = nil
  end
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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.attack_counter
  L3_2 = L3_2 % 2
  if L3_2 == 0 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.get_affected_camp
  L6_2 = A1_2
  L5_2 = A1_2.affected_camp
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A1_2.unit
    if L8_2 ~= L9_2 then
      L9_2 = L8_2.buff_effects
      L9_2 = L9_2.untargetable
      if not L9_2 then
        L9_2 = Engine
        L9_2 = L9_2.calc_distance_linear
        L10_2 = L8_2.position
        L11_2 = A1_2.unit
        L11_2 = L11_2.position
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = A1_2.affected_units
        L10_2 = L10_2[L8_2]
        if not L10_2 then
          L10_2 = 0
        end
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A1_2.target_list
        L13_2 = {}
        L13_2.time = L10_2
        L13_2.distance = L9_2
        L13_2.unit = L8_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = A1_2.target_list
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.time
    L3_3 = A1_3.time
    if L2_3 == L3_3 then
      L2_3 = A0_3.distance
      L3_3 = A1_3.distance
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    L2_3 = A0_3.time
    L3_3 = A1_3.time
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.target_list
  L4_2 = L4_2[1]
  if L4_2 then
    L5_2 = A1_2.affected_units
    L6_2 = L4_2.unit
    L7_2 = A1_2.affected_units
    L8_2 = L4_2.unit
    L7_2 = L7_2[L8_2]
    if not L7_2 then
      L7_2 = 0
    end
    L7_2 = L7_2 + 1
    L5_2[L6_2] = L7_2
    L5_2 = L4_2.unit
    A1_2.target = L5_2
    L5_2 = A1_2.target
    return L5_2
  end
  L5_2 = A1_2.target
  return L5_2
end

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.attack_counter
  if 2 < L6_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L4_2 = L4_2 * L6_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L21_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSlayer_atk
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L3_1[L2_2]
    L7_2 = L7_2.atk_bullet
    L6_2.tile_art = L7_2
    L7_2 = L3_1[L2_2]
    L7_2 = L7_2.atk_bullet_scale
    L6_2.scale = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

L23_1 = hero
L24_1 = override_method
L25_1 = hero
L25_1 = L25_1.reset
L26_1 = L22_1
L24_1 = L24_1(L25_1, L26_1)
L23_1.reset = L24_1

function L23_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroSlayer_atk
if L24_1 then
  L25_1 = override_method
  L26_1 = L24_1.preload_resources
  L27_1 = L23_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.preload_resources = L25_1
end
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroSlayer_ult
if L25_1 then
  L26_1 = override_method
  L27_1 = L25_1.calc_events_multiplier
  L28_1 = L6_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.calc_events_multiplier = L26_1
  L27_1 = L25_1
  L26_1 = L25_1.register_additional_buff
  L28_1 = L1_1
  L26_1(L27_1, L28_1)
  L26_1 = override_method
  L27_1 = L25_1.start
  L28_1 = L7_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.start = L26_1
  L26_1 = override_method
  L27_1 = L25_1.finish
  L28_1 = L9_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.finish = L26_1
  L26_1 = override_method
  L27_1 = L25_1.take_effect_at
  L28_1 = L8_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.take_effect_at = L26_1
  L26_1 = override_method
  L27_1 = L25_1.take_effect_on
  L28_1 = L5_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.take_effect_on = L26_1
  L26_1 = override_method
  L27_1 = L25_1.select_target
  L28_1 = L10_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.select_target = L26_1
end
L26_1 = hero
L26_1 = L26_1.skills
L26_1 = L26_1.HeroSlayer_atk2
if L26_1 then
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_effect
  L29_1 = Defs
  L29_1 = L29_1.effects
  L29_1 = L29_1.by_name
  L30_1 = hero
  L30_1 = L30_1.def
  L30_1 = L30_1.skelet
  L30_1 = L3_1[L30_1]
  L30_1 = L30_1.sp2_area_effect
  L29_1 = L29_1[L30_1]
  L27_1(L28_1, L29_1)
  L27_1 = override_method
  L28_1 = L26_1.calc_events_multiplier
  L29_1 = L11_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.calc_events_multiplier = L27_1
  L27_1 = override_method
  L28_1 = L26_1.take_effect_at
  L29_1 = L14_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.take_effect_at = L27_1
end
L27_1 = hero
L27_1 = L27_1.skills
L27_1 = L27_1.HeroSlayer_atk3
if L27_1 then
  L28_1 = {}
  L27_1.target_list = L28_1
  L28_1 = override_method
  L29_1 = L27_1.calc_events_multiplier
  L30_1 = L15_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.calc_events_multiplier = L28_1
  L29_1 = L27_1
  L28_1 = L27_1.register_additional_buff
  L30_1 = L1_1
  L28_1(L29_1, L30_1)
  L28_1 = override_method
  L29_1 = L27_1.start
  L30_1 = L16_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.start = L28_1
  L28_1 = override_method
  L29_1 = L27_1.finish
  L30_1 = L18_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.finish = L28_1
  L28_1 = override_method
  L29_1 = L27_1.power
  L30_1 = L20_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.power = L28_1
  L28_1 = override_method
  L29_1 = L27_1.take_effect_at
  L30_1 = L17_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.take_effect_at = L28_1
  L28_1 = override_method
  L29_1 = L27_1.select_target
  L30_1 = L19_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.select_target = L28_1
end
L28_1 = hero
L28_1 = L28_1.skills
L28_1 = L28_1.HeroSlayer_pasv2
if L28_1 then
  L29_1 = override_method
  L30_1 = L28_1.calc_events_multiplier
  L31_1 = L21_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.calc_events_multiplier = L29_1
  L29_1 = override_method
  L30_1 = L25_1.power
  L31_1 = L4_1
  L29_1 = L29_1(L30_1, L31_1)
  L25_1.power = L29_1
end

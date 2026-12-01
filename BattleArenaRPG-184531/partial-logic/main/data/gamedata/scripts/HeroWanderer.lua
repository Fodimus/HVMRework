-- Partial decompilation of the published client. See the omissions in this file.
-- Verified full bytecode listing: ../../../../../decompiled/disassembly/main/data/gamedata/scripts/HeroWanderer.lua.disasm

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = 5019
L3_1 = 1536
L4_1 = 165
L5_1 = {}
L6_1 = {}
L6_1.atk_goal = "HeroWanderer_atk_goal"
L6_1.atk_bullet = "animation_HeroWanderer_atk_bullet"
L6_1.sp3_area = "HeroWanderer#animation_HeroWanderer_sp3_tornado"
L6_1.sp3_area_effect = "HeroWanderer_sp3_tornado"
L6_1.pasv_holo_skelet = "HeroWanderer_pasv_holo"
L6_1.pasv_fire = "HeroPunisher_flame"
L5_1.HeroWanderer = L6_1
L6_1 = {}
L6_1.atk_goal = "HeroWanderer_atk_goal"
L6_1.atk_bullet = "animation_HeroWanderer_atk_bullet"
L6_1.sp3_area = "HeroWanderer#animation_HeroWanderer_sp3_tornado"
L6_1.sp3_area_effect = "HeroWanderer_sp3_tornado"
L6_1.pasv_holo_skelet = "HeroWanderer_pasv_holo_rare_1"
L6_1.pasv_fire = "HeroPunisher_flame"
L5_1.HeroWanderer_rare_1 = L6_1
L6_1 = {}
L6_1.atk_goal = "HeroWanderer_epic_1_atk_goal"
L6_1.atk_bullet = "animation_HeroWanderer_epic_1_atk_bullet"
L6_1.sp3_area = "HeroWanderer_epic_1#animation_HeroWanderer_epic_1_sp3_tornado"
L6_1.sp3_area_effect = "HeroWanderer_epic_1_sp3_tornado"
L6_1.pasv_holo_skelet = "HeroWanderer_pasv_holo_epic_1"
L6_1.pasv_fire = "HeroPunisher_flame"
L5_1.HeroWanderer_epic_1 = L6_1
L6_1 = {}
L6_1.atk_goal = "HeroWanderer_atk_goal"
L6_1.atk_bullet = "animation_HeroWanderer_atk_bullet"
L6_1.sp3_area = "HeroWanderer#animation_HeroWanderer_sp3_tornado"
L6_1.sp3_area_effect = "HeroWanderer_sp3_tornado"
L6_1.pasv_holo_skelet = "HeroWanderer_pasv_holo_epic_2"
L6_1.pasv_fire = "HeroPunisher_flame"
L5_1.HeroWanderer_epic_2 = L6_1
L6_1 = {}
L6_1.atk_goal = "HeroWanderer_epic_1_atk_goal"
L6_1.atk_bullet = "animation_HeroWanderer_epic_1_atk_bullet"
L6_1.sp3_area = "HeroWanderer_epic_1#animation_HeroWanderer_epic_1_sp3_tornado"
L6_1.sp3_area_effect = "HeroWanderer_epic_1_sp3_tornado"
L6_1.pasv_holo_skelet = "HeroWanderer_pasv_holo_epic_3"
L6_1.pasv_fire = "HeroPunisher_flame"
L5_1.HeroWanderer_epic_3 = L6_1
L6_1 = {}
L6_1.atk_goal = "HeroWanderer_atk_goal"
L6_1.atk_bullet = "animation_HeroWanderer_atk_bullet"
L6_1.sp3_area = "HeroWanderer#animation_HeroWanderer_sp3_tornado"
L6_1.sp3_area_effect = "HeroWanderer_sp3_tornado"
L6_1.pasv_holo_skelet = "HeroWanderer_pasv_holo_epic_4"
L6_1.pasv_fire = "HeroPunisher_flame"
L5_1.HeroWanderer_epic_4 = L6_1
L6_1 = {}
L6_1.atk_goal = "HeroWanderer_epic_5_atk_goal"
L6_1.atk_bullet = "animation_HeroWanderer_epic_5_atk_bullet"
L6_1.sp3_area = "HeroWanderer_epic_5#animation_HeroWanderer_epic_5_sp3_tornado"
L6_1.sp3_area_effect = "HeroWanderer_epic_5_sp3_tornado"
L6_1.pasv_holo_skelet = "HeroWanderer_pasv_holo_epic_5"
L6_1.pasv_fire = "HeroPunisher_flame_skin_206"
L5_1.HeroWanderer_epic_5 = L6_1
L6_1 = {}
L6_1.atk_goal = "HeroWanderer_epic_1_atk_goal"
L6_1.atk_bullet = "animation_HeroWanderer_epic_1_atk_bullet"
L6_1.sp3_area = "HeroWanderer_epic_1#animation_HeroWanderer_epic_1_sp3_tornado"
L6_1.sp3_area_effect = "HeroWanderer_epic_1_sp3_tornado"
L6_1.pasv_holo_skelet = "HeroWanderer_pasv_holo_epic_6"
L6_1.pasv_fire = "HeroPunisher_flame"
L5_1.HeroWanderer_epic_6 = L6_1
L6_1 = {}
L6_1.atk_goal = "HeroWanderer_atk_goal"
L6_1.atk_bullet = "animation_HeroWanderer_atk_bullet"
L6_1.sp3_area = "HeroWanderer#animation_HeroWanderer_sp3_tornado"
L6_1.sp3_area_effect = "HeroWanderer_sp3_tornado"
L6_1.pasv_holo_skelet = "HeroWanderer_pasv_holo_epic_7"
L6_1.pasv_fire = "HeroPunisher_flame"
L5_1.HeroWanderer_epic_7 = L6_1
L6_1 = {}
L6_1.atk_goal = "HeroWanderer_epic_1_atk_goal"
L6_1.atk_bullet = "animation_HeroWanderer_epic_1_atk_bullet"
L6_1.sp3_area = "HeroWanderer_epic_1#animation_HeroWanderer_epic_1_sp3_tornado"
L6_1.sp3_area_effect = "HeroWanderer_epic_1_sp3_tornado"
L6_1.pasv_holo_skelet = "HeroWanderer_pasv_holo_epic_8"
L6_1.pasv_fire = "HeroPunisher_flame"
L5_1.HeroWanderer_epic_8 = L6_1
L6_1 = {}
L6_1.atk_goal = "HeroWanderer_epic_9_atk_goal"
L6_1.atk_bullet = "animation_HeroWanderer_epic_9_atk_bullet"
L6_1.sp3_area = "HeroWanderer#animation_HeroWanderer_sp3_tornado"
L6_1.sp3_area_effect = "HeroWanderer_sp3_tornado"
L6_1.pasv_holo_skelet = "HeroWanderer_pasv_holo_epic_9"
L6_1.pasv_fire = "HeroPunisher_flame"
L5_1.HeroWanderer_epic_9 = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroWanderer_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroWanderer_pasv2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L5_1[L2_2]
    L8_2 = L8_2.atk_bullet
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L5_1[L2_2]
    L9_2 = L9_2.atk_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L5_1[L2_2]
    L8_2 = L8_2.atk_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.buff_def
    L7_2 = {}
    L8_2 = L5_1[L2_2]
    L8_2 = L8_2.pasv_fire
    L7_2.effect_name = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L5_1[L2_2]
    L9_2 = L9_2.pasv_fire
    L8_2 = L8_2[L9_2]
    L7_2.effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.buff_def = L5_2
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroWanderer_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A1_2.unit
    L5_2 = L5_2.skills
    L5_2 = L5_2.HeroWanderer_pasv2
    L7_2 = L5_2
    L6_2 = L5_2.take_effect_on
    L8_2 = A2_2
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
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
  L6_2 = L2_1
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

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L2_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.skill_atk3_affected_units
    L4_2 = L4_2[A2_2]
    if not L4_2 then
      L5_2 = A1_2.caster
      L5_2 = L5_2.skills
      L5_2 = L5_2.HeroWanderer_atk3
      L7_2 = L5_2
      L6_2 = L5_2.take_effect_on
      L8_2 = A2_2
      L9_2 = A1_2.caster
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = A1_2.skill_atk3_affected_units
      L6_2[A2_2] = true
    end
  end
  return L3_2
end

function L12_1(A0_2, A1_2, A2_2)
  -- The decompiler could not reconstruct this function. Refer to the full listing above.
  -- Original prototype main/f6, listing line 616, source lines 177-186.
  error("Unrecovered function: L12_1 (unluac line 254)", 2)
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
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
  L9_2 = L5_1[L9_2]
  L9_2 = L9_2.sp3_area
  L8_2.effect = L9_2
  L8_2.interval = 0.1
  L8_2.time = 10
  L8_2.z = 1
  L9_2 = L4_2.direction
  L9_2 = L9_2 == -1
  L8_2.reflection = L9_2
  L9_2 = {}
  L9_2.caster = L4_2
  L10_2 = A1_2.unit
  L10_2 = L10_2.direction
  L9_2.direction = L10_2
  L10_2 = {}
  L11_2 = A1_2.unit
  L11_2 = L11_2.direction
  L11_2 = L11_2 * 400
  L12_2 = 0
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.velocity = L10_2
  L9_2.end_x = L7_2
  L9_2.aoe = 80
  L9_2.step = 0
  L10_2 = {}
  L9_2.skill_atk3_affected_units = L10_2
  L10_2 = L0_1.create
  L11_2 = L4_2
  L12_2 = L8_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = override_method
  L12_2 = L10_2.update
  L13_2 = L12_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.update = L11_2
  L11_2 = override_method
  L12_2 = L10_2.take_effect_on
  L13_2 = L11_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.take_effect_on = L11_2
  L11_2 = L4_2.battle
  L12_2 = L11_2
  L11_2 = L11_2.add_area
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_idle
  L3_2(L4_2)
end

function L16_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.mDuration
  L3_2 = L3_2 - A2_2
  A1_2.mDuration = L3_2
  L4_2 = A1_2
  L3_2 = A1_2.check_alive_ally
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    A1_2.last_cast = true
    L4_2 = A1_2
    L3_2 = A1_2.do_die
    L3_2(L4_2)
  else
    L3_2 = A1_2.mDuration
    if L3_2 <= 0 then
      L3_2 = A1_2.last_cast
      if not L3_2 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.HeroWanderer_pasv_holo_atk
        L5_2 = L3_2
        L4_2 = L3_2.take_effect_at
        L6_2 = A1_2.target_position
        L4_2(L5_2, L6_2)
        A1_2.last_cast = true
        L5_2 = A1_2
        L4_2 = A1_2.do_die
        L4_2(L5_2)
    end
    else
      L3_2 = A0_2
      L4_2 = A1_2
      L5_2 = A2_2
      L3_2(L4_2, L5_2)
    end
  end
end

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.config
  L4_2 = L4_2.summoner
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroWanderer_pasv
  L7_2 = L5_2
  L6_2 = L5_2.power
  L8_2 = L4_2
  L9_2 = A3_2
  return L6_2(L7_2, L8_2, L9_2)
end

function L19_1(A0_2, A1_2)
  local L2_2
  L2_2 = true
  return L2_2
end

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroWanderer_pasv
  L3_2 = A0_2.def
  L3_2 = L3_2.skelet
  L3_2 = L5_1[L3_2]
  L3_2 = L3_2.pasv_holo_skelet
  L4_2 = {}
  L5_2 = L3_1
  L4_2.id = L5_2
  L5_2 = L2_2.level
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.level = L5_2
  L5_2 = A0_2.stars
  L4_2.stars = L5_2
  L5_2 = A0_2.rank
  L4_2.rank = L5_2
  L5_2 = A0_2.proto
  L5_2 = L5_2.selected_at
  L4_2.selected_at = L5_2
  L5_2 = {}
  L5_2.relic_untargetable = true
  L5_2.is_monster = true
  L5_2.estimate_rank = true
  L6_2 = A0_2.config
  L6_2 = L6_2.hp_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.hp_mod = L6_2
  L6_2 = A0_2.config
  L6_2 = L6_2.dps_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.dps_mod = L6_2
  L6_2 = Unit
  L6_2 = L6_2.create
  L7_2 = L4_2
  L8_2 = A0_2.self_camp
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = {}
  L6_2.passive_skill_list = L7_2
  L7_2 = {}
  L6_2.aura_skill_list = L7_2
  L7_2 = {}
  L6_2.negative_aura_skill_list = L7_2
  L6_2.mDuration = 2
  L7_2 = L6_2.skills
  L7_2 = L7_2.HeroWanderer_pasv_holo_atk
  if L7_2 then
    L8_2 = override_method
    L9_2 = L7_2.power
    L10_2 = L18_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.power = L8_2
  end
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = L6_2.def
  L10_2 = {}
  L10_2.skelet = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  L6_2.def = L8_2
  L9_2 = L6_2
  L8_2 = L6_2.change_unit_skeleton
  L10_2 = 1
  L11_2 = L3_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L9_2 = L4_1
  L8_2 = L8_2[L9_2]
  L10_2 = L6_2
  L9_2 = L6_2.add_buff
  L11_2 = L8_2
  L12_2 = A0_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A0_2.direction
  L6_2.direction = L9_2
  L9_2 = A0_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.summon_unit
  L11_2 = L6_2
  L12_2 = A1_2
  L13_2 = A0_2
  L14_2 = "Birth"
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L10_2 = L6_2
  L9_2 = L6_2.hide_hp_at_start
  L9_2(L10_2)
  L9_2 = override_method
  L10_2 = L6_2.get_hp_bar_visible
  L11_2 = L16_1
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.get_hp_bar_visible = L9_2
  L10_2 = L6_2
  L9_2 = L6_2.add_hide_hp
  L9_2(L10_2)
  L9_2 = override_method
  L10_2 = L6_2.process_ai
  L11_2 = L15_1
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.process_ai = L9_2
  L9_2 = override_method
  L10_2 = L6_2.update
  L11_2 = L17_1
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.update = L9_2
  L9_2 = override_method
  L10_2 = L6_2.on_end_battle
  L11_2 = L14_1
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.on_end_battle = L9_2
  L9_2 = override_method
  L10_2 = L6_2.is_invulnerable
  L11_2 = L19_1
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.is_invulnerable = L9_2
  return L6_2
end

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A1_2.state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.dying
  if L3_2 == L4_2 then
    L3_2 = A1_2.need_cast_pasv
    if L3_2 then
      L3_2 = A1_2.battle
      L3_2 = L3_2.rand
      L4_2 = nil
      L5_2 = A1_2.battle
      L5_2 = L5_2.stage_rect
      L5_2 = L5_2.maxX
      L6_2 = 1
      L7_2 = 3
      L8_2 = 1
      for L9_2 = L6_2, L7_2, L8_2 do
        L10_2 = {}
        L12_2 = L3_2
        L11_2 = L3_2.random
        L13_2 = 100
        L14_2 = L5_2 - 100
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L12_2 = A1_2.position
        L12_2 = L12_2[2]
        L10_2[1] = L11_2
        L10_2[2] = L12_2
        L4_2 = L10_2
        L10_2 = L20_1
        L11_2 = A1_2
        L12_2 = L4_2
        L10_2(L11_2, L12_2)
      end
      A1_2.need_cast_pasv = nil
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L22_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.check_alive_ally
  L2_2 = L2_2(L3_2)
  A1_2.need_cast_pasv = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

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
  L6_2 = L5_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

L24_1 = hero
L25_1 = override_method
L26_1 = hero
L26_1 = L26_1.reset
L27_1 = L6_1
L25_1 = L25_1(L26_1, L27_1)
L24_1.reset = L25_1
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroWanderer_atk
if L24_1 then
  L26_1 = L24_1
  L25_1 = L24_1.register_additional_effect
  L27_1 = Defs
  L27_1 = L27_1.effects
  L27_1 = L27_1.by_name
  L28_1 = hero
  L28_1 = L28_1.def
  L28_1 = L28_1.skelet
  L28_1 = L5_1[L28_1]
  L28_1 = L28_1.atk_goal
  L27_1 = L27_1[L28_1]
  L25_1(L26_1, L27_1)
  L25_1 = override_method
  L26_1 = L24_1.preload_resources
  L27_1 = L23_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.preload_resources = L25_1
end
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroWanderer_ult
if L25_1 then
  L27_1 = L25_1
  L26_1 = L25_1.register_additional_buff
  L28_1 = L2_1
  L26_1(L27_1, L28_1)
  L26_1 = override_method
  L27_1 = L25_1.start
  L28_1 = L9_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.start = L26_1
  L26_1 = override_method
  L27_1 = L25_1.finish
  L28_1 = L10_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.finish = L26_1
end
L26_1 = hero
L26_1 = L26_1.skills
L26_1 = L26_1.HeroWanderer_atk3
if L26_1 then
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_effect
  L29_1 = Defs
  L29_1 = L29_1.effects
  L29_1 = L29_1.by_name
  L30_1 = hero
  L30_1 = L30_1.def
  L30_1 = L30_1.skelet
  L30_1 = L5_1[L30_1]
  L30_1 = L30_1.sp3_area_effect
  L29_1 = L29_1[L30_1]
  L27_1(L28_1, L29_1)
  L27_1 = override_method
  L28_1 = L26_1.take_effect_on
  L29_1 = L13_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.take_effect_at = L27_1
end
L27_1 = hero
L27_1 = L27_1.skills
L27_1 = L27_1.HeroWanderer_pasv
if L27_1 then
  L28_1 = hero
  L29_1 = L28_1
  L28_1 = L28_1.register_additional_unit
  L30_1 = L3_1
  L31_1 = {}
  L32_1 = "Death"
  L33_1 = "Damaged"
  L34_1 = "Birth"
  L35_1 = "atk"
  L31_1[1] = L32_1
  L31_1[2] = L33_1
  L31_1[3] = L34_1
  L31_1[4] = L35_1
  L28_1(L29_1, L30_1, L31_1)
  L28_1 = hero
  L29_1 = L28_1
  L28_1 = L28_1.register_additional_skelet
  L30_1 = hero
  L30_1 = L30_1.def
  L30_1 = L30_1.skelet
  L30_1 = L5_1[L30_1]
  L30_1 = L30_1.pasv_holo_skelet
  L31_1 = {}
  L32_1 = "Appear"
  L33_1 = "End"
  L34_1 = "Idle"
  L31_1[1] = L32_1
  L31_1[2] = L33_1
  L31_1[3] = L34_1
  L28_1(L29_1, L30_1, L31_1)
  L28_1 = hero
  L29_1 = override_method
  L30_1 = hero
  L30_1 = L30_1.set_death_action
  L31_1 = L22_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.set_death_action = L29_1
  L28_1 = hero
  L29_1 = override_method
  L30_1 = hero
  L30_1 = L30_1.update
  L31_1 = L21_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.update = L29_1
end
L28_1 = hero
L28_1 = L28_1.skills
L28_1 = L28_1.HeroWanderer_pasv2
if L28_1 then
  L30_1 = L28_1
  L29_1 = L28_1.register_additional_effect
  L31_1 = Defs
  L31_1 = L31_1.effects
  L31_1 = L31_1.by_name
  L32_1 = hero
  L32_1 = L32_1.def
  L32_1 = L32_1.skelet
  L32_1 = L5_1[L32_1]
  L32_1 = L32_1.pasv_fire
  L31_1 = L31_1[L32_1]
  L29_1(L30_1, L31_1)
  L29_1 = override_method
  L30_1 = L25_1.take_effect_on
  L31_1 = L8_1
  L29_1 = L29_1(L30_1, L31_1)
  L25_1.take_effect_on = L29_1
  L29_1 = override_method
  L30_1 = L25_1.power
  L31_1 = L7_1
  L29_1 = L29_1(L30_1, L31_1)
  L25_1.power = L29_1
end

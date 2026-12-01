-- Partial decompilation of the published client. See the omissions in this file.
-- Verified full bytecode listing: ../../../../../../decompiled/disassembly/main/data/scripts/model/battle/unit.lua.disasm

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.skill"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.buff"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.buffs.defend"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.engine"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.entity"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.relic"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.battle.resonance"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.attribs"
L10_1 = L10_1(L11_1)

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.name
  L1_2 = L1_2(L2_2)
  L2_2 = "("
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A0_2.position
  L4_2 = L4_2[1]
  L3_2 = L3_2(L4_2)
  L4_2 = ", "
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = A0_2.position
  L6_2 = L6_2[2]
  L5_2 = L5_2(L6_2)
  L6_2 = ")"
  L1_2 = L1_2 .. L2_2 .. L3_2 .. L4_2 .. L5_2 .. L6_2
  return L1_2
end

L12_1 = 5020
L13_1 = L0_1.class
L14_1 = L7_1
L13_1 = L13_1(L14_1)

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L13_1
  L4_2 = A0_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.set_camp
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  return L3_2
end

L13_1.create = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L13_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = assert
  L4_2 = A1_2.level
  L3_2 = L3_2(L4_2)
  A0_2.level = L3_2
  L3_2 = A1_2.stars
  if not L3_2 then
    L3_2 = 1
  end
  A0_2.stars = L3_2
  A0_2.proto = A1_2
  A0_2.config = A2_2
  L3_2 = A2_2.estimate_rank
  if L3_2 then
    L3_2 = math
    L3_2 = L3_2.min
    L4_2 = math
    L4_2 = L4_2.floor
    L5_2 = A0_2.level
    L5_2 = L5_2 + 9
    L5_2 = L5_2 / 10
    L4_2 = L4_2(L5_2)
    L5_2 = L6_1.max_promote_level
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.rank = L3_2
    L3_2 = A0_2.level
    L3_2 = L3_2 - 1
    L3_2 = L3_2 % 10
    L3_2 = L3_2 / 10
    A0_2.rank_ratio = L3_2
  else
    L3_2 = math
    L3_2 = L3_2.floor
    L4_2 = A1_2.rank
    if not L4_2 then
      L4_2 = 1
    end
    L3_2 = L3_2(L4_2)
    A0_2.rank = L3_2
    A0_2.rank_ratio = 0
  end
  L4_2 = A0_2
  L3_2 = A0_2.init_data
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L13_1._init = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = assert
  L4_2 = L1_1.units
  L4_2 = L4_2.by_id
  L5_2 = A1_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = "unknown unit id:"
  L6_2 = A1_2.id
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.active_skin
  if L4_2 then
    L4_2 = A1_2.active_skin
    if 0 < L4_2 then
      L4_2 = A1_2.active_skin
      A0_2.active_skin = L4_2
      L4_2 = L1_1.skins
      L4_2 = L4_2.by_id
      L5_2 = A1_2.active_skin
      L4_2 = L4_2[L5_2]
      if L4_2 then
        L5_2 = L4_2.skelet
        L6_2 = L3_2.skelet
        if L5_2 ~= L6_2 then
          L5_2 = L0_1.wraptable
          L6_2 = L3_2
          L7_2 = {}
          L8_2 = L4_2.skelet
          L7_2.skelet = L8_2
          L5_2 = L5_2(L6_2, L7_2)
          L3_2 = L5_2
        end
      end
  end
  else
    L4_2 = L1_1.units_additional_appearance
    L4_2 = L4_2.by_unit_id
    L5_2 = L3_2.id
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L5_2 = A0_2.proto
      L5_2 = L5_2.selected_at
      L6_2 = L1_1
      L7_2 = L6_2
      L6_2 = L6_2.get_unit_skelet
      L8_2 = L3_2.id
      L9_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      if L6_2 then
        L7_2 = L3_2.skelet
        if L6_2 ~= L7_2 then
          L7_2 = L0_1.wraptable
          L8_2 = L3_2
          L9_2 = {}
          L9_2.skelet = L6_2
          L7_2 = L7_2(L8_2, L9_2)
          L3_2 = L7_2
        end
      end
    else
      L5_2 = L1_1
      L6_2 = L5_2
      L5_2 = L5_2.find_default_skin
      L7_2 = L3_2.id
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L6_2 = L5_2.skelet
        L7_2 = L3_2.skelet
        if L6_2 ~= L7_2 then
          L6_2 = L0_1.wraptable
          L7_2 = L3_2
          L8_2 = {}
          L9_2 = L5_2.skelet
          L8_2.skelet = L9_2
          L6_2 = L6_2(L7_2, L8_2)
          L3_2 = L6_2
        end
      end
    end
  end
  A0_2.def = L3_2
  L4_2 = {}
  L5_2 = A0_2.def
  L5_2 = L5_2.skelet
  L4_2[1] = L5_2
  A0_2.skelet_stack = L4_2
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.get_animations_info
  L6_2 = A0_2.def
  L6_2 = L6_2.skelet
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2.scale
  A0_2.skelet_scale = L4_2
  A0_2.will_cast_manual_skill = true
  if not A2_2 then
    L4_2 = {}
    A2_2 = L4_2
  end
  L4_2 = A2_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  A2_2.hp_mod = L4_2
  L4_2 = A2_2.pd_mod
  if not L4_2 then
    L4_2 = 1
  end
  A2_2.pd_mod = L4_2
  L4_2 = A2_2.size_mod
  if not L4_2 then
    L4_2 = 1
  end
  A2_2.size_mod = L4_2
  L4_2 = A2_2.money
  if not L4_2 then
    L4_2 = 0
  end
  A2_2.money = L4_2
  L4_2 = A2_2.script
  if not L4_2 then
    L4_2 = ""
  end
  A2_2.script = L4_2
  L4_2 = A2_2.money
  A0_2.money = L4_2
  L4_2 = assert
  L5_2 = A0_2.rank
  L4_2(L5_2)
  L4_2 = A0_2.rank
  if L4_2 < 1 then
    A0_2.rank = 1
  end
  L4_2 = L1_1.ranks
  L4_2 = L4_2.by_id
  L5_2 = A0_2.def
  L5_2 = L5_2.id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.ranks
  L5_2 = A0_2.rank
  L4_2 = L4_2[L5_2]
  A0_2.rank_def = L4_2
  L4_2 = L1_1.ranks
  L4_2 = L4_2.by_id
  L5_2 = A0_2.def
  L5_2 = L5_2.id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.ranks
  L5_2 = A0_2.rank
  L5_2 = L5_2 + 1
  L4_2 = L4_2[L5_2]
  A0_2.next_rank_def = L4_2
  L4_2 = L6_1.unit_state
  L4_2 = L4_2.idle
  A0_2.state = L4_2
  L4_2 = {}
  A0_2.buff_effects = L4_2
  L4_2 = {}
  A0_2.buff_list = L4_2
  A0_2.idle_action = "Idle"
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  A0_2.walk_velocity = L4_2
  A0_2.knock_up_time = -1
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  A0_2.knock_up_v = L4_2
  L4_2 = A0_2.def
  L4_2 = L4_2.collide_radius
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = A2_2.size_mod
  L4_2 = L4_2 * L5_2
  A0_2.radius = L4_2
  L4_2 = L6_1.camp
  L4_2 = L4_2.left
  A0_2.self_camp = L4_2
  L4_2 = L6_1.camp
  L4_2 = L4_2.right
  A0_2.opp_camp = L4_2
  L4_2 = {}
  A0_2.skill_list = L4_2
  L4_2 = {}
  A0_2.passive_skill_list = L4_2
  L4_2 = {}
  A0_2.aura_skill_list = L4_2
  L4_2 = {}
  A0_2.negative_aura_skill_list = L4_2
  L4_2 = {}
  A0_2.unremovable_effects = L4_2
  A0_2.attack_range = 0
  L4_2 = A0_2.def
  L4_2 = L4_2.init_global_cd
  if not L4_2 then
    L4_2 = 0
  end
  A0_2.global_cd = L4_2
  L4_2 = A0_2.def
  L4_2 = L4_2.anim_speed
  if not L4_2 then
    L4_2 = 1
  end
  A0_2.animation_speed = L4_2
  A0_2.action_name = nil
  A0_2.action_duration = 0
  A0_2.action_elapsed = 0
  A0_2.hp = 0
  A0_2.mp = 0
  A0_2.gs = 0
  A0_2.hide_hp_level = 0
  L4_2 = {}
  A0_2.orig_attribs = L4_2
  L4_2 = {}
  A0_2.skin_attribs = L4_2
  L4_2 = {}
  A0_2.runes_attribs = L4_2
  L4_2 = {}
  A0_2.paragon_attribs = L4_2
  L4_2 = {}
  A0_2.attribs = L4_2
  L4_2 = L13_1.calc_potential_proc
  L5_2 = A1_2.owner_potential
  if not L5_2 then
    L5_2 = 0
  end
  L4_2 = L4_2(L5_2)
  A0_2.atk_bonus = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.init_skills
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.init_relic
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.init_resonance
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.init_attribs
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.init_hp_mp_info
  L4_2(L5_2)
  L4_2 = A2_2.script
  if L4_2 ~= "" then
    L4_2 = A2_2.script
    if L4_2 then
      goto lbl_247
    end
  end
  L4_2 = A0_2.def
  L4_2 = L4_2.script
  ::lbl_247::
  if L4_2 ~= "" then
    L5_2 = L5_1.load_script
    L6_2 = L4_2
    L7_2 = L13_1
    L8_2 = "hero"
    L9_2 = A0_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    A0_2.script = L5_2
    L5_2 = A0_2.script
    if L5_2 then
      L5_2 = A0_2.script
      L5_2()
    else
      L5_2 = log
      L5_2 = L5_2.error
      L6_2 = "failed loading unit script "
      L7_2 = L4_2
      L6_2 = L6_2 .. L7_2
      L5_2(L6_2)
    end
  end
  L5_2 = ipairs
  L6_2 = A0_2.skill_list
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.basic_skill
    if L9_2 ~= L10_2 then
      L11_2 = L9_2
      L10_2 = L9_2.calc_gs
      L12_2 = L13_1.attribs_gs
      L10_2 = L10_2(L11_2, L12_2)
      L10_2 = L10_2 / 100
      L11_2 = A0_2.gs
      L11_2 = L11_2 + L10_2
      A0_2.gs = L11_2
    end
  end
end

L13_1.init_data = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L2_2 = A0_2.def
  L2_2 = L2_2.id
  L1_2.id = L2_2
  L2_2 = A0_2.camp
  L1_2.camp = L2_2
  L2_2 = A0_2.unit_id
  L1_2.unit_id = L2_2
  L2_2 = A0_2.rank
  L1_2.rank = L2_2
  L2_2 = A0_2.stars
  L1_2.stars = L2_2
  L2_2 = A0_2.level
  L1_2.level = L2_2
  L1_2.damage_done = 0
  L1_2.damage_taken = 0
  L1_2.heal_done = 0
  L1_2.shield_taken = 0
  L1_2.bonus_damage_done = 0
  L1_2.damage_done_summoned = 0
  return L1_2
end

L13_1.dump_for_stat = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = "??"
  L2_2 = A0_2.proto
  if L2_2 then
    L2_2 = A0_2.proto
    L2_2 = L2_2.id
    if L2_2 then
      L2_2 = A0_2.proto
      L1_2 = L2_2.id
  end
  else
    L2_2 = A0_2.def
    if L2_2 then
      L2_2 = A0_2.def
      L2_2 = L2_2.id
      if L2_2 then
        L2_2 = A0_2.def
        L1_2 = L2_2.id
    end
    else
      L2_2 = A0_2.unit_id
      if L2_2 then
        L1_2 = A0_2.unit_id
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.is_hero
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = "[hero:"
    L3_2 = L1_2
    L4_2 = "*"
    L5_2 = A0_2.proto
    L5_2 = L5_2.level
    L6_2 = "]"
    L2_2 = L2_2 .. L3_2 .. L4_2 .. L5_2 .. L6_2
    return L2_2
  else
    L3_2 = A0_2
    L2_2 = A0_2.is_monster
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = "[mons:"
      L3_2 = L1_2
      L4_2 = "]"
      L2_2 = L2_2 .. L3_2 .. L4_2
      return L2_2
    else
      L3_2 = A0_2
      L2_2 = A0_2.is_pet
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = "[pet:"
        L3_2 = L1_2
        L4_2 = "]"
        L2_2 = L2_2 .. L3_2 .. L4_2
        return L2_2
      else
        L2_2 = "[unit:"
        L3_2 = L1_2
        L4_2 = "]"
        L2_2 = L2_2 .. L3_2 .. L4_2
        return L2_2
      end
    end
  end
end

L13_1.name = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.def
  L1_2 = L1_2.unit_type
  L2_2 = L6_1.unit_type
  L2_2 = L2_2.hero
  L1_2 = A0_2.config
  L1_2 = L1_2.is_monster
  L1_2 = L1_2 == L2_2 and L1_2
  return L1_2
end

L13_1.is_hero = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.def
  L1_2 = L1_2.unit_type
  L2_2 = L6_1.unit_type
  L2_2 = L2_2.pet
  L1_2 = A0_2.config
  L1_2 = L1_2.is_monster
  L1_2 = L1_2 == L2_2 and L1_2
  return L1_2
end

L13_1.is_pet = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.def
  L1_2 = L1_2.unit_type
  L2_2 = L6_1.unit_type
  L2_2 = L2_2.titan
  L1_2 = A0_2.config
  L1_2 = L1_2.is_monster
  L1_2 = L1_2 == L2_2 and L1_2
  return L1_2
end

L13_1.is_titan = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.is_alive
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.change_state
    L3_2 = L6_1.unit_state
    L3_2 = L3_2.idle
    L1_2(L2_2, L3_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.change_state
    L3_2 = L6_1.unit_state
    L3_2 = L3_2.dead
    L1_2(L2_2, L3_2)
    A0_2.has_corpse = false
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_init_dir
  L1_2 = L1_2(L2_2)
  A0_2.direction = L1_2
  L1_2 = {}
  A0_2.buff_effects = L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.init_global_cd
  if not L1_2 then
    L1_2 = 0
  end
  A0_2.global_cd = L1_2
  A0_2.current_skill = nil
  A0_2.manually_casting = false
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "reset"
  A0_2.action_name = nil
  A0_2.action_duration = 0
  A0_2.action_elapsed = 0
  L1_2 = {}
  A0_2.buff_list = L1_2
  L1_2 = ipairs
  L2_2 = A0_2.skill_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.reset
    L6_2(L7_2)
  end
  L1_2 = ipairs
  L2_2 = A0_2.relics
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.reset
    L6_2(L7_2)
  end
  L1_2 = A0_2.resonance
  if L1_2 then
    L1_2 = A0_2.resonance
    L2_2 = L1_2
    L1_2 = L1_2.reset
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.rebuild
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.init_hp_mp_info
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L13_1.reset = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.attach
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.skill_list
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L13_1.add_skill = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = 0
  L2_2 = "SKILL_LEVEL"
  L3_2 = A0_2.def
  L4_2 = A0_2.rank_def
  L5_2 = L2_2
  L6_2 = A0_2.config
  L6_2 = L6_2.estimate_rank
  if L6_2 then
    L6_2 = "E."
    L7_2 = L2_2
    L5_2 = L6_2 .. L7_2
  end
  if L4_2 then
    L6_2 = L4_2[L5_2]
    if L6_2 then
      goto lbl_19
      L1_2 = L6_2 or L1_2
    end
  end
  L1_2 = 0
  ::lbl_19::
  L6_2 = A0_2.proto
  L6_2 = L6_2.equip
  if L6_2 then
    L6_2 = 1
    L7_2 = 6
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = A0_2.proto
      L10_2 = L10_2.equip
      L10_2 = L10_2[L9_2]
      if L10_2 then
        L11_2 = L10_2.id
        if L11_2 ~= 0 then
          L11_2 = L10_2.level
          L12_2 = L1_1.items
          L12_2 = L12_2.by_id
          L13_2 = L10_2.id
          L12_2 = L12_2[L13_2]
          if L12_2 then
            L13_2 = L12_2[L2_2]
            if not L13_2 then
              L13_2 = 0
            end
            L14_2 = "INC_"
            L15_2 = L2_2
            L14_2 = L14_2 .. L15_2
            L14_2 = L12_2[L14_2]
            if not L14_2 then
              L14_2 = 0
            end
            L14_2 = L14_2 * L11_2
            L13_2 = L13_2 + L14_2
            L1_2 = L1_2 + L13_2
          end
        end
      end
    end
  end
  return L1_2
end

L13_1.calculate_SKILL_LEVEL = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  A0_2.skill_list = L1_2
  L1_2 = {}
  A0_2.aura_skill_list = L1_2
  L1_2 = {}
  A0_2.passive_skill_list = L1_2
  L1_2 = {}
  A0_2.skills = L1_2
  A0_2.manual_skill = nil
  L2_2 = A0_2
  L1_2 = A0_2.calculate_SKILL_LEVEL
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_1.skill_slots
  L4_2 = L4_2.by_id
  L5_2 = A0_2.def
  L5_2 = L5_2.id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.groups
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L1_1.skills
    L8_2 = L8_2.by_id
    L9_2 = L7_2.skill_id
    L8_2 = L8_2[L9_2]
    L9_2 = L7_2.unlock
    L10_2 = A0_2.config
    L10_2 = L10_2.is_monster
    if L10_2 then
      L9_2 = L7_2.unlock_monster
    end
    L10_2 = A0_2.rank
    if L9_2 > L10_2 then
    else
      L10_2 = 0
      L11_2 = A0_2.config
      L11_2 = L11_2.estimate_max_rank
      if L11_2 then
        L11_2 = math
        L11_2 = L11_2.floor
        L12_2 = A0_2.level
        L11_2 = L11_2(L12_2)
        L10_2 = L11_2
      else
        L11_2 = A0_2.config
        L11_2 = L11_2.estimate_skill
        if L11_2 then
          L11_2 = math
          L11_2 = L11_2.floor
          L12_2 = A0_2.level
          L11_2 = L11_2(L12_2)
          L10_2 = L11_2
        else
          L11_2 = A0_2.proto
          L11_2 = L11_2.skills
          if L11_2 then
            L11_2 = A0_2.proto
            L11_2 = L11_2.skills
            L11_2 = L11_2[L6_2]
            if not L11_2 then
              L11_2 = 0
            end
            L10_2 = L11_2 + L1_2
          end
        end
      end
      L11_2 = A0_2.def
      L11_2 = L11_2.basic_skill
      L11_2 = L11_2.id
      L12_2 = L7_2.skill_id
      if L11_2 == L12_2 then
        L10_2 = 1
      end
      if L10_2 <= 0 then
      else
        L11_2 = L8_2.active_type
        L12_2 = L6_1.skill_active_type
        L12_2 = L12_2.active
        if L11_2 == L12_2 then
          L11_2 = L2_1
          L12_2 = L8_2
          L13_2 = L7_2
          L14_2 = L10_2
          L11_2 = L11_2(L12_2, L13_2, L14_2)
          L13_2 = A0_2
          L12_2 = A0_2.add_skill
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
          L12_2 = L8_2.manual
          if L12_2 then
            A0_2.manual_skill = L11_2
          end
          L12_2 = L8_2.id
          L2_2[L12_2] = L11_2
          L12_2 = L8_2.name
          L2_2[L12_2] = L11_2
        else
          L11_2 = L8_2.active_type
          L12_2 = L6_1.skill_active_type
          L12_2 = L12_2.passive
          if L11_2 == L12_2 then
            L11_2 = table
            L11_2 = L11_2.insert
            L12_2 = A0_2.passive_skill_list
            L13_2 = {}
            L13_2.level = L10_2
            L13_2.def = L8_2
            L13_2.group_def = L7_2
            L11_2(L12_2, L13_2)
          else
            L11_2 = L8_2.active_type
            L12_2 = L6_1.skill_active_type
            L12_2 = L12_2.aura
            if L11_2 == L12_2 then
              L11_2 = table
              L11_2 = L11_2.insert
              L12_2 = A0_2.aura_skill_list
              L13_2 = {}
              L13_2.level = L10_2
              L13_2.def = L8_2
              L13_2.group_def = L7_2
              L11_2(L12_2, L13_2)
            else
              L11_2 = L8_2.active_type
              L12_2 = L6_1.skill_active_type
              L12_2 = L12_2.negative_aura
              if L11_2 == L12_2 then
                L11_2 = table
                L11_2 = L11_2.insert
                L12_2 = A0_2.negative_aura_skill_list
                L13_2 = {}
                L13_2.level = L10_2
                L13_2.def = L8_2
                L13_2.group_def = L7_2
                L11_2(L12_2, L13_2)
              else
                L11_2 = error
                L12_2 = "unexpected skill active_type"
                L11_2(L12_2)
              end
            end
          end
        end
      end
    end
  end
  L3_2 = assert
  L4_2 = A0_2.def
  L4_2 = L4_2.basic_skill_id
  L4_2 = L2_2[L4_2]
  L5_2 = "not found basic_skill_id "
  L6_2 = A0_2.def
  L6_2 = L6_2.basic_skill_id
  L7_2 = " for "
  L8_2 = A0_2.def
  L8_2 = L8_2.id
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.basic_skill = L3_2
  L4_2 = L3_2.def
  L4_2 = L4_2.max_range
  L4_2 = L4_2 - 5
  A0_2.attack_range = L4_2
  A0_2.skills = L2_2
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = A0_2.skill_list
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.group_def
    L2_3 = L2_3.priority
    L3_3 = A1_3.group_def
    L3_3 = L3_3.priority
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
end

L13_1.init_skills = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.relics
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L8_1.create
    L4_2 = A0_2
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = A0_2.relics
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

L13_1.init_single_relic = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  A0_2.relics = L1_2
  L1_2 = A0_2.proto
  L1_2 = L1_2.relics_chain
  if L1_2 then
    L1_2 = ipairs
    L2_2 = A0_2.proto
    L2_2 = L2_2.relics_chain
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = A0_2
      L6_2 = A0_2.init_single_relic
      L8_2 = L5_2.id
      L6_2(L7_2, L8_2)
    end
  else
    L1_2 = A0_2.proto
    L1_2 = L1_2.relic
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.init_single_relic
      L3_2 = A0_2.proto
      L3_2 = L3_2.relic
      L1_2(L2_2, L3_2)
    end
  end
end

L13_1.init_relic = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  A0_2.resonance = nil
  L1_2 = A0_2.proto
  L1_2 = L1_2.resonance_level
  if not L1_2 then
    L1_2 = 0
  end
  if not (L1_2 <= 0) then
    L2_2 = A0_2.def
    L2_2 = L2_2.class_type
    L3_2 = L6_1.unit_class_type
    L3_2 = L3_2.unic
    if L2_2 == L3_2 then
      goto lbl_16
    end
  end
  do return end
  ::lbl_16::
  L2_2 = A0_2.def
  L2_2 = L2_2.resonance_effect
  L3_2 = L1_1.resonance_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[L1_2]
  if L2_2 and L3_2 then
    L4_2 = L9_1.create
    L5_2 = A0_2
    L6_2 = L2_2
    L7_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    A0_2.resonance = L4_2
  end
end

L13_1.init_resonance = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A0_2.relics
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.self_camp
    L8_2 = A1_2.unit
    L8_2 = L8_2.self_camp
    if L7_2 == L8_2 then
      L7_2 = L6_2.def
      L7_2 = L7_2.skill
      L7_2 = L7_2.name
      L8_2 = A1_2.def
      L8_2 = L8_2.skill
      L8_2 = L8_2.name
      if L7_2 == L8_2 then
        L7_2 = A1_2.unit
        if A0_2 ~= L7_2 then
          L8_2 = L6_2
          L7_2 = L6_2.deactivate
          L9_2 = true
          L7_2(L8_2, L9_2)
        elseif L6_2 ~= A1_2 then
          L8_2 = L6_2
          L7_2 = L6_2.deactivate
          L9_2 = true
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
end

L13_1.on_relic_started = L14_1

function L14_1(A0_2)
  local L1_2
  if 100 < A0_2 then
    A0_2 = 100
  end
  if A0_2 < 0 then
    A0_2 = 0
  end
  L1_2 = A0_2 / 100
  return L1_2
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.hp_inited
  if L2_2 then
    return
  end
  L2_2 = A0_2.proto
  L2_2 = L2_2.hp_percent
  if L2_2 then
    L2_2 = A0_2.attribs
    L2_2 = L2_2.HP
    L3_2 = L14_1
    L4_2 = A0_2.proto
    L4_2 = L4_2.hp_percent
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 * L3_2
    A0_2.hp = L2_2
  else
    L2_2 = A0_2.attribs
    L2_2 = L2_2.HP
    A0_2.hp = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.is_monster
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2.proto
    L2_2 = L2_2.mp
    if L2_2 then
      L2_2 = A0_2.proto
      L2_2 = L2_2.mp
      A0_2.mp = L2_2
    else
      L2_2 = A0_2.proto
      L2_2 = L2_2.mp_percent
      if L2_2 then
        L2_2 = A0_2.attribs
        L2_2 = L2_2.MP
        L3_2 = L14_1
        L4_2 = A0_2.proto
        L4_2 = L4_2.mp_percent
        L3_2 = L3_2(L4_2)
        L2_2 = L2_2 * L3_2
        A0_2.mp = L2_2
      end
    end
  end
  if A1_2 then
    A0_2.hp_inited = true
  end
end

L13_1.init_hp_mp_info = L15_1
L15_1 = L10_1.attrib_names
L16_1 = L10_1.base_attrib_names
L17_1 = {}
L18_1 = "HP"
L19_1 = "PHYSICAL_DAMAGE"
L20_1 = "MAGIC_STRENGTH"
L21_1 = "PHYSICAL_ARMOR"
L22_1 = "MAGIC_RESISTANCE"
L23_1 = "PHYSICAL_CRIT"
L24_1 = "MAGICAL_CRIT"
L17_1[1] = L18_1
L17_1[2] = L19_1
L17_1[3] = L20_1
L17_1[4] = L21_1
L17_1[5] = L22_1
L17_1[6] = L23_1
L17_1[7] = L24_1
L18_1 = {}
L19_1 = {}
L19_1.HP = 18
L19_1.PHYSICAL_ARMOR = 0.15
L18_1.STRENGTH = L19_1
L19_1 = {}
L19_1.MAGIC_STRENGTH = 2.4
L19_1.MAGIC_RESISTANCE = 0.1
L18_1.INTELLIGENCE = L19_1
L19_1 = {}
L19_1.PHYSICAL_DAMAGE = 0.4
L19_1.PHYSICAL_CRIT = 0.4
L19_1.PHYSICAL_ARMOR = 0.08
L18_1.AGILITY = L19_1
L13_1.def_attrib_trans = L18_1
L19_1 = {}
L19_1.STRENGTH = 0
L19_1.INTELLIGENCE = 0
L19_1.AGILITY = 0
L19_1.HP = 4
L19_1.MP = 0
L19_1.PHYSICAL_DAMAGE = 60
L19_1.MAGIC_STRENGTH = 30
L19_1.PHYSICAL_ARMOR = 200
L19_1.MAGIC_RESISTANCE = 200
L19_1.PHYSICAL_CRIT = 125
L19_1.MAGICAL_CRIT = 125
L19_1.HP_RECOVERY = 6
L19_1.ENERGY_RECOVERY = 15
L19_1.DODGE = 100
L19_1.HIT = 200
L19_1.PHYSICAL_ARMOR_PENETRATION = 400
L19_1.IGNORE_MAGIC_RESISTANCE = 400
L19_1.VAMPIREV = 60
L19_1.REDUCE_ENERGY_CONSUMPTION = 125
L19_1.HEAL = 300
L19_1.SKILL_LEVEL = 2000
L19_1.SILENCE_RESISTANCE_RATE = 150
L19_1.TENACITYATT = 0
L19_1.CRIT_SPEED_DIVIDER = 0
L19_1.HEAL_MOD = 500
L19_1.PHYSICAL_IMMUNE = 100
L19_1.MAGICAL_IMMUNE = 100
L19_1.ENERGY_SUPPLY = 200
L19_1.HASTEV = 100
L13_1.attribs_gs = L19_1
L19_1 = {}
L20_1 = pairs
L21_1 = L13_1.attribs_gs
L20_1, L21_1, L22_1 = L20_1(L21_1)
for L23_1, L24_1 in L20_1, L21_1, L22_1 do
  L25_1 = table
  L25_1 = L25_1.insert
  L26_1 = L19_1
  L27_1 = {}
  L27_1.name = L23_1
  L27_1.value = L24_1
  L25_1(L26_1, L27_1)
end
L20_1 = table
L20_1 = L20_1.sort
L21_1 = L19_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.name
  L3_2 = A1_2.name
  L2_2 = L2_2 < L3_2
  return L2_2
end

L20_1(L21_1, L22_1)

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2
  L1_2 = {}
  A0_2.attribs = L1_2
  L1_2 = A0_2.attribs
  L2_2 = A0_2.stars
  L3_2 = A0_2.level
  L4_2 = A0_2.def
  L5_2 = A0_2.rank_def
  L6_2 = A0_2.next_rank_def
  L7_2 = A0_2.config
  L7_2 = L7_2.estimate_rank
  L8_2 = A0_2.rank_ratio
  L9_2 = A0_2.orig_attribs
  L10_2 = A0_2.skin_attribs
  L11_2 = A0_2.runes_attribs
  L12_2 = A0_2.paragon_attribs
  L13_2 = ipairs
  L14_2 = L15_1
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = "INC_"
    L19_2 = L17_2
    L20_2 = L2_2
    L18_2 = L18_2 .. L19_2 .. L20_2
    L18_2 = L4_2[L18_2]
    if not L18_2 then
      L18_2 = 0
    end
    L19_2 = L4_2[L17_2]
    if not L19_2 then
      L19_2 = 0
    end
    L20_2 = L3_2 or L20_2
    if not L3_2 then
      L20_2 = 0
    end
    L20_2 = L18_2 * L20_2
    L19_2 = L19_2 + L20_2
    L20_2 = L17_2
    if L7_2 then
      L21_2 = "E."
      L22_2 = L17_2
      L20_2 = L21_2 .. L22_2
    end
    if L5_2 then
      L21_2 = L5_2[L20_2]
      if L21_2 then
        goto lbl_49
      end
    end
    L21_2 = 0
    ::lbl_49::
    if L6_2 then
      L22_2 = L6_2[L20_2]
      if L22_2 then
        goto lbl_55
      end
    end
    L22_2 = L21_2
    ::lbl_55::
    L23_2 = 1 - L8_2
    L23_2 = L21_2 * L23_2
    L23_2 = L19_2 + L23_2
    L24_2 = L22_2 * L8_2
    L19_2 = L23_2 + L24_2
    L23_2 = L0_1.str_round
    L24_2 = L19_2
    L23_2 = L23_2(L24_2)
    L1_2[L17_2] = L23_2
    L9_2[L17_2] = L23_2
  end
  L1_2.PHYSICAL_DAMAGE_MODE = 1
  if 1 < L2_2 then
    L13_2 = L4_2.unit_type
    L14_2 = L6_1.unit_type
    L14_2 = L14_2.monster
    if L13_2 == L14_2 then
      L13_2 = ipairs
      L14_2 = L17_1
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L18_2 = L1_2[L17_2]
        L19_2 = 0.125 * L2_2
        L19_2 = 0.875 + L19_2
        L18_2 = L18_2 * L19_2
        L19_2 = L0_1.str_round
        L20_2 = L18_2
        L19_2 = L19_2(L20_2)
        L1_2[L17_2] = L19_2
      end
    end
  end
  L13_2 = A0_2.proto
  L13_2 = L13_2.equip
  if L13_2 then
    L13_2 = 1
    L14_2 = 6
    L15_2 = 1
    for L16_2 = L13_2, L14_2, L15_2 do
      L17_2 = A0_2.proto
      L17_2 = L17_2.equip
      L17_2 = L17_2[L16_2]
      if L17_2 then
        L18_2 = L17_2.id
        if L18_2 ~= 0 then
          L18_2 = L17_2.level
          L19_2 = L1_1.items
          L19_2 = L19_2.by_id
          L20_2 = L17_2.id
          L19_2 = L19_2[L20_2]
          if not L19_2 then
            L19_2 = {}
          end
          L20_2 = ipairs
          L21_2 = L15_1
          L20_2, L21_2, L22_2 = L20_2(L21_2)
          for L23_2, L24_2 in L20_2, L21_2, L22_2 do
            L25_2 = L19_2[L24_2]
            if not L25_2 then
              L25_2 = 0
            end
            L26_2 = "INC_"
            L27_2 = L24_2
            L26_2 = L26_2 .. L27_2
            L26_2 = L19_2[L26_2]
            if not L26_2 then
              L26_2 = 0
            end
            L26_2 = L26_2 * L18_2
            L25_2 = L25_2 + L26_2
            L26_2 = L0_1.str_round
            L27_2 = L1_2[L24_2]
            L27_2 = L27_2 + L25_2
            L26_2 = L26_2(L27_2)
            L1_2[L24_2] = L26_2
          end
        end
      end
    end
  end
  L13_2 = A0_2.proto
  L13_2 = L13_2.paragon
  if L13_2 then
    L13_2 = A0_2.proto
    L13_2 = L13_2.paragon
    if 0 < L13_2 then
      L13_2 = A0_2.def
      L13_2 = L13_2.paragon_def
      L14_2 = L13_2.levels
      L15_2 = A0_2.proto
      L15_2 = L15_2.paragon
      L14_2 = L14_2[L15_2]
      if L14_2 then
        L15_2 = ipairs
        L16_2 = L16_1
        L15_2, L16_2, L17_2 = L15_2(L16_2)
        for L18_2, L19_2 in L15_2, L16_2, L17_2 do
          L20_2 = L19_2
          L21_2 = "_INC"
          L20_2 = L20_2 .. L21_2
          L20_2 = L14_2[L20_2]
          if L20_2 and 0 < L20_2 then
            L21_2 = L0_1.str_round
            L22_2 = L20_2
            L21_2 = L21_2(L22_2)
            L22_2 = L0_1.str_round
            L23_2 = L1_2[L19_2]
            if not L23_2 then
              L23_2 = 0
            end
            L23_2 = L23_2 + L21_2
            L22_2 = L22_2(L23_2)
            L1_2[L19_2] = L22_2
            L12_2[L19_2] = L21_2
          end
        end
      end
    end
  end
  L13_2 = A0_2.proto
  L13_2 = L13_2.pet_id
  if L13_2 then
    L13_2 = A0_2.proto
    L13_2 = L13_2.pet_connection_lv
    if L13_2 then
      L13_2 = A0_2.proto
      L13_2 = L13_2.pet_connection_lv
      if 0 < L13_2 then
        L13_2 = 0
        L14_2 = nil
        L15_2 = nil
        L16_2 = L1_1.skill_slots
        L16_2 = L16_2.by_id
        L17_2 = A0_2.proto
        L17_2 = L17_2.pet_id
        L16_2 = L16_2[L17_2]
        L16_2 = L16_2.groups
        L17_2 = ipairs
        L18_2 = L16_2
        L17_2, L18_2, L19_2 = L17_2(L18_2)
        for L20_2, L21_2 in L17_2, L18_2, L19_2 do
          L22_2 = L21_2.skill
          L23_2 = L22_2.active_type
          L24_2 = L6_1.skill_active_type
          L24_2 = L24_2.connection
          if L23_2 == L24_2 then
            L14_2 = L22_2
            L15_2 = L21_2
            break
          end
        end
        if L14_2 then
          L17_2 = A0_2.proto
          L17_2 = L17_2.pet_connection_lv
          L18_2 = 1
          L19_2 = 2
          L20_2 = 1
          for L21_2 = L18_2, L19_2, L20_2 do
            L22_2 = "passive_"
            L23_2 = L21_2
            L22_2 = L22_2 .. L23_2
            L23_2 = L14_2[L22_2]
            if L23_2 and L23_2 ~= "" then
              L24_2 = L22_2
              L25_2 = "_base"
              L24_2 = L24_2 .. L25_2
              L24_2 = L14_2[L24_2]
              if not L24_2 then
                L24_2 = 0
              end
              L25_2 = 0
              L26_2 = ipairs
              L27_2 = L15_2.growths
              L26_2, L27_2, L28_2 = L26_2(L27_2)
              for L29_2, L30_2 in L26_2, L27_2, L28_2 do
                L31_2 = L30_2.field
                if L31_2 == L22_2 then
                  L31_2 = L30_2.value
                  L25_2 = L25_2 + L31_2
                end
              end
              L26_2 = L0_1.str_round
              L27_2 = L24_2 + L13_2
              L28_2 = L17_2 - 1
              L28_2 = L28_2 * L25_2
              L27_2 = L27_2 + L28_2
              L26_2 = L26_2(L27_2)
              L24_2 = L26_2
              L26_2 = L0_1.str_round
              L27_2 = L1_2[L23_2]
              if not L27_2 then
                L27_2 = 0
              end
              L27_2 = L27_2 + L24_2
              L26_2 = L26_2(L27_2)
              L1_2[L23_2] = L26_2
            end
          end
        end
      end
    end
  end
  L13_2 = A0_2.proto
  L13_2 = L13_2.titan_id
  if L13_2 then
    L13_2 = A0_2.proto
    L13_2 = L13_2.titan_connection_lv
    if L13_2 then
      L13_2 = A0_2.proto
      L13_2 = L13_2.titan_id
      if L13_2 ~= 0 then
        L13_2 = A0_2.proto
        L13_2 = L13_2.titan_connection_lv
        if L13_2 ~= 0 then
          L13_2 = require
          L14_2 = "model.hero"
          L13_2 = L13_2(L14_2)
          L14_2 = L13_2.parse_titan_connection
          L15_2 = A0_2.proto
          L14_2 = L14_2(L15_2)
          L15_2 = ipairs
          L16_2 = L14_2
          L15_2, L16_2, L17_2 = L15_2(L16_2)
          for L18_2, L19_2 in L15_2, L16_2, L17_2 do
            L20_2 = 0
            L21_2 = nil
            L22_2 = nil
            L23_2 = L1_1.skill_slots
            L23_2 = L23_2.by_id
            L24_2 = L19_2.titan_id
            L23_2 = L23_2[L24_2]
            L23_2 = L23_2.groups
            L24_2 = ipairs
            L25_2 = L23_2
            L24_2, L25_2, L26_2 = L24_2(L25_2)
            for L27_2, L28_2 in L24_2, L25_2, L26_2 do
              L29_2 = L28_2.skill
              L30_2 = L29_2.active_type
              L31_2 = L6_1.skill_active_type
              L31_2 = L31_2.connection
              if L30_2 == L31_2 then
                L21_2 = L29_2
                L22_2 = L28_2
                break
              end
            end
            if L21_2 then
              L24_2 = L19_2.titan_connection_lv
              L25_2 = 1
              L26_2 = 2
              L27_2 = 1
              for L28_2 = L25_2, L26_2, L27_2 do
                L29_2 = "passive_"
                L30_2 = L28_2
                L29_2 = L29_2 .. L30_2
                L30_2 = L21_2[L29_2]
                if L30_2 and L30_2 ~= "" then
                  L31_2 = L29_2
                  L32_2 = "_base"
                  L31_2 = L31_2 .. L32_2
                  L32_2 = L21_2[L31_2]
                  if not L32_2 then
                    L32_2 = 0
                  end
                  L33_2 = 0
                  L34_2 = ipairs
                  L35_2 = L22_2.growths
                  L34_2, L35_2, L36_2 = L34_2(L35_2)
                  for L37_2, L38_2 in L34_2, L35_2, L36_2 do
                    L39_2 = L38_2.field
                    if L39_2 == L31_2 then
                      L39_2 = L38_2.value
                      L33_2 = L33_2 + L39_2
                    end
                  end
                  L34_2 = L0_1.str_round
                  L35_2 = L32_2 + L20_2
                  L36_2 = L24_2 - 1
                  L36_2 = L36_2 * L33_2
                  L35_2 = L35_2 + L36_2
                  L34_2 = L34_2(L35_2)
                  L32_2 = L34_2
                  L34_2 = L0_1.str_round
                  L35_2 = L1_2[L30_2]
                  if not L35_2 then
                    L35_2 = 0
                  end
                  L35_2 = L35_2 + L32_2
                  L34_2 = L34_2(L35_2)
                  L1_2[L30_2] = L34_2
                end
              end
            end
          end
        end
      end
    end
  end
  L13_2 = ipairs
  L14_2 = A0_2.passive_skill_list
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = assert
    L19_2 = L17_2.def
    L19_2 = L19_2.passive_attr
    L18_2 = L18_2(L19_2)
    L20_2 = A0_2
    L19_2 = A0_2.get_pasv_skill_value
    L21_2 = L17_2
    L19_2 = L19_2(L20_2, L21_2)
    L20_2 = L0_1.str_round
    L21_2 = L1_2[L18_2]
    if not L21_2 then
      L21_2 = 0
    end
    L22_2 = L0_1.str_round
    L23_2 = L19_2
    L22_2 = L22_2(L23_2)
    L21_2 = L21_2 + L22_2
    L20_2 = L20_2(L21_2)
    L1_2[L18_2] = L20_2
  end
  L13_2 = A0_2.battle
  if L13_2 then
    L13_2 = A0_2.battle
    L14_2 = L13_2
    L13_2 = L13_2.foreach_alive_unit
    L15_2 = A0_2.self_camp
    L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
    for L16_2 in L13_2, L14_2, L15_2 do
      L17_2 = ipairs
      L18_2 = L16_2.aura_skill_list
      L17_2, L18_2, L19_2 = L17_2(L18_2)
      for L20_2, L21_2 in L17_2, L18_2, L19_2 do
        L22_2 = L2_1.check_aura_hero_tag
        L23_2 = L21_2
        L24_2 = A0_2
        L22_2, L23_2 = L22_2(L23_2, L24_2)
        if L22_2 and L23_2 then
          L24_2 = L21_2.def
          L24_2 = L24_2.passive_attr
          L26_2 = L16_2
          L25_2 = L16_2.get_pasv_skill_value
          L27_2 = L21_2
          L25_2 = L25_2(L26_2, L27_2)
          L26_2 = L0_1.str_round
          L27_2 = L1_2[L24_2]
          if not L27_2 then
            L27_2 = 0
          end
          L28_2 = L25_2 * L23_2
          L27_2 = L27_2 + L28_2
          L26_2 = L26_2(L27_2)
          L1_2[L24_2] = L26_2
        end
      end
    end
    L13_2 = A0_2.battle
    L14_2 = L13_2
    L13_2 = L13_2.foreach_alive_unit
    L15_2 = A0_2.opp_camp
    L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
    for L16_2 in L13_2, L14_2, L15_2 do
      L17_2 = ipairs
      L18_2 = L16_2.negative_aura_skill_list
      L17_2, L18_2, L19_2 = L17_2(L18_2)
      for L20_2, L21_2 in L17_2, L18_2, L19_2 do
        L22_2 = L2_1.check_aura_hero_tag
        L23_2 = L21_2
        L24_2 = A0_2
        L22_2, L23_2 = L22_2(L23_2, L24_2)
        if L22_2 then
          L24_2 = L21_2.def
          L24_2 = L24_2.passive_attr
          L26_2 = L16_2
          L25_2 = L16_2.get_pasv_skill_value
          L27_2 = L21_2
          L25_2 = L25_2(L26_2, L27_2)
          L26_2 = L0_1.str_round
          L27_2 = L1_2[L24_2]
          if not L27_2 then
            L27_2 = 0
          end
          L28_2 = L25_2 * L23_2
          L27_2 = L27_2 + L28_2
          L26_2 = L26_2(L27_2)
          L1_2[L24_2] = L26_2
        end
      end
    end
    L13_2 = A0_2.battle
    L14_2 = L13_2
    L13_2 = L13_2.get_pets_list
    L15_2 = A0_2.self_camp
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = ipairs
    L15_2 = L13_2
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L20_2 = L18_2
      L19_2 = L18_2.apply_aura
      L21_2 = A0_2
      L22_2 = L1_2
      L19_2(L20_2, L21_2, L22_2)
    end
    L14_2 = A0_2.battle
    L15_2 = L14_2
    L14_2 = L14_2.get_pets_list
    L16_2 = A0_2.opp_camp
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = ipairs
    L16_2 = L14_2
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L21_2 = L19_2
      L20_2 = L19_2.apply_negative_aura
      L22_2 = A0_2
      L23_2 = L1_2
      L20_2(L21_2, L22_2, L23_2)
    end
  else
    L13_2 = {}
    L14_2 = L13_1.attribs_gs
    L13_2.attribs_gs = L14_2
    L14_2 = L18_1
    L13_2.attrib_trans = L14_2
    
    function L14_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.def
      L13_2.skill_info = L1_3
      L1_3 = A0_3.group_def
      L13_2.group_def = L1_3
      L1_3 = A0_3.level
      L13_2.level = L1_3
      L1_3 = L2_1.calc_gs_for_aura
      L2_3 = L13_2
      L1_3 = L1_3(L2_3)
      L1_3 = L1_3 / 100
      return L1_3
    end
    
    L15_2 = ipairs
    L16_2 = A0_2.aura_skill_list
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = A0_2.gs
      L21_2 = L14_2
      L22_2 = L19_2
      L21_2 = L21_2(L22_2)
      L20_2 = L20_2 + L21_2
      A0_2.gs = L20_2
    end
    L15_2 = ipairs
    L16_2 = A0_2.negative_aura_skill_list
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = A0_2.gs
      L21_2 = L14_2
      L22_2 = L19_2
      L21_2 = L21_2(L22_2)
      L20_2 = L20_2 + L21_2
      A0_2.gs = L20_2
    end
  end
  L13_2 = {}
  A0_2.buff_effects = L13_2
  L13_2 = A0_2.buff_effects
  L14_2 = pairs
  L15_2 = A0_2.buff_list
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L20_2 = L18_2
    L19_2 = L18_2.apply
    L19_2(L20_2)
  end
  L14_2 = L4_2.main_attrib
  if L14_2 then
    L14_2 = L4_2.main_attrib
    if L14_2 ~= "" then
      L14_2 = L4_2.main_attrib
      L15_2 = L0_1.str_round
      L16_2 = L1_2.PHYSICAL_DAMAGE
      L17_2 = L1_2[L14_2]
      L16_2 = L16_2 + L17_2
      L15_2 = L15_2(L16_2)
      L1_2.PHYSICAL_DAMAGE = L15_2
      L15_2 = L0_1.str_round
      L16_2 = L9_2.PHYSICAL_DAMAGE
      L17_2 = L9_2[L14_2]
      L16_2 = L16_2 + L17_2
      L15_2 = L15_2(L16_2)
      L9_2.PHYSICAL_DAMAGE = L15_2
    end
  end
  L14_2 = pairs
  L15_2 = L18_1
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L1_2[L17_2]
    L20_2 = L9_2[L17_2]
    L21_2 = pairs
    L22_2 = L18_2
    L21_2, L22_2, L23_2 = L21_2(L22_2)
    for L24_2, L25_2 in L21_2, L22_2, L23_2 do
      L26_2 = L0_1.str_round
      L27_2 = L1_2[L24_2]
      L28_2 = L0_1.str_round
      L29_2 = L19_2 * L25_2
      L28_2 = L28_2(L29_2)
      L27_2 = L27_2 + L28_2
      L26_2 = L26_2(L27_2)
      L1_2[L24_2] = L26_2
      L26_2 = L0_1.str_round
      L27_2 = L9_2[L24_2]
      L28_2 = L0_1.str_round
      L29_2 = L20_2 * L25_2
      L28_2 = L28_2(L29_2)
      L27_2 = L27_2 + L28_2
      L26_2 = L26_2(L27_2)
      L9_2[L24_2] = L26_2
    end
  end
  L14_2 = A0_2.proto
  L14_2 = L14_2.skins
  if L14_2 then
    L14_2 = ipairs
    L15_2 = A0_2.proto
    L15_2 = L15_2.skins
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = L18_2.level
      if L19_2 then
        L19_2 = L18_2.level
        if L19_2 ~= 0 then
          L19_2 = L1_1.skins
          L19_2 = L19_2.by_id
          L20_2 = L18_2.id
          L19_2 = L19_2[L20_2]
          if L19_2 then
            L20_2 = L19_2.skin_template_def
            L20_2 = L20_2.levels
            L21_2 = L18_2.level
            L20_2 = L20_2[L21_2]
            if L20_2 then
              L21_2 = ipairs
              L22_2 = L15_1
              L21_2, L22_2, L23_2 = L21_2(L22_2)
              for L24_2, L25_2 in L21_2, L22_2, L23_2 do
                L26_2 = L25_2
                L27_2 = "_INC"
                L26_2 = L26_2 .. L27_2
                L26_2 = L20_2[L26_2]
                if not L26_2 then
                  L26_2 = 0
                end
                L27_2 = L25_2
                L28_2 = "_MIN"
                L27_2 = L27_2 .. L28_2
                L27_2 = L20_2[L27_2]
                if not L27_2 then
                  L27_2 = 0
                end
                if 0 < L26_2 then
                  L28_2 = math
                  L28_2 = L28_2.floor
                  L29_2 = L9_2[L25_2]
                  L29_2 = L29_2 * L26_2
                  L29_2 = L29_2 / 100
                  L29_2 = L29_2 + 0.5
                  L28_2 = L28_2(L29_2)
                  L29_2 = L28_2 or L29_2
                  if not (L27_2 < L28_2) or not L28_2 then
                    L29_2 = L27_2
                  end
                  L30_2 = L0_1.str_round
                  L31_2 = L29_2
                  L30_2 = L30_2(L31_2)
                  L31_2 = L0_1.str_round
                  L32_2 = L1_2[L25_2]
                  L32_2 = L32_2 + L30_2
                  L31_2 = L31_2(L32_2)
                  L1_2[L25_2] = L31_2
                  L31_2 = L10_2[L25_2]
                  if not L31_2 then
                    L31_2 = {}
                  end
                  L10_2[L25_2] = L31_2
                  L31_2 = L10_2[L25_2]
                  L32_2 = L10_2[L25_2]
                  L32_2 = L32_2.value
                  if not L32_2 then
                    L32_2 = 0
                  end
                  L32_2 = L32_2 + L30_2
                  L31_2.value = L32_2
                  L31_2 = L10_2[L25_2]
                  L32_2 = L10_2[L25_2]
                  L32_2 = L32_2.percent
                  if not L32_2 then
                    L32_2 = 0
                  end
                  L32_2 = L32_2 + L26_2
                  L31_2.percent = L32_2
                end
              end
            end
          end
        end
      end
    end
  end
  L14_2 = A0_2.proto
  L14_2 = L14_2.runes
  if L14_2 then
    L14_2 = pairs
    L15_2 = A0_2.proto
    L15_2 = L15_2.runes
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      if 0 < L18_2 then
        L19_2 = string
        L19_2 = L19_2.match
        L20_2 = L17_2
        L21_2 = "^(%d+)_rune_(%d+)"
        L19_2, L20_2 = L19_2(L20_2, L21_2)
        L21_2 = tonumber
        L22_2 = L20_2
        L21_2 = L21_2(L22_2)
        if L21_2 then
          L22_2 = L1_1.runes
          L22_2 = L22_2.by_id
          L22_2 = L22_2[L21_2]
          if L22_2 then
            L23_2 = L22_2.rune_template_def
            L23_2 = L23_2.levels
            L23_2 = L23_2[L18_2]
            if L23_2 then
              L24_2 = ipairs
              L25_2 = L15_1
              L24_2, L25_2, L26_2 = L24_2(L25_2)
              for L27_2, L28_2 in L24_2, L25_2, L26_2 do
                L29_2 = L28_2
                L30_2 = "_INC"
                L29_2 = L29_2 .. L30_2
                L29_2 = L23_2[L29_2]
                if not L29_2 then
                  L29_2 = 0
                end
                L30_2 = L28_2
                L31_2 = "_MIN"
                L30_2 = L30_2 .. L31_2
                L30_2 = L23_2[L30_2]
                if not L30_2 then
                  L30_2 = 0
                end
                if 0 < L29_2 then
                  L31_2 = math
                  L31_2 = L31_2.floor
                  L32_2 = L9_2[L28_2]
                  L32_2 = L32_2 * L29_2
                  L32_2 = L32_2 / 100
                  L32_2 = L32_2 + 0.5
                  L31_2 = L31_2(L32_2)
                  L32_2 = L31_2 or L32_2
                  if not (L30_2 < L31_2) or not L31_2 then
                    L32_2 = L30_2
                  end
                  L33_2 = L0_1.str_round
                  L34_2 = L32_2
                  L33_2 = L33_2(L34_2)
                  L34_2 = L0_1.str_round
                  L35_2 = L1_2[L28_2]
                  L35_2 = L35_2 + L33_2
                  L34_2 = L34_2(L35_2)
                  L1_2[L28_2] = L34_2
                  L34_2 = L11_2[L28_2]
                  if not L34_2 then
                    L34_2 = {}
                  end
                  L11_2[L28_2] = L34_2
                  L34_2 = L11_2[L28_2]
                  L35_2 = L11_2[L28_2]
                  L35_2 = L35_2.value
                  if not L35_2 then
                    L35_2 = 0
                  end
                  L35_2 = L35_2 + L33_2
                  L34_2.value = L35_2
                  L34_2 = L11_2[L28_2]
                  L35_2 = L11_2[L28_2]
                  L35_2 = L35_2.percent
                  if not L35_2 then
                    L35_2 = 0
                  end
                  L35_2 = L35_2 + L29_2
                  L34_2.percent = L35_2
                end
              end
            end
          end
        end
      end
    end
  end
  L14_2 = 0
  L15_2 = ipairs
  L16_2 = L19_1
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L20_2 = L19_2.name
    L20_2 = L1_2[L20_2]
    L21_2 = L19_2.value
    L20_2 = L20_2 * L21_2
    L21_2 = L0_1.str_round
    L22_2 = L20_2
    L21_2 = L21_2(L22_2)
    L14_2 = L14_2 + L21_2
  end
  L15_2 = L0_1.str_round
  L16_2 = A0_2.gs
  L17_2 = L14_2 / 100
  L16_2 = L16_2 + L17_2
  L15_2 = L15_2(L16_2)
  A0_2.gs = L15_2
  L15_2 = L1_2.HP
  L16_2 = A0_2.config
  L16_2 = L16_2.hp_mod
  L15_2 = L15_2 * L16_2
  L1_2.HP = L15_2
  L15_2 = A0_2.config
  L15_2 = L15_2.pd_mod
  L1_2.PHYSICAL_DAMAGE_MODE = L15_2
end

L13_1.init_attribs = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.get_pasv_skill_value
  L3_2 = A1_2.def
  L4_2 = A1_2.group_def
  L5_2 = A1_2.level
  return L2_2(L3_2, L4_2, L5_2)
end

L13_1.get_pasv_skill_value = L20_1

function L20_1(A0_2, A1_2)
  local L2_2
  A0_2.self_camp = A1_2
  L2_2 = A1_2 * -1
  A0_2.opp_camp = L2_2
end

L13_1.set_camp = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.hp
  L3_2 = A0_2.attribs
  L3_2 = L3_2.HP
  if A1_2 > L3_2 then
    L3_2 = A0_2.attribs
    A1_2 = L3_2.HP
  end
  if A1_2 < 0 then
    A1_2 = 0
  end
  A0_2.hp = A1_2
  L3_2 = A1_2 - L2_2
  return L3_2
end

L13_1.set_hp = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.buff_effects
  L2_2 = L2_2.noMANA_SUPPLY
  if L2_2 then
    L2_2 = A0_2.mp
    if A1_2 > L2_2 then
      L2_2 = 0
      return L2_2
    end
  end
  L2_2 = A0_2.mp
  L3_2 = A0_2.attribs
  L3_2 = L3_2.MP
  if A1_2 > L3_2 then
    L3_2 = A0_2.attribs
    A1_2 = L3_2.MP
  end
  if A1_2 < 0 then
    A1_2 = 0
  end
  A0_2.mp = A1_2
  L3_2 = A1_2 - L2_2
  return L3_2
end

L13_1.set_mp = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L6_1.unit_state
  L2_2 = L2_2.dead
  L1_2 = L1_2 ~= L2_2
  return L1_2
end

L13_1.is_alive = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = A0_2.config
  L1_2 = L1_2.is_monster
  return L1_2
end

L13_1.is_monster = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = A0_2.config
  L1_2 = L1_2.size_mod
  return L1_2
end

L13_1.get_size_mod = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.attribs
  L3_2 = L3_2.HASTEV
  if 0 < L3_2 then
    L4_2 = 100 + L3_2
    L4_2 = L4_2 / 100
    if L4_2 then
      goto lbl_11
    end
  end
  L4_2 = 100 - L3_2
  L4_2 = 100 / L4_2
  ::lbl_11::
  L4_2 = A1_2 * L4_2
  L5_2 = A0_2.battle
  L5_2 = L5_2.cd_speedup
  L4_2 = L4_2 * L5_2
  L5_2 = A0_2.global_cd
  L5_2 = L5_2 - L4_2
  A0_2.global_cd = L5_2
  L5_2 = ipairs
  L6_2 = A0_2.skill_list
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.update
    L12_2 = A2_2
    L13_2 = L4_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

L13_1.update_skills = L20_1
L20_1 = setmetatable
L21_1 = {}
L22_1 = 0
L23_1 = 0
L21_1[1] = L22_1
L21_1[2] = L23_1
L22_1 = {}

function L23_1()
  local L0_2, L1_2
  L0_2 = error
  L1_2 = "wite to const"
  L0_2(L1_2)
end

L22_1.__newindex = L23_1
L20_1 = L20_1(L21_1, L22_1)

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.move_foward
  if not L1_2 then
    L1_2 = A0_2.buff_effects
    L1_2 = L1_2.immoblilize
    L2_2 = A0_2
    L1_2 = A0_2.is_out_of_view
    L1_2 = not L1_2 or L1_2
  end
  L2_2 = A0_2.walk_velocity
  if not L1_2 then
    L2_2 = L20_1
  end
  L3_2 = A0_2.velocity
  L4_2 = L2_2[1]
  L5_2 = A0_2.knock_up_v
  L5_2 = L5_2[1]
  L4_2 = L4_2 + L5_2
  L3_2[1] = L4_2
  L3_2 = A0_2.velocity
  L4_2 = L2_2[2]
  L5_2 = A0_2.knock_up_v
  L5_2 = L5_2[2]
  L4_2 = L4_2 + L5_2
  L3_2[2] = L4_2
  L3_2 = A0_2.battle
  L3_2 = L3_2.stage_rect
  L4_2 = A0_2.position
  L5_2 = L3_2.maxX
  L5_2 = L5_2 - 50
  L6_2 = L4_2[1]
  if L5_2 < L6_2 then
    L5_2 = A0_2.velocity
    L5_2 = L5_2[1]
    if 0 < L5_2 then
      L5_2 = A0_2.move_foward
      if not L5_2 then
        L5_2 = A0_2.velocity
        L5_2[1] = 0
      end
    end
  end
  L5_2 = L4_2[1]
  L6_2 = L3_2.minX
  L6_2 = L6_2 + 50
  if L5_2 < L6_2 then
    L5_2 = A0_2.velocity
    L5_2 = L5_2[1]
    if L5_2 < 0 then
      L5_2 = A0_2.velocity
      L5_2[1] = 0
    end
  end
  L5_2 = L2_2
  L6_2 = L1_2
  return L5_2, L6_2
end

L13_1.update_velocity = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.update_velocity
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = A0_2.buff_effects
  L5_2 = L5_2.fix
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_init_dir
    L5_2 = L5_2(L6_2)
    A0_2.direction = L5_2
  else
    L5_2 = 0
    if L4_2 then
      L6_2 = L3_2[1]
      if L6_2 ~= 0 then
        L5_2 = L3_2[1]
    end
    else
      L6_2 = A0_2.current_skill
      if L6_2 then
        L6_2 = A0_2.current_skill
        L6_2 = L6_2.target
        if L6_2 then
          L6_2 = A0_2.current_skill
          L7_2 = L6_2
          L6_2 = L6_2.is_manual_now
          L6_2 = L6_2(L7_2)
          if not L6_2 then
            L6_2 = A0_2.current_skill
            L6_2 = L6_2.target
            L6_2 = L6_2.position
            L6_2 = L6_2[1]
            L7_2 = A0_2.position
            L7_2 = L7_2[1]
            L5_2 = L6_2 - L7_2
          end
        end
      end
    end
    L6_2 = A0_2.direction
    L6_2 = L6_2 * L5_2
    if L6_2 < 0 then
      L6_2 = A0_2.direction
      L6_2 = L6_2 * -1
      A0_2.direction = L6_2
    end
  end
  L5_2 = A0_2.knock_up_time
  if 0 < L5_2 then
    L5_2 = A0_2.knock_up_time
    L5_2 = L5_2 - A1_2
    A0_2.knock_up_time = L5_2
    L5_2 = A0_2.knock_up_time
    if L5_2 <= 0 then
      L5_2 = A0_2.knock_up_v
      L5_2[1] = 0
      L5_2 = A0_2.knock_up_v
      L5_2[2] = 0
    end
  end
  L5_2 = A0_2.position
  L6_2 = L5_2[1]
  L7_2 = A0_2.velocity
  L7_2 = L7_2[1]
  L7_2 = L7_2 * A2_2
  L6_2 = L6_2 + L7_2
  L5_2[1] = L6_2
  L6_2 = L5_2[2]
  L7_2 = A0_2.velocity
  L7_2 = L7_2[2]
  L7_2 = L7_2 * A2_2
  L6_2 = L6_2 + L7_2
  L5_2[2] = L6_2
  L6_2 = A0_2.prev_position
  L7_2 = L5_2[1]
  L6_2[1] = L7_2
  L6_2 = A0_2.prev_position
  L7_2 = L5_2[2]
  L6_2[2] = L7_2
end

L13_1.process_move = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.search_target
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.buff_effects
  L3_2 = L3_2.building
  if not L3_2 then
    L3_2 = A0_2.buff_effects
    L3_2 = L3_2.immoblilize
  end
  if L2_2 then
    A0_2.ai_target = L2_2
    L5_2 = A0_2
    L4_2 = A0_2.ai_find_skill_to_cast
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L6_2 = A0_2
      L5_2 = A0_2.cast_skill
      L7_2 = L4_2
      L8_2 = L2_2
      L5_2(L6_2, L7_2, L8_2)
    elseif L3_2 then
      L6_2 = A0_2
      L5_2 = A0_2.do_idle
      L5_2(L6_2)
    else
      L6_2 = A0_2
      L5_2 = A0_2.is_out_of_view
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = A0_2.move_foward
        if not L5_2 then
          L6_2 = A0_2
          L5_2 = A0_2.walk_to
          L7_2 = {}
          L8_2 = A0_2.battle
          L8_2 = L8_2.stage_rect
          L8_2 = L8_2.maxX
          L9_2 = A0_2.battle
          L9_2 = L9_2.stage_rect
          L9_2 = L9_2.minX
          L8_2 = L8_2 + L9_2
          L8_2 = L8_2 / 2
          L9_2 = A0_2.battle
          L9_2 = L9_2.stage_rect
          L9_2 = L9_2.maxY
          L10_2 = A0_2.battle
          L10_2 = L10_2.stage_rect
          L10_2 = L10_2.minY
          L9_2 = L9_2 + L10_2
          L9_2 = L9_2 / 2
          L7_2[1] = L8_2
          L7_2[2] = L9_2
          L5_2(L6_2, L7_2)
      end
      else
        L6_2 = A0_2
        L5_2 = A0_2.walk_to
        L7_2 = L2_2
        L5_2(L6_2, L7_2)
      end
    end
  else
    A0_2.ai_target = nil
    if L3_2 then
      L5_2 = A0_2
      L4_2 = A0_2.do_idle
      L4_2(L5_2)
    else
      L4_2 = A0_2.destination
      if L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.walk_to
        L6_2 = A0_2.destination
        L4_2(L5_2, L6_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.do_idle
        L4_2(L5_2)
      end
    end
  end
end

L13_1.process_ai = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.state
  L3_2 = L6_1.unit_state
  L3_2 = L3_2.move
  L2_2 = L2_2 == L3_2
  L3_2 = A0_2.state
  L4_2 = L6_1.unit_state
  L4_2 = L4_2.idle
  L3_2 = L3_2 == L4_2
  L4_2 = false
  L5_2 = A0_2.buff_effects
  L5_2 = L5_2.immoblilize
  L5_2 = not L5_2
  if L5_2 and (L2_2 or L3_2) then
    L6_2 = 0
    L7_2 = A0_2.position
    L8_2 = A0_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_unit
    L10_2 = A0_2.self_camp
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      if A0_2 ~= L11_2 then
        L13_2 = A0_2
        L12_2 = A0_2.check_collide
        L14_2 = L11_2
        L12_2 = L12_2(L13_2, L14_2)
        if L12_2 then
          L12_2 = L7_2[2]
          L13_2 = L11_2.position
          L13_2 = L13_2[2]
          L12_2 = L12_2 - L13_2
          if not L4_2 then
            if 0 < L12_2 then
              L13_2 = 30
              if L13_2 then
                goto lbl_51
              end
            end
            L13_2 = -30
            ::lbl_51::
            L6_2 = L6_2 + L13_2
          end
        end
      end
    end
    L8_2 = L7_2[2]
    L9_2 = A0_2.battle
    L9_2 = L9_2.stage_rect
    L9_2 = L9_2.maxY
    if L8_2 > L9_2 and 0 < L6_2 then
      L6_2 = 0
    end
    L8_2 = L7_2[2]
    L9_2 = A0_2.battle
    L9_2 = L9_2.stage_rect
    L9_2 = L9_2.minY
    if L8_2 < L9_2 and L6_2 < 0 then
      L6_2 = 0
    end
    if L6_2 ~= 0 then
      A0_2.collide = true
      L8_2 = L7_2[2]
      L9_2 = L6_2 * A1_2
      L8_2 = L8_2 + L9_2
      L7_2[2] = L8_2
      if L3_2 then
        L9_2 = A0_2
        L8_2 = A0_2.set_action
        L10_2 = "Move"
        L11_2 = true
        L8_2(L9_2, L10_2, L11_2)
      end
    else
      A0_2.collide = false
      if L3_2 then
        L9_2 = A0_2
        L8_2 = A0_2.set_action
        L10_2 = A0_2.idle_action
        L11_2 = true
        L8_2(L9_2, L10_2, L11_2)
      end
    end
  else
    A0_2.collide = false
  end
end

L13_1.process_collide = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.waiting_abroad
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.is_out_of_view
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.move_foward
    if not L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.walk_to
      L3_2 = {}
      L4_2 = A0_2.battle
      L4_2 = L4_2.stage_rect
      L4_2 = L4_2.maxX
      L5_2 = A0_2.battle
      L5_2 = L5_2.stage_rect
      L5_2 = L5_2.minX
      L4_2 = L4_2 + L5_2
      L4_2 = L4_2 / 2
      L5_2 = A0_2.battle
      L5_2 = L5_2.stage_rect
      L5_2 = L5_2.maxY
      L6_2 = A0_2.battle
      L6_2 = L6_2.stage_rect
      L6_2 = L6_2.minY
      L5_2 = L5_2 + L6_2
      L5_2 = L5_2 / 2
      L3_2[1] = L4_2
      L3_2[2] = L5_2
      L1_2(L2_2, L3_2)
  end
  else
    L1_2 = A0_2.state
    L2_2 = L6_1.unit_state
    L2_2 = L2_2.move
    if L1_2 == L2_2 then
      L1_2 = A0_2.velocity
      L1_2 = L1_2[1]
      if L1_2 == 0 then
        L2_2 = A0_2
        L1_2 = A0_2.set_action
        L3_2 = A0_2.idle_action
        L4_2 = true
        L1_2(L2_2, L3_2, L4_2)
        L2_2 = A0_2
        L1_2 = A0_2.change_state
        L3_2 = L6_1.unit_state
        L3_2 = L3_2.idle
        L1_2(L2_2, L3_2)
      end
    end
  end
end

L13_1.process_out_move = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.attribs
  L2_2 = L2_2.MAGIC_SPEEDER
  L3_2 = A0_2.manually_casting
  if not L3_2 then
    L3_2 = A0_2.current_skill
    if not L3_2 then
      goto lbl_15
    end
    L3_2 = A0_2.current_skill
    L3_2 = L3_2.def
    L3_2 = L3_2.no_speeder
    if not L3_2 then
      goto lbl_15
    end
  end
  L2_2 = 0
  ::lbl_15::
  if 0 <= L2_2 then
    L3_2 = L2_2 + 100
    L3_2 = L3_2 / 100
    if L3_2 then
      goto lbl_23
    end
  end
  L3_2 = 100 - L2_2
  L3_2 = 100 / L3_2
  ::lbl_23::
  L4_2 = A1_2 * L3_2
  A0_2.speeder = L3_2
  A0_2.dt_action = L4_2
  L5_2 = false
  L6_2 = A0_2.action_name
  if L6_2 then
    L6_2 = A0_2.action_loop
    if not L6_2 then
      L6_2 = A0_2.action_elapsed
      L7_2 = A0_2.animation_speed
      L7_2 = L4_2 * L7_2
      L6_2 = L6_2 + L7_2
      L7_2 = A0_2.action_duration
      if 0 < L7_2 and L6_2 > L7_2 then
        L5_2 = true
        L6_2 = L6_2 - L7_2
        L9_2 = A0_2
        L8_2 = A0_2.on_action_finished
        L8_2(L9_2)
      end
      A0_2.action_elapsed = L6_2
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.do_delay_damage
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.check_revival_defend_buff
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.resonance
  if L6_2 then
    L6_2 = A0_2.resonance
    L7_2 = L6_2
    L6_2 = L6_2.update
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.is_alive
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.process_move
  L8_2 = A1_2
  L9_2 = L4_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_skills
  L8_2 = A1_2
  L9_2 = L4_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = ipairs
  L7_2 = A0_2.relics
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.need_update
    L11_2 = L11_2(L12_2)
    if L11_2 then
      L12_2 = L10_2
      L11_2 = L10_2.update
      L13_2 = A1_2
      L11_2(L12_2, L13_2)
    end
  end
  if L5_2 then
    L6_2 = A0_2.state
    L7_2 = L6_1.unit_state
    L7_2 = L7_2.attack
    if L6_2 == L7_2 then
      L6_2 = A0_2.current_skill
      L7_2 = L6_2
      L6_2 = L6_2.on_phase_finished
      L6_2(L7_2)
    end
  end
  L6_2 = A0_2.buff_effects
  L6_2 = L6_2.disableAI
  if not L6_2 then
    L6_2 = A0_2.battle
    L6_2 = L6_2.freeze_level
    if L6_2 == 0 then
      L6_2 = A0_2.state
      L7_2 = L6_1.unit_state
      L7_2 = L7_2.idle
      if L6_2 ~= L7_2 then
        L6_2 = A0_2.state
        L7_2 = L6_1.unit_state
        L7_2 = L7_2.move
      end
      if L6_2 == L7_2 then
        L7_2 = A0_2
        L6_2 = A0_2.process_ai
        L8_2 = A1_2
        L6_2(L7_2, L8_2)
      end
  end
  else
    L6_2 = A0_2.battle
    L6_2 = L6_2.freeze_level
    if L6_2 == 0 then
      L6_2 = A0_2.state
      L7_2 = L6_1.unit_state
      L7_2 = L7_2.idle
      if L6_2 ~= L7_2 then
        L6_2 = A0_2.state
        L7_2 = L6_1.unit_state
        L7_2 = L7_2.move
        if L6_2 ~= L7_2 then
          goto lbl_137
        end
      end
      L7_2 = A0_2
      L6_2 = A0_2.process_out_move
      L6_2(L7_2)
    end
  end
  ::lbl_137::
  L7_2 = A0_2
  L6_2 = A0_2.process_collide
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = A0_2.buff_list
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.update
    L13_2 = A1_2
    L11_2(L12_2, L13_2)
    L12_2 = A0_2
    L11_2 = A0_2.is_alive
    L11_2 = L11_2(L12_2)
    if not L11_2 then
      return
    end
  end
  L6_2 = A0_2.attribs
  L6_2 = L6_2.ENERGY_SUPPLY
  L8_2 = A0_2
  L7_2 = A0_2.set_mp
  L9_2 = A0_2.mp
  L10_2 = L6_2 * A1_2
  L11_2 = A0_2.battle
  L11_2 = L11_2.mp_bonus
  L10_2 = L10_2 * L11_2
  L9_2 = L9_2 + L10_2
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.buff_effects
  L7_2 = L7_2.noHEALTH_SUPPLY
  if not L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.get_hp_regen
    L9_2 = A0_2.attribs
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 < 0 then
      L9_2 = A0_2
      L8_2 = A0_2.is_invulnerable
      L8_2 = L8_2(L9_2)
      if L8_2 then
        goto lbl_236
      end
      L9_2 = A0_2
      L8_2 = A0_2.apply_buff_stat
      L10_2 = A1_2
      L8_2(L9_2, L10_2)
      L9_2 = A0_2
      L8_2 = A0_2.set_hp
      L10_2 = A0_2.hp
      L11_2 = L7_2 * A1_2
      L10_2 = L10_2 + L11_2
      L8_2(L9_2, L10_2)
      if not (L7_2 < 0) then
        goto lbl_236
      end
      L8_2 = A0_2.hp
      if L8_2 ~= 0 then
        goto lbl_236
      end
      L8_2 = ipairs
      L9_2 = A0_2.relics
      if not L9_2 then
        L9_2 = {}
      end
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L14_2 = L12_2
        L13_2 = L12_2.revival_hero
        L13_2 = L13_2(L14_2)
        if L13_2 then
          break
        end
      end
      L8_2 = A0_2.hp
      if L8_2 == 0 then
        L9_2 = A0_2
        L8_2 = A0_2.get_killer_from_buff
        L8_2, L9_2 = L8_2(L9_2)
        L11_2 = A0_2
        L10_2 = A0_2.do_die
        L12_2 = L8_2
        L13_2 = L9_2
        L10_2(L11_2, L12_2, L13_2)
      end
    else
      L8_2 = A0_2.buff_effects
      L8_2 = L8_2.unheal
      if not L8_2 then
        L8_2 = A0_2.buff_effects
        L8_2 = L8_2.noheal
        if not L8_2 then
          L9_2 = A0_2
          L8_2 = A0_2.apply_buff_stat
          L10_2 = A1_2
          L8_2(L9_2, L10_2)
          L8_2 = L7_2 * A1_2
          L9_2 = A0_2.attribs
          L9_2 = L9_2.HEAL_MOD
          L9_2 = L9_2 + 1
          L8_2 = L8_2 * L9_2
          if L8_2 < 0 then
            L8_2 = 0
          end
          L10_2 = A0_2
          L9_2 = A0_2.set_hp
          L11_2 = A0_2.hp
          L11_2 = L11_2 + L8_2
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
  ::lbl_236::
  L7_2 = A0_2.manual_skill
  if L7_2 then
    L7_2 = A0_2.ai_target
    L8_2 = nil
    L9_2 = A0_2.can_cast_manual
    L10_2 = A0_2.manual_skill
    L11_2 = L10_2
    L10_2 = L10_2.can_cast_with_target
    L12_2 = L7_2
    L10_2, L11_2 = L10_2(L11_2, L12_2)
    A0_2.disable_cast_manual_reason = L11_2
    A0_2.can_cast_manual = L10_2
    if L9_2 then
      L10_2 = A0_2.can_cast_manual
      if not L10_2 then
        L10_2 = log
        L10_2 = L10_2.debug
        L12_2 = A0_2
        L11_2 = A0_2.name
        L11_2 = L11_2(L12_2)
        L12_2 = "diable can cast"
        L13_2 = A0_2.disable_cast_manual_reason
        L10_2(L11_2, L12_2, L13_2)
      end
    end
    L10_2 = A0_2.battle
    L10_2 = L10_2.disable_manual_casting
    if L10_2 then
      A0_2.can_cast_manual = false
      A0_2.disable_cast_manual_reason = "disable"
    end
  end
end

L13_1.update = L21_1

function L21_1(A0_2, A1_2)
  local L2_2
  if A1_2 then
    L2_2 = A1_2.HEALTH_SUPPLY
    if not L2_2 then
      L2_2 = 0
    end
    return L2_2
  end
  L2_2 = 0
  return L2_2
end

L13_1.get_hp_regen = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = ipairs
  L3_2 = A0_2.buff_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get_hp_regen
    L9_2 = L6_2.def
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 < 0 then
      L9_2 = A0_2
      L8_2 = A0_2.on_hp_damaged
      L10_2 = -1 * L7_2
      L10_2 = L10_2 * A1_2
      L11_2 = L6_2.caster
      L12_2 = true
      L8_2(L9_2, L10_2, L11_2, L12_2)
    elseif 0 < L7_2 then
      L9_2 = A0_2
      L8_2 = A0_2.on_hp_heal
      L10_2 = L7_2 * A1_2
      L11_2 = L6_2.caster
      L12_2 = true
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
  end
end

L13_1.apply_buff_stat = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.buff_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.def
    L6_2 = L6_2.HEALTH_SUPPLY
    if L6_2 then
      L6_2 = L5_2.def
      L6_2 = L6_2.HEALTH_SUPPLY
      if L6_2 < 0 then
        L6_2 = L5_2.caster
        L7_2 = L5_2
        return L6_2, L7_2
      end
    end
  end
end

L13_1.get_killer_from_buff = L21_1

function L21_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

L13_1.is_force_target = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_alive
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.is_out_of_stage
    L1_2 = L1_2(L2_2)
  end
  return L1_2
end

L13_1.disable_any_manual_casting = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = math
  L1_2 = L1_2.huge
  L2_2 = nil
  L3_2 = A0_2.move_foward
  if L3_2 then
    L3_2 = L2_2
    L4_2 = L1_2
    return L3_2, L4_2
  end
  L3_2 = A0_2.position
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A0_2.opp_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    if L7_2 ~= A0_2 then
      L8_2 = L7_2.buff_effects
      L8_2 = L8_2.untargetable
      if not L8_2 then
        L8_2 = L5_1.calc_distance_linear
        L9_2 = L3_2
        L10_2 = L7_2.position
        L8_2 = L8_2(L9_2, L10_2)
        L10_2 = L7_2
        L9_2 = L7_2.is_force_target
        L11_2 = A0_2.position
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 then
          L2_2 = L7_2
          L9_2 = L2_2
          L10_2 = L8_2
          return L9_2, L10_2
        end
        if L1_2 > L8_2 then
          L1_2 = L8_2
          L2_2 = L7_2
        end
      end
    end
  end
  L4_2 = L2_2
  L5_2 = L1_2
  return L4_2, L5_2
end

L13_1.search_target = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.global_cd
  if 0 < L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = A0_2.skill_list
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.paused
    if not L8_2 then
      L8_2 = A0_2.will_cast_manual_skill
      if not L8_2 then
        L8_2 = L7_2.def
        L8_2 = L8_2.manual
        if L8_2 then
          goto lbl_31
        end
      end
      L9_2 = L7_2
      L8_2 = L7_2.can_cast_with_target
      L10_2 = A1_2
      L8_2, L9_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L11_2 = L7_2
        L10_2 = L7_2.will_cast
        L10_2 = L10_2(L11_2)
        if L10_2 then
          return L7_2
        end
      end
    end
    ::lbl_31::
  end
  L3_2 = nil
  return L3_2
end

L13_1.ai_find_skill_to_cast = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.def
  L4_2 = L4_2.manual
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.is_ult_interrupted
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.ult_interrupt
      L4_2(L5_2)
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "manual skill cast interrupted"
      L4_2(L5_2)
      L4_2 = false
      return L4_2
    else
      L5_2 = A0_2
      L4_2 = A0_2.notify_ult_casting
      L4_2(L5_2)
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.change_state
  L6_2 = L6_1.unit_state
  L6_2 = L6_2.attack
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.walk_velocity
  L4_2[1] = 0
  L4_2 = A0_2.walk_velocity
  L4_2[2] = 0
  L5_2 = A0_2
  L4_2 = A0_2.update_velocity
  L4_2(L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.start
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.current_skill = A1_2
  L4_2 = true
  return L4_2
end

L13_1.cast_skill = L21_1

function L21_1(A0_2, A1_2)
  return
end

L13_1.is_ult_interrupted = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.manual_skill
  if L1_2 then
    L1_2 = A0_2.manual_skill
    L1_2 = L1_2.def
    L1_2 = L1_2.target_select_type
    if L1_2 then
      goto lbl_11
    end
  end
  L1_2 = L6_1.skill_target_select_type
  L1_2 = L1_2.none
  ::lbl_11::
  return L1_2
end

L13_1.get_manual_skill_select_type = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.emmit_event
  L4_2 = {}
  L4_2.e = "cms"
  L5_2 = A0_2.unit_id
  L4_2.u = L5_2
  L4_2.p = A1_2
  L2_2(L3_2, L4_2)
end

L13_1.emmit_cast_manual_skill = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "skip cast manual, dead"
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.manual_skill
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "skip cast manual, not manual_skill"
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.manual_skill
  L3_2 = L2_2
  L2_2 = L2_2.can_trigger
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.manual_skill
    L3_2 = L2_2
    L2_2 = L2_2.trigger
    L2_2(L3_2)
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "skip cast manual, trigger"
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.ai_target
  if A1_2 then
    L3_2 = A0_2.manual_skill
    L4_2 = L3_2
    L3_2 = L3_2.select_manual_target
    L5_2 = A1_2
    L6_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L2_2 = L3_2[1]
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_manual_skill_select_type
  L3_2 = L3_2(L4_2)
  L4_2 = L6_1.skill_target_select_type
  L4_2 = L4_2.unit
  L3_2 = L3_2 ~= L4_2
  L4_2 = A0_2.manual_skill
  L5_2 = L4_2
  L4_2 = L4_2.can_cast_with_target
  L6_2 = L2_2
  L7_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2)
  if L6_2 then
    L2_2 = L6_2
  end
  if not L4_2 then
    L7_2 = log
    L7_2 = L7_2.info
    L8_2 = "skip cast manual, reason: "
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
    if L5_2 == "mp" then
      L7_2 = log
      L7_2 = L7_2.info
      L8_2 = "mp:"
      L9_2 = A0_2.mp
      L10_2 = A0_2.manual_skill
      L11_2 = L10_2
      L10_2 = L10_2.get_cost_mp
      L10_2, L11_2 = L10_2(L11_2)
      L7_2(L8_2, L9_2, L10_2, L11_2)
    end
    return
  end
  L7_2 = A0_2.current_skill
  if L7_2 then
    L7_2 = A0_2.current_skill
    L8_2 = L7_2
    L7_2 = L7_2.interrupt
    L7_2(L8_2)
  end
  L7_2 = A0_2.frozen_model
  if L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.unfreeze
    L7_2(L8_2)
  end
  L7_2 = log
  L7_2 = L7_2.info
  L8_2 = "cast_manual_skill: cast_skill"
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.cast_skill
  L9_2 = A0_2.manual_skill
  L10_2 = L2_2
  L11_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  if L7_2 then
    A0_2.manually_casting = true
    L7_2 = A0_2.battle
    L8_2 = L7_2
    L7_2 = L7_2.freeze
    L9_2 = A0_2.self_camp
    L7_2(L8_2, L9_2)
    L8_2 = A0_2
    L7_2 = A0_2.unfreeze
    L7_2(L8_2)
  end
  A0_2.can_cast_tick = -1
end

L13_1.cast_manual_skill = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A2_2 or nil
  if not A2_2 then
    L4_2 = false
  end
  A0_2.action_loop = L4_2
  if A2_2 then
    L4_2 = A0_2.action_name
    if A1_2 == L4_2 then
      return
    end
  end
  A0_2.action_name = A1_2
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = 0
  L6_2 = A0_2.action_elapsed
  L7_2 = A0_2.action_duration
  L6_2 = L6_2 - L7_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.action_elapsed = L4_2
  if not A2_2 and A1_2 ~= nil then
    A0_2.action_name = A1_2
    L4_2 = L1_1
    L5_2 = L4_2
    L4_2 = L4_2.get_animations_info
    L6_2 = A0_2.def
    L6_2 = L6_2.skelet
    L4_2 = L4_2(L5_2, L6_2)
    L4_2 = L4_2.anim
    L4_2 = L4_2[A1_2]
    if not L4_2 then
      L5_2 = log
      L5_2 = L5_2.error
      L6_2 = "action "
      L7_2 = A1_2
      L8_2 = " not exist for "
      L9_2 = A0_2.def
      L9_2 = L9_2.skelet
      L5_2(L6_2, L7_2, L8_2, L9_2)
      A1_2 = "Idle"
      L5_2 = L1_1
      L6_2 = L5_2
      L5_2 = L5_2.get_animations_info
      L7_2 = A0_2.def
      L7_2 = L7_2.skelet
      L5_2 = L5_2(L6_2, L7_2)
      L5_2 = L5_2.anim
      L4_2 = L5_2[A1_2]
    end
    L5_2 = L4_2.duration
    A0_2.action_duration = L5_2
  else
    A0_2.action_duration = 0
  end
  L4_2 = A0_2.delegate
  if L4_2 and A1_2 then
    L4_2 = A0_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.do_action
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L13_1.set_action = L21_1

function L21_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.state
  if L2_2 ~= A1_2 then
    A0_2.state = A1_2
  end
end

L13_1.change_state = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.state
  L2_2 = L6_1.unit_state
  L2_2 = L2_2.dead
  if L1_2 == L2_2 then
    L1_2 = assert
    L2_2 = false
    L3_2 = "unexpected state"
    L1_2(L2_2, L3_2)
  else
    L1_2 = A0_2.state
    L2_2 = L6_1.unit_state
    L2_2 = L2_2.dying
    if L1_2 == L2_2 then
      L2_2 = A0_2
      L1_2 = A0_2.change_state
      L3_2 = L6_1.unit_state
      L3_2 = L3_2.dead
      L1_2(L2_2, L3_2)
      L2_2 = A0_2
      L1_2 = A0_2.set_action
      L3_2 = nil
      L1_2(L2_2, L3_2)
      L1_2 = A0_2.config
      L1_2 = L1_2.is_summoned
      if not L1_2 then
        A0_2.has_corpse = true
      end
    else
      L1_2 = A0_2.state
      L2_2 = L6_1.unit_state
      L2_2 = L2_2.attack
      if L1_2 ~= L2_2 then
        L2_2 = A0_2
        L1_2 = A0_2.do_idle
        L1_2(L2_2)
      end
    end
  end
end

L13_1.on_action_finished = L21_1

function L21_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.idle_action
  if L2_2 == A1_2 then
    return
  else
    A0_2.idle_action = A1_2
  end
end

L13_1.set_idle_action = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.is_alive
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = A0_2.walk_velocity
  L1_2[1] = 0
  L1_2 = A0_2.walk_velocity
  L1_2[2] = 0
  L2_2 = A0_2
  L1_2 = A0_2.update_velocity
  L1_2(L2_2)
  L1_2 = A0_2.action_name
  L2_2 = A0_2.collide
  if L2_2 then
    L2_2 = "Move"
    if L2_2 then
      goto lbl_20
      L1_2 = L2_2 or L1_2
    end
  end
  L1_2 = A0_2.idle_action
  ::lbl_20::
  L2_2 = A0_2.state
  L3_2 = L6_1.unit_state
  L3_2 = L3_2.idle
  if L2_2 ~= L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.change_state
    L4_2 = L6_1.unit_state
    L4_2 = L4_2.idle
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.set_action
    L4_2 = L1_2
    L5_2 = true
    L2_2(L3_2, L4_2, L5_2)
  end
  L2_2 = A0_2.action_name
  if L2_2 ~= L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.set_action
    L4_2 = L1_2
    L5_2 = true
    L2_2(L3_2, L4_2, L5_2)
  end
end

L13_1.do_idle = L21_1

function L21_1(A0_2)
  local L1_2
  A0_2.action_name = nil
  A0_2.action_loop = false
  A0_2.action_duration = 0
  A0_2.action_elapsed = 0
end

L13_1.reset_action = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.on_unit_die
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L13_1.notify_die = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.is_death_with_effect
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.set_action
    L3_2 = "Death"
    L4_2 = false
    L5_2 = true
    L1_2(L2_2, L3_2, L4_2, L5_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.reset_action
    L1_2(L2_2)
  end
end

L13_1.set_death_action = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.walk_velocity
  L3_2[1] = 0
  L3_2 = A0_2.walk_velocity
  L3_2[2] = 0
  L4_2 = A0_2
  L3_2 = A0_2.update_velocity
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.change_state
  L5_2 = L6_1.unit_state
  L5_2 = L5_2.dying
  L3_2(L4_2, L5_2)
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  A0_2.hp = 0
  A0_2.mp = 0
  L3_2 = A0_2.current_skill
  if L3_2 then
    L3_2 = A0_2.current_skill
    L4_2 = L3_2
    L3_2 = L3_2.interrupt
    L3_2(L4_2)
  end
  L3_2 = A0_2.manually_casting
  if L3_2 then
    A0_2.manually_casting = false
    L3_2 = A0_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.unfreeze
    L3_2(L4_2)
  end
  L3_2 = A0_2.frozen_model
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.unfreeze
    L3_2(L4_2)
  end
  L3_2 = ipairs
  L4_2 = A0_2.relics
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.on_die
    L10_2 = A1_2
    L8_2(L9_2, L10_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.remove_all_buffs
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.set_death_action
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.notify_die
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.aura_skill_list
  L3_2 = #L3_2
  if 0 < L3_2 then
    L3_2 = A0_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.foreach_alive_unit
    L5_2 = A0_2.self_camp
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L8_2 = L6_2
      L7_2 = L6_2.rebuild
      L7_2(L8_2)
    end
  end
  L3_2 = A0_2.negative_aura_skill_list
  L3_2 = #L3_2
  if 0 < L3_2 then
    L3_2 = A0_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.foreach_alive_unit
    L5_2 = A0_2.opp_camp
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L8_2 = L6_2
      L7_2 = L6_2.rebuild
      L7_2(L8_2)
    end
  end
  L3_2 = A0_2.delegate
  if L3_2 then
    L3_2 = A0_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.on_dead
    L3_2(L4_2)
  end
end

L13_1.do_die = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.def
  L2_2 = L2_2.walk_speed
  L3_2 = A1_2[1]
  L4_2 = A0_2.position
  L4_2 = L4_2[1]
  L3_2 = L3_2 - L4_2
  L4_2 = A1_2[2]
  L5_2 = A0_2.position
  L5_2 = L5_2[2]
  L4_2 = L4_2 - L5_2
  if L3_2 == 0 and L4_2 == 0 then
    L5_2 = A0_2.walk_velocity
    L5_2[1] = 0
    L5_2 = A0_2.walk_velocity
    L5_2[2] = 0
  else
    L5_2 = math
    L5_2 = L5_2.abs
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    L3_2 = L3_2 * L5_2
    L5_2 = math
    L5_2 = L5_2.abs
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2 * L5_2
    L5_2 = math
    L5_2 = L5_2.sqrt
    L6_2 = L3_2 * L3_2
    L7_2 = L4_2 * L4_2
    L6_2 = L6_2 + L7_2
    L5_2 = L5_2(L6_2)
    L5_2 = 1 / L5_2
    L6_2 = A0_2.walk_velocity
    L7_2 = L3_2 * L5_2
    L7_2 = L7_2 * L2_2
    L6_2[1] = L7_2
    L6_2 = A0_2.walk_velocity
    L7_2 = L4_2 * L5_2
    L7_2 = L7_2 * L2_2
    L6_2[2] = L7_2
    L6_2 = A0_2.state
    L7_2 = L6_1.unit_state
    L7_2 = L7_2.move
    if L6_2 ~= L7_2 then
      L7_2 = A0_2
      L6_2 = A0_2.change_state
      L8_2 = L6_1.unit_state
      L8_2 = L8_2.move
      L6_2(L7_2, L8_2)
      L7_2 = A0_2
      L6_2 = A0_2.set_action
      L8_2 = "Move"
      L9_2 = true
      L6_2(L7_2, L8_2, L9_2)
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.update_velocity
  L5_2(L6_2)
end

L13_1.do_walk = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = nil
  L3_2 = A1_2.position
  if L3_2 then
    L2_2 = A1_2
    A1_2 = A1_2.position
  end
  L3_2 = L5_1.calc_distance_linear
  L4_2 = A1_2
  L5_2 = A0_2.position
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.attack_range
  if L3_2 <= L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.is_out_of_view
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.do_idle
      L4_2(L5_2)
      L4_2 = false
      return L4_2
  end
  else
    L5_2 = A0_2
    L4_2 = A0_2.do_walk
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L13_1.walk_to = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = A0_2
  L5_2 = A0_2.is_alive
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    return
  end
  L5_2 = false
  if A2_2 == "hp_restore" then
    A2_2 = "hp"
    L5_2 = true
  end
  if A2_2 == "mp_restore" then
    A2_2 = "mp"
    L5_2 = true
  end
  if A3_2 then
    L6_2 = A3_2.attribs
    L6_2 = L6_2.PHYSICAL_DAMAGE_MODE
    A1_2 = A1_2 * L6_2
  end
  L6_2 = nil
  if A2_2 == "mp" then
    L8_2 = A0_2
    L7_2 = A0_2.set_mp
    L9_2 = A0_2.mp
    L9_2 = L9_2 + A1_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
  else
    L7_2 = A0_2.buff_effects
    L7_2 = L7_2.unheal
    if L7_2 then
      L7_2 = A0_2.delegate
      if L7_2 and A2_2 == "hp" then
        L8_2 = A0_2
        L7_2 = A0_2.add_info_popup
        L9_2 = {}
        L9_2.field = "buff"
        L9_2.key = "battle.popup.unheal"
        L7_2(L8_2, L9_2)
      end
    else
      if A3_2 then
        L7_2 = A3_2.buff_effects
        L7_2 = L7_2.silenceHeal
        if L7_2 then
          L7_2 = log
          L7_2 = L7_2.info
          L8_2 = "can not take_heal "
          L9_2 = A0_2.unit_id
          L10_2 = "from "
          L11_2 = A3_2.unit_id
          L12_2 = "reason: silenceHeal"
          L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      end
      else
        L7_2 = A0_2.attribs
        L7_2 = L7_2.HEAL_MOD
        L7_2 = L7_2 + 1
        L7_2 = A1_2 * L7_2
        if L7_2 < 0 then
          L7_2 = 0
        end
        L9_2 = A0_2
        L8_2 = A0_2.set_hp
        L10_2 = A0_2.hp
        L10_2 = L10_2 + L7_2
        L8_2 = L8_2(L9_2, L10_2)
        L6_2 = L8_2
        L9_2 = A0_2
        L8_2 = A0_2.on_hp_heal
        L10_2 = L6_2
        L11_2 = A3_2
        L12_2 = false
        L8_2(L9_2, L10_2, L11_2, L12_2)
      end
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.unfreeze_ui
  L7_2(L8_2)
  if L6_2 then
    L7_2 = A0_2.delegate
    if L7_2 then
      L7_2 = A0_2.hp
      L8_2 = A0_2.attribs
      L8_2 = L8_2.HP
      L7_2 = L7_2 >= L8_2
      if 1 < L6_2 then
        if A2_2 == "hp" and L7_2 and not L5_2 then
          L9_2 = A0_2
          L8_2 = A0_2.add_info_popup
          L10_2 = {}
          L10_2.field = "cure"
          L10_2.key = "battle.popup.hp_full"
          L8_2(L9_2, L10_2)
          L8_2 = A0_2.delegate
          L8_2.need_show_hp = true
        else
          L8_2 = "+"
          L9_2 = math
          L9_2 = L9_2.floor
          L10_2 = L6_2 + 0.5
          L9_2 = L9_2(L10_2)
          L8_2 = L8_2 .. L9_2
          if A2_2 == "hp" then
            L9_2 = "cure"
            if L9_2 then
              goto lbl_118
            end
          end
          L9_2 = "energy"
          ::lbl_118::
          L11_2 = A0_2
          L10_2 = A0_2.add_info_popup
          L12_2 = {}
          L12_2.field = L9_2
          L12_2.str = L8_2
          L10_2(L11_2, L12_2)
        end
      end
    end
  end
  return L6_2
end

L13_1.take_heal = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L1_2.need_show_hp = true
  end
end

L13_1.process_next_wave = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A1_2.unremovable_effect
    if L2_2 then
      L2_2 = L0_1.is_element_in_table
      L3_2 = A0_2.unremovable_effects
      L4_2 = A1_2
      L2_2 = L2_2(L3_2, L4_2)
      if not L2_2 then
        L2_2 = table
        L2_2 = L2_2.insert
        L3_2 = A0_2.unremovable_effects
        L4_2 = A1_2
        L2_2(L3_2, L4_2)
      end
    end
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.play_effect
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end
end

L13_1.add_effect = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A0_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.add_damage_statistics
  L7_2 = A2_2
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = ipairs
  L6_2 = A0_2.relics
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.on_hp_damaged
    L12_2 = A1_2
    L13_2 = A2_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

L13_1.on_hp_damaged = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.add_heal_statistics
  L6_2 = A2_2
  L7_2 = A0_2
  L8_2 = A1_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.notify_heal_event
  L6_2 = A0_2
  L7_2 = A2_2
  L8_2 = A1_2
  L9_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
end

L13_1.on_hp_heal = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.add_shield_statistics
  L4_2 = A0_2
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L13_1.add_shield_stat = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2
  L6_2 = A0_2.delegate
  L7_2 = L6_2
  L6_2 = L6_2.add_popup
  L8_2 = {}
  L8_2.str = A2_2
  L9_2 = A3_2 or L9_2
  if not A3_2 then
    L9_2 = A5_2
  end
  L8_2.big_size = L9_2
  L8_2.bonus_atk = A5_2
  L8_2.field = A1_2
  L8_2.def_ult = A3_2
  L8_2.bCrit = A4_2
  L6_2(L7_2, L8_2)
end

L13_1.add_damage_popup = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A1_2.battle
  L4_2 = L4_2.rand
  L5_2 = L4_2
  L4_2 = L4_2.rand
  L4_2 = L4_2(L5_2)
  L4_2 = A3_2 > L4_2
  return L4_2
end

L13_1.calculate_critical_hit = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L2_2 = A1_2.damage_type
  L3_2 = A1_2.field
  L4_2 = A1_2.source
  L5_2 = A1_2.coefficient
  L6_2 = A1_2.crit_mod
  L7_2 = A1_2.amount
  L8_2 = A1_2.bonus_atk
  if not L3_2 then
    L3_2 = "hp"
  end
  if not L5_2 then
    L5_2 = 1
  end
  if not L6_2 then
    L6_2 = 1
  end
  L10_2 = A0_2
  L9_2 = A0_2.is_alive
  L9_2 = L9_2(L10_2)
  if not L9_2 then
    return
  end
  L10_2 = A0_2
  L9_2 = A0_2.is_invulnerable
  L9_2 = L9_2(L10_2)
  if L9_2 then
    L10_2 = A0_2
    L9_2 = A0_2.add_invulnerable_popup
    L9_2(L10_2)
    return
  end
  L9_2 = nil
  L10_2 = nil
  L11_2 = nil
  L12_2 = nil
  L13_2 = nil
  L14_2 = A0_2.level
  L15_2 = L6_1.damage_type
  L15_2 = L15_2.phisical
  if L2_2 == L15_2 then
    L15_2 = math
    L15_2 = L15_2.max
    L16_2 = 0
    L17_2 = A0_2.attribs
    L17_2 = L17_2.PHYSICAL_ARMOR
    L18_2 = L4_2.attribs
    L18_2 = L18_2.PHYSICAL_ARMOR_PENETRATION
    L17_2 = L17_2 - L18_2
    L15_2 = L15_2(L16_2, L17_2)
    L9_2 = L15_2
    L15_2 = L4_2.attribs
    L13_2 = L15_2.PHYSICAL_CRIT
    L15_2 = A0_2.attribs
    L15_2 = L15_2.PHYSICAL_IMMUNE
    L12_2 = L15_2 or L12_2
    if not L15_2 then
      L12_2 = 0
    end
    L10_2 = L9_2 * 8
    L11_2 = L9_2 * 8
  else
    L15_2 = L6_1.damage_type
    L15_2 = L15_2.magic
    if L2_2 == L15_2 then
      L15_2 = math
      L15_2 = L15_2.max
      L16_2 = 0
      L17_2 = A0_2.attribs
      L17_2 = L17_2.MAGIC_RESISTANCE
      L18_2 = L4_2.attribs
      L18_2 = L18_2.IGNORE_MAGIC_RESISTANCE
      L17_2 = L17_2 - L18_2
      L15_2 = L15_2(L16_2, L17_2)
      L9_2 = L15_2
      L15_2 = L4_2.attribs
      L13_2 = L15_2.MAGICAL_CRIT
      L15_2 = A0_2.attribs
      L15_2 = L15_2.MAGICAL_IMMUNE
      L12_2 = L15_2 or L12_2
      if not L15_2 then
        L12_2 = 0
      end
      L10_2 = L9_2 * 12
      L11_2 = L9_2 * 2.5
    else
      L15_2 = L6_1.damage_type
      L15_2 = L15_2.holy
      if L2_2 == L15_2 then
        L9_2 = 0
        L13_2 = 0
        L12_2 = 0
        L10_2 = 0
        L11_2 = 0
      else
        L15_2 = error
        L16_2 = "Unknown Damage Type '"
        L17_2 = tostring
        L18_2 = L2_2
        L17_2 = L17_2(L18_2)
        L18_2 = "'"
        L16_2 = L16_2 .. L17_2 .. L18_2
        L15_2(L16_2)
      end
    end
  end
  L15_2 = 100 + L11_2
  L15_2 = L13_2 / L15_2
  L15_2 = L15_2 * L6_2
  L17_2 = L4_2
  L16_2 = L4_2.calculate_critical_hit
  L18_2 = A0_2
  L19_2 = A1_2
  L20_2 = L15_2
  L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
  L17_2 = L4_2.attribs
  L17_2 = L17_2.CRIT_SPEED_DIVIDER
  if L16_2 then
    if L17_2 then
      L18_2 = L17_2 * 0.01
      L18_2 = L18_2 + 2
      if L18_2 then
        goto lbl_119
      end
    end
    L18_2 = 2
    if L18_2 then
      goto lbl_119
    end
  end
  L18_2 = 1
  ::lbl_119::
  L19_2 = math
  L19_2 = L19_2.max
  L20_2 = 0
  L21_2 = L7_2
  L19_2 = L19_2(L20_2, L21_2)
  L7_2 = L19_2
  L19_2 = 0
  if 0 < L7_2 then
    L20_2 = L7_2 * L7_2
    L21_2 = L10_2 * L5_2
    L21_2 = L7_2 + L21_2
    L19_2 = L20_2 / L21_2
  end
  if L3_2 == "hp" then
    L20_2 = L19_2 * L18_2
    L21_2 = L4_2.attribs
    L21_2 = L21_2.PHYSICAL_DAMAGE_MODE
    L19_2 = L20_2 * L21_2
  end
  if 100 <= L12_2 then
    L20_2 = A0_2.attribs
    L20_2 = L20_2.PHYSICAL_IMMUNE
    L20_2 = 100 <= L20_2
    L21_2 = A0_2.attribs
    L21_2 = L21_2.MAGICAL_IMMUNE
    L21_2 = 100 <= L21_2
    L22_2 = ""
    L23_2 = ""
    if L20_2 and L21_2 then
      L22_2 = "immune"
    elseif L20_2 then
      L22_2 = "physical_immune"
    else
      L22_2 = "magic_immune"
    end
    if L8_2 then
      L24_2 = TRSTR
      L23_2 = L24_2.icon_bonus_atk
    end
    L25_2 = A0_2
    L24_2 = A0_2.add_info_popup
    L26_2 = {}
    L26_2.field = "damage"
    L27_2 = "battle.popup."
    L28_2 = L22_2
    L27_2 = L27_2 .. L28_2
    L26_2.key = L27_2
    L26_2.prev = L23_2
    L24_2(L25_2, L26_2)
    L20_2 = 0
    return L20_2
  end
  L20_2 = A0_2.buff_list
  L20_2 = #L20_2
  L21_2 = L20_2
  L22_2 = 1
  L23_2 = -1
  for L24_2 = L21_2, L22_2, L23_2 do
    L25_2 = A0_2.buff_list
    L25_2 = L25_2[L24_2]
    if L25_2 then
      L27_2 = L25_2
      L26_2 = L25_2.on_damaged
      L28_2 = L19_2
      L29_2 = L2_2
      L30_2 = A1_2
      L26_2 = L26_2(L27_2, L28_2, L29_2, L30_2)
      L19_2 = L26_2
    end
  end
  L21_2 = A0_2.buff_list
  L20_2 = #L21_2
  L21_2 = L20_2
  L22_2 = 1
  L23_2 = -1
  for L24_2 = L21_2, L22_2, L23_2 do
    L25_2 = A0_2.buff_list
    L25_2 = L25_2[L24_2]
    L27_2 = L25_2
    L26_2 = L25_2.on_count_damaged
    L28_2 = L19_2
    L29_2 = L2_2
    L30_2 = A1_2
    L26_2 = L26_2(L27_2, L28_2, L29_2, L30_2)
    L19_2 = L26_2
  end
  if L19_2 <= 0 then
    L21_2 = 0
    return L21_2
  end
  L22_2 = A0_2
  L21_2 = A0_2.get_lost_hp_after_immunity
  L23_2 = L19_2
  L24_2 = L12_2
  L25_2 = L3_2
  L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
  L22_2 = math
  L22_2 = L22_2.min
  L23_2 = A0_2.hp
  L24_2 = L21_2
  L22_2 = L22_2(L23_2, L24_2)
  L19_2 = L22_2
  if L4_2 ~= A0_2 then
  end
  L22_2 = A0_2.attribs
  L22_2 = L22_2.HP
  L23_2 = A0_2.hp
  L22_2 = L22_2 - L23_2
  L23_2 = A0_2.attribs
  L23_2 = L23_2.HP
  L22_2 = L22_2 / L23_2
  if L3_2 == "hp" then
    L23_2 = math
    L23_2 = L23_2.abs
    L25_2 = A0_2
    L24_2 = A0_2.set_hp
    L26_2 = A0_2.hp
    L26_2 = L26_2 - L19_2
    L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2 = L24_2(L25_2, L26_2)
    L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
    L19_2 = L23_2
    L24_2 = A0_2
    L23_2 = A0_2.on_hp_damaged
    L25_2 = L19_2
    L26_2 = L4_2
    L27_2 = nil
    L28_2 = L8_2
    L23_2(L24_2, L25_2, L26_2, L27_2, L28_2)
    L23_2 = A0_2.hp
    if L23_2 == 0 then
      L23_2 = A0_2.manually_casting
      if L23_2 then
        L24_2 = A0_2
        L23_2 = A0_2.set_hp
        L25_2 = 1
        L23_2(L24_2, L25_2)
        L23_2 = log
        L23_2 = L23_2.info
        L24_2 = "can\226\128\153t die:"
        L25_2 = A0_2.unit_id
        L26_2 = "reason: manually_casting"
        L23_2(L24_2, L25_2, L26_2)
        L24_2 = A0_2
        L23_2 = A0_2.add_dodge_popup
        L23_2(L24_2)
      else
        L23_2 = ipairs
        L24_2 = A0_2.relics
        if not L24_2 then
          L24_2 = {}
        end
        L23_2, L24_2, L25_2 = L23_2(L24_2)
        for L26_2, L27_2 in L23_2, L24_2, L25_2 do
          L29_2 = L27_2
          L28_2 = L27_2.revival_hero
          L30_2 = L4_2
          L28_2 = L28_2(L29_2, L30_2)
          if L28_2 then
            break
          end
        end
        L23_2 = A0_2.hp
        if L23_2 == 0 then
          L24_2 = A0_2
          L23_2 = A0_2.do_die
          L25_2 = L4_2
          L23_2(L24_2, L25_2)
        end
      end
    else
      L23_2 = A0_2.def
      L23_2 = L23_2.MP_gain_rate
      L23_2 = L19_2 * L23_2
      L24_2 = A0_2.attribs
      L24_2 = L24_2.HP
      L23_2 = L23_2 / L24_2
      L25_2 = A0_2
      L24_2 = A0_2.set_mp
      L26_2 = A0_2.mp
      L27_2 = A0_2.battle
      L27_2 = L27_2.mp_bonus
      L27_2 = L23_2 * L27_2
      L26_2 = L26_2 + L27_2
      L24_2(L25_2, L26_2)
    end
  elseif L3_2 == "mp" then
    L23_2 = math
    L23_2 = L23_2.min
    L24_2 = A0_2.mp
    L25_2 = L21_2
    L23_2 = L23_2(L24_2, L25_2)
    L19_2 = L23_2
    L24_2 = A0_2
    L23_2 = A0_2.set_mp
    L25_2 = A0_2.mp
    L25_2 = L25_2 - L19_2
    L23_2(L24_2, L25_2)
  end
  L24_2 = A0_2
  L23_2 = A0_2.unfreeze_ui
  L23_2(L24_2)
  L23_2 = A0_2.delegate
  if L23_2 then
    L23_2 = "-"
    L24_2 = math
    L24_2 = L24_2.floor
    L25_2 = L19_2 + 0.5
    L24_2 = L24_2(L25_2)
    L23_2 = L23_2 .. L24_2
    if L23_2 ~= "-0" then
      L25_2 = A0_2
      L24_2 = A0_2.add_damage_popup
      L26_2 = L3_2
      L27_2 = L23_2
      L28_2 = A1_2.ult
      L29_2 = L16_2
      L30_2 = A1_2.bonus_atk
      L24_2(L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
      L24_2 = A0_2.delegate
      L25_2 = L24_2
      L24_2 = L24_2.do_highligt
      L24_2(L25_2)
    end
  end
  L23_2 = L19_2
  L24_2 = L16_2
  return L23_2, L24_2
end

L13_1.take_damage = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.self_camp
  L2_2 = A0_2.battle
  L2_2 = L2_2.player_camp
  L1_2 = L1_2 == L2_2
  return L1_2
end

L13_1.is_player = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.is_stable
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    A0_2.knock_up_time = A1_2
    L3_2 = {}
    L4_2 = A2_2[1]
    L4_2 = L4_2 / A1_2
    L5_2 = A2_2[2]
    L5_2 = L5_2 / A1_2
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    A0_2.knock_up_v = L3_2
    L3_2 = A0_2.delegate
    if L3_2 then
      L3_2 = A0_2.delegate
      L4_2 = L3_2
      L3_2 = L3_2.knock_up
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    end
  end
end

L13_1.knock_up = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = 1
  L6_2 = 100 - A2_2
  L6_2 = A1_2 * L6_2
  L6_2 = L6_2 / 100
  return L4_2(L5_2, L6_2)
end

L13_1.get_lost_hp_after_immunity = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.manually_casting
  L2_2 = A0_2.direction
  if not L2_2 then
    L2_2 = nil
    L3_2 = A0_2.def
    if L3_2 then
      L3_2 = A0_2.def
      L3_2 = L3_2.id
      if L3_2 then
        L3_2 = A0_2.def
        L2_2 = L3_2.id
    end
    else
      L3_2 = A0_2.proto
      if L3_2 then
        L3_2 = A0_2.proto
        L3_2 = L3_2.id
        if L3_2 then
          L3_2 = A0_2.proto
          L2_2 = L3_2.id
        end
      end
    end
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "failed to get direction for unit "
    L5_2 = L2_2
    L6_2 = "manually_casting = "
    L7_2 = L1_2
    L8_2 = "action_name = "
    L9_2 = A0_2.action_name
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  end
  L2_2 = A0_2.direction
  if L1_2 then
    L3_2 = 1.35
    if L3_2 then
      goto lbl_41
    end
  end
  L3_2 = 1
  ::lbl_41::
  L2_2 = L2_2 * L3_2
  if L1_2 then
    L3_2 = 1.35
    if L3_2 then
      goto lbl_48
    end
  end
  L3_2 = 1
  ::lbl_48::
  return L2_2, L3_2
end

L13_1.get_runtime_scale = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.def
  L1_2 = L1_2.scale2
  L2_2 = A0_2.config
  L2_2 = L2_2.size_mod
  L1_2 = L1_2 * L2_2
  return L1_2
end

L13_1.get_unit_scale = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.skelet_scale
  return L1_2
end

L13_1.get_skelet_scale = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.self_camp
  return L1_2
end

L13_1.get_init_dir = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.max_hp_change
  if L1_2 then
    L1_2 = 1
    L2_2 = ipairs
    L3_2 = A0_2.max_hp_change
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = 1 + L6_2
      L1_2 = L1_2 * L7_2
    end
    if 1 <= L1_2 then
      L2_2 = math
      L2_2 = L2_2.min
      L3_2 = L1_1.units_settings
      L3_2 = L3_2.max_hp_mod
      L4_2 = L1_2
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        goto lbl_30
        L1_2 = L2_2 or L1_2
      end
    end
    L2_2 = math
    L2_2 = L2_2.max
    L3_2 = L1_1.units_settings
    L3_2 = L3_2.min_hp_mod
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    L1_2 = L2_2
    ::lbl_30::
    L2_2 = A0_2.attribs
    L3_2 = A0_2.attribs
    L3_2 = L3_2.HP
    L3_2 = L3_2 * L1_2
    L2_2.HP = L3_2
    L2_2 = A0_2.hp
    L3_2 = A0_2.attribs
    L3_2 = L3_2.HP
    if L2_2 > L3_2 then
      L2_2 = A0_2.attribs
      L2_2 = L2_2.HP
      A0_2.hp = L2_2
    end
  end
end

L13_1.apply_hp_change_mod = L21_1

function L21_1(A0_2)
  -- The decompiler could not reconstruct this function. Refer to the full listing above.
  -- Original prototype main/f76, listing line 6992, source lines 1809-1824.
  error("Unrecovered function: rebuild", 2)
end

L13_1.rebuild = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.buff_effects
  L1_2 = L1_2.uncontrollable
  return L1_2
end

L13_1.is_has_uncontrol_buff_effect = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.buff_effects
  L1_2 = L1_2.teleport_defend
  return L1_2
end

L13_1.has_teleport_buff = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.buff_list
  L2_2 = nil
  L3_2 = {}
  A0_2.buff_list = L3_2
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.is_positive_buff
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.on_removed
      L8_2(L9_2)
      L9_2 = A0_2
      L8_2 = A0_2.add_info_popup
      L10_2 = {}
      L10_2.field = "buff"
      L10_2.key = "battle.popup.buff_removed"
      L8_2(L9_2, L10_2)
      L2_2 = true
    else
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.buff_list
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.rebuild
  L3_2(L4_2)
  return L2_2
end

L13_1.remove_positive_buffs = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.buff_list
  L2_2 = nil
  L3_2 = {}
  A0_2.buff_list = L3_2
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.has_negative_controll_effect
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.on_removed
      L8_2(L9_2)
      L9_2 = A0_2
      L8_2 = A0_2.add_info_popup
      L10_2 = {}
      L10_2.field = "buff"
      L10_2.key = "battle.popup.debuff_removed"
      L8_2(L9_2, L10_2)
      L2_2 = true
    else
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.buff_list
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.rebuild
  L3_2(L4_2)
  return L2_2
end

L13_1.remove_negative_buffs = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.buff_list
  L2_2 = {}
  A0_2.buff_list = L2_2
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_conflict_with_unctontrolable
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.on_removed
      L7_2(L8_2)
    else
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2.buff_list
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
end

L13_1.remove_buffs_conflict_with_uncontrolable = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.buff_list
  L2_2 = nil
  L3_2 = {}
  A0_2.buff_list = L3_2
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.is_has_invincible_effect
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.on_removed
      L8_2(L9_2)
      L9_2 = A0_2
      L8_2 = A0_2.add_info_popup
      L10_2 = {}
      L10_2.field = "buff"
      L10_2.key = "battle.popup.invincible_buff_removed"
      L8_2(L9_2, L10_2)
      L2_2 = true
    else
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.buff_list
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.rebuild
  L3_2(L4_2)
  return L2_2
end

L13_1.remove_invincibility_buff = L21_1

function L21_1(A0_2, A1_2)
end

L13_1.on_buff_removed = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L1_1.buffs
  L3_2 = L3_2.by_id
  L4_2 = L12_1
  L3_2 = L3_2[L4_2]
  L4_2 = L4_1.create
  L5_2 = L3_2
  L6_2 = A0_2
  L7_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.add_buff
  L7_2 = L4_2
  L8_2 = A0_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = {}
  L5_2.source = A1_2
  L6_2 = A2_2 or L6_2
  if not A2_2 then
    L6_2 = 0.5
  end
  L5_2.timer = L6_2
  A0_2.revival_defend_on = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.add_effect
  L7_2 = {}
  L8_2 = L1_1.effects
  L8_2 = L8_2.by_name
  L8_2 = L8_2.heal_plus
  L7_2.def = L8_2
  L5_2(L6_2, L7_2)
end

L13_1.add_revival_defend_buff = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.state
  L4_2 = L6_1.unit_state
  L4_2 = L4_2.dead
  if L3_2 == L4_2 then
    return
  end
  L3_2 = A1_2
  L4_2 = A1_2.is_a
  if L4_2 then
    L4_2 = A1_2.is_a
    L5_2 = L3_1
    L4_2 = L4_2[L5_2]
    if L4_2 then
      goto lbl_22
    end
  end
  L4_2 = L3_1
  L5_2 = A1_2
  L6_2 = A0_2
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2 = L4_2
  ::lbl_22::
  L4_2 = A0_2.buff_effects
  L4_2 = L4_2.invulnerable
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_conflict_invulnerable
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.on_removed
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.add_invulnerable_popup
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.rebuild
      L4_2(L5_2)
      return
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.is_has_uncontrol_buff_effect
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.remove_buffs_conflict_with_uncontrolable
    L4_2(L5_2)
    L5_2 = L3_2
    L4_2 = L3_2.is_conflict_with_unctontrolable
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.on_removed
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.add_immune_popup
      L4_2(L5_2)
      return
    end
  else
    L5_2 = L3_2
    L4_2 = L3_2.is_has_uncontrollable_effect
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.remove_buffs_conflict_with_uncontrolable
      L4_2(L5_2)
    else
      L5_2 = A0_2
      L4_2 = A0_2.has_teleport_buff
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L5_2 = L3_2
        L4_2 = L3_2.is_conflict_with_unctontrolable
        L4_2 = L4_2(L5_2)
        if L4_2 then
          L5_2 = L3_2
          L4_2 = L3_2.on_removed
          L4_2(L5_2)
          L5_2 = A0_2
          L4_2 = A0_2.add_immune_popup
          L4_2(L5_2)
          return
        end
      end
    end
  end
  L4_2 = A0_2.buff_effects
  L4_2 = L4_2.invincible
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_conflict_invincible
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.on_removed
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.add_invulnerable_popup
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.rebuild
      L4_2(L5_2)
      return
    end
  end
  L4_2 = A0_2.buff_effects
  L4_2 = L4_2.purge_positive
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_positive_buff
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.on_removed
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.add_hex_popup
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.rebuild
      L4_2(L5_2)
      return
    end
  end
  L4_2 = A0_2.buff_effects
  L4_2 = L4_2.uninvincible
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_has_invincible_effect
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.on_removed
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.add_uninvincible_popup
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.rebuild
      L4_2(L5_2)
      return
    end
  end
  L5_2 = L3_2
  L4_2 = L3_2.is_has_purge_positive_effect
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.remove_positive_buffs
    L4_2(L5_2)
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.buff_list
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = L3_2.impact_effect
  if L4_2 then
    L4_2 = L3_2.impact_effect
    A0_2.buff_impact_effect = L4_2
  end
  L5_2 = L3_2
  L4_2 = L3_2.on_added
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.rebuild
  L4_2(L5_2)
  L4_2 = true
  return L4_2
end

L13_1.add_buff = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.buff_list
  L3_2 = 1
  L4_2 = #L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2[L6_2]
    if L7_2 == A1_2 then
      L7_2 = #L2_2
      L7_2 = L2_2[L7_2]
      L2_2[L6_2] = L7_2
      L7_2 = #L2_2
      L2_2[L7_2] = nil
      break
    end
  end
  L4_2 = A1_2
  L3_2 = A1_2.on_removed
  L3_2(L4_2)
  L3_2 = A0_2.buff_impact_effect
  if L3_2 then
    L3_2 = A0_2.buff_impact_effect
    L4_2 = A1_2.impact_effect
    if L3_2 == L4_2 then
      A0_2.buff_impact_effect = nil
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.rebuild
  L3_2(L4_2)
end

L13_1.remove_buff = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.buff_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.buff_impact_effect
    if L6_2 then
      L6_2 = L5_2.impact_effect
      L7_2 = A0_2.buff_impact_effect
      if L6_2 == L7_2 then
        A0_2.buff_impact_effect = nil
      end
    end
    L7_2 = L5_2
    L6_2 = L5_2.on_removed
    L6_2(L7_2)
  end
  L1_2 = {}
  A0_2.buff_list = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.rebuild
  L1_2(L2_2)
end

L13_1.remove_all_buffs = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = ipairs
  L4_2 = A0_2.buff_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.id
    if L8_2 == A1_2 then
      L9_2 = A0_2
      L8_2 = A0_2.remove_buff
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      if not A2_2 then
        break
      end
    end
  end
end

L13_1.remove_buff_by_id = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A0_2.buff_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.def
    L7_2 = L7_2.id
    if L7_2 == A1_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L13_1.has_buff = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A0_2.buff_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L6_2 == A1_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L13_1.has_buff_by_class = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A0_2.buff_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.def
    L7_2 = L7_2.id
    if L7_2 == A1_2 then
      return L6_2
    end
  end
  L2_2 = nil
  return L2_2
end

L13_1.get_buff_by_id = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.buff_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.has_negative_controll_effect
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L13_1.have_negative_buff = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.is_alive
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = A0_2.current_skill
  if L1_2 then
    L1_2 = A0_2.current_skill
    L2_2 = L1_2
    L1_2 = L1_2.interrupt
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.is_alive
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      return
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.set_action
  L3_2 = "Damaged"
  L4_2 = false
  L5_2 = true
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.change_state
  L3_2 = L6_1.unit_state
  L3_2 = L3_2.hurt
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.walk_velocity
  L1_2[1] = 0
  L1_2 = A0_2.walk_velocity
  L1_2[2] = 0
  L2_2 = A0_2
  L1_2 = A0_2.update_velocity
  L1_2(L2_2)
end

L13_1.hurt = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = ipairs
  L4_2 = A0_2.relics
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.on_unit_die
    L10_2 = A1_2
    L11_2 = A2_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L13_1.handle_unit_die_event = L21_1

function L21_1(A0_2, A1_2)
end

L13_1.handle_summon_unit_event = L21_1

function L21_1(A0_2, A1_2)
end

L13_1.on_hit_miss = L21_1

function L21_1(A0_2, A1_2)
end

L13_1.handle_unit_ult_casting_event = L21_1

function L21_1(A0_2, A1_2, A2_2)
end

L13_1.notify_get_damage = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2, A4_2)
end

L13_1.handle_on_heal_event = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.change_state
  L5_2 = L6_1.unit_state
  L5_2 = L5_2.birth
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.walk_velocity
  L3_2[1] = 0
  L3_2 = A0_2.walk_velocity
  L3_2[2] = 0
  L4_2 = A0_2
  L3_2 = A0_2.update_velocity
  L3_2(L4_2)
  if nil == A1_2 then
    A1_2 = "Birth"
  end
  L4_2 = A0_2
  L3_2 = A0_2.set_action
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L13_1.do_summon = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.skelet_stack
  L2_2 = A0_2.skelet_stack
  L2_2 = #L2_2
  L1_2 = L1_2[L2_2]
  L2_2 = ipairs
  L3_2 = A0_2.skill_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.build_phase_list
    L9_2 = L1_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.get_animations_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.scale
  A0_2.skelet_scale = L2_2
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.use_skelet
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.def
    L2_2 = L2_2.skelet
    if L1_2 == L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.is_alive
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = ipairs
        L3_2 = A0_2.unremovable_effects
        L2_2, L3_2, L4_2 = L2_2(L3_2)
        for L5_2, L6_2 in L2_2, L3_2, L4_2 do
          L8_2 = A0_2
          L7_2 = A0_2.add_effect
          L9_2 = L6_2
          L7_2(L8_2, L9_2)
        end
        L2_2 = ipairs
        L3_2 = A0_2.buff_list
        L2_2, L3_2, L4_2 = L2_2(L3_2)
        for L5_2, L6_2 in L2_2, L3_2, L4_2 do
          L8_2 = L6_2
          L7_2 = L6_2.add_effect_and_shader
          L7_2(L8_2)
        end
      end
    end
  end
end

L13_1.use_skelet = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = true
  L4_2 = A0_2.skelet_stack
  L4_2 = #L4_2
  if A1_2 > L4_2 then
    L3_2 = false
  else
    L4_2 = A0_2.skelet_stack
    L4_2[A1_2] = A2_2
    L4_2 = ipairs
    L5_2 = A0_2.buff_list
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = L8_2
      L9_2 = L8_2.remove_effect_and_shader
      L9_2(L10_2)
    end
    L5_2 = A0_2
    L4_2 = A0_2.use_skelet
    L4_2(L5_2)
  end
  return L3_2
end

L13_1.change_unit_skeleton = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.skelet_stack
  L2_2 = A0_2.skelet_stack
  L2_2 = #L2_2
  L1_2 = L1_2[L2_2]
  L2_2 = A0_2.def
  L2_2 = L2_2.skelet
  if L1_2 ~= L2_2 then
    L2_2 = pairs
    L3_2 = A0_2.buff_list
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.is_hex_buff
      if L7_2 then
        L7_2 = true
        return L7_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L13_1.is_hexed = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.buff_effects
  L1_2 = L1_2.invulnerable
  if not L1_2 then
    L1_2 = A0_2.buff_effects
    L1_2 = L1_2.invincible
  end
  return L1_2
end

L13_1.is_invulnerable = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.current_skill
  if L2_2 then
    L2_2 = A0_2.current_skill
    L3_2 = L2_2
    L2_2 = L2_2.finish
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.remove_all_buffs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.is_alive
  L2_2 = L2_2(L3_2)
  if L2_2 then
    if A1_2 then
      A0_2.action_name = "Cheer"
      L2_2 = A0_2.delegate
      if L2_2 then
        L2_2 = A0_2.delegate
        L3_2 = L2_2
        L2_2 = L2_2.cheer
        L4_2 = math
        L4_2 = L4_2.min
        L5_2 = 1
        L6_2 = A0_2.action_duration
        L7_2 = A0_2.action_elapsed
        L6_2 = L6_2 - L7_2
        L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2, L6_2)
        L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      end
    else
      A0_2.collide = false
      L3_2 = A0_2
      L2_2 = A0_2.do_idle
      L2_2(L3_2)
    end
  else
    A0_2.collide = false
  end
  L2_2 = {}
  L3_2 = 0
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.velocity = L2_2
end

L13_1.on_end_battle = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.position
  L2_2 = L1_2[1]
  L3_2 = L1_2[2]
  L4_2 = A0_2.stage_rect
  if not L4_2 then
    L4_2 = L5_1.stage_rect
  end
  L5_2 = 30
  L6_2 = L4_2.minX
  L6_2 = L6_2 + L5_2
  L6_2 = L2_2 < L6_2
  return L6_2
end

L13_1.is_out_of_view = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.hide_hp_level
  L1_2 = L1_2 + 1
  A0_2.hide_hp_level = L1_2
end

L13_1.add_hide_hp = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.hide_hp_level
  L1_2 = L1_2 - 1
  A0_2.hide_hp_level = L1_2
  L1_2 = A0_2.hide_hp_level
  if L1_2 == 0 then
    L1_2 = A0_2.delegate
    if L1_2 then
      L1_2 = A0_2.delegate
      L2_2 = L1_2
      L1_2 = L1_2.show_hp_bar
      L1_2(L2_2)
    end
  end
end

L13_1.remove_hide_hp = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L1_2 = L1_2.bars
    L1_2 = L1_2._container
    L1_2.Visible = false
  end
end

L13_1.hide_hp_at_start = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L13_1.is_reborn = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_reborn
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = 0
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_hp_percent
  return L1_2(L2_2)
end

L13_1.get_visible_hp = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = math
  L1_2 = L1_2.max
  L2_2 = math
  L2_2 = L2_2.min
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = A0_2.hp
  L5_2 = A0_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L4_2 = L4_2 * 100
  L3_2 = L3_2(L4_2)
  L4_2 = 100
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 0
  return L1_2(L2_2, L3_2)
end

L13_1.get_hp_percent = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.attribs
  L1_2 = L1_2.MP
  if L1_2 == 0 then
    L1_2 = 0
    return L1_2
  else
    L1_2 = math
    L1_2 = L1_2.max
    L2_2 = math
    L2_2 = L2_2.min
    L3_2 = math
    L3_2 = L3_2.ceil
    L4_2 = A0_2.mp
    L5_2 = A0_2.attribs
    L5_2 = L5_2.MP
    L4_2 = L4_2 / L5_2
    L4_2 = L4_2 * 100
    L3_2 = L3_2(L4_2)
    L4_2 = 100
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = 0
    return L1_2(L2_2, L3_2)
  end
end

L13_1.get_mp_percent = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.hide_hp_level
  if 0 < L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = L1_1.settings
  L1_2 = L1_2.hp_visible_permanently
  if not L1_2 then
    L1_2 = false
  end
  return L1_2
end

L13_1.get_hp_bar_visible = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.hide_hp_level
  if 0 < L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = false
  return L1_2
end

L13_1.get_hp_bar_force_hide = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.current_skill
  if L1_2 then
    L1_2 = A0_2.current_skill
    L1_2 = L1_2.def
    L1_2 = L1_2.manual
    if L1_2 then
      L1_2 = A0_2.current_skill
      L1_2 = L1_2.def
      L1_2 = L1_2.damage_type
      L2_2 = L6_1.damage_type
      L2_2 = L2_2.heal
      if L1_2 == L2_2 then
        L1_2 = false
        return L1_2
      end
    end
  end
  L1_2 = true
  return L1_2
end

L13_1.allow_battle_end = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2
  if not A2_2 then
    A2_2 = 100
  end
  if not A1_2 then
    A1_2 = A2_2
  end
  if A1_2 == 0 then
    A1_2 = A2_2
  end
  L3_2 = A0_2 * A1_2
  L3_2 = L3_2 / 100
  return L3_2
end

L13_1.modify = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.load_skelet
  L4_2 = A0_2.def
  L4_2 = L4_2.skelet
  L5_2 = {}
  L6_2 = "Idle"
  L7_2 = "Move"
  L8_2 = "Death"
  L9_2 = "Damaged"
  L10_2 = "Cheer"
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  L5_2[5] = L10_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = ipairs
  L3_2 = A0_2.skill_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.preload_resources
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = ipairs
  L3_2 = A0_2.relics
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.preload_resources
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2.resonance
  if L2_2 then
    L2_2 = A0_2.resonance
    L3_2 = L2_2
    L2_2 = L2_2.preload_resources
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.additional_effects
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.additional_effects
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L8_2 = A1_2
      L7_2 = A1_2.load_effect
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = A0_2.additional_skelets
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.additional_skelets
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L8_2 = A1_2
      L7_2 = A1_2.load_skelet
      L9_2 = L6_2[1]
      L10_2 = L6_2[2]
      L7_2(L8_2, L9_2, L10_2)
    end
  end
end

L13_1.preload_resources = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.config
  L1_2 = L1_2.is_gui_boss
  return L1_2
end

L13_1.is_sp_campaign_boss = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if A1_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L4_2 = A0_2
    L3_2 = A0_2.name
    L3_2 = L3_2(L4_2)
    L4_2 = "check_alive_ally with_me"
    L5_2 = A1_2
    L2_2(L3_2, L4_2, L5_2)
  end
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = A0_2.self_camp
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = L5_2.config
    L6_2 = L6_2.is_summoned
    if not L6_2 and (A1_2 or L5_2 ~= A0_2) then
      L6_2 = true
      return L6_2
    end
  end
  L2_2 = false
  return L2_2
end

L13_1.check_alive_ally = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.foreach_alive_unit
  L3_2 = A0_2.opp_camp
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = L4_2.config
    L5_2 = L5_2.is_summoned
    if not L5_2 then
      L5_2 = true
      return L5_2
    end
  end
  L1_2 = false
  return L1_2
end

L13_1.check_alive_opponent = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2
  L7_2 = nil
  L8_2 = A2_2
  if not A5_2 then
    A5_2 = 0
  end
  if not A6_2 then
    A6_2 = 0
  end
  L9_2 = {}
  L10_2 = A1_2[1]
  L11_2 = L8_2 * A3_2
  L10_2 = L10_2 + L11_2
  L11_2 = A1_2[2]
  L11_2 = L11_2 + A4_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2 = L9_2
  L9_2 = L7_2[1]
  if not (799 < L9_2) then
    L9_2 = L7_2[1]
    if not (L9_2 < 1) then
      goto lbl_30
    end
  end
  L9_2 = A1_2[1]
  L10_2 = L8_2 * A5_2
  L9_2 = L9_2 - L10_2
  L7_2[1] = L9_2
  L9_2 = A1_2[2]
  L9_2 = L9_2 + A6_2
  L7_2[2] = L9_2
  ::lbl_30::
  L9_2 = L7_2[1]
  L10_2 = A1_2[1]
  L9_2 = L9_2 > L10_2
  if L9_2 and L8_2 == 1 or L8_2 == -1 and not L9_2 then
    L8_2 = -L8_2
  end
  L10_2 = L7_2
  L11_2 = L8_2
  return L10_2, L11_2
end

L13_1.get_position_near_target = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  if not A4_2 then
    A4_2 = A2_2
  end
  if not A5_2 then
    A5_2 = A3_2
  end
  L7_2 = A0_2.direction
  if A6_2 then
    L7_2 = A6_2
  end
  L8_2 = L13_1
  L9_2 = L8_2
  L8_2 = L8_2.get_position_near_target
  L10_2 = A1_2.position
  L11_2 = L7_2
  L12_2 = A2_2
  L13_2 = A3_2
  L14_2 = A4_2
  L15_2 = A5_2
  L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  A0_2.position = L8_2
  A0_2.direction = L9_2
end

L13_1.set_position_near_target = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.additional_effects
  if not L2_2 then
    L2_2 = {}
    L3_2 = A1_2
    L2_2[1] = L3_2
    A0_2.additional_effects = L2_2
  else
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = A0_2.additional_effects
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L13_1.register_additional_effect = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.additional_skelets
  if not L3_2 then
    L3_2 = {}
    L4_2 = {}
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2[1] = L4_2
    A0_2.additional_skelets = L3_2
  else
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2.additional_skelets
    L5_2 = {}
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L3_2(L4_2, L5_2)
  end
end

L13_1.register_additional_skelet = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L1_1.units_additional_appearance
  L3_2 = L3_2.by_unit_id
  L3_2 = L3_2[A1_2]
  if L3_2 then
    L4_2 = A0_2.proto
    L4_2 = L4_2.selected_at
    L5_2 = L1_1
    L6_2 = L5_2
    L5_2 = L5_2.get_unit_skelet
    L7_2 = A1_2
    L8_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L7_2 = A0_2
      L6_2 = A0_2.register_additional_skelet
      L8_2 = L5_2
      L9_2 = A2_2
      L6_2(L7_2, L8_2, L9_2)
      return
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.register_additional_skelet
  L6_2 = L1_1.units
  L6_2 = L6_2.by_id
  L6_2 = L6_2[A1_2]
  L6_2 = L6_2.skelet
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L13_1.register_additional_unit = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A0_2.passive_skill_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.def
    if L7_2 then
      L7_2 = L6_2.def
      L7_2 = L7_2.name
      if L7_2 then
        L7_2 = L6_2.def
        L7_2 = L7_2.name
        if L7_2 == A1_2 then
          L7_2 = true
          return L7_2
        end
      end
    end
  end
  L2_2 = false
  return L2_2
end

L13_1.have_passive_skill = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.must_die
  if not L2_2 then
    L2_2 = {}
    A0_2.must_die = L2_2
  end
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.must_die
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L13_1.add_must_die = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.config
  L3_2 = L3_2.is_boss
  if not L3_2 then
    L3_2 = A0_2.sentinel_island_boss
    if not L3_2 then
      L3_2 = A0_2.company_boss
      if not L3_2 then
        goto lbl_14
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.add_immune_popup
  L3_2(L4_2)
  do return end
  ::lbl_14::
  L3_2 = A0_2.max_hp_change
  if not L3_2 then
    L3_2 = {}
    A0_2.max_hp_change = L3_2
  end
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A0_2.max_hp_change
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  if 0 < A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.add_info_popup
    L5_2 = {}
    L5_2.field = "buff"
    L5_2.key = "battle.popup.increase_max_hp"
    L3_2(L4_2, L5_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.add_info_popup
    L5_2 = {}
    L5_2.field = "buff"
    L5_2.key = "battle.popup.decrease_max_hp"
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2.hp
  L5_2 = A0_2
  L4_2 = A0_2.rebuild
  L4_2(L5_2)
  L4_2 = A0_2.delegate
  if L4_2 then
    L4_2 = A0_2.delegate
    L4_2 = L4_2.reinit_bars
    if L4_2 then
      L4_2 = A0_2.delegate
      L5_2 = L4_2
      L4_2 = L4_2.reinit_bars
      L4_2(L5_2)
    end
  end
  if A2_2 then
    L4_2 = A0_2.hp
    if L3_2 > L4_2 then
      L4_2 = A0_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.add_damage_statistics
      L6_2 = A2_2
      L7_2 = A0_2
      L8_2 = A0_2.hp
      L8_2 = L3_2 - L8_2
      L4_2(L5_2, L6_2, L7_2, L8_2)
    end
  end
end

L13_1.add_max_hp_change = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.must_die
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.must_die
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.caster
      if L7_2 == A1_2 then
        L7_2 = table
        L7_2 = L7_2.remove
        L8_2 = A0_2.must_die
        L9_2 = L5_2
        L7_2(L8_2, L9_2)
      end
    end
    L2_2 = A0_2.must_die
    L2_2 = #L2_2
    if L2_2 == 0 then
      A0_2.must_die = nil
    end
  end
end

L13_1.delete_must_die = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.must_die
  if L1_2 then
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = "must_unit_die"
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.add_info_popup
    L3_2 = {}
    L3_2.field = "kill"
    L3_2.key = "battle.popup.must_die"
    L1_2(L2_2, L3_2)
    L2_2 = A0_2
    L1_2 = A0_2.add_effect
    L3_2 = {}
    L4_2 = L1_1.effects
    L4_2 = L4_2.by_name
    L4_2 = L4_2.Mark_death
    L3_2.def = L4_2
    L1_2(L2_2, L3_2)
    L1_2 = true
    return L1_2
  end
  L1_2 = false
  return L1_2
end

L13_1.must_unit_die = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 0
  L3_2 = A0_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A0_2.opp_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L2_2 = L2_2 + 1
    if A1_2 < L2_2 then
      L7_2 = true
      return L7_2
    end
  end
  L3_2 = false
  return L3_2
end

L13_1.check_enough_enemies = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.buff_effects
  L3_2 = L3_2.enchanted
  L4_2 = {}
  L5_2 = A0_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L8_2.buff_effects
    L9_2 = L9_2.untargetable
    if L9_2 then
    elseif L3_2 and L8_2 == A0_2 then
    else
      L9_2 = L8_2.config
      L9_2 = L9_2.is_summoned
      if L9_2 and A2_2 then
      else
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L4_2
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  return L4_2
end

L13_1.get_affected_camp = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.on_unit_ult_casting
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end

L13_1.notify_ult_casting = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A1_2.key
    if L2_2 then
      L2_2 = TRSTR
      L3_2 = A1_2.key
      L2_2 = L2_2[L3_2]
      if L2_2 then
        goto lbl_13
      end
    end
    L2_2 = A1_2.str
    ::lbl_13::
    L3_2 = type
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if L3_2 == "table" then
      L3_2 = ""
      L4_2 = ipairs
      L5_2 = L2_2
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L8_2.key
        if L9_2 then
          L9_2 = L3_2
          L10_2 = TRSTR
          L11_2 = L8_2.key
          L10_2 = L10_2[L11_2]
          L3_2 = L9_2 .. L10_2
        else
          L9_2 = L3_2
          L10_2 = L8_2
          L3_2 = L9_2 .. L10_2
        end
      end
      L2_2 = L3_2
    end
    L3_2 = A1_2.prev
    if L3_2 then
      L3_2 = A1_2.prev
      L4_2 = L2_2
      L2_2 = L3_2 .. L4_2
    end
    L3_2 = A0_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.add_popup
    L5_2 = {}
    L5_2.str = L2_2
    L6_2 = A1_2.pause
    L5_2.pause = L6_2
    L6_2 = A1_2.my_hero
    L5_2.my_hero = L6_2
    L6_2 = A1_2.field
    L5_2.field = L6_2
    L3_2(L4_2, L5_2)
  end
end

L13_1.add_info_popup = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.add_info_popup
  L3_2 = {}
  L3_2.field = "damage"
  L3_2.key = "battle.popup.immune"
  L1_2(L2_2, L3_2)
end

L13_1.add_immune_popup = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.add_info_popup
  L3_2 = {}
  L3_2.field = "damage"
  L3_2.key = "battle.popup.hex"
  L1_2(L2_2, L3_2)
end

L13_1.add_hex_popup = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.revival_defend_on
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.add_info_popup
    L3_2 = {}
    L3_2.field = "damage"
    L3_2.key = "battle.popup.uninvincible"
    L1_2(L2_2, L3_2)
  end
end

L13_1.add_uninvincible_popup = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.revival_defend_on
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.add_info_popup
    L3_2 = {}
    L3_2.field = "damage"
    L3_2.key = "battle.popup.invulnerable"
    L1_2(L2_2, L3_2)
  end
end

L13_1.add_invulnerable_popup = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.add_info_popup
  L3_2 = {}
  L3_2.field = "action"
  L3_2.key = "battle.popup.dodge"
  L1_2(L2_2, L3_2)
end

L13_1.add_dodge_popup = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.add_info_popup
  L3_2 = {}
  L3_2.field = "action"
  L3_2.key = "battle.popup.miss"
  L3_2.pause = 0.2
  L1_2(L2_2, L3_2)
end

L13_1.add_miss_popup = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.delegate
  if L3_2 then
    L3_2 = A0_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.show_skill
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L13_1.show_skill = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L13_1.is_guild_boss = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.buff_effects
  L1_2 = L1_2.stable
  return L1_2
end

L13_1.is_stable = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = nil
  L2_2 = A0_2 or L2_2
  if not A0_2 then
    L2_2 = 0
  end
  L3_2 = L1_1.units_settings
  L3_2 = L3_2.potential_add_damage
  L2_2 = L2_2 * L3_2
  L3_2 = L1_1.units_settings
  L3_2 = L3_2.potential_max_damage
  if L2_2 > L3_2 then
    L3_2 = L1_1.units_settings
    L2_2 = L3_2.potential_max_damage
    L1_2 = true
  end
  L3_2 = L2_2 / 100
  L4_2 = L1_2
  return L3_2, L4_2
end

L13_1.calc_potential_proc = L21_1

function L21_1(A0_2)
  local L1_2
end

L13_1.do_delay_damage = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.revival_defend_on
  if L2_2 then
    L2_2 = A0_2.revival_defend_on
    L2_2 = L2_2.complete
    if L2_2 then
      L2_2 = A0_2.revival_defend_on
      L2_2 = L2_2.source
      A0_2.revival_defend_on = nil
      L4_2 = A0_2
      L3_2 = A0_2.on_remove_revival_defend
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    else
      L2_2 = A0_2.revival_defend_on
      L2_2 = L2_2.timer
      if not L2_2 then
        L2_2 = 0
      end
      L2_2 = L2_2 - A1_2
      L3_2 = A0_2.revival_defend_on
      L3_2.timer = L2_2
      if L2_2 <= 0 then
        L4_2 = A0_2
        L3_2 = A0_2.remove_buff_by_id
        L5_2 = L12_1
        L6_2 = true
        L3_2(L4_2, L5_2, L6_2)
        L3_2 = A0_2.revival_defend_on
        L3_2.complete = true
      end
    end
  end
end

L13_1.check_revival_defend_buff = L21_1

function L21_1(A0_2, A1_2)
end

L13_1.on_remove_revival_defend = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.self_camp
  L3_2 = A0_2.self_camp
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.check_alive_ally
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L4_2 = A0_2
      L3_2 = A0_2.do_die
      L3_2(L4_2)
    end
  end
end

L13_1.handle_unit_die_event_for_summon = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A0_2.relics
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A1_2
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      return L6_2
    end
  end
end

L13_1.check_my_relics = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L5_1.vec_normalize
  L2_2 = {}
  L3_2 = A0_2.direction
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  return L1_2(L2_2)
end

L13_1.calc_vec_direction = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.battle
  if L1_2 then
    L1_2 = {}
    L2_2 = A0_2.battle
    L2_2 = L2_2.stage_rect
    L2_2 = L2_2.minX
    L1_2.minX = L2_2
    L2_2 = A0_2.battle
    L2_2 = L2_2.stage_rect
    L2_2 = L2_2.maxX
    L1_2.maxX = L2_2
    L2_2 = A0_2.position
    L2_2 = L2_2[2]
    L1_2.minY = L2_2
    L2_2 = A0_2.position
    L2_2 = L2_2[2]
    L1_2.maxY = L2_2
    return L1_2
  end
  L1_2 = {}
  L2_2 = L5_1.stage_rect
  L2_2 = L2_2.minX
  L1_2.minX = L2_2
  L2_2 = L5_1.stage_rect
  L2_2 = L2_2.maxX
  L1_2.maxX = L2_2
  L2_2 = A0_2.position
  L2_2 = L2_2[2]
  L1_2.minY = L2_2
  L2_2 = A0_2.position
  L2_2 = L2_2[2]
  L1_2.maxY = L2_2
  return L1_2
end

L13_1.get_jump_borders = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_jump_borders
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = L1_2.maxX
  L4_2 = L1_2.minX
  L3_2 = L3_2 + L4_2
  L3_2 = L3_2 * 0.5
  L4_2 = L1_2.maxY
  L5_2 = L1_2.minY
  L4_2 = L4_2 + L5_2
  L4_2 = L4_2 * 0.5
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  return L2_2
end

L13_1.get_battle_centre_pos = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.battle
  if L1_2 then
    L1_2 = {}
    L2_2 = A0_2.battle
    L2_2 = L2_2.stage_rect
    L2_2 = L2_2.minX
    L1_2.minX = L2_2
    L2_2 = A0_2.battle
    L2_2 = L2_2.stage_rect
    L2_2 = L2_2.maxX
    L1_2.maxX = L2_2
    L2_2 = A0_2.battle
    L2_2 = L2_2.stage_rect
    L2_2 = L2_2.minY
    L1_2.minY = L2_2
    L2_2 = A0_2.battle
    L2_2 = L2_2.stage_rect
    L2_2 = L2_2.maxY
    L1_2.maxY = L2_2
    return L1_2
  end
  L1_2 = {}
  L2_2 = L5_1.stage_rect
  L2_2 = L2_2.minX
  L1_2.minX = L2_2
  L2_2 = L5_1.stage_rect
  L2_2 = L2_2.maxX
  L1_2.maxX = L2_2
  L2_2 = L5_1.stage_rect
  L2_2 = L2_2.minY
  L1_2.minY = L2_2
  L2_2 = L5_1.stage_rect
  L2_2 = L2_2.maxY
  L1_2.maxY = L2_2
  return L1_2
end

L13_1.get_battle_borders = L21_1
return L13_1

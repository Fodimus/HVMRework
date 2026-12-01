local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.unit"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.isometric_battle.engine"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.isometric_battle.skill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L2_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = nil
  L4_2 = L5_1.camp
  L4_2 = L4_2.right
  if A1_2 == L4_2 then
    L4_2 = require
    L5_2 = "model.isometric_battle.monster_unit"
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  else
    L4_2 = A2_2.stable_place
    if L4_2 then
      L4_2 = require
      L5_2 = "model.isometric_battle.unit"
      L4_2 = L4_2(L5_2)
      L5_2 = A0_2
      L6_2 = A2_2
      L4_2 = L4_2(L5_2, L6_2)
      L3_2 = L4_2
    else
      L4_2 = require
      L5_2 = "model.isometric_battle.hero"
      L4_2 = L4_2(L5_2)
      L5_2 = A0_2
      L6_2 = A2_2
      L4_2 = L4_2(L5_2, L6_2)
      L3_2 = L4_2
    end
    L4_2 = A2_2.is_monster
    if L4_2 then
      L3_2.will_cast_manual_skill = true
    end
  end
  L5_2 = L3_2
  L4_2 = L3_2.set_camp
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  return L3_2
end

L6_1.create = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L6_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = {}
  L4_2 = 0
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  A0_2.vert_collision = L3_2
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  A0_2.anchor = A1_2
end

L6_1.set_anchor = L7_1

function L7_1(A0_2, A1_2, A2_2)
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
  A0_2.will_cast_manual_skill = false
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
  L4_2 = L5_1.unit_state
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
  L4_2 = L5_1.camp
  L4_2 = L4_2.left
  A0_2.self_camp = L4_2
  L4_2 = L5_1.camp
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
  L4_2 = A0_2.global_cd
  A0_2.interact_cd = L4_2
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
  L4_2 = L6_1.calc_potential_proc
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
    L5_2 = L3_1.load_script
    L6_2 = L4_2
    L7_2 = L6_1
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
      L12_2 = L6_1.attribs_gs
      L10_2 = L10_2(L11_2, L12_2)
      L10_2 = L10_2 / 100
      L11_2 = A0_2.gs
      L11_2 = L11_2 + L10_2
      A0_2.gs = L11_2
    end
  end
  A0_2.intro_movie = true
end

L6_1.init_data = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = {}
  A0_2.relics = L1_2
end

L6_1.init_relic = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L4_1
  L2_2 = ...
  return L1_2(L2_2)
end

L6_1.create_skill_class = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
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
        L12_2 = L5_1.skill_active_type
        L12_2 = L12_2.active
        if L11_2 == L12_2 then
          L12_2 = A0_2
          L11_2 = A0_2.create_skill_class
          L13_2 = L8_2
          L14_2 = L7_2
          L15_2 = L10_2
          L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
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
          L12_2 = L5_1.skill_active_type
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
            L12_2 = L5_1.skill_active_type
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
              L12_2 = L5_1.skill_active_type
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

L6_1.init_skills = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.main_hero
  L1_2 = A0_2 == L1_2
  return L1_2
end

L6_1.is_main_hero = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = L1_1.depths_chaos_battle_settings
  L1_2 = L1_2.hero_around_radius
  return L1_2
end

L6_1.get_anchor_radius = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = math
  L3_2 = L3_2.abs
  L4_2 = A1_2[1]
  L5_2 = A0_2.position
  L5_2 = L5_2[1]
  L4_2 = L4_2 - L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.abs
  L5_2 = A1_2[2]
  L6_2 = A0_2.position
  L6_2 = L6_2[2]
  L5_2 = L5_2 - L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.iso_aspect
  L5_2 = A2_2 * L5_2
  L6_2 = L3_1.iso_aspect
  L5_2 = L5_2 * L6_2
  L6_2 = L4_2 < L5_2 and A2_2 > L3_2
  return L6_2
end

L6_1.is_in_attack_range = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L3_1.calc_distance_sq
  L6_2 = A0_2
  L5_2 = A0_2.get_anchor_position
  L5_2 = L5_2(L6_2)
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_anchor_radius
  L5_2 = L5_2(L6_2)
  L6_2 = L3_1.calc_distance_sq
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = false
  L8_2 = L5_2 * L5_2
  if L4_2 <= L8_2 then
    L8_2 = A3_2 * A3_2
    if L6_2 <= L8_2 then
      L7_2 = true
    end
  end
  L8_2 = L7_2
  L9_2 = L6_2 ^ 0.5
  return L8_2, L9_2
end

L6_1.is_in_vision_range = L7_1
L7_1 = setmetatable
L8_1 = {}
L9_1 = 0
L10_1 = 0
L8_1[1] = L9_1
L8_1[2] = L10_1
L9_1 = {}

function L10_1()
  local L0_2, L1_2
  L0_2 = error
  L1_2 = "wite to const"
  L0_2(L1_2)
end

L9_1.__newindex = L10_1
L7_1 = L7_1(L8_1, L9_1)

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.in_portal
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.do_idle
    L2_2(L3_2)
    A0_2.ai_target = nil
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.search_target
  L4_2 = A0_2.position
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.search_goblin
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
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
    L5_2 = L2_2.position
    L5_2 = L5_2[1]
    L6_2 = L2_2.position
    L6_2 = L6_2[2]
    L7_2 = A0_2.position
    L7_2 = L7_2[1]
    L7_2 = L5_2 - L7_2
    L8_2 = A0_2.position
    L8_2 = L8_2[2]
    L8_2 = L6_2 - L8_2
    L9_2 = A0_2.attack_range
    L10_2 = A0_2.radius
    L9_2 = L9_2 - L10_2
    L10_2 = math
    L10_2 = L10_2.abs
    L11_2 = L7_2
    L10_2 = L10_2(L11_2)
    L10_2 = L7_2 / L10_2
    L10_2 = L10_2 * L9_2
    L5_2 = L5_2 - L10_2
    L10_2 = A0_2.y_pos_to_attack
    if not L10_2 then
      L10_2 = A0_2.battle
      L10_2 = L10_2.rand
      L11_2 = L10_2
      L10_2 = L10_2.rand
      L10_2 = L10_2(L11_2)
      L10_2 = L10_2 - 0.5
      L10_2 = L10_2 * L9_2
      L11_2 = L3_1.iso_aspect
      L10_2 = L10_2 * L11_2
      A0_2.y_pos_to_attack = L10_2
    end
    L10_2 = {}
    L11_2 = L5_2
    L12_2 = A0_2.y_pos_to_attack
    L12_2 = L6_2 + L12_2
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    if L4_2 then
      L12_2 = A0_2
      L11_2 = A0_2.cast_skill
      L13_2 = L4_2
      L14_2 = L2_2
      L11_2(L12_2, L13_2, L14_2)
      A0_2.y_pos_to_attack = nil
    elseif L3_2 then
      L12_2 = A0_2
      L11_2 = A0_2.do_idle
      L11_2(L12_2)
    else
      L12_2 = A0_2
      L11_2 = A0_2.can_walk_to
      L13_2 = L10_2
      L14_2 = true
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      if L11_2 then
        L12_2 = A0_2
        L11_2 = A0_2.is_in_attack_range
        L13_2 = L2_2.position
        L14_2 = L9_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        if not L11_2 then
          L12_2 = A0_2
          L11_2 = A0_2.walk_to_destination
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
      end
      else
        L12_2 = A0_2
        L11_2 = A0_2.process_return
        L11_2(L12_2)
      end
    end
  else
    A0_2.ai_target = nil
    L4_2 = L1_1.depths_chaos_battle_settings
    L4_2 = L4_2.collect_distance
    L6_2 = A0_2
    L5_2 = A0_2.search_collectable
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = A0_2.basic_skill
      L7_2 = A0_2.interact_cd
      if L7_2 < 0 and L6_2 then
        L8_2 = A0_2
        L7_2 = A0_2.is_in_attack_range
        L9_2 = L5_2.position
        L10_2 = L6_2.max_range
        L7_2 = L7_2(L8_2, L9_2, L10_2)
        if L7_2 then
          L8_2 = A0_2
          L7_2 = A0_2.can_walk_to
          L9_2 = L5_2.position
          L7_2 = L7_2(L8_2, L9_2)
          if L7_2 then
            L8_2 = A0_2
            L7_2 = A0_2.skill_animation
            L9_2 = L6_2
            L10_2 = L5_2
            L7_2(L8_2, L9_2, L10_2)
        end
      end
      else
        L8_2 = A0_2
        L7_2 = A0_2.can_walk_to
        L9_2 = L5_2.position
        L7_2 = L7_2(L8_2, L9_2)
        if L7_2 then
          L8_2 = A0_2
          L7_2 = A0_2.walk_to
          L9_2 = L5_2.position
          L7_2(L8_2, L9_2)
        else
          L8_2 = A0_2
          L7_2 = A0_2.process_return
          L7_2(L8_2)
        end
      end
    else
      L7_2 = A0_2
      L6_2 = A0_2.process_return
      L6_2(L7_2)
    end
  end
end

L6_1.process_ai = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.formation_position
  if L1_2 then
    L1_2 = A0_2.battle
    L1_2 = L1_2.main_hero
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.return_to_formation
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L2_2 = A0_2
        L1_2 = A0_2.do_idle
        L1_2(L2_2)
      end
  end
  else
    L2_2 = A0_2
    L1_2 = A0_2.return_to_anchor
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.do_idle
      L1_2(L2_2)
    end
  end
end

L6_1.process_return = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.position
  if L2_2 then
    A1_2 = A1_2.position
  end
  L3_2 = A0_2
  L2_2 = A0_2.is_in_attack_range
  L4_2 = A1_2
  L5_2 = A0_2.attack_range
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.do_idle
    L2_2(L3_2)
    L2_2 = false
    return L2_2
  else
    L3_2 = A0_2
    L2_2 = A0_2.do_walk
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L6_1.walk_to = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.position
  L3_2 = math
  L3_2 = L3_2.huge
  L4_2 = nil
  L5_2 = A1_2 or L5_2
  if not A1_2 then
    L5_2 = 90000
  end
  L6_2 = A0_2.ai_target
  if L6_2 then
    L6_2 = L4_2
    L7_2 = L3_2
    return L6_2, L7_2
  end
  L6_2 = pairs
  L7_2 = A0_2.battle
  L7_2 = L7_2.collectables
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.destructible
    if L11_2 then
      L12_2 = L10_2
      L11_2 = L10_2.is_alive
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L11_2 = L10_2.main_hero_collect
        if L11_2 then
          L12_2 = A0_2
          L11_2 = A0_2.is_main_hero
          L11_2 = L11_2(L12_2)
          L11_2 = not L11_2
          if L11_2 then
            goto lbl_56
          end
        end
        L11_2 = L10_2.center_position
        if not L11_2 then
          L11_2 = L10_2.position
        end
        L12_2 = L11_2[1]
        L13_2 = L2_2[1]
        L12_2 = L12_2 - L13_2
        L13_2 = L11_2[2]
        L14_2 = L2_2[2]
        L13_2 = L13_2 - L14_2
        L14_2 = L12_2 * L12_2
        L15_2 = L13_2 * L13_2
        L14_2 = L14_2 + L15_2
        if L3_2 > L14_2 and L5_2 > L14_2 then
          L3_2 = L14_2
          L4_2 = L10_2
        end
      end
    end
    ::lbl_56::
  end
  L6_2 = L4_2
  L7_2 = L3_2
  return L6_2, L7_2
end

L6_1.search_collectable = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.depths_chaos_battle_settings
  L1_2 = L1_2.goblin_collect_distance
  L2_2 = A0_2.battle
  L2_2 = L2_2.collectable_goblin
  if L2_2 then
    L2_2 = A0_2.battle
    L2_2 = L2_2.collectable_goblin
    L3_2 = L2_2.position
    L3_2 = L3_2[1]
    L4_2 = A0_2.position
    L4_2 = L4_2[1]
    L3_2 = L3_2 - L4_2
    L4_2 = L2_2.position
    L4_2 = L4_2[2]
    L5_2 = A0_2.position
    L5_2 = L5_2[2]
    L4_2 = L4_2 - L5_2
    L5_2 = L3_2 * L3_2
    L6_2 = L4_2 * L4_2
    L5_2 = L5_2 + L6_2
    if L1_2 > L5_2 then
      return L2_2
    end
  end
end

L6_1.search_goblin = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = 1
  L4_2 = A1_2.phase_list
  L4_2 = L4_2[2]
  if L4_2 then
    L4_2 = A0_2.battle
    L4_2 = L4_2.rand
    L6_2 = L4_2
    L5_2 = L4_2.random
    L7_2 = 1
    L8_2 = A1_2.phase_list
    L8_2 = #L8_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L3_2 = L5_2
  end
  L4_2 = A1_2.phase_list
  L4_2 = L4_2[L3_2]
  if L4_2 then
    L5_2 = L4_2.action_name
    if L5_2 then
      goto lbl_22
    end
  end
  L5_2 = "atk"
  ::lbl_22::
  L7_2 = A0_2
  L6_2 = A0_2.change_state
  L8_2 = L5_1.unit_state
  L8_2 = L8_2.attack
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.walk_velocity
  L6_2[1] = 0
  L6_2 = A0_2.walk_velocity
  L6_2[2] = 0
  L7_2 = A0_2
  L6_2 = A0_2.update_velocity
  L6_2(L7_2)
  L6_2 = A0_2.current_skill
  if L6_2 then
    L6_2 = A0_2.current_skill
    L7_2 = L6_2
    L6_2 = L6_2.interrupt
    L6_2(L7_2)
    L6_2 = A0_2.manually_casting
    if L6_2 then
      A0_2.manually_casting = false
      L6_2 = A0_2.battle
      L7_2 = L6_2
      L6_2 = L6_2.unfreeze
      L6_2(L7_2)
    end
  end
  A0_2.current_skill = A1_2
  L6_2 = A0_2.current_skill
  L6_2.target = nil
  L6_2 = 0.3
  if L4_2 then
    L8_2 = A0_2
    L7_2 = A0_2.set_action
    L9_2 = L5_2
    L10_2 = false
    L11_2 = true
    L7_2(L8_2, L9_2, L10_2, L11_2)
    L7_2 = ipairs
    L8_2 = L4_2.event_list
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L6_2 = L11_2.time
    end
  end
  L7_2 = A2_2.position
  L7_2 = L7_2[1]
  L8_2 = A0_2.position
  L8_2 = L8_2[1]
  L7_2 = L7_2 - L8_2
  L8_2 = A0_2.direction
  L8_2 = L8_2 * L7_2
  if L8_2 < 0 then
    L8_2 = A0_2.direction
    L8_2 = L8_2 * -1
    A0_2.direction = L8_2
  end
  L9_2 = A2_2
  L8_2 = A2_2.take_damage
  L10_2 = {}
  L10_2.source = A0_2
  L10_2.pause = L6_2
  L8_2(L9_2, L10_2)
  L8_2 = L1_1.depths_chaos_battle_settings
  L8_2 = L8_2.collect_cd_mult
  L9_2 = A1_2.def
  L9_2 = L9_2.cd
  if L9_2 then
    L9_2 = A1_2.def
    L9_2 = L9_2.cd
    if 0 < L9_2 then
      L9_2 = A1_2.def
      L9_2 = L9_2.cd
      L9_2 = L9_2 * L8_2
      if L9_2 then
        goto lbl_96
      end
    end
  end
  L9_2 = 1.2
  ::lbl_96::
  A0_2.interact_cd = L9_2
end

L6_1.skill_animation = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = A0_2.last_anchor_velocity
  if not L2_2 then
    L2_2 = {}
    A0_2.last_anchor_velocity = L2_2
  end
  L2_2 = A0_2.battle
  L2_2 = L2_2.main_hero
  L2_2 = L2_2.velocity
  L2_2 = L2_2[1]
  L3_2 = A0_2.battle
  L3_2 = L3_2.main_hero
  L3_2 = L3_2.velocity
  L3_2 = L3_2[2]
  if L2_2 == 0 and L3_2 == 0 then
    L4_2 = A0_2.last_anchor_velocity
    L4_2 = L4_2[1]
    L2_2 = L4_2 or L2_2
    if not L4_2 then
      L2_2 = 1
    end
    L4_2 = A0_2.last_anchor_velocity
    L4_2 = L4_2[2]
    L3_2 = L4_2 or L3_2
    if not L4_2 then
      L3_2 = 1
    end
  else
    L4_2 = A0_2.last_anchor_velocity
    L4_2[1] = L2_2
    L4_2 = A0_2.last_anchor_velocity
    L4_2[2] = L3_2
  end
  L4_2 = L2_2 * L2_2
  L5_2 = L3_2 * L3_2
  L4_2 = L4_2 + L5_2
  L4_2 = L4_2 ^ 0.5
  L5_2 = L2_2 / L4_2
  L6_2 = L3_2 / L4_2
  L7_2 = L6_2
  L8_2 = -L5_2
  L9_2 = A0_2.formation_position
  L9_2 = L9_2[1]
  L9_2 = L9_2 * L5_2
  L10_2 = A0_2.formation_position
  L10_2 = L10_2[2]
  L10_2 = L10_2 * L7_2
  L9_2 = L9_2 + L10_2
  L10_2 = A0_2.battle
  L10_2 = L10_2.main_hero
  L10_2 = L10_2.position
  L10_2 = L10_2[1]
  L9_2 = L9_2 + L10_2
  L10_2 = A0_2.battle
  L10_2 = L10_2.formation_radius
  L10_2 = L10_2 * L5_2
  L9_2 = L9_2 - L10_2
  L1_2[1] = L9_2
  L9_2 = A0_2.formation_position
  L9_2 = L9_2[1]
  L9_2 = L9_2 * L6_2
  L10_2 = A0_2.formation_position
  L10_2 = L10_2[2]
  L10_2 = L10_2 * L8_2
  L9_2 = L9_2 + L10_2
  L10_2 = A0_2.battle
  L10_2 = L10_2.main_hero
  L10_2 = L10_2.position
  L10_2 = L10_2[2]
  L9_2 = L9_2 + L10_2
  L10_2 = A0_2.battle
  L10_2 = L10_2.formation_radius
  L10_2 = L10_2 * L6_2
  L9_2 = L9_2 - L10_2
  L1_2[2] = L9_2
  L9_2 = L3_1.calc_distance_sq
  L10_2 = A0_2.position
  L11_2 = L1_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.radius
  L10_2 = L10_2 ^ 2
  if L9_2 > L10_2 then
    L11_2 = A0_2
    L10_2 = A0_2.can_walk_to
    L12_2 = L1_2
    L13_2 = true
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L11_2 = A0_2
      L10_2 = A0_2.walk_to_destination
      L12_2 = L1_2
      L10_2(L11_2, L12_2)
      A0_2.returning = true
    else
      L11_2 = A0_2
      L10_2 = A0_2.return_to_anchor
      L10_2(L11_2)
    end
  end
  L10_2 = A0_2.returning
  if L10_2 then
    L11_2 = A0_2
    L10_2 = A0_2.can_walk_to
    L12_2 = L1_2
    L13_2 = true
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L11_2 = A0_2
      L10_2 = A0_2.walk_to_destination
      L12_2 = L1_2
      L10_2(L11_2, L12_2)
    else
      L11_2 = A0_2
      L10_2 = A0_2.return_to_anchor
      L10_2(L11_2)
    end
    L10_2 = A0_2.radius
    L10_2 = L10_2 ^ 2
    if L9_2 < L10_2 then
      A0_2.returning = false
    end
    L10_2 = false
    return L10_2
  end
  L10_2 = true
  return L10_2
end

L6_1.return_to_formation = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.get_anchor_position
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.calc_distance_sq
  L3_2 = A0_2.position
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.depths_chaos_battle_settings
  L3_2 = L3_2.hero_chase_radius
  if L2_2 > L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.can_walk_to
    L5_2 = L1_2
    L6_2 = true
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.walk_to_destination
      L5_2 = L1_2
      L3_2(L4_2, L5_2)
      A0_2.returning = true
    else
      L4_2 = A0_2
      L3_2 = A0_2.do_idle
      L3_2(L4_2)
    end
  end
  L3_2 = A0_2.returning
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.can_walk_to
    L5_2 = L1_2
    L6_2 = true
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.walk_to_destination
      L5_2 = L1_2
      L3_2(L4_2, L5_2)
    else
      L4_2 = A0_2
      L3_2 = A0_2.do_idle
      L3_2(L4_2)
    end
    L3_2 = L1_1.depths_chaos_battle_settings
    L3_2 = L3_2.hero_patrol_radius
    if L2_2 < L3_2 then
      A0_2.returning = false
    end
    L3_2 = false
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L6_1.return_to_anchor = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  if not A1_2 then
    A0_2.formation_position = nil
    return
  end
  L2_2 = A0_2.formation_position
  if not L2_2 then
    L2_2 = {}
    A0_2.formation_position = L2_2
  end
  L2_2 = A0_2.formation_position
  L3_2 = A1_2[1]
  L2_2[1] = L3_2
  L2_2 = A0_2.formation_position
  L3_2 = A1_2[2]
  L2_2[2] = L3_2
end

L6_1.setup_formation = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.config
  L2_2 = L2_2.stable_place
  if L2_2 then
    return
  end
  L2_2 = A0_2.block_timer
  if not L2_2 then
    L2_2 = 1
  end
  L2_2 = L2_2 - A1_2
  A0_2.block_timer = L2_2
  L2_2 = A0_2.block_timer
  if L2_2 <= 0 then
    A0_2.block_timer = 1
    L3_2 = A0_2
    L2_2 = A0_2.get_anchor_position
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2[1]
    L4_2 = A0_2.position
    L4_2 = L4_2[1]
    L3_2 = L3_2 - L4_2
    L4_2 = L2_2[2]
    L5_2 = A0_2.position
    L5_2 = L5_2[2]
    L4_2 = L4_2 - L5_2
    L5_2 = L3_1.transform_to_orth
    L6_2 = A0_2.position
    L6_2 = L6_2[1]
    L7_2 = A0_2.position
    L7_2 = L7_2[2]
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L3_1.orth_to_grid
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    L7_2 = L3_1.transform_to_orth
    L8_2 = L3_2
    L9_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L3_1.orth_to_grid
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    L9_2 = L3_1.calc_distance_sq
    L10_2 = {}
    L11_2 = 0
    L12_2 = 0
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L9_2 = L9_2 ^ 0.5
    L10_2 = L3_1.raycast
    L11_2 = A0_2.battle
    L11_2 = L11_2.map
    L12_2 = L6_2
    L13_2 = {}
    L14_2 = L8_2[1]
    L14_2 = L14_2 / L9_2
    L15_2 = L8_2[2]
    L15_2 = L15_2 / L9_2
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L14_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    if L10_2 then
      L10_2 = A0_2.is_blocked
      if not L10_2 then
        L10_2 = 0
      end
      L10_2 = L10_2 + 1
      A0_2.is_blocked = L10_2
      L10_2 = A0_2.is_blocked
      if 3 <= L10_2 then
        L10_2 = A0_2.position
        L11_2 = L2_2[1]
        L10_2[1] = L11_2
        L10_2 = A0_2.position
        L11_2 = L2_2[2]
        L10_2[2] = L11_2
        A0_2.is_blocked = 0
      end
    end
  end
end

L6_1.check_is_blocked = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.is_main_hero
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = A0_2.last_anchor_velocity
    if L1_2 then
      L1_2 = A0_2.last_anchor_velocity
      L2_2 = L1_2[1]
      if not L2_2 then
        L2_2 = 1
      end
      L3_2 = L1_2[2]
      if not L3_2 then
        L3_2 = 1
      end
      L4_2 = L2_2 * L2_2
      L5_2 = L3_2 * L3_2
      L4_2 = L4_2 + L5_2
      L4_2 = L4_2 ^ 0.5
      L5_2 = L2_2 / L4_2
      L6_2 = L3_2 / L4_2
      L7_2 = A0_2.battle
      L7_2 = L7_2.main_hero
      L7_2 = L7_2.position
      L7_2 = L7_2[1]
      L8_2 = A0_2.battle
      L8_2 = L8_2.formation_radius
      L8_2 = L8_2 * L5_2
      L7_2 = L7_2 - L8_2
      L8_2 = A0_2.battle
      L8_2 = L8_2.main_hero
      L8_2 = L8_2.position
      L8_2 = L8_2[2]
      L9_2 = A0_2.battle
      L9_2 = L9_2.formation_radius
      L9_2 = L9_2 * L6_2
      L8_2 = L8_2 - L9_2
      L9_2 = {}
      L10_2 = L7_2
      L11_2 = L8_2
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      return L9_2
    end
  end
  L1_2 = A0_2.battle
  L1_2 = L1_2.main_hero
  L1_2 = L1_2.position
  return L1_2
end

L6_1.get_anchor_position = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L3_1.transform_to_orth
  L4_2 = A1_2[1]
  L5_2 = A1_2[2]
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.orth_to_grid
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if A2_2 then
    L5_2 = A0_2.battle
    L5_2 = L5_2.map
    L6_2 = math
    L6_2 = L6_2.floor
    L7_2 = L4_2[2]
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2 + 1
    L6_2 = L5_2[L6_2]
    if L6_2 then
      L6_2 = math
      L6_2 = L6_2.floor
      L7_2 = L4_2[2]
      L6_2 = L6_2(L7_2)
      L6_2 = L6_2 + 1
      L6_2 = L5_2[L6_2]
      L7_2 = math
      L7_2 = L7_2.floor
      L8_2 = L4_2[1]
      L7_2 = L7_2(L8_2)
      L7_2 = L7_2 + 1
      L6_2 = L6_2[L7_2]
      if L6_2 == 0 then
        goto lbl_36
      end
    end
    L6_2 = false
    return L6_2
  end
  ::lbl_36::
  L5_2 = L3_1.calc_distance_sq
  L6_2 = A1_2
  L8_2 = A0_2
  L7_2 = A0_2.get_anchor_position
  L7_2, L8_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L1_1.depths_chaos_battle_settings
  L6_2 = L6_2.hero_around_radius
  if L5_2 <= L6_2 then
    L7_2 = true
    return L7_2
  end
  L7_2 = false
  return L7_2
end

L6_1.can_walk_to = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.position
  if L2_2 then
    A1_2 = A1_2.position
  end
  L2_2 = L3_1.calc_distance_sq
  L3_2 = A1_2
  L4_2 = A0_2.position
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.radius
  L4_2 = A0_2.radius
  L3_2 = L3_2 * L4_2
  L4_2 = A0_2.speeder
  L3_2 = L3_2 * L4_2
  L4_2 = A0_2.speeder
  L3_2 = L3_2 * L4_2
  if L2_2 <= L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.do_idle
    L3_2(L4_2)
    A0_2.destination = nil
    L3_2 = false
    return L3_2
  else
    L4_2 = A0_2
    L3_2 = A0_2.do_walk
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L6_1.walk_to_destination = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.in_portal
  if L3_2 then
    return
  end
  L3_2 = L6_1.baseclass
  L3_2 = L3_2.update_skills
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L6_1.update_skills = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_alive
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.check_is_blocked
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._find_on_scene
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.is_out_of_view
      L2_2 = L2_2(L3_2)
      if L2_2 then
        return
      end
    end
    A0_2._find_on_scene = true
    L2_2 = A0_2.interact_cd
    L2_2 = L2_2 - A1_2
    A0_2.interact_cd = L2_2
  end
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.update = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = L1_1.depths_chaos_battle_settings
  L1_2 = L1_2.main_hero_walk_speed
  return L1_2
end

L6_1.get_walk_speed = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.get_walk_speed
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.attribs
  L3_2 = L3_2.SPEED_MOD
  if not L3_2 then
    L3_2 = 1
  end
  L3_2 = L2_2 * L3_2
  L4_2 = A1_2[1]
  L5_2 = A0_2.position
  L5_2 = L5_2[1]
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2[2]
  L6_2 = A0_2.position
  L6_2 = L6_2[2]
  L5_2 = L5_2 - L6_2
  if L4_2 == 0 and L5_2 == 0 then
    L6_2 = A0_2.walk_velocity
    L6_2[1] = 0
    L6_2 = A0_2.walk_velocity
    L6_2[2] = 0
  else
    L6_2 = math
    L6_2 = L6_2.sqrt
    L7_2 = L4_2 * L4_2
    L8_2 = L5_2 * L5_2
    L7_2 = L7_2 + L8_2
    L6_2 = L6_2(L7_2)
    L6_2 = 1 / L6_2
    L7_2 = A0_2.walk_velocity
    L8_2 = L4_2 * L6_2
    L8_2 = L8_2 * L3_2
    L7_2[1] = L8_2
    L7_2 = A0_2.walk_velocity
    L8_2 = L5_2 * L6_2
    L8_2 = L8_2 * L3_2
    L7_2[2] = L8_2
    L7_2 = A0_2.state
    L8_2 = L5_1.unit_state
    L8_2 = L8_2.move
    if L7_2 ~= L8_2 then
      L8_2 = A0_2
      L7_2 = A0_2.change_state
      L9_2 = L5_1.unit_state
      L9_2 = L9_2.move
      L7_2(L8_2, L9_2)
      L8_2 = A0_2
      L7_2 = A0_2.set_action
      L9_2 = "Move"
      L10_2 = true
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.update_velocity
  L6_2(L7_2)
end

L6_1.do_walk = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = A0_2.position
  end
  L3_2 = math
  L3_2 = L3_2.huge
  L4_2 = nil
  L6_2 = A0_2
  L5_2 = A0_2.is_main_hero
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = A0_2.battle
    L5_2 = L5_2.main_hero
    L5_2 = L5_2.ai_target
    if L5_2 then
      L5_2 = A0_2.battle
      L5_2 = L5_2.main_hero
      L5_2 = L5_2.ai_target
      L6_2 = L5_2
      L5_2 = L5_2.is_alive
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = A0_2.battle
        L5_2 = L5_2.main_hero
        L4_2 = L5_2.ai_target
        L5_2 = L4_2.self_camp
        L6_2 = A0_2.opp_camp
        if L5_2 == L6_2 then
          L5_2 = L3_1.calc_distance_sq
          L6_2 = A0_2.position
          L7_2 = L4_2.position
          L5_2 = L5_2(L6_2, L7_2)
          L6_2 = L4_2
          L7_2 = L5_2
          return L6_2, L7_2
        end
      end
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.in_nearest_pack
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = A0_2.battle
    L6_2 = L5_2
    L5_2 = L5_2.foreach_alive_unit
    L7_2 = A0_2.opp_camp
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    for L8_2 in L5_2, L6_2, L7_2 do
      L9_2 = L8_2.buff_effects
      L9_2 = L9_2.untargetable
      if not L9_2 then
        L9_2 = L8_2.position
        L9_2 = L9_2[1]
        L10_2 = A0_2.position
        L10_2 = L10_2[1]
        L9_2 = L9_2 - L10_2
        L10_2 = L8_2.position
        L10_2 = L10_2[2]
        L11_2 = A0_2.position
        L11_2 = L11_2[2]
        L10_2 = L10_2 - L11_2
        L11_2 = L9_2 * L9_2
        L12_2 = L10_2 * L10_2
        L11_2 = L11_2 + L12_2
        L11_2 = L11_2 ^ 0.5
        L13_2 = L8_2
        L12_2 = L8_2.is_force_target
        L14_2 = A0_2.position
        L12_2 = L12_2(L13_2, L14_2)
        if L12_2 then
          L4_2 = L8_2
          L12_2 = L4_2
          L13_2 = L11_2
          return L12_2, L13_2
        end
        if L3_2 > L11_2 then
          L3_2 = L11_2
          L4_2 = L8_2
        end
      end
    end
  end
  L5_2 = L4_2
  L6_2 = L3_2
  return L5_2, L6_2
end

L6_1.search_target = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.nearest_pack
  if L1_2 then
    L1_2 = A0_2.battle
    L1_2 = L1_2.nearest_pack
    L1_2 = L1_2.anchor
    L1_2 = L1_2.position
    L1_2 = L1_2[1]
    L2_2 = A0_2.position
    L2_2 = L2_2[1]
    L1_2 = L1_2 - L2_2
    L2_2 = A0_2.battle
    L2_2 = L2_2.nearest_pack
    L2_2 = L2_2.anchor
    L2_2 = L2_2.position
    L2_2 = L2_2[2]
    L3_2 = A0_2.position
    L3_2 = L3_2[2]
    L2_2 = L2_2 - L3_2
    L3_2 = L1_2 * L1_2
    L4_2 = L2_2 * L2_2
    L3_2 = L3_2 + L4_2
    L4_2 = A0_2.battle
    L4_2 = L4_2.nearest_pack
    L4_2 = L4_2.anchor
    L4_2 = L4_2.radius
    L5_2 = L4_2 * L4_2
    if L3_2 < L5_2 then
      L5_2 = true
      return L5_2
    end
  end
  L1_2 = false
  return L1_2
end

L6_1.in_nearest_pack = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.delegate
  if L1_2 then
    L1_2 = A0_2.battle
    L1_2 = L1_2.main_hero
    if L1_2 then
      L1_2 = A0_2.battle
      L1_2 = L1_2.delegate
      L2_2 = A0_2.position
      L3_2 = A0_2.battle
      L3_2 = L3_2.main_hero
      L3_2 = L3_2.position
      L4_2 = L3_2[1]
      L5_2 = L2_2[1]
      L4_2 = L4_2 - L5_2
      L5_2 = L3_2[2]
      L6_2 = L2_2[2]
      L5_2 = L5_2 - L6_2
      L6_2 = 30
      L7_2 = L1_2.size
      L7_2 = L7_2.width
      L8_2 = L1_2.size
      L8_2 = L8_2.height
      L9_2 = math
      L9_2 = L9_2.abs
      L10_2 = L4_2
      L9_2 = L9_2(L10_2)
      L10_2 = L7_2 + L6_2
      L9_2 = L9_2 > L10_2
      return L9_2
    end
  end
  L1_2 = false
  return L1_2
end

L6_1.is_out_of_view = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A0_2
  L3_2 = A0_2.update_velocity
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = A0_2.velocity
  L5_2 = L5_2[1]
  L6_2 = A0_2.prev_velocity
  if not L6_2 then
    L6_2 = {}
    A0_2.prev_velocity = L6_2
  end
  L6_2 = A0_2.prev_velocity
  L7_2 = A0_2.velocity
  L7_2 = L7_2[1]
  L6_2[1] = L7_2
  L6_2 = A0_2.prev_velocity
  L7_2 = A0_2.velocity
  L7_2 = L7_2[2]
  L6_2[2] = L7_2
  L6_2 = A0_2.buff_effects
  L6_2 = L6_2.fix
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_init_dir
    L6_2 = L6_2(L7_2)
    A0_2.direction = L6_2
  else
    L6_2 = 0
    if L4_2 and L5_2 ~= 0 then
      L6_2 = L5_2
    else
      L7_2 = A0_2.current_skill
      if L7_2 then
        L7_2 = A0_2.current_skill
        L7_2 = L7_2.target
        if L7_2 then
          L7_2 = A0_2.current_skill
          L7_2 = L7_2.target
          L8_2 = L7_2
          L7_2 = L7_2.is_alive
          L7_2 = L7_2(L8_2)
          if L7_2 then
            L7_2 = A0_2.current_skill
            L8_2 = L7_2
            L7_2 = L7_2.is_manual_now
            L7_2 = L7_2(L8_2)
            if not L7_2 then
              L7_2 = A0_2.current_skill
              L7_2 = L7_2.target
              L7_2 = L7_2.position
              L7_2 = L7_2[1]
              L8_2 = A0_2.position
              L8_2 = L8_2[1]
              L6_2 = L7_2 - L8_2
            end
          end
        end
      end
    end
    L7_2 = A0_2.direction
    L7_2 = L7_2 * L6_2
    if L7_2 < 0 then
      L7_2 = A0_2.direction
      L7_2 = L7_2 * -1
      A0_2.direction = L7_2
    end
  end
  L6_2 = A0_2.knock_up_time
  if 0 < L6_2 then
    L6_2 = A0_2.knock_up_time
    L6_2 = L6_2 - A1_2
    A0_2.knock_up_time = L6_2
    L6_2 = A0_2.knock_up_time
    if L6_2 <= 0 then
      L6_2 = A0_2.knock_up_v
      L6_2[1] = 0
      L6_2 = A0_2.knock_up_v
      L6_2[2] = 0
    end
  end
  L6_2 = A0_2.position
  L7_2 = A0_2.prev_position
  L8_2 = L6_2[1]
  L7_2[1] = L8_2
  L7_2 = A0_2.prev_position
  L8_2 = L6_2[2]
  L7_2[2] = L8_2
  L7_2 = A0_2.battle
  L7_2 = L7_2.map
  L8_2 = L3_1.transform_to_orth
  L9_2 = A0_2.velocity
  L9_2 = L9_2[1]
  L9_2 = L9_2 * A2_2
  L10_2 = A0_2.velocity
  L10_2 = L10_2[2]
  L10_2 = L10_2 * A2_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L3_1.transform_to_orth
  L10_2 = A0_2.position
  L10_2 = L10_2[1]
  L11_2 = A0_2.position
  L11_2 = L11_2[2]
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_2[1]
  L11_2 = L8_2[1]
  L10_2 = L10_2 + L11_2
  L9_2[1] = L10_2
  L10_2 = L3_1.map_collision
  L11_2 = L7_2
  L12_2 = A0_2.radius
  L13_2 = L9_2
  L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2, L13_2)
  L13_2 = L9_2[1]
  L13_2 = L13_2 + L10_2
  L9_2[1] = L13_2
  L13_2 = L9_2[2]
  L14_2 = L8_2[2]
  L13_2 = L13_2 + L14_2
  L9_2[2] = L13_2
  L13_2 = L3_1.map_collision
  L14_2 = L7_2
  L15_2 = A0_2.radius
  L16_2 = L9_2
  L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2, L16_2)
  L16_2 = L12_2
  if not L16_2 then
    L16_2 = L15_2
  end
  L17_2 = {}
  L18_2 = L10_2 or L18_2
  if not L10_2 then
    L18_2 = 0
  end
  L19_2 = L14_2 or L19_2
  if not L14_2 then
    L19_2 = 0
  end
  L17_2[1] = L18_2
  L17_2[2] = L19_2
  A0_2.vert_collision = L17_2
  L17_2 = L9_2[2]
  L17_2 = L17_2 + L14_2
  L9_2[2] = L17_2
  L17_2 = L3_1.orth_to_grid
  L18_2 = L9_2
  L17_2 = L17_2(L18_2)
  L18_2 = math
  L18_2 = L18_2.floor
  L19_2 = L17_2[2]
  L18_2 = L18_2(L19_2)
  L18_2 = L18_2 + 1
  L18_2 = L7_2[L18_2]
  if L18_2 then
    L18_2 = math
    L18_2 = L18_2.floor
    L19_2 = L17_2[2]
    L18_2 = L18_2(L19_2)
    L18_2 = L18_2 + 1
    L18_2 = L7_2[L18_2]
    L19_2 = math
    L19_2 = L19_2.floor
    L20_2 = L17_2[1]
    L19_2 = L19_2(L20_2)
    L19_2 = L19_2 + 1
    L18_2 = L18_2[L19_2]
  end
  if L18_2 == 0 then
    L18_2 = A0_2.last_valid_orth_pos
    if not L18_2 then
      L18_2 = {}
      A0_2.last_valid_orth_pos = L18_2
    end
    L18_2 = A0_2.last_valid_orth_pos
    L19_2 = L9_2[1]
    L18_2[1] = L19_2
    L18_2 = A0_2.last_valid_orth_pos
    L19_2 = L9_2[2]
    L18_2[2] = L19_2
  else
    L18_2 = A0_2.last_valid_orth_pos
    if L18_2 then
      L18_2 = A0_2.last_valid_orth_pos
      L18_2 = L18_2[1]
      L9_2[1] = L18_2
      L18_2 = A0_2.last_valid_orth_pos
      L18_2 = L18_2[2]
      L9_2[2] = L18_2
    end
  end
  L18_2 = L3_1.transform_to_iso
  L19_2 = L9_2[1]
  L20_2 = L9_2[2]
  L18_2 = L18_2(L19_2, L20_2)
  L19_2 = L18_2[1]
  L6_2[1] = L19_2
  L19_2 = L18_2[2]
  L6_2[2] = L19_2
end

L6_1.process_move = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.move_foward
  if not L1_2 then
    L1_2 = A0_2.buff_effects
    L1_2 = L1_2.immoblilize
    L2_2 = A0_2
    L1_2 = A0_2.is_out_of_view
    L1_2 = not L1_2 or L1_2
  end
  L2_2 = A0_2.in_portal
  if not L2_2 then
    L2_2 = A0_2.config
    L2_2 = L2_2.stable_place
    if not L2_2 then
      goto lbl_21
    end
  end
  L1_2 = false
  ::lbl_21::
  L2_2 = A0_2.walk_velocity
  if not L1_2 then
    L2_2 = L7_1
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
  L3_2 = L2_2
  L4_2 = L1_2
  return L3_2, L4_2
end

L6_1.update_velocity = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.state
  L3_2 = L5_1.unit_state
  L3_2 = L3_2.move
  L2_2 = L2_2 == L3_2
  L3_2 = A0_2.state
  L4_2 = L5_1.unit_state
  L4_2 = L4_2.idle
  L3_2 = L3_2 == L4_2
  L4_2 = A0_2.buff_effects
  L4_2 = L4_2.immoblilize
  L4_2 = not L4_2
  if L4_2 and (L2_2 or L3_2) then
    L6_2 = A0_2
    L5_2 = A0_2.collide_with_units
    L5_2, L6_2 = L5_2(L6_2)
    if L6_2 ~= 0 or L5_2 ~= 0 then
      A0_2.collide = true
      L7_2 = A0_2.position
      L8_2 = A0_2.position
      L8_2 = L8_2[1]
      L8_2 = L8_2 + L5_2
      L7_2[1] = L8_2
      L7_2 = A0_2.position
      L8_2 = A0_2.position
      L8_2 = L8_2[2]
      L8_2 = L8_2 + L6_2
      L7_2[2] = L8_2
    else
      A0_2.collide = false
      if L3_2 then
        L8_2 = A0_2
        L7_2 = A0_2.set_action
        L9_2 = A0_2.idle_action
        L10_2 = true
        L7_2(L8_2, L9_2, L10_2)
      end
    end
  else
    A0_2.collide = false
  end
end

L6_1.process_collide = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = 0
  L2_2 = 0
  L3_2 = A0_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = L5_1.camp
  L5_2 = L5_2.both
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    if A0_2 ~= L6_2 then
      L7_2 = A0_2.position
      L7_2 = L7_2[1]
      L8_2 = L6_2.position
      L8_2 = L8_2[1]
      L7_2 = L7_2 - L8_2
      L8_2 = A0_2.position
      L8_2 = L8_2[2]
      L9_2 = L6_2.position
      L9_2 = L9_2[2]
      L8_2 = L8_2 - L9_2
      L9_2 = L7_2 * L7_2
      L10_2 = L8_2 * L8_2
      L9_2 = L9_2 + L10_2
      L9_2 = L9_2 ^ 0.5
      L10_2 = A0_2.radius
      L11_2 = L6_2.radius
      L10_2 = L10_2 + L11_2
      L10_2 = L10_2 - L9_2
      L11_2 = 0 < L10_2
      if L11_2 then
        if L9_2 == 0 then
          L12_2 = 0.707
          if L12_2 then
            goto lbl_41
          end
        end
        L12_2 = L7_2 / L9_2
        ::lbl_41::
        if L9_2 == 0 then
          L13_2 = 0.707
          if L13_2 then
            goto lbl_47
          end
        end
        L13_2 = L8_2 / L9_2
        ::lbl_47::
        L14_2 = L12_2 * L10_2
        L1_2 = L1_2 + L14_2
        L14_2 = L13_2 * L10_2
        L2_2 = L2_2 + L14_2
      end
    end
  end
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L6_1.collide_with_units = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.field
  L3_2 = A1_2.source
  L4_2 = L6_1.baseclass
  L4_2 = L4_2.take_damage
  L5_2 = A0_2
  L6_2 = A1_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L2_2 == "hp" then
    L6_2 = A0_2.hp
    if L6_2 ~= 0 then
      L7_2 = A0_2
      L6_2 = A0_2.hurt
      L6_2(L7_2)
    end
  end
  L6_2 = A0_2.delegate
  if L6_2 and L4_2 then
    L6_2 = math
    L6_2 = L6_2.floor
    L7_2 = L4_2 + 0.5
    L6_2 = L6_2(L7_2)
    if L6_2 ~= 0 and L3_2 ~= A0_2 then
      L6_2 = A0_2.delegate
      L7_2 = L6_2
      L6_2 = L6_2.do_highligt
      L6_2(L7_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L6_1.take_damage = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.is_alive
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.set_action
  L3_2 = "Damaged"
  L4_2 = false
  L5_2 = true
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2.walk_velocity
  L1_2[1] = 0
  L1_2 = A0_2.walk_velocity
  L1_2[2] = 0
  L2_2 = A0_2
  L1_2 = A0_2.update_velocity
  L1_2(L2_2)
end

L6_1.hurt = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.proto
  L2_2.hp_percent = 100
  L2_2 = A0_2.proto
  L2_2.mp_percent = 0
  A0_2.hp_inited = nil
  L3_2 = A0_2
  L2_2 = A0_2.rebuild
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = L5_1.unit_state
  L4_2 = L4_2.birth
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.position
  L3_2 = A1_2[1]
  L4_2 = A0_2.unit_id
  L3_2 = L3_2 - L4_2
  L2_2[1] = L3_2
  L2_2 = A0_2.position
  L3_2 = A1_2[2]
  L2_2[2] = L3_2
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = {}
    L3_2 = L1_1.effects
    L3_2 = L3_2.by_name
    L3_2 = L3_2.heal_plus
    L2_2.def = L3_2
    L2_2.external = true
    L3_2 = A0_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.play_effect
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L6_1.do_reborn_in_battle = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.proto = A1_2
  L2_2 = A1_2.level
  A0_2.level = L2_2
  L2_2 = A1_2.rank
  A0_2.rank = L2_2
  L2_2 = assert
  L3_2 = A0_2.rank
  L2_2(L3_2)
  L2_2 = A0_2.rank
  if L2_2 < 1 then
    A0_2.rank = 1
  end
  L2_2 = L1_1.ranks
  L2_2 = L2_2.by_id
  L3_2 = A0_2.def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.ranks
  L3_2 = A0_2.rank
  L2_2 = L2_2[L3_2]
  A0_2.rank_def = L2_2
  L2_2 = L1_1.ranks
  L2_2 = L2_2.by_id
  L3_2 = A0_2.def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.ranks
  L3_2 = A0_2.rank
  L3_2 = L3_2 + 1
  L2_2 = L2_2[L3_2]
  A0_2.next_rank_def = L2_2
  A0_2.hp = 0
  A0_2.mp = 0
  A0_2.gs = 0
  L2_2 = {}
  A0_2.orig_attribs = L2_2
  L2_2 = {}
  A0_2.skin_attribs = L2_2
  L2_2 = {}
  A0_2.runes_attribs = L2_2
  L2_2 = {}
  A0_2.paragon_attribs = L2_2
  L2_2 = {}
  A0_2.attribs = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_skills_level
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.init_attribs
  L2_2(L3_2)
  L2_2 = ipairs
  L3_2 = A0_2.skill_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.basic_skill
    if L6_2 ~= L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.calc_gs
      L9_2 = L6_1.attribs_gs
      L7_2 = L7_2(L8_2, L9_2)
      L7_2 = L7_2 / 100
      L8_2 = A0_2.gs
      L8_2 = L8_2 + L7_2
      A0_2.gs = L8_2
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.init_hp_mp_info
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L2_2 = L2_2.reinit_bars
    if L2_2 then
      L2_2 = A0_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.reinit_bars
      L2_2(L3_2)
    end
  end
end

L6_1.update_level = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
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
    L9_2 = 0
    L10_2 = A0_2.config
    L10_2 = L10_2.estimate_max_rank
    if L10_2 then
      L10_2 = math
      L10_2 = L10_2.floor
      L11_2 = A0_2.level
      L10_2 = L10_2(L11_2)
      L9_2 = L10_2
    else
      L10_2 = A0_2.config
      L10_2 = L10_2.estimate_skill
      if L10_2 then
        L10_2 = math
        L10_2 = L10_2.floor
        L11_2 = A0_2.level
        L10_2 = L10_2(L11_2)
        L9_2 = L10_2
      else
        L10_2 = A0_2.proto
        L10_2 = L10_2.skills
        if L10_2 then
          L10_2 = A0_2.proto
          L10_2 = L10_2.skills
          L10_2 = L10_2[L6_2]
          if not L10_2 then
            L10_2 = 0
          end
          L9_2 = L10_2 + L1_2
        end
      end
    end
    L10_2 = A0_2.def
    L10_2 = L10_2.basic_skill
    L10_2 = L10_2.id
    L11_2 = L7_2.skill_id
    if L10_2 == L11_2 then
      L9_2 = 1
    end
    L10_2 = L8_2.active_type
    L11_2 = L5_1.skill_active_type
    L11_2 = L11_2.active
    if L10_2 == L11_2 then
      L10_2 = A0_2.skills
      L11_2 = L8_2.id
      L10_2 = L10_2[L11_2]
      if L10_2 then
        L12_2 = A0_2
        L11_2 = A0_2.patch_skill
        L13_2 = L10_2
        L14_2 = L8_2
        L15_2 = L7_2
        L16_2 = L9_2
        L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
      end
    else
      L11_2 = A0_2
      L10_2 = A0_2.update_aura_skill_levels
      L12_2 = L8_2
      L13_2 = L9_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
end

L6_1.update_skills_level = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  A1_2.level = A4_2
  L5_2 = {}
  L6_2 = {}
  L7_2 = A3_2
  L8_2 = A2_2
  L9_2 = L0_1.copy_list
  L10_2 = L8_2.script_args
  L9_2 = L9_2(L10_2)
  L5_2.script_args = L9_2
  L9_2 = L8_2.buff
  L10_2 = ipairs
  L11_2 = L7_2.growths
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.field
    if L15_2 then
      L16_2 = A4_2 - 1
      L17_2 = L14_2.value
      L16_2 = L16_2 * L17_2
      L17_2 = L8_2[L15_2]
      if L17_2 then
        L17_2 = L8_2[L15_2]
        L17_2 = L17_2 + L16_2
        L5_2[L15_2] = L17_2
      else
        if L9_2 then
          L17_2 = L9_2[L15_2]
          if L17_2 then
            L17_2 = L9_2[L15_2]
            L17_2 = L17_2 + L16_2
            L6_2[L15_2] = L17_2
        end
        else
          L17_2 = string
          L17_2 = L17_2.match
          L18_2 = L15_2
          L19_2 = "script_arg(%d)"
          L17_2 = L17_2(L18_2, L19_2)
          if L17_2 then
            L18_2 = L5_2.script_args
            L19_2 = tonumber
            L20_2 = L17_2
            L19_2 = L19_2(L20_2)
            L20_2 = L8_2.script_args
            L21_2 = tonumber
            L22_2 = L17_2
            L21_2 = L21_2(L22_2)
            L20_2 = L20_2[L21_2]
            L20_2 = L20_2 + L16_2
            L18_2[L19_2] = L20_2
          end
        end
      end
    end
  end
  L10_2 = setmetatable
  L11_2 = L5_2
  L12_2 = {}
  L12_2.__index = L8_2
  L10_2(L11_2, L12_2)
  A1_2.def = L5_2
  if L9_2 then
    L10_2 = setmetatable
    L11_2 = L6_2
    L12_2 = {}
    L12_2.__index = L9_2
    L10_2(L11_2, L12_2)
    A1_2.buff_def = L6_2
  end
  L10_2 = A1_2.def
  L10_2 = L10_2.target_select_type
  L11_2 = L5_1.skill_target_select_type
  L11_2 = L11_2.aoe_area
  if L10_2 == L11_2 then
    L10_2 = A1_2.def
    L10_2 = L10_2.target_select_radius
    if L10_2 then
      L10_2 = A1_2.def
      L10_2 = L10_2.target_select_radius
      if L10_2 ~= 0 then
        goto lbl_89
      end
    end
    L10_2 = A1_2.def
    L11_2 = A1_2.def
    L11_2 = L11_2.aoe_radius
    L10_2.target_select_radius = L11_2
  end
  ::lbl_89::
end

L6_1.patch_skill = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.active_type
  L4_2 = L5_1.skill_active_type
  L4_2 = L4_2.passive
  if L3_2 == L4_2 then
    L3_2 = ipairs
    L4_2 = A0_2.passive_skill_list
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.def
      if L8_2 == A1_2 then
        L7_2.level = A2_2
        return
      end
    end
  else
    L3_2 = A1_2.active_type
    L4_2 = L5_1.skill_active_type
    L4_2 = L4_2.aura
    if L3_2 == L4_2 then
      L3_2 = ipairs
      L4_2 = A0_2.aura_skill_list
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.def
        if L8_2 == A1_2 then
          L7_2.level = A2_2
          return
        end
      end
    else
      L3_2 = A1_2.active_type
      L4_2 = L5_1.skill_active_type
      L4_2 = L4_2.negative_aura
      if L3_2 == L4_2 then
        L3_2 = ipairs
        L4_2 = A0_2.negative_aura_skill_list
        L3_2, L4_2, L5_2 = L3_2(L4_2)
        for L6_2, L7_2 in L3_2, L4_2, L5_2 do
          L8_2 = L7_2.def
          if L8_2 == A1_2 then
            L7_2.level = A2_2
            return
          end
        end
      end
    end
  end
end

L6_1.update_aura_skill_levels = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L6_1.is_out_of_stage = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if A1_2 then
    L2_2 = A1_2.target
    if L2_2 then
      L2_2 = A0_2.position
      L2_2 = L2_2[1]
      L3_2 = A1_2.target
      L3_2 = L3_2.position
      L3_2 = L3_2[1]
      L2_2 = L2_2 - L3_2
      L3_2 = A0_2.position
      L3_2 = L3_2[2]
      L4_2 = A1_2.target
      L4_2 = L4_2.position
      L4_2 = L4_2[2]
      L3_2 = L3_2 - L4_2
      if L2_2 == 0 and L3_2 == 0 then
        L4_2 = {}
        L5_2 = 0
        L6_2 = 0
        L4_2[1] = L5_2
        L4_2[2] = L6_2
        return L4_2
      else
        L4_2 = L3_1.vec_normalize
        L5_2 = {}
        L6_2 = L2_2
        L7_2 = L3_2
        L5_2[1] = L6_2
        L5_2[2] = L7_2
        return L4_2(L5_2)
      end
    end
  end
  L2_2 = {}
  L3_2 = 0
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  return L2_2
end

L6_1.calc_vec_direction = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L6_1.skip_camera_controll = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.battle
  if L1_2 then
    L1_2 = A0_2.battle
    L1_2 = L1_2.map
    L2_2 = L3_1.iso_to_grid
    L3_2 = A0_2.position
    L3_2 = L3_2[1]
    L4_2 = A0_2.position
    L4_2 = L4_2[2]
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2[2]
    L4_2 = L2_2[1]
    L5_2 = {}
    L5_2.minX = L4_2
    L5_2.maxX = L4_2
    L5_2.minY = L3_2
    L5_2.maxY = L3_2
    L6_2 = L4_2 - 1
    L7_2 = L3_2 - 1
    L8_2 = L1_2[L7_2]
    if not L8_2 then
      L8_2 = {}
    end
    L9_2 = L8_2[L6_2]
    while L9_2 and L9_2 == 0 do
      L5_2.minX = L6_2
      L5_2.minY = L7_2
      L10_2 = L6_2 - 1
      L7_2 = L7_2 - 1
      L6_2 = L10_2
      L10_2 = L1_2[L7_2]
      L8_2 = L10_2 or L8_2
      if not L10_2 then
        L10_2 = {}
        L8_2 = L10_2
      end
      L9_2 = L8_2[L6_2]
    end
    L10_2 = L4_2 + 1
    L7_2 = L3_2 + 1
    L6_2 = L10_2
    L10_2 = L1_2[L7_2]
    L8_2 = L10_2 or L8_2
    if not L10_2 then
      L10_2 = {}
      L8_2 = L10_2
    end
    L9_2 = L8_2[L6_2]
    while L9_2 and L9_2 == 0 do
      L5_2.maxX = L6_2
      L5_2.maxY = L7_2
      L10_2 = L6_2 + 1
      L7_2 = L7_2 + 1
      L6_2 = L10_2
      L10_2 = L1_2[L7_2]
      L8_2 = L10_2 or L8_2
      if not L10_2 then
        L10_2 = {}
        L8_2 = L10_2
      end
      L9_2 = L8_2[L6_2]
    end
    L10_2 = L3_1.grid_to_iso
    L11_2 = L5_2.minX
    L12_2 = L5_2.minY
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L3_1.grid_to_iso
    L12_2 = L5_2.maxX
    L13_2 = L5_2.maxY
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = {}
    L13_2 = L10_2[1]
    L12_2.minX = L13_2
    L13_2 = L11_2[1]
    L12_2.maxX = L13_2
    L13_2 = L10_2[2]
    L12_2.minY = L13_2
    L13_2 = L11_2[2]
    L12_2.maxY = L13_2
    L13_2 = L5_2.maxY
    L14_2 = L5_2.minY
    L13_2 = L13_2 - L14_2
    L14_2 = L3_1.tile_size
    L13_2 = L13_2 * L14_2
    L12_2.height = L13_2
    return L12_2
  end
  L1_2 = {}
  L2_2 = A0_2.position
  L2_2 = L2_2[1]
  L2_2 = L2_2 - 100
  L1_2.minX = L2_2
  L2_2 = A0_2.position
  L2_2 = L2_2[1]
  L2_2 = L2_2 + 100
  L1_2.maxX = L2_2
  L2_2 = A0_2.position
  L2_2 = L2_2[2]
  L2_2 = L2_2 - 60
  L1_2.minY = L2_2
  L2_2 = A0_2.position
  L2_2 = L2_2[2]
  L2_2 = L2_2 + 60
  L1_2.maxY = L2_2
  return L1_2
end

L6_1.get_jump_borders = L8_1

function L8_1(A0_2)
  local L1_2
end

L6_1.on_change_monsters_packs = L8_1

function L8_1(A0_2)
  local L1_2
end

L6_1.on_monsters_pack_clear = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.battle
  if L1_2 then
    L1_2 = A0_2.battle
    L1_2 = L1_2.map
    L2_2 = L3_1.iso_to_grid
    L3_2 = A0_2.position
    L3_2 = L3_2[1]
    L4_2 = A0_2.position
    L4_2 = L4_2[2]
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.find_island
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L4_2 = {}
      L5_2 = A0_2.position
      L5_2 = L5_2[1]
      L5_2 = L5_2 - 10
      L4_2.minX = L5_2
      L5_2 = A0_2.position
      L5_2 = L5_2[1]
      L5_2 = L5_2 + 10
      L4_2.maxX = L5_2
      L5_2 = A0_2.position
      L5_2 = L5_2[2]
      L5_2 = L5_2 - 10
      L4_2.minY = L5_2
      L5_2 = A0_2.position
      L5_2 = L5_2[2]
      L5_2 = L5_2 + 10
      L4_2.maxY = L5_2
      return L4_2
    end
    L4_2 = L3_1.island_size
    L5_2 = {}
    L6_2 = L3_2[1]
    L5_2.minX = L6_2
    L6_2 = L3_2[1]
    L6_2 = L6_2 + L4_2
    L5_2.maxX = L6_2
    L6_2 = L3_2[2]
    L5_2.minY = L6_2
    L6_2 = L3_2[2]
    L6_2 = L6_2 + L4_2
    L5_2.maxY = L6_2
    L6_2 = L2_2[2]
    L7_2 = L2_2[1]
    L8_2 = {}
    L8_2.minX = L7_2
    L8_2.maxX = L7_2
    L8_2.minY = L6_2
    L8_2.maxY = L6_2
    L9_2 = L6_2
    L10_2 = L7_2
    L11_2 = L1_2[L9_2]
    if not L11_2 then
      L11_2 = {}
    end
    L12_2 = L11_2[L10_2]
    L13_2 = true
    while L13_2 and L12_2 and (L12_2 == 0 or L12_2 == "interest_point") do
      L14_2 = math
      L14_2 = L14_2.min
      L15_2 = L10_2
      L16_2 = L8_2.minX
      L14_2 = L14_2(L15_2, L16_2)
      L8_2.minX = L14_2
      L10_2 = L10_2 - 1
      L12_2 = L11_2[L10_2]
      L14_2 = L5_2.minX
      L13_2 = L10_2 >= L14_2
    end
    L10_2 = L7_2 + 1
    L12_2 = L11_2[L10_2]
    L14_2 = L5_2.maxX
    L13_2 = L10_2 <= L14_2
    while L13_2 and L12_2 and (L12_2 == 0 or L12_2 == "interest_point") do
      L14_2 = math
      L14_2 = L14_2.max
      L15_2 = L10_2
      L16_2 = L8_2.maxX
      L14_2 = L14_2(L15_2, L16_2)
      L8_2.maxX = L14_2
      L10_2 = L10_2 + 1
      L12_2 = L11_2[L10_2]
      L14_2 = L5_2.maxX
      L13_2 = L10_2 <= L14_2
    end
    L10_2 = L8_2.minX
    L9_2 = L6_2 - 1
    L14_2 = L1_2[L9_2]
    L11_2 = L14_2 or L11_2
    if not L14_2 then
      L14_2 = {}
      L11_2 = L14_2
    end
    L12_2 = L11_2[L10_2]
    L14_2 = L5_2.minY
    L13_2 = L9_2 >= L14_2
    while L13_2 and L12_2 and (L12_2 == 0 or L12_2 == "interest_point") do
      L14_2 = math
      L14_2 = L14_2.min
      L15_2 = L9_2
      L16_2 = L8_2.minY
      L14_2 = L14_2(L15_2, L16_2)
      L8_2.minY = L14_2
      L9_2 = L9_2 - 1
      L14_2 = L1_2[L9_2]
      L11_2 = L14_2 or L11_2
      if not L14_2 then
        L14_2 = {}
        L11_2 = L14_2
      end
      L12_2 = L11_2[L10_2]
      L14_2 = L5_2.minY
      L13_2 = L9_2 >= L14_2
    end
    L9_2 = L6_2 + 1
    L14_2 = L1_2[L9_2]
    L11_2 = L14_2 or L11_2
    if not L14_2 then
      L14_2 = {}
      L11_2 = L14_2
    end
    L12_2 = L11_2[L10_2]
    L14_2 = L5_2.maxY
    L13_2 = L9_2 <= L14_2
    while L12_2 and (L12_2 == 0 or L12_2 == "interest_point") do
      L14_2 = math
      L14_2 = L14_2.max
      L15_2 = L9_2
      L16_2 = L8_2.maxY
      L14_2 = L14_2(L15_2, L16_2)
      L8_2.maxY = L14_2
      L9_2 = L9_2 + 1
      L14_2 = L1_2[L9_2]
      L11_2 = L14_2 or L11_2
      if not L14_2 then
        L14_2 = {}
        L11_2 = L14_2
      end
      L12_2 = L11_2[L10_2]
      L14_2 = L5_2.maxY
      L13_2 = L9_2 <= L14_2
    end
    L14_2 = L3_1.grid_to_iso
    L15_2 = L8_2.minX
    L16_2 = L8_2.minY
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L3_1.grid_to_iso
    L16_2 = L8_2.maxX
    L17_2 = L8_2.maxY
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = {}
    L17_2 = math
    L17_2 = L17_2.min
    L18_2 = L14_2[1]
    L19_2 = L15_2[1]
    L17_2 = L17_2(L18_2, L19_2)
    L16_2.minX = L17_2
    L17_2 = math
    L17_2 = L17_2.max
    L18_2 = L14_2[1]
    L19_2 = L15_2[1]
    L17_2 = L17_2(L18_2, L19_2)
    L16_2.maxX = L17_2
    L17_2 = math
    L17_2 = L17_2.min
    L18_2 = L14_2[2]
    L19_2 = L15_2[2]
    L17_2 = L17_2(L18_2, L19_2)
    L16_2.minY = L17_2
    L17_2 = math
    L17_2 = L17_2.max
    L18_2 = L14_2[2]
    L19_2 = L15_2[2]
    L17_2 = L17_2(L18_2, L19_2)
    L16_2.maxY = L17_2
    return L16_2
  end
  L1_2 = {}
  L2_2 = A0_2.position
  L2_2 = L2_2[1]
  L2_2 = L2_2 - 10
  L1_2.minX = L2_2
  L2_2 = A0_2.position
  L2_2 = L2_2[1]
  L2_2 = L2_2 + 10
  L1_2.maxX = L2_2
  L2_2 = A0_2.position
  L2_2 = L2_2[2]
  L2_2 = L2_2 - 10
  L1_2.minY = L2_2
  L2_2 = A0_2.position
  L2_2 = L2_2[2]
  L2_2 = L2_2 + 10
  L1_2.maxY = L2_2
  return L1_2
end

L6_1.get_battle_borders = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.map_positions
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L3_1.island_size
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L2_3 = ipairs
    L3_3 = L2_2
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L7_3 = L6_3[1]
      if A0_3 >= L7_3 then
        L7_3 = L6_3[1]
        L8_3 = L3_2
        L7_3 = L7_3 + L8_3
        if A0_3 <= L7_3 then
          L7_3 = L6_3[2]
          if A1_3 >= L7_3 then
            L7_3 = L6_3[2]
            L8_3 = L3_2
            L7_3 = L7_3 + L8_3
            if A1_3 <= L7_3 then
              L7_3 = L6_3
              L8_3 = L5_3
              return L7_3, L8_3
            end
          end
        end
      end
    end
  end
  
  L5_2 = A1_2[2]
  L6_2 = A1_2[1]
  L7_2 = L4_2
  L8_2 = L6_2
  L9_2 = L5_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L9_2 = L7_2
    L10_2 = L8_2
    return L9_2, L10_2
  end
  L6_2 = L6_2 + L3_2
  L9_2 = L4_2
  L10_2 = L6_2
  L11_2 = L5_2
  L9_2, L10_2 = L9_2(L10_2, L11_2)
  L8_2 = L10_2
  L7_2 = L9_2
  if L7_2 then
    L9_2 = L7_2
    L10_2 = L8_2
    return L9_2, L10_2
  end
  L9_2 = A1_2[1]
  L5_2 = L5_2 + L3_2
  L6_2 = L9_2
  L9_2 = L4_2
  L10_2 = L6_2
  L11_2 = L5_2
  L9_2, L10_2 = L9_2(L10_2, L11_2)
  L8_2 = L10_2
  L7_2 = L9_2
  L9_2 = L7_2
  L10_2 = L8_2
  return L9_2, L10_2
end

L6_1.find_island = L8_1
return L6_1

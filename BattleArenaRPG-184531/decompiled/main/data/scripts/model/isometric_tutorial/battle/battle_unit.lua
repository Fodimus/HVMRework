local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_battle.unit"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.isometric_tutorial.activator"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.isometric_tutorial.normal_battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.isometric_tutorial.battle.battle_unit_skill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.isometric_battle.engine"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L8_1 = {}
L8_1[152] = 1.8
L8_1[582] = 1.5

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L3_1.get_script_path
  L3_2 = L3_2()
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = A1_2.id
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L3_2[L4_2]
  if L4_2 then
    L5_2 = pairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      A2_2[L8_2] = L9_2
    end
  end
  L5_2 = A1_2.id
  L5_2 = L8_1[L5_2]
  if L5_2 then
    L5_2 = A1_2.id
    L5_2 = L8_1[L5_2]
    A2_2.size_mod = L5_2
  end
  L5_2 = L7_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_center_position
  L5_2 = L5_2(L6_2)
  A0_2.center_position = L5_2
  L5_2 = A2_2.ally_unit
  L5_2 = not L5_2
  A0_2.available = L5_2
  L5_2 = L5_1.isometric_tutorial_battle_settings
  L5_2 = L5_2.collide_radius_mod
  if not L5_2 then
    L5_2 = 40
  end
  L6_2 = A2_2.isometric_type
  if L6_2 then
    L6_2 = A2_2.isometric_type
    if L6_2 == "quests" then
      L5_2 = 40
    end
  end
  L6_2 = L2_1
  L7_2 = A0_2
  L8_2 = A0_2.radius
  L8_2 = L8_2 * L5_2
  L8_2 = L8_2 * 0.1
  L8_2 = L8_2 ^ 2
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.activator = L6_2
end

L7_1._init = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L4_1
  L2_2 = ...
  return L1_2(L2_2)
end

L7_1.create_skill_class = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.buff_effects
  L2_2.untargetable = true
  L2_2 = A0_2.activator
  if L2_2 then
    L2_2 = A0_2.interacted
    if not L2_2 then
      L2_2 = A0_2.available
      if L2_2 then
        L2_2 = A0_2.activator
        L3_2 = L2_2
        L2_2 = L2_2.update
        L4_2 = A1_2
        L2_2(L3_2, L4_2)
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_center_position
  L2_2 = L2_2(L3_2)
  A0_2.center_position = L2_2
end

L7_1.update = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = A0_2.position
  L2_2 = L2_2[1]
  L3_2 = A0_2.position
  L3_2 = L3_2[2]
  L3_2 = L3_2 - 30
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L7_1.get_center_position = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._force_target
  if L2_2 then
    L2_2 = A0_2._force_target
    L3_2 = L2_2
    L2_2 = L2_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.tutor_process_ai
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
  end
  else
    A0_2.ai_target = nil
    L2_2 = A0_2._force_cast
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.do_idle
      L2_2(L3_2)
    end
  end
end

L7_1.process_ai = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.available
  if not L1_2 then
    return
  end
  L1_2 = {}
  L2_2 = A0_2._interest_type
  L1_2._interest_type = L2_2
  L2_2 = A0_2.config
  L2_2 = L2_2.battle_id
  L1_2.battle_id = L2_2
  L1_2.unit = A0_2
  L2_2 = A0_2.tutor_type
  L1_2.include_tutor = L2_2
  L2_2 = A0_2.proto
  L2_2 = L2_2.fix_level
  L1_2.fix_level = L2_2
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.point_interact
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  A0_2.interacted = true
end

L7_1.interact = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.config
  L1_2 = L1_2.battle_id
  if not L1_2 then
    L1_2 = 0
  end
  L2_2 = L5_1.isometric_tutorial_battles_rewards
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  if L2_2 then
    L3_2 = L2_2.purchases
    L4_2 = A0_2.battle
    L4_2 = L4_2._context
    L6_2 = L4_2
    L5_2 = L4_2.server_time
    L5_2 = L5_2(L6_2)
    L6_2 = L4_2.model
    L6_2 = L6_2.user
    L7_2 = L6_2
    L6_2 = L6_2.get_energy
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L3_2 > L6_2 then
      L7_2 = A0_2.battle
      L7_2 = L7_2.main_hero
      if L7_2 then
        L7_2 = A0_2.battle
        L7_2 = L7_2.main_hero
        L7_2 = L7_2.direction
        if L7_2 then
          L7_2 = A0_2.battle
          L7_2 = L7_2.main_hero
          L7_2 = L7_2.direction
          L7_2 = -1 * L7_2
          A0_2.direction = L7_2
        end
      end
      L7_2 = A0_2.battle
      L7_2 = L7_2.delegate
      if L7_2 then
        L7_2 = A0_2.battle
        L7_2 = L7_2.delegate
        L7_2 = L7_2.ui
        if L7_2 then
          L7_2 = A0_2.battle
          L7_2 = L7_2.delegate
          L7_2 = L7_2.ui
          L8_2 = L7_2
          L7_2 = L7_2.need_more_energy_for_battle
          L9_2 = A0_2
          L7_2(L8_2, L9_2)
        end
      end
      L7_2 = false
      return L7_2
    end
  end
  L3_2 = true
  return L3_2
end

L7_1.is_ready_for_interact = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L7_1.is_reachable = L9_1

function L9_1(A0_2)
  local L1_2
  return
end

L7_1.check_is_blocked = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = 0
  L2_2 = 0
  return L1_2, L2_2
end

L7_1.collide_with_units = L9_1

function L9_1(A0_2, A1_2)
  A0_2.collide = false
end

L7_1.process_collide = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.delegate
  if L3_2 then
    L3_2 = A0_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.show_tutor_popup
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L7_1.show_tutor_popup = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L1_2 = L1_2.root
    L1_2.Visible = false
  end
end

L7_1.do_hide = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2.do_die
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.poi_defend
  if L3_2 then
    L3_2 = A0_2.poi_defend
    L4_2 = L3_2
    L3_2 = L3_2.on_defender_die
    L3_2(L4_2)
    A0_2.poi_defend = nil
  end
  L3_2 = A0_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.on_battle_monster_die
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
end

L7_1.do_die = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.remove_all_effects
    L1_2(L2_2)
  end
end

L7_1.remove_all_effects = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.mute_sound
    L1_2(L2_2)
  end
end

L7_1.mute_sound = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.search_target
  L2_2 = L2_2(L3_2)
  if L2_2 then
    A0_2.ai_target = L2_2
    L4_2 = A0_2
    L3_2 = A0_2.ai_find_skill_to_cast
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L5_2 = A0_2
      L4_2 = A0_2.cast_skill
      L6_2 = L3_2
      L7_2 = L2_2
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = A0_2.delegate
      if L4_2 then
        L4_2 = A0_2.delegate
        L5_2 = L4_2
        L4_2 = L4_2.play_skill_cast_snd
        L6_2 = A0_2.def
        L6_2 = L6_2.skelet
        L4_2(L5_2, L6_2)
      end
    else
      L4_2 = A0_2._force_cast
      if not L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.do_idle
        L4_2(L5_2)
      end
    end
  else
    A0_2.ai_target = nil
  end
end

L7_1.tutor_process_ai = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._force_target
  return L2_2
end

L7_1.search_target = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L7_1.is_out_of_view = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.process_move
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.battle
  L1_2 = L1_2.monsters_watching
  if L1_2 then
    L1_2 = A0_2.battle
    L1_2 = L1_2.main_hero
    if L1_2 then
      L1_2 = A0_2.battle
      L1_2 = L1_2.main_hero
      L1_2 = L1_2.direction
      if L1_2 then
        L1_2 = A0_2.lock_watching
        if not L1_2 then
          L1_2 = L6_1.calc_distance_sq
          L2_2 = A0_2.position
          L3_2 = A0_2.battle
          L3_2 = L3_2.main_hero
          L3_2 = L3_2.position
          L1_2 = L1_2(L2_2, L3_2)
          if L1_2 <= 40000 then
            L2_2 = A0_2.position
            L2_2 = L2_2[1]
            L3_2 = A0_2.battle
            L3_2 = L3_2.main_hero
            L3_2 = L3_2.position
            L3_2 = L3_2[1]
            if L2_2 < L3_2 then
              A0_2.direction = 1
            else
              A0_2.direction = -1
            end
          end
        end
      end
    end
  end
end

L7_1.process_move = L9_1
return L7_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "scenes.stage_battle_scene"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.exercise_battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.portal_and_forest_battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.battle_lose_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.battle_end_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "ExerciseBattleScene"

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.profile_field = "boss_battle"
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L10_1.present = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L10_1.is_autoplay_visible = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L10_1.is_speedup_visible = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = nil
  L4_2 = nil
  L5_2 = A0_2.battle
  L5_2 = L5_2.model
  L6_2 = L5_2
  L5_2 = L5_2.is_win
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = application
    L5_2 = L5_2.stat
    L6_2 = L5_2
    L5_2 = L5_2.send_event
    L7_2 = "battle_win"
    L8_2 = L0_1.merge
    L9_2 = L10_1.get_stat_data
    L10_2 = A1_2.stage_id
    L9_2 = L9_2(L10_2)
    L10_2 = {}
    L11_2 = A0_2.battle
    L11_2 = L11_2.model
    L12_2 = L11_2
    L11_2 = L11_2.get_player_alive_count
    L11_2 = L11_2(L12_2)
    L10_2.count = L11_2
    L11_2 = math
    L11_2 = L11_2.max
    L12_2 = 1
    L13_2 = A1_2.dead_heroes
    L13_2 = 3 - L13_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.sub_type = L11_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2, L10_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L5_2 = L7_1
    L6_2 = "exercise"
    L7_2 = A1_2
    L8_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = L5_2
    L6_2 = L5_2.show
    L6_2(L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.wait_close
    L6_2(L7_2)
    L6_2 = {}
    L8_2 = L5_2
    L7_2 = L5_2.get_stars
    L7_2 = L7_2(L8_2)
    L6_2.stars = L7_2
    L7_2 = A0_2.stage_id
    L6_2.stage_id = L7_2
    L8_2 = L5_2
    L7_2 = L5_2.get_drop_rewards
    L7_2 = L7_2(L8_2)
    L6_2.drop_rewards = L7_2
    L8_2 = L5_2
    L7_2 = L5_2.get_drop_resources
    L7_2 = L7_2(L8_2)
    L6_2.drop_resources = L7_2
    L6_2.battle_type = "portals"
    L4_2 = L6_2
  else
    L5_2 = application
    L5_2 = L5_2.stat
    L6_2 = L5_2
    L5_2 = L5_2.send_event
    L7_2 = A0_2.battle
    L7_2 = L7_2.model
    L8_2 = L7_2
    L7_2 = L7_2.get_result_status_for_stats
    L9_2 = false
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L0_1.merge
    L9_2 = L10_1.get_stat_data
    L10_2 = A1_2.stage_id
    L9_2 = L9_2(L10_2)
    L10_2 = {}
    L11_2 = A0_2.battle
    L11_2 = L11_2.model
    L12_2 = L11_2
    L11_2 = L11_2.get_player_alive_count
    L11_2 = L11_2(L12_2)
    L10_2.count = L11_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2, L10_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L5_2 = L6_1
    L6_2 = "exercise"
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2 = L5_2
    L6_2 = L3_2
    L5_2 = L3_2.show
    L5_2(L6_2)
    L6_2 = L3_2
    L5_2 = L3_2.wait_close
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.pop
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  if L3_2 then
    L5_2 = L3_2.callback
    if L5_2 then
      L5_2 = L3_2.callback
      L5_2()
    end
  end
end

L10_1.show_final_window = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L5_1.set_exercise_battle_result
  L3_2 = A1_2
  return L2_2(L3_2)
end

L10_1.create_command = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.create
  L3_2 = A0_2.stage_id
  L4_2 = L4_1.instance
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.init_left_camp
  L5_2 = A0_2.heroes_data
  L3_2(L4_2, L5_2)
  L3_2 = L3_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  A0_2.battle = L3_2
end

L10_1.create_battle = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "number" then
    A0_2 = A0_2.stage_id
  end
  L1_2 = assert
  L2_2 = L8_1.special_stages
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A0_2]
  L1_2 = L1_2(L2_2)
  L2_2 = assert
  L3_2 = L8_1.exercises
  L3_2 = L3_2.by_id
  L4_2 = L1_2.exercise_id
  L3_2 = L3_2[L4_2]
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L3_2.mechanics = "islands"
  L4_2 = L2_2.id
  L3_2.k1 = L4_2
  L4_2 = L1_2.id
  L3_2.k2 = L4_2
  return L3_2
end

L10_1.get_stat_mechanics = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.get_stat_mechanics
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  return L1_2
end

L10_1.get_stat_data = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = application
  L2_2 = L2_2.stat
  L3_2 = L2_2
  L2_2 = L2_2.send_event
  L4_2 = "battle_backtrack"
  L5_2 = L0_1.merge
  L6_2 = L10_1.get_stat_data
  L7_2 = A1_2.stage_id
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L9_2 = L8_2
  L8_2 = L8_2.get_player_alive_count
  L8_2 = L8_2(L9_2)
  L7_2.count = L8_2
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2, L7_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
end

L10_1.send_stat_cancel = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.is_autoplay_available
  L2_2 = A0_2
  return L1_2(L2_2)
end

L10_1.is_autoplay_available = L11_1
return L10_1

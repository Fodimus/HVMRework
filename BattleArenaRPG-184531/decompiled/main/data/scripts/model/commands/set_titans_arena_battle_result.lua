local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.set_battle_result_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.titan_unit"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.local_bot_titan"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.type = "number"
L7_1.battle_id = L8_1
L8_1 = {}
L8_1.type = "number"
L8_1.is_enum = "battle_result_code"
L7_1.result_code = L8_1
L8_1 = {}
L8_1.type = "table"
L7_1.log = L8_1
L6_1.arguments_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_titans_arena_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.verify_log_heroes
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.verify_log_enemies
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.ds
  L2_2 = L2_2.titans_arena
  L4_2 = A0_2
  L3_2 = A0_2.check_battle
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.clear_battle
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.process_arena_souls
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_current_league
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.titans_arena_leagues
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L5_2 = A0_2.args
  L5_2 = L5_2.log
  L5_2 = L5_2.heroes
  L5_2 = #L5_2
  L6_2 = L4_2.min_units
  if not L6_2 then
    L6_2 = 1
  end
  L5_2 = L5_2 >= L6_2
  L7_2 = L2_2
  L6_2 = L2_2.get_current_rating
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.args
  L7_2 = L7_2.result_code
  L8_2 = L3_1.battle_result_code
  L8_2 = L8_2.win
  if L7_2 == L8_2 then
    L8_2 = A0_2
    L7_2 = A0_2.add_rewards
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
    L8_2 = L2_2
    L7_2 = L2_2.on_win_battle
    L9_2 = A0_2
    L10_2 = A1_2
    L7_2(L8_2, L9_2, L10_2)
  else
    L7_2 = A0_2.args
    L7_2 = L7_2.result_code
    L8_2 = L3_1.battle_result_code
    L8_2 = L8_2.lose
    if L7_2 == L8_2 then
      L8_2 = L2_2
      L7_2 = L2_2.on_loose_battle
      L9_2 = A0_2
      L10_2 = A1_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L8_2 = L2_2
  L7_2 = L2_2.add_battle_road_progress
  L9_2 = L2_2.battle
  L9_2 = L9_2.start_at
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.titans_arena_road_progress = L7_2
  L8_2 = L2_2
  L7_2 = L2_2.clear_battle
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.process_arena_souls
  L9_2 = A1_2
  L7_2(L8_2, L9_2)
  L8_2 = L2_2
  L7_2 = L2_2.get_active_season
  L7_2, L8_2 = L7_2(L8_2)
  L9_2 = {}
  L9_2.season_id = L7_2
  L11_2 = L2_2
  L10_2 = L2_2.get_current_league
  L10_2 = L10_2(L11_2)
  L9_2.league = L10_2
  L11_2 = L2_2
  L10_2 = L2_2.get_current_rating
  L10_2 = L10_2(L11_2)
  L9_2.rating = L10_2
  L9_2.prev_rating = L6_2
  L9_2.legal_team = L5_2
  A0_2.battle_result = L9_2
end

L6_1.execute_impl = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.titans_arena
  L4_2 = L2_2
  L3_2 = L2_2.get_battle_id
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.args
  L4_2 = L4_2.battle_id
  if L3_2 ~= L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L2_2.battle
  L4_2 = L4_2.start_at
  L6_2 = L2_2
  L5_2 = L2_2.get_active_season
  L5_2, L6_2 = L5_2(L6_2)
  if L6_2 then
    L7_2 = L6_2.from
    if not (L4_2 < L7_2) then
      L7_2 = L6_2.to
      if not (L4_2 > L7_2) then
        goto lbl_25
      end
    end
  end
  L7_2 = false
  do return L7_2 end
  ::lbl_25::
  L7_2 = true
  return L7_2
end

L6_1.check_battle = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.titans_arena
  L4_2 = L2_2
  L3_2 = L2_2.get_current_league
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.titans_arena_leagues
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if L4_2 then
    L5_2 = L4_2.team_exp
    if 0 < L5_2 then
      L5_2 = {}
      L6_2 = L3_1.reward_type
      L6_2 = L6_2.exp
      L5_2.type = L6_2
      L6_2 = L4_2.team_exp
      L5_2.amount = L6_2
      L7_2 = A0_2
      L6_2 = A0_2.add_reward
      L8_2 = A1_2
      L9_2 = L5_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

L6_1.add_rewards = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.args
  L2_2 = L2_2.log
  L2_2 = L2_2.player_souls
  if not L2_2 then
    L3_2 = A0_2.throw
    L4_2 = "invalid log"
    L3_2(L4_2)
  end
  if L2_2 <= 0 then
    return
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.titans_arena
  L4_2 = L3_2
  L3_2 = L3_2.add_souls
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.emmit_quest_event
  L5_2 = "add_titans_arena_souls"
  L6_2 = {}
  L6_2.count = L2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.added_souls = L2_2
end

L6_1.process_arena_souls = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.args
  L2_2 = L2_2.log
  L2_2 = L2_2.league
  L3_2 = L2_1.titans_arena_leagues
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L3_2 = L3_2.hp_bonus
  L4_2 = L4_1
  L5_2 = A1_2
  L6_2 = {}
  L6_2.hp_mod = L3_2
  return L4_2(L5_2, L6_2)
end

L6_1.get_battle_hero = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.args
  L2_2 = L2_2.log
  L2_2 = L2_2.league
  L3_2 = L2_1.titans_arena_leagues
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L3_2 = L3_2.hp_bonus
  L4_2 = L5_1
  L5_2 = A1_2
  L6_2 = {}
  L6_2.hp_mod = L3_2
  return L4_2(L5_2, L6_2)
end

L6_1.get_battle_enemy = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A2_2
  L3_2 = A2_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.titans_arena
  L5_2 = L4_2
  L4_2 = L4_2.path_unit_proto
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  return L3_2
end

L6_1.hero_dump = L7_1
return L6_1

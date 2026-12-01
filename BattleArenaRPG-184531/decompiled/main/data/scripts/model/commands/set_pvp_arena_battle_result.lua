local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L5_1 = "model.battle.pet"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.battle_id = L7_1
L7_1 = {}
L7_1.type = "number"
L7_1.is_enum = "battle_result_code"
L6_1.result_code = L7_1
L7_1 = {}
L7_1.type = "table"
L6_1.log = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_pvp_arena_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.exec_time
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.server_time
    L2_2 = L2_2(L3_2)
  end
  L3_2 = A0_2.ds
  L3_2 = L3_2.champion_privileges
  L4_2 = L3_2
  L3_2 = L3_2.bonus_is_available
  L5_2 = L2_2
  L6_2 = "arena_schield"
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L4_2 = A0_2.ds
    L4_2 = L4_2.user
    L4_2 = L4_2.pvp_arena
    L4_2 = L4_2.rating
    L5_2 = A0_2.ds
    L5_2 = L5_2.user
    L5_2 = L5_2.pvp_arena
    L5_2 = L5_2.lose_rating
    if L4_2 > L5_2 then
      L4_2 = A0_2.ds
      L4_2 = L4_2.champion_privileges
      L5_2 = L4_2
      L4_2 = L4_2.use_privileges
      L6_2 = A0_2
      L7_2 = A1_2
      L8_2 = "arena_schield"
      L4_2(L5_2, L6_2, L7_2, L8_2)
      A1_2.apply_arena_schield = true
  end
  else
    L4_2 = A0_2.ds
    L4_2 = L4_2.user
    L4_2 = L4_2.pvp_arena
    L5_2 = A0_2.ds
    L5_2 = L5_2.user
    L5_2 = L5_2.pvp_arena
    L5_2 = L5_2.lose_rating
    L4_2.rating = L5_2
  end
end

L5_1.set_lose_result = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L2_2 = L2_2.battle_id
  if L2_2 ~= 0 then
    if A1_2 then
      L2_2 = A0_2.ds
      L2_2 = L2_2.user
      L2_2 = L2_2.pvp_arena
      L2_2 = L2_2.battle_id
      A1_2.pvp_cancel = L2_2
    end
    L2_2 = L5_1.set_lose_result
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.ds
    L2_2 = L2_2.user
    L2_2 = L2_2.pvp_arena
    L3_2 = L2_2
    L2_2 = L2_2.update_league
    L4_2 = A0_2.exec_time
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.ds
    L2_2 = L2_2.user
    L2_2 = L2_2.pvp_arena
    L2_2.battle_id = 0
  end
end

L5_1.process_login = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = A0_2.args
  L5_2 = L5_2.log
  L5_2 = L5_2.heroes
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.is_dead
    if L9_2 then
      L3_2 = L3_2 + 1
    end
  end
  L4_2 = 3
  if 1 < L3_2 then
    L4_2 = 1
  elseif L3_2 == 1 then
    L4_2 = 2
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.stats
  L6_2 = L6_2.arena_stars
  L6_2 = L6_2 + L4_2
  L5_2.arena_stars = L6_2
  L6_2 = L2_2
  L5_2 = L2_2.get_current_league
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 0
  L7_2 = L2_1.pvp_arena_leagues
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L5_2]
  L8_2 = A1_2.ds
  L8_2 = L8_2.pvp_arena_chests
  L9_2 = L8_2
  L8_2 = L8_2.has_empty_slot
  L10_2 = A1_2.exec_time
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L8_2 = A1_2.ds
    L8_2 = L8_2.user
    L8_2 = L8_2.stats
    L8_2 = L8_2.arena_chests
    L8_2 = L8_2 + 1
    L9_2 = A1_2.ds
    L9_2 = L9_2.user
    L9_2 = L9_2.stats
    L9_2.arena_chests = L8_2
    L9_2 = L2_1.pvp_arena_settings
    L9_2 = L9_2.pvp_arena_first_chests
    L9_2 = L9_2[L8_2]
    if not L9_2 then
      L10_2 = A1_2.ds
      L10_2 = L10_2.pvp_arena_chests
      L11_2 = L10_2
      L10_2 = L10_2.generate_chest_type
      L10_2 = L10_2(L11_2)
      L11_2 = A1_2.ds
      L11_2 = L11_2.bonus_cards
      L12_2 = L11_2
      L11_2 = L11_2.is_active
      L13_2 = "arena_chests"
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L9_2 = L10_2.bonus_type_id
      else
        L9_2 = L10_2.id
      end
    end
    L10_2 = assert
    L11_2 = L2_1.pvp_arena_chest_types
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L9_2]
    L12_2 = "unknown chest def for pvp arena"
    L10_2(L11_2, L12_2)
    A0_2.chest_reward_id = L9_2
    L10_2 = A1_2.ds
    L10_2 = L10_2.pvp_arena_chests
    L11_2 = L10_2
    L10_2 = L10_2.update_states
    L12_2 = A1_2.exec_time
    L10_2(L11_2, L12_2)
    L10_2 = A1_2.ds
    L10_2 = L10_2.pvp_arena_chests
    L11_2 = L10_2
    L10_2 = L10_2.add_chest
    L12_2 = L9_2
    L13_2 = A1_2.exec_time
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L7_2 then
      L6_2 = L7_2.chest_level
    end
    L10_2.level = L6_2
    L11_2 = tonumber
    L12_2 = L10_2.key
    L11_2 = L11_2(L12_2)
    A0_2.chest_index = L11_2
    A0_2.chest_level = L6_2
    A0_2.chest_league = L5_2
    L11_2 = A1_2.ds
    L11_2 = L11_2.pvp_arena_chests
    L12_2 = L11_2
    L11_2 = L11_2.start_if_needed
    L13_2 = A1_2.exec_time
    L14_2 = A0_2
    L11_2(L12_2, L13_2, L14_2)
  end
  if L7_2 then
    L9_2 = L2_2
    L8_2 = L2_2.get_win_rewards_count
    L10_2 = A1_2.exec_time
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L7_2.win_rewards_count
    if L9_2 then
      L9_2 = L7_2.win_rewards_count
      if not (L8_2 < L9_2) then
        goto lbl_149
      end
    end
    L9_2 = L7_2.arena_coins
    if L9_2 then
      L9_2 = {}
      L10_2 = L3_1.reward_type
      L10_2 = L10_2.arena_coins
      L9_2.type = L10_2
      L10_2 = L7_2.arena_coins
      L9_2.amount = L10_2
      L11_2 = A0_2
      L10_2 = A0_2.add_reward
      L12_2 = A1_2
      L13_2 = L9_2
      L10_2(L11_2, L12_2, L13_2)
    end
    L9_2 = L7_2.team_exp
    if L9_2 then
      L9_2 = {}
      L10_2 = L3_1.reward_type
      L10_2 = L10_2.exp
      L9_2.type = L10_2
      L10_2 = L7_2.team_exp
      L9_2.amount = L10_2
      L11_2 = A0_2
      L10_2 = A0_2.add_reward
      L12_2 = A1_2
      L13_2 = L9_2
      L10_2(L11_2, L12_2, L13_2)
    end
    ::lbl_149::
    L10_2 = L2_2
    L9_2 = L2_2.set_win_rewards_count
    L11_2 = L8_2 + 1
    L12_2 = A1_2.exec_time
    L9_2(L10_2, L11_2, L12_2)
  end
end

L5_1.add_rewards = L6_1

function L6_1(A0_2, A1_2)
end

L5_1.on_lose = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L2_2 = L2_2.rating
  A0_2.prev_rating = L2_2
  L2_2 = A0_2.args
  L2_2 = L2_2.result_code
  L3_2 = L3_1.battle_result_code
  L3_2 = L3_2.win
  if L2_2 == L3_2 then
    L2_2 = A1_2.ds
    L2_2 = L2_2.user
    L2_2 = L2_2.pvp_arena
    L3_2 = L2_2
    L2_2 = L2_2.set_win_rating
    L2_2 = L2_2(L3_2)
    if 0 < L2_2 then
      L4_2 = A0_2
      L3_2 = A0_2.emmit_quest_event
      L5_2 = "event_pvp_arena_get_rating"
      L6_2 = {}
      L6_2.count = L2_2
      L3_2(L4_2, L5_2, L6_2)
    end
  else
    L2_2 = A0_2.args
    L2_2 = L2_2.result_code
    L3_2 = L3_1.battle_result_code
    L3_2 = L3_2.cancel
    if L2_2 == L3_2 then
      L2_2 = L5_1.set_lose_result
      L3_2 = A1_2
      L4_2 = A0_2
      L2_2(L3_2, L4_2)
    else
      L2_2 = A0_2.args
      L2_2 = L2_2.result_code
      L3_2 = L3_1.battle_result_code
      L3_2 = L3_2.timeout
      if L2_2 ~= L3_2 then
        L2_2 = A0_2.args
        L2_2 = L2_2.result_code
        L3_2 = L3_1.battle_result_code
        L3_2 = L3_2.draw
        if L2_2 == L3_2 then
        else
          L2_2 = L5_1.set_lose_result
          L3_2 = A1_2
          L4_2 = A0_2
          L2_2(L3_2, L4_2)
        end
      end
    end
  end
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.arena_combat_complete
  L3_2 = L3_2 + 1
  L2_2.arena_combat_complete = L3_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = A0_2.args
  L3_2 = L3_2.log
  L3_2 = L3_2.player_souls
  if not L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "invalid log"
    L4_2(L5_2)
  end
  L5_2 = L2_2
  L4_2 = L2_2.is_chest_available_now
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.get_souls
    L4_2 = L4_2(L5_2)
    L6_2 = L2_2
    L5_2 = L2_2.add_souls
    L7_2 = L3_2
    L8_2 = A1_2.exec_time
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = L2_2
    L5_2 = L2_2.get_souls
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2 - L4_2
    A0_2.added_souls = L5_2
  end
  L5_2 = L2_2
  L4_2 = L2_2.update_league
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = ipairs
    L5_2 = L2_1.pvp_arena_leagues
    L5_2 = L5_2.by_id
    L6_2 = A1_2.ds
    L6_2 = L6_2.user
    L6_2 = L6_2.pvp_arena
    L6_2 = L6_2.league
    L5_2 = L5_2[L6_2]
    L5_2 = L5_2.open_rewards
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = A0_2
      L9_2 = A0_2.add_item
      L11_2 = A1_2
      L12_2 = L8_2
      L9_2(L10_2, L11_2, L12_2)
    end
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.guild_chest
  L5_2 = L4_2
  L4_2 = L4_2.is_active_for_me
  L6_2 = A1_2.exec_time
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 and L3_2 ~= 0 then
    L6_2 = {}
    L6_2.action_id = L5_2
    L6_2.souls = L3_2
    A0_2.guild_chest_add_souls = L6_2
    L6_2 = A1_2.ds
    L6_2 = L6_2.actions
    L6_2 = L6_2.guild_chest
    L7_2 = A1_2.ds
    L7_2 = L7_2.actions
    L7_2 = L7_2.guild_chest
    L7_2 = L7_2.souls
    L7_2 = L7_2 + L3_2
    L6_2.souls = L7_2
  end
  if L3_2 ~= 0 then
    L7_2 = A0_2
    L6_2 = A0_2.emmit_quest_event
    L8_2 = "event_add_arena_souls"
    L9_2 = {}
    L9_2.count = L3_2
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = A0_2.add_stat_resources
  L7_2 = A0_2.add_stat_resources
  L7_2 = L7_2.souls
  if not L7_2 then
    L7_2 = 0
  end
  L7_2 = L7_2 + L3_2
  L6_2.souls = L7_2
  L6_2 = A1_2.ds
  L6_2 = L6_2.actions
  L7_2 = L6_2
  L6_2 = L6_2.get
  L8_2 = "vk_tickets"
  L9_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L6_2.active
  if L7_2 then
    L7_2 = A0_2.add_stat_resources
    L7_2.vk_tickets = L3_2
    L7_2 = A1_2.ds
    L7_2 = L7_2.actions
    L7_2 = L7_2.vk_tickets
    L9_2 = L7_2
    L8_2 = L7_2.add_tikets
    L10_2 = L3_2
    L11_2 = A1_2.exec_time
    L8_2(L9_2, L10_2, L11_2)
  end
end

L5_1.process_battle_result = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1.battle_result_code
  L2_2 = L2_2.win
  if A1_2 == L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.emmit_quest_event
    L4_2 = "event_pvp_arena_battle_win"
    L5_2 = {}
    L6_2 = A0_2.args
    L6_2 = L6_2.result_code
    L5_2.id = L6_2
    L2_2(L3_2, L4_2, L5_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.emmit_quest_event
  L4_2 = "event_pvp_arena_battle_end"
  L5_2 = {}
  L6_2 = A0_2.args
  L6_2 = L6_2.result_code
  L5_2.id = L6_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1.process_quest_events = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.legend_hero_offer
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.emmit_event
    L4_2 = {}
    L4_2.name = "event_pvp_arena_battle_end"
    L5_2 = A0_2.args
    L5_2 = L5_2.result_code
    L4_2.result = L5_2
    L2_2(L3_2, L4_2)
  end
end

L5_1.process_command_events = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unit_type
  L4_2 = L3_1.unit_type
  L4_2 = L4_2.pet
  if L3_2 == L4_2 then
    L3_2 = L4_1
    L4_2 = A1_2
    return L3_2(L4_2)
  end
  L3_2 = require
  L4_2 = "model.battle.pvp_hero"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.args
  L4_2 = L4_2.log
  L4_2 = L4_2.league
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = L2_1.pvp_arena_leagues
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L5_2 = L5_2.pvp_arena_hp_mod
  L6_2 = L3_2
  L7_2 = A1_2
  L8_2 = {}
  L8_2.hp_mod = L5_2
  return L6_2(L7_2, L8_2)
end

L5_1.get_battle_hero = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unit_type
  L4_2 = L3_1.unit_type
  L4_2 = L4_2.pet
  if L3_2 == L4_2 then
    L3_2 = L4_1
    L4_2 = A1_2
    return L3_2(L4_2)
  end
  L3_2 = require
  L4_2 = "model.battle.pvp_hero"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.args
  L4_2 = L4_2.log
  L4_2 = L4_2.league
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = L2_1.pvp_arena_leagues
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L5_2 = L5_2.pvp_arena_hp_mod
  L6_2 = L3_2
  L7_2 = A1_2
  L8_2 = {}
  L8_2.hp_mod = L5_2
  return L6_2(L7_2, L8_2)
end

L5_1.get_battle_enemy = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.verify_log_heroes
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.verify_log_enemies
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_battle_result
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.args
  L2_2 = L2_2.result_code
  L3_2 = L3_1.battle_result_code
  L3_2 = L3_2.win
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.add_rewards
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L2_2 = A1_2.ds
    L2_2 = L2_2.user
    L2_2 = L2_2.stats
    L3_2 = A1_2.ds
    L3_2 = L3_2.user
    L3_2 = L3_2.stats
    L3_2 = L3_2.arena_wins
    L3_2 = L3_2 + 1
    L2_2.arena_wins = L3_2
  end
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.arena_souls
  L4_2 = A0_2.args
  L4_2 = L4_2.log
  L4_2 = L4_2.player_souls
  L3_2 = L3_2 + L4_2
  L2_2.arena_souls = L3_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L2_2.battle_id = 0
  L2_2 = A0_2.args
  L2_2 = L2_2.log
  L2_2 = L2_2.with_bot
  if L2_2 ~= nil then
    L2_2 = A0_2.args
    L2_2 = L2_2.log
    L2_2 = L2_2.with_bot
    if L2_2 then
      L2_2 = A1_2.ds
      L2_2 = L2_2.user
      L2_2 = L2_2.pvp_arena
      L2_2.last_battle_type = 0
    else
      L2_2 = A1_2.ds
      L2_2 = L2_2.user
      L2_2 = L2_2.pvp_arena
      L2_2.last_battle_type = 1
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.process_quest_events
  L4_2 = A0_2.args
  L4_2 = L4_2.result_code
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_command_events
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1.execute_impl = L6_1
return L5_1

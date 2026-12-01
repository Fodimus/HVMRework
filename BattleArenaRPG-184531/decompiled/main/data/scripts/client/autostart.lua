local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2)
  local L1_2
  A0_2._need_update_guild_cache = nil
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2
  A0_2._need_update_guild_cache = nil
  A0_2._next_tick = nil
  A0_2._prev_guild_chest_souls = nil
  A0_2._prev_guild_boss_chest_souls = nil
end

L2_1.reset = L3_1

function L3_1(A0_2)
  local L1_2
  A0_2._next_tick = nil
end

L2_1.reset_tick = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.process_clanwar
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_guild_chest
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_guild_boss
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_festive_event
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_hike_event
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_boss
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_newbie_offer
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_artifact
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_weekly_hero
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_challenge
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_return_reward
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_season_battle
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_trophy_road
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_high_hero_packs
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_hero_event
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_beginner_action
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_tournament
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_skin_packs
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_daily_offer
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_spaceport
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_skin_artifact
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_repeat_legend_packs
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_daily_rewards
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_collection
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_choose_side
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_money_box
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_money_box_newbie
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_platform
  L3_2 = L3_2(L4_2)
  if L3_2 == "winrt" then
    L4_2 = A0_2
    L3_2 = A0_2.process_event_cache_win
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.process_event_cache
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_cyber
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_treasure
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_rewards_road
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_rewards_path
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_fortune
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_team_offer
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_equality_arena
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_titans
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_vip_tree
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_valor_tree
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_titans_story
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_calendar_event
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_legend_hero_offer
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_tree_days_offer
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_event
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = "titans_arena"
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_titans_arena_daily
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_twiste_choose
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_event
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = "bingo_titans"
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_event
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = "depths_chaos"
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_depths_chaos_quests
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_event
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = "week_of_gifts"
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_event
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = "soulstone_sale"
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L2_1.process_tick = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._next_tick
  if L3_2 then
    L3_2 = A0_2._next_tick
    if not (L2_2 >= L3_2) then
      goto lbl_19
    end
  end
  A0_2._next_tick = nil
  L4_2 = A0_2
  L3_2 = A0_2.process_tick
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2._next_tick
  if not L3_2 then
    L3_2 = L2_2 + 60
    A0_2._next_tick = L3_2
  end
  ::lbl_19::
end

L2_1.process = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.find
  L5_2 = "user/team/level"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = A2_2
    L3_2 = A2_2.find
    L5_2 = "bonus_cards/garanted_boss"
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L4_2 = A2_2
      L3_2 = A2_2.find
      L5_2 = "user/tutorial/intro"
      L3_2 = L3_2(L4_2, L5_2)
      if not L3_2 then
        goto lbl_17
      end
    end
  end
  A0_2._next_tick = nil
  ::lbl_17::
  L4_2 = A2_2
  L3_2 = A2_2.find
  L5_2 = "user/stats/stages_complete=1"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    A0_2._next_tick = nil
  end
end

L2_1.process_cmd_result = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A0_2._next_tick
    if L2_2 then
      L2_2 = A0_2._next_tick
      if not (A1_2 < L2_2) then
        goto lbl_15
      end
    end
    A0_2._next_tick = A1_2
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = "update next tick to"
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  ::lbl_15::
end

L2_1.schedule_tick = L3_1
L3_1 = "[guild_chest]"
L4_1 = "[guild_boss]"

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.active
  if L3_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = A2_2
    L5_2 = "schedule to end"
    L6_2 = A1_2.end_at
    L3_2(L4_2, L5_2, L6_2)
    L4_2 = A0_2
    L3_2 = A0_2.schedule_tick
    L5_2 = A1_2.end_at
    L3_2(L4_2, L5_2)
  else
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = A2_2
    L5_2 = "schedule to start"
    L6_2 = A1_2.start_at
    L3_2(L4_2, L5_2, L6_2)
    L4_2 = A0_2
    L3_2 = A0_2.schedule_tick
    L5_2 = A1_2.start_at
    L3_2(L4_2, L5_2)
  end
end

L2_1.schedule_action = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.guild
  L5_2 = L3_2
  L4_2 = L3_2.is_joined
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A1_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.guild_chest
  L6_2 = A1_2
  L5_2 = A1_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2.model
  L6_2 = L6_2.actions
  L7_2 = L6_2
  L6_2 = L6_2.get
  L8_2 = "guild_chest"
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L3_2
  L7_2 = L3_2.waiting_guild_info
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.schedule_tick
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
    return
  end
  L8_2 = L3_2
  L7_2 = L3_2.waiting_guild_info_update
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.schedule_tick
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
    return
  end
  L8_2 = L3_2
  L7_2 = L3_2.get_cached_info
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.schedule_tick
    L10_2 = L5_2
    L8_2(L9_2, L10_2)
    return
  end
  L9_2 = L4_2
  L8_2 = L4_2.get_active_action_id
  L10_2 = L5_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L7_2.created_at
  if L9_2 then
    L9_2 = L7_2.created_at
    if not (L8_2 < L9_2) then
      goto lbl_61
    end
  end
  L9_2 = log
  L9_2 = L9_2.info
  L10_2 = L3_1
  L11_2 = "guild created after action start"
  L9_2(L10_2, L11_2)
  L10_2 = A0_2
  L9_2 = A0_2.schedule_action
  L11_2 = L6_2
  L12_2 = L3_1
  L9_2(L10_2, L11_2, L12_2)
  do return end
  ::lbl_61::
  L10_2 = L4_2
  L9_2 = L4_2.need_start
  L11_2 = L5_2
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L9_2 = L1_1.start_guild_chest
    L10_2 = {}
    L10_2.action_id = L8_2
    L10_2.action = "guild_chest"
    L9_2 = L9_2(L10_2)
    L11_2 = A1_2
    L10_2 = A1_2.execute
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L10_2 = log
      L10_2 = L10_2.info
      L11_2 = L3_1
      L12_2 = "guild chest started"
      L10_2(L11_2, L12_2)
      L10_2 = A0_2._need_update_guild_cache
      if not L10_2 then
        A0_2._need_update_guild_cache = true
        L11_2 = L3_2
        L10_2 = L3_2.update_guild_cache
        L10_2(L11_2)
      end
    else
      L10_2 = log
      L10_2 = L10_2.error
      L11_2 = L3_1
      L12_2 = "failed start guild chest"
      L10_2(L11_2, L12_2)
    end
    L11_2 = A0_2
    L10_2 = A0_2.schedule_action
    L12_2 = L6_2
    L13_2 = L3_1
    L10_2(L11_2, L12_2, L13_2)
    return
  end
  L9_2 = L7_2.guild_chest_souls
  if not L9_2 then
    L9_2 = 0
  end
  L10_2 = L7_2.guild_chest_action_id
  if L10_2 ~= L8_2 then
    L10_2 = log
    L10_2 = L10_2.info
    L11_2 = L3_1
    L12_2 = "old result"
    L10_2(L11_2, L12_2)
    L11_2 = A0_2
    L10_2 = A0_2.schedule_action
    L12_2 = L6_2
    L13_2 = L3_1
    L10_2(L11_2, L12_2, L13_2)
    return
  end
  L11_2 = L4_2
  L10_2 = L4_2.need_stop
  L12_2 = L5_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  if L10_2 then
    L10_2 = A0_2._need_update_guild_cache
    if not L10_2 then
      L10_2 = log
      L10_2 = L10_2.info
      L11_2 = L3_1
      L12_2 = "start update guild info"
      L10_2(L11_2, L12_2)
      A0_2._need_update_guild_cache = true
      L11_2 = L3_2
      L10_2 = L3_2.update_guild_cache
      L10_2(L11_2)
      L11_2 = A0_2
      L10_2 = A0_2.schedule_tick
      L12_2 = L5_2
      L10_2(L11_2, L12_2)
      return
    end
    L10_2 = L1_1.stop_guild_chest
    L11_2 = {}
    L11_2.action_id = L8_2
    L11_2.souls = L9_2
    L11_2.action = "guild_chest"
    L10_2 = L10_2(L11_2)
    L12_2 = A1_2
    L11_2 = A1_2.execute
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2 = log
      L11_2 = L11_2.info
      L12_2 = L3_1
      L13_2 = "guild chest stopped"
      L11_2(L12_2, L13_2)
    else
      L11_2 = log
      L11_2 = L11_2.error
      L12_2 = L3_1
      L13_2 = "failed stop guild chest"
      L11_2(L12_2, L13_2)
    end
    A0_2._need_update_guild_cache = nil
  end
  A0_2._prev_guild_chest_souls = L9_2
  L11_2 = A0_2
  L10_2 = A0_2.schedule_action
  L12_2 = L6_2
  L13_2 = L3_1
  L10_2(L11_2, L12_2, L13_2)
end

L2_1.process_guild_chest = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.guild
  L5_2 = L3_2
  L4_2 = L3_2.is_joined
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = L3_2
  L4_2 = L3_2.waiting_guild_info
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
    return
  end
  L5_2 = L3_2
  L4_2 = L3_2.waiting_guild_info_update
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
    return
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_cached_info
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = A2_2
    L5_2(L6_2, L7_2)
    return
  end
  L5_2 = A1_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.guild_boss
  L7_2 = A1_2
  L6_2 = A1_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2.model
  L7_2 = L7_2.actions
  L8_2 = L7_2
  L7_2 = L7_2.get
  L9_2 = "guild_boss"
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = L5_2
  L8_2 = L5_2.get_active_action_id
  L10_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L5_2
  L9_2 = L5_2.need_start
  L11_2 = L6_2
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L9_2 = L1_1.start_guild_chest
    L10_2 = {}
    L10_2.action_id = L8_2
    L10_2.action = "guild_boss"
    L9_2 = L9_2(L10_2)
    L11_2 = A1_2
    L10_2 = A1_2.execute
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L10_2 = log
      L10_2 = L10_2.info
      L11_2 = L4_1
      L12_2 = "guild boss started"
      L10_2(L11_2, L12_2)
      L10_2 = A0_2._need_update_guild_cache
      if not L10_2 then
        A0_2._need_update_guild_cache = true
        L11_2 = L3_2
        L10_2 = L3_2.update_guild_cache
        L10_2(L11_2)
      end
    else
      L10_2 = log
      L10_2 = L10_2.error
      L11_2 = L4_1
      L12_2 = "failed start guild boss"
      L10_2(L11_2, L12_2)
    end
    L11_2 = A0_2
    L10_2 = A0_2.schedule_action
    L12_2 = L7_2
    L13_2 = L4_1
    L10_2(L11_2, L12_2, L13_2)
    return
  end
  L9_2 = L4_2.guild_boss_souls
  if not L9_2 then
    L9_2 = 0
  end
  L11_2 = L5_2
  L10_2 = L5_2.need_stop
  L12_2 = L6_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  if L10_2 then
    L10_2 = A0_2._need_update_guild_cache
    if not L10_2 then
      L10_2 = log
      L10_2 = L10_2.info
      L11_2 = L4_1
      L12_2 = "start update guild info"
      L10_2(L11_2, L12_2)
      A0_2._need_update_guild_cache = true
      L11_2 = L3_2
      L10_2 = L3_2.update_guild_cache
      L10_2(L11_2)
      L11_2 = A0_2
      L10_2 = A0_2.schedule_tick
      L12_2 = L6_2
      L10_2(L11_2, L12_2)
      return
    end
    L10_2 = L1_1.stop_guild_chest
    L11_2 = {}
    L11_2.action_id = L8_2
    L11_2.souls = L9_2
    L11_2.action = "guild_boss"
    L10_2 = L10_2(L11_2)
    L12_2 = A1_2
    L11_2 = A1_2.execute
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2 = log
      L11_2 = L11_2.info
      L12_2 = L4_1
      L13_2 = "guild boss stopped"
      L11_2(L12_2, L13_2)
    else
      L11_2 = log
      L11_2 = L11_2.error
      L12_2 = L4_1
      L13_2 = "failed stop guild boss"
      L11_2(L12_2, L13_2)
    end
    A0_2._need_update_guild_cache = nil
  end
  A0_2._prev_guild_boss_chest_souls = L9_2
  L11_2 = A0_2
  L10_2 = A0_2.schedule_action
  L12_2 = L7_2
  L13_2 = L4_1
  L10_2(L11_2, L12_2, L13_2)
end

L2_1.process_guild_boss = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A2_2.guild_chest_souls
  L4_2 = A0_2._prev_guild_chest_souls
  if L3_2 == L4_2 then
    L3_2 = A2_2.guild_boss_souls
    L4_2 = A0_2._prev_guild_boss_chest_souls
    if L3_2 == L4_2 then
      goto lbl_17
    end
  end
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "wait guild souls infos"
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.schedule_tick
  L6_2 = A1_2
  L5_2 = A1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2)
  ::lbl_17::
end

L2_1.process_guild_info = L5_1
L5_1 = "[boss]"

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.bosses
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L1_1.start_boss
    L6_2 = {}
    L5_2 = L5_2(L6_2)
    L7_2 = A1_2
    L6_2 = A1_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = L5_1
      L8_2 = "boss started"
      L6_2(L7_2, L8_2)
    else
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = L5_1
      L8_2 = "failed start boss"
      L6_2(L7_2, L8_2)
    end
  else
    L5_2 = log
    L5_2 = L5_2.debug
    L6_2 = L5_1
    L7_2 = "not need start"
    L5_2(L6_2, L7_2)
  end
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.schedule_action
    L7_2 = L4_2
    L8_2 = L5_1
    L5_2(L6_2, L7_2, L8_2)
  end
end

L2_1.process_boss = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.newbie_offer
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L1_1.start_newbie_offer
    L4_2 = {}
    L3_2 = L3_2(L4_2)
    L5_2 = A1_2
    L4_2 = A1_2.execute
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "[newbie_offer]"
    if L4_2 then
      L7_2 = "action started"
      if L7_2 then
        goto lbl_24
      end
    end
    L7_2 = "failed start action"
    ::lbl_24::
    L5_2(L6_2, L7_2)
  else
    L3_2 = A1_2.model
    L3_2 = L3_2.actions
    L3_2 = L3_2.newbie_offer_alternate
    L4_2 = L3_2
    L3_2 = L3_2.need_start
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = L1_1.start_action
      L4_2 = {}
      L4_2.action = "newbie_offer_alternate"
      L3_2 = L3_2(L4_2)
      L5_2 = A1_2
      L4_2 = A1_2.execute
      L6_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = log
      L5_2 = L5_2.info
      L6_2 = "[newbie_offer_alternate]"
      if L4_2 then
        L7_2 = "action started"
        if L7_2 then
          goto lbl_50
        end
      end
      L7_2 = "failed start action"
      ::lbl_50::
      L5_2(L6_2, L7_2)
    else
      L3_2 = A1_2.model
      L3_2 = L3_2.actions
      L3_2 = L3_2.newbie_packs
      L4_2 = L3_2
      L3_2 = L3_2.need_start
      L5_2 = A2_2
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L3_2 = L1_1.start_action
        L4_2 = {}
        L4_2.action = "newbie_packs"
        L3_2 = L3_2(L4_2)
        L5_2 = A1_2
        L4_2 = A1_2.execute
        L6_2 = L3_2
        L4_2 = L4_2(L5_2, L6_2)
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "[newbie_packs]"
        if L4_2 then
          L7_2 = "action started"
          if L7_2 then
            goto lbl_76
          end
        end
        L7_2 = "failed start action"
        ::lbl_76::
        L5_2(L6_2, L7_2)
      end
    end
  end
end

L2_1.process_newbie_offer = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.tree_days_offer
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.need_start
  if L4_2 then
    L4_2 = L1_1.start_action
    L5_2 = {}
    L5_2.action = "tree_days_offer"
    L4_2 = L4_2(L5_2)
    L6_2 = A1_2
    L5_2 = A1_2.execute
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = log
      L5_2 = L5_2.info
      L6_2 = "[tree_days_offer]"
      L7_2 = "action started"
      L5_2(L6_2, L7_2)
    else
      L5_2 = log
      L5_2 = L5_2.error
      L6_2 = "[tree_days_offer]"
      L7_2 = "failed start action"
      L5_2(L6_2, L7_2)
    end
  end
end

L2_1.process_tree_days_offer = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.skin_packs
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L1_1.start_action
    L6_2 = {}
    L6_2.action = "skin_packs"
    L5_2 = L5_2(L6_2)
    L7_2 = A1_2
    L6_2 = A1_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "skin_packs"
      L8_2 = "action started"
      L6_2(L7_2, L8_2)
    else
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "skin_packs"
      L8_2 = "failed start action"
      L6_2(L7_2, L8_2)
    end
  end
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L2_1.process_skin_packs = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.offer_shop_daily_pack
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L1_1.start_action
    L6_2 = {}
    L6_2.action = "offer_shop_daily_pack"
    L5_2 = L5_2(L6_2)
    L7_2 = A1_2
    L6_2 = A1_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "offer_shop_daily_pack"
      L8_2 = "action started"
      L6_2(L7_2, L8_2)
    else
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "offer_shop_daily_pack"
      L8_2 = "failed start action"
      L6_2(L7_2, L8_2)
    end
  end
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L2_1.process_daily_offer = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.artifact
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L1_1.start_artifact_action
    L4_2 = {}
    L3_2 = L3_2(L4_2)
    L5_2 = A1_2
    L4_2 = A1_2.execute
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "[artifact]"
      L6_2 = "action started"
      L4_2(L5_2, L6_2)
    else
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "[artifact]"
      L6_2 = "failed start action"
      L4_2(L5_2, L6_2)
    end
  end
end

L2_1.process_artifact = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.high_hero_packs
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L1_1.start_action
    L6_2 = {}
    L6_2.action = "high_hero_packs"
    L5_2 = L5_2(L6_2)
    L7_2 = A1_2
    L6_2 = A1_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "high_hero_packs"
      L8_2 = "action started"
      L6_2(L7_2, L8_2)
    else
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "high_hero_packs"
      L8_2 = "failed start action"
      L6_2(L7_2, L8_2)
    end
  end
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L2_1.process_high_hero_packs = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = L3_2.end_at
    L6_2 = L6_2 + 1
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.need_complete
    if L4_2 then
      L4_2 = L3_2.need_collect_rewards
      if L4_2 then
        L4_2 = log
        L4_2 = L4_2.info
        L5_2 = "autostart"
        L6_2 = "hero_event"
        L7_2 = "wait collect rewards"
        L4_2(L5_2, L6_2, L7_2)
      else
        L4_2 = L1_1.complete_action
        L5_2 = {}
        L5_2.action = "hero_event"
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "hero_event"
          L8_2 = "complete"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "hero_event"
          L8_2 = "failed complete"
          L5_2(L6_2, L7_2, L8_2)
        end
      end
    else
      L4_2 = L3_2.need_start
      if L4_2 then
        L4_2 = L1_1.start_action
        L5_2 = {}
        L5_2.action = "hero_event"
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "hero_event"
          L8_2 = "start"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "hero_event"
          L8_2 = "failed start"
          L5_2(L6_2, L7_2, L8_2)
        end
        L6_2 = A0_2
        L5_2 = A0_2.schedule_tick
        L7_2 = L3_2.end_at
        L7_2 = L7_2 + 1
        L5_2(L6_2, L7_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.schedule_tick
        L6_2 = L3_2.start_at
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L2_1.process_hero_event = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.weekly_hero
  L4_2 = L3_2
  L3_2 = L3_2.is_enabled
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.weekly_hero
  L4_2 = L3_2
  L3_2 = L3_2.need_generate
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L1_1.generate_weekly_hero
    L4_2 = {}
    L3_2 = L3_2(L4_2)
    L5_2 = A1_2
    L4_2 = A1_2.execute
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "[weekly_hero]"
      L6_2 = "regenerated"
      L4_2(L5_2, L6_2)
    else
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "[weekly_hero]"
      L6_2 = "failed regenerate"
      L4_2(L5_2, L6_2)
    end
  else
    L4_2 = A0_2
    L3_2 = A0_2.schedule_tick
    L5_2 = A1_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.weekly_hero
    L6_2 = L5_2
    L5_2 = L5_2.next_generate_at
    L5_2, L6_2 = L5_2(L6_2)
    L3_2(L4_2, L5_2, L6_2)
  end
end

L2_1.process_weekly_hero = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.challenge
  L5_2 = L3_2
  L4_2 = L3_2.need_start
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = L1_1.start_challenge
    L5_2 = {}
    L4_2 = L4_2(L5_2)
    L6_2 = A1_2
    L5_2 = A1_2.execute
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = log
      L5_2 = L5_2.info
      L6_2 = "challenge"
      L7_2 = "action started"
      L5_2(L6_2, L7_2)
    else
      L5_2 = log
      L5_2 = L5_2.error
      L6_2 = "challenge"
      L7_2 = "failed start action"
      L5_2(L6_2, L7_2)
    end
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_next_start
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L2_1.process_challenge = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2
  L3_2 = A1_2.get_user_profile_data
  L5_2 = "return_reward"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.model
    L4_2 = L4_2.actions
    L4_2 = L4_2.return_reward
    L6_2 = L4_2
    L5_2 = L4_2.need_accept
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = L1_1.accept_action
      L6_2 = {}
      L6_2.action = "return_reward"
      L5_2 = L5_2(L6_2)
      L7_2 = A1_2
      L6_2 = A1_2.execute
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L6_2 = log
        L6_2 = L6_2.info
        L7_2 = "return_reward"
        L8_2 = "action started"
        L6_2(L7_2, L8_2)
        L7_2 = A1_2
        L6_2 = A1_2.set_user_profile_data
        L8_2 = "return_reward"
        L9_2 = nil
        L6_2(L7_2, L8_2, L9_2)
      else
        L6_2 = log
        L6_2 = L6_2.error
        L7_2 = "return_reward"
        L8_2 = "failed start action"
        L6_2(L7_2, L8_2)
      end
    end
  end
end

L2_1.process_return_reward = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.need_update_week
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L1_1.season_update_week
    L6_2 = {}
    L5_2 = L5_2(L6_2)
    L7_2 = A1_2
    L6_2 = A1_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "season_battle"
      L8_2 = "week changed"
      L6_2(L7_2, L8_2)
    else
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "season_battle"
      L8_2 = "failed to change week"
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.model
    L6_2 = L6_2.season_battle
    L7_2 = L6_2
    L6_2 = L6_2.need_update_week
    L8_2 = A2_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L4_2 = L7_2
    L3_2 = L6_2
  end
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L2_1.process_season_battle = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.model
  L3_2 = L3_2.trophy_road
  L4_2 = L3_2
  L3_2 = L3_2.get_current
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.model
  L4_2 = L4_2.trophy_road
  L5_2 = L4_2
  L4_2 = L4_2.need_start
  L6_2 = A2_2
  L7_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = log
    L6_2 = L6_2.info
    L7_2 = "trophy_road:need_start"
    L8_2 = A2_2
    L6_2(L7_2, L8_2)
    L6_2 = L1_1.trophy_road_start
    L7_2 = {}
    L7_2.season_id = L3_2
    L6_2 = L6_2(L7_2)
    L8_2 = A1_2
    L7_2 = A1_2.execute
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = log
      L7_2 = L7_2.info
      L8_2 = "trophy_road"
      L9_2 = "started"
      L7_2(L8_2, L9_2)
    else
      L7_2 = log
      L7_2 = L7_2.error
      L8_2 = "trophy_road"
      L9_2 = "failed to start"
      L7_2(L8_2, L9_2)
    end
    L7_2 = A1_2.model
    L7_2 = L7_2.trophy_road
    L8_2 = L7_2
    L7_2 = L7_2.need_start
    L9_2 = A2_2
    L10_2 = L3_2
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
    L5_2 = L8_2
    L4_2 = L7_2
  end
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.schedule_tick
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

L2_1.process_trophy_road = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.first_donate_bonus
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = L1_1.start_first_donate_bonus_action
    L4_2 = {}
    L3_2 = L3_2(L4_2)
    L5_2 = A1_2
    L4_2 = A1_2.execute
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "[first_donate_bonus]"
      L6_2 = "action started"
      L4_2(L5_2, L6_2)
    else
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "[first_donate_bonus]"
      L6_2 = "failed start action"
      L4_2(L5_2, L6_2)
    end
  end
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.beginner_booster
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = L1_1.accept_action
    L4_2 = {}
    L4_2.action = "beginner_booster"
    L3_2 = L3_2(L4_2)
    L5_2 = A1_2
    L4_2 = A1_2.execute
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "[beginner_booster]"
      L6_2 = "action started"
      L4_2(L5_2, L6_2)
    else
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "[beginner_booster]"
      L6_2 = "failed start action"
      L4_2(L5_2, L6_2)
    end
  end
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.best_team
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = L1_1.accept_action
    L4_2 = {}
    L4_2.action = "best_team"
    L3_2 = L3_2(L4_2)
    L5_2 = A1_2
    L4_2 = A1_2.execute
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "[best_team]"
      L6_2 = "action started"
      L4_2(L5_2, L6_2)
    else
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "[best_team]"
      L6_2 = "failed start action"
      L4_2(L5_2, L6_2)
    end
  end
end

L2_1.process_beginner_action = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.tournament
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.end_at
    if L4_2 then
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    end
  else
    L4_2 = A1_2.tournament
    L6_2 = L4_2
    L5_2 = L4_2.is_requested
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = log
      L5_2 = L5_2.info
      L6_2 = "[tournament] tournament requested after season complete"
      L5_2(L6_2)
      L6_2 = L4_2
      L5_2 = L4_2.check_status
      L5_2(L6_2)
    end
  end
end

L2_1.process_tournament = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.collection
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = L3_2.end_at
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.need_complete
    if L4_2 then
      L4_2 = L1_1.collection_complete_action
      L5_2 = {}
      L4_2 = L4_2(L5_2)
      L6_2 = A1_2
      L5_2 = A1_2.execute
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "autostart"
        L7_2 = "collection"
        L8_2 = "complete"
        L5_2(L6_2, L7_2, L8_2)
      else
        L5_2 = log
        L5_2 = L5_2.error
        L6_2 = "autostart"
        L7_2 = "collection"
        L8_2 = "failed complete"
        L5_2(L6_2, L7_2, L8_2)
      end
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L3_2.start_at
      L5_2(L6_2, L7_2)
    else
      L4_2 = L3_2.need_start
      if L4_2 then
        L4_2 = L1_1.collection_start_action
        L5_2 = {}
        L6_2 = L3_2.current_season
        L6_2 = L6_2.id
        L5_2.season = L6_2
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "collection"
          L8_2 = "start"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "collection"
          L8_2 = "failed start"
          L5_2(L6_2, L7_2, L8_2)
        end
        L6_2 = A0_2
        L5_2 = A0_2.schedule_tick
        L7_2 = L3_2.end_at
        L5_2(L6_2, L7_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.schedule_tick
        L6_2 = L3_2.start_at
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L2_1.process_collection = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.vip_tree
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = L3_2.end_at
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.need_complete
    if L4_2 then
      L4_2 = L1_1.vip_tree_complete
      L5_2 = {}
      L4_2 = L4_2(L5_2)
      L6_2 = A1_2
      L5_2 = A1_2.execute
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "autostart"
        L7_2 = "vip_tree"
        L8_2 = "complete"
        L5_2(L6_2, L7_2, L8_2)
      else
        L5_2 = log
        L5_2 = L5_2.error
        L6_2 = "autostart"
        L7_2 = "vip_tree"
        L8_2 = "failed complete"
        L5_2(L6_2, L7_2, L8_2)
      end
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L3_2.next_start
      L5_2(L6_2, L7_2)
    else
      L4_2 = L3_2.need_start
      if L4_2 then
        L4_2 = L1_1.start_action
        L5_2 = {}
        L6_2 = L3_2.name
        L5_2.action = L6_2
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "vip_tree"
          L8_2 = "start"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "vip_tree"
          L8_2 = "failed start"
          L5_2(L6_2, L7_2, L8_2)
        end
        L6_2 = A0_2
        L5_2 = A0_2.schedule_tick
        L7_2 = L3_2.end_at
        L5_2(L6_2, L7_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.schedule_tick
        L6_2 = L3_2.next_start
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L2_1.process_vip_tree = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.valor_tree
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = L3_2.end_at
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.need_complete
    if L4_2 then
      L4_2 = L1_1.valor_tree_complete
      L5_2 = {}
      L4_2 = L4_2(L5_2)
      L6_2 = A1_2
      L5_2 = A1_2.execute
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "autostart"
        L7_2 = "valor_tree"
        L8_2 = "complete"
        L5_2(L6_2, L7_2, L8_2)
      else
        L5_2 = log
        L5_2 = L5_2.error
        L6_2 = "autostart"
        L7_2 = "valor_tree"
        L8_2 = "failed complete"
        L5_2(L6_2, L7_2, L8_2)
      end
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L3_2.next_start
      L5_2(L6_2, L7_2)
    else
      L4_2 = L3_2.need_start
      if L4_2 then
        L4_2 = L1_1.start_action
        L5_2 = {}
        L6_2 = L3_2.name
        L5_2.action = L6_2
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "valor_tree"
          L8_2 = "start"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "valor_tree"
          L8_2 = "failed start"
          L5_2(L6_2, L7_2, L8_2)
        end
        L6_2 = A0_2
        L5_2 = A0_2.schedule_tick
        L7_2 = L3_2.end_at
        L5_2(L6_2, L7_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.schedule_tick
        L6_2 = L3_2.next_start
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L2_1.process_valor_tree = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.check_area_unlock
  L5_2 = "spaceport"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A1_2.model
    L3_2 = L3_2.user
    L3_2 = L3_2.spaceport
    L5_2 = L3_2
    L4_2 = L3_2.need_perks_reset
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "autostart"
    L7_2 = "spaceport"
    L8_2 = "need_reset reset perk = "
    L9_2 = L4_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    if L4_2 then
      L5_2 = L1_1.reset_cooldown
      L6_2 = {}
      L6_2.type = "reset_perk"
      L6_2.category = "spaceport"
      L5_2 = L5_2(L6_2)
      L7_2 = A1_2
      L6_2 = A1_2.execute
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L6_2 = log
        L6_2 = L6_2.info
        L7_2 = "autostart"
        L8_2 = "spaceport"
        L9_2 = "reset perk"
        L6_2(L7_2, L8_2, L9_2)
      else
        L6_2 = log
        L6_2 = L6_2.error
        L7_2 = "autostart"
        L8_2 = "spaceport"
        L9_2 = "failed reset perk"
        L6_2(L7_2, L8_2, L9_2)
      end
    end
    L6_2 = L3_2
    L5_2 = L3_2.get_perks_time
    L7_2 = A1_2
    L8_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L7_2 = A0_2
      L6_2 = A0_2.schedule_tick
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
end

L2_1.process_spaceport = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.skin_artifact
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L1_1.start_skin_artifact_action
    L4_2 = {}
    L3_2 = L3_2(L4_2)
    L5_2 = A1_2
    L4_2 = A1_2.execute
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "[skin_artifact]"
      L6_2 = "action started"
      L4_2(L5_2, L6_2)
    else
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "[skin_artifact]"
      L6_2 = "failed start action"
      L4_2(L5_2, L6_2)
    end
  end
end

L2_1.process_skin_artifact = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.repeat_legend_packs
  L5_2 = L3_2
  L4_2 = L3_2.need_accept
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = L1_1.accept_action
    L5_2 = {}
    L5_2.action = "repeat_legend_packs"
    L4_2 = L4_2(L5_2)
    L6_2 = A1_2
    L5_2 = A1_2.execute
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = log
      L5_2 = L5_2.info
      L6_2 = "[repeat_legend_packs]"
      L7_2 = "action started"
      L5_2(L6_2, L7_2)
    else
      L5_2 = log
      L5_2 = L5_2.error
      L6_2 = "[repeat_legend_packs]"
      L7_2 = "failed start action"
      L5_2(L6_2, L7_2)
    end
  else
    L5_2 = L3_2
    L4_2 = L3_2.find_next_action
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    end
  end
end

L2_1.process_repeat_legend_packs = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.daily_inbox_rewards
  L5_2 = L3_2
  L4_2 = L3_2.need_accept
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = L1_1.accept_action
    L5_2 = {}
    L5_2.action = "daily_inbox_rewards"
    L4_2 = L4_2(L5_2)
    L6_2 = A1_2
    L5_2 = A1_2.execute
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = log
      L5_2 = L5_2.info
      L6_2 = "[daily_inbox_rewards]"
      L7_2 = "action started"
      L5_2(L6_2, L7_2)
    else
      L5_2 = log
      L5_2 = L5_2.error
      L6_2 = "[daily_inbox_rewards]"
      L7_2 = "failed start action"
      L5_2(L6_2, L7_2)
    end
  else
    L5_2 = L3_2
    L4_2 = L3_2.find_next_mail
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 then
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    end
  end
end

L2_1.process_daily_rewards = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.choose_side
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L1_1.accept_action
    L4_2 = {}
    L4_2.action = "choose_side"
    L3_2 = L3_2(L4_2)
    L5_2 = A1_2
    L4_2 = A1_2.execute
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "[choose_side]"
      L6_2 = "action started"
      L4_2(L5_2, L6_2)
    else
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "[choose_side]"
      L6_2 = "failed start action"
      L4_2(L5_2, L6_2)
    end
  end
end

L2_1.process_choose_side = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.money_box
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L1_1.start_action
    L6_2 = {}
    L6_2.action = "money_box"
    L5_2 = L5_2(L6_2)
    L7_2 = A1_2
    L6_2 = A1_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "[money_box]"
      L8_2 = "action started"
      L6_2(L7_2, L8_2)
    else
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "[money_box]"
      L8_2 = "failed start action"
      L6_2(L7_2, L8_2)
    end
  else
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = A1_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.stone_box
  L6_2 = L5_2
  L5_2 = L5_2.need_start
  L7_2 = A2_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L4_2 = L6_2
  L3_2 = L5_2
  if L3_2 then
    L5_2 = L1_1.start_action
    L6_2 = {}
    L6_2.action = "stone_box"
    L5_2 = L5_2(L6_2)
    L7_2 = A1_2
    L6_2 = A1_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "[stone_box]"
      L8_2 = "action started"
      L6_2(L7_2, L8_2)
    else
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "[stone_box]"
      L8_2 = "failed start action"
      L6_2(L7_2, L8_2)
    end
  else
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L2_1.process_money_box = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.money_box_newbie
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L4_2 = L1_1.start_action
    L5_2 = {}
    L5_2.action = "money_box_newbie"
    L4_2 = L4_2(L5_2)
    L6_2 = A1_2
    L5_2 = A1_2.execute
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = log
      L5_2 = L5_2.info
      L6_2 = "[money_box_newbie]"
      L7_2 = "action started"
      L5_2(L6_2, L7_2)
    else
      L5_2 = log
      L5_2 = L5_2.error
      L6_2 = "[money_box_newbie]"
      L7_2 = "failed start action"
      L5_2(L6_2, L7_2)
    end
  end
end

L2_1.process_money_box_newbie = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.event_cache
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L1_1.start_action
    L6_2 = {}
    L6_2.action = "event_cache"
    L5_2 = L5_2(L6_2)
    L7_2 = A1_2
    L6_2 = A1_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "event_cache"
      L8_2 = "action started"
      L6_2(L7_2, L8_2)
      L7_2 = A1_2
      L6_2 = A1_2.set_user_profile_data
      L8_2 = "event_cache_choose"
      L9_2 = {}
      L6_2(L7_2, L8_2, L9_2)
    else
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "event_cache"
      L8_2 = "failed start action"
      L6_2(L7_2, L8_2)
    end
  else
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L2_1.process_event_cache = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.cyber
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = L3_2.end_at
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.need_complete
    if L4_2 then
      L4_2 = L1_1.complete_action
      L5_2 = {}
      L5_2.action = "cyber"
      L4_2 = L4_2(L5_2)
      L6_2 = A1_2
      L5_2 = A1_2.execute
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "autostart"
        L7_2 = "cyber"
        L8_2 = "complete"
        L5_2(L6_2, L7_2, L8_2)
      else
        L5_2 = log
        L5_2 = L5_2.error
        L6_2 = "autostart"
        L7_2 = "cyber"
        L8_2 = "failed complete"
        L5_2(L6_2, L7_2, L8_2)
      end
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L3_2.start_at
      L5_2(L6_2, L7_2)
    else
      L4_2 = L3_2.need_start
      if L4_2 then
        L4_2 = L1_1.start_action
        L5_2 = {}
        L5_2.action = "cyber"
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "cyber"
          L8_2 = "start"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "cyber"
          L8_2 = "failed start"
          L5_2(L6_2, L7_2, L8_2)
        end
        L6_2 = A0_2
        L5_2 = A0_2.schedule_tick
        L7_2 = L3_2.end_at
        L5_2(L6_2, L7_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.schedule_tick
        L6_2 = L3_2.start_at
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L2_1.process_cyber = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.treasure
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = L3_2.end_at
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.need_complete
    if L4_2 then
      L4_2 = L1_1.complete_action
      L5_2 = {}
      L5_2.action = "treasure"
      L4_2 = L4_2(L5_2)
      L6_2 = A1_2
      L5_2 = A1_2.execute
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "autostart"
        L7_2 = "treasure"
        L8_2 = "complete"
        L5_2(L6_2, L7_2, L8_2)
      else
        L5_2 = log
        L5_2 = L5_2.error
        L6_2 = "autostart"
        L7_2 = "treasure"
        L8_2 = "failed complete"
        L5_2(L6_2, L7_2, L8_2)
      end
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L3_2.start_at
      L5_2(L6_2, L7_2)
    else
      L4_2 = L3_2.need_start
      if L4_2 then
        L4_2 = L1_1.start_action
        L5_2 = {}
        L5_2.action = "treasure"
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "treasure"
          L8_2 = "start"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "treasure"
          L8_2 = "failed start"
          L5_2(L6_2, L7_2, L8_2)
        end
        L6_2 = A0_2
        L5_2 = A0_2.schedule_tick
        L7_2 = L3_2.end_at
        L5_2(L6_2, L7_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.schedule_tick
        L6_2 = L3_2.start_at
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L2_1.process_treasure = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.rewards_road
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L1_1.start_action
    L6_2 = {}
    L6_2.action = "rewards_road"
    L5_2 = L5_2(L6_2)
    L7_2 = A1_2
    L6_2 = A1_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "rewards_road"
      L8_2 = "action started"
      L6_2(L7_2, L8_2)
    else
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "rewards_road"
      L8_2 = "failed start action"
      L6_2(L7_2, L8_2)
    end
  end
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L2_1.process_rewards_road = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.rewards_path
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L1_1.start_action
    L6_2 = {}
    L6_2.action = "rewards_path"
    L5_2 = L5_2(L6_2)
    L7_2 = A1_2
    L6_2 = A1_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "rewards_path"
      L8_2 = "action started"
      L6_2(L7_2, L8_2)
    else
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "rewards_path"
      L8_2 = "failed start action"
      L6_2(L7_2, L8_2)
    end
  end
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L2_1.process_rewards_path = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.fortune_action
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L1_1.start_action
    L6_2 = {}
    L6_2.action = "fortune_action"
    L5_2 = L5_2(L6_2)
    L7_2 = A1_2
    L6_2 = A1_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "fortune"
      L8_2 = "action started"
      L6_2(L7_2, L8_2)
    else
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "fortune"
      L8_2 = "failed start action"
      L6_2(L7_2, L8_2)
    end
  end
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L2_1.process_fortune = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.team_offer
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = L1_1.accept_action
    L4_2 = {}
    L4_2.action = "team_offer"
    L3_2 = L3_2(L4_2)
    L5_2 = A1_2
    L4_2 = A1_2.execute
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "[team_offer]"
      L6_2 = "action started"
      L4_2(L5_2, L6_2)
    else
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "[team_offer]"
      L6_2 = "failed start action"
      L4_2(L5_2, L6_2)
    end
  end
end

L2_1.process_team_offer = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.get_action_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = L3_2.end_at
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.need_complete
    if L4_2 then
      L4_2 = L1_1.complete_action
      L5_2 = {}
      L5_2.action = "clanwar"
      L4_2 = L4_2(L5_2)
      L6_2 = A1_2
      L5_2 = A1_2.execute
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "autostart"
        L7_2 = "clanwar"
        L8_2 = "complete"
        L5_2(L6_2, L7_2, L8_2)
      else
        L5_2 = log
        L5_2 = L5_2.error
        L6_2 = "autostart"
        L7_2 = "clanwar"
        L8_2 = "failed complete"
        L5_2(L6_2, L7_2, L8_2)
      end
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L3_2.start_at
      L5_2(L6_2, L7_2)
    else
      L4_2 = L3_2.need_start
      if L4_2 then
        L4_2 = L1_1.start_action
        L5_2 = {}
        L5_2.action = "clanwar"
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "clanwar"
          L8_2 = "start"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "clanwar"
          L8_2 = "failed start"
          L5_2(L6_2, L7_2, L8_2)
        end
        L6_2 = A0_2
        L5_2 = A0_2.schedule_tick
        L7_2 = L3_2.end_at
        L5_2(L6_2, L7_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.schedule_tick
        L6_2 = L3_2.start_at
        L4_2(L5_2, L6_2)
      end
    end
  end
  L4_2 = A1_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.military_missions
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2.end_at
    L5_2(L6_2, L7_2)
  else
    L5_2 = L4_2.need_complete
    if L5_2 then
      L5_2 = L4_2.need_collect_rewards
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "autostart"
        L7_2 = "military_missions"
        L8_2 = "wait collect rewards"
        L5_2(L6_2, L7_2, L8_2)
      else
        L5_2 = L1_1.complete_action
        L6_2 = {}
        L6_2.action = "military_missions"
        L5_2 = L5_2(L6_2)
        L7_2 = A1_2
        L6_2 = A1_2.execute
        L8_2 = L5_2
        L6_2 = L6_2(L7_2, L8_2)
        if L6_2 then
          L6_2 = log
          L6_2 = L6_2.info
          L7_2 = "autostart"
          L8_2 = "military_missions"
          L9_2 = "complete"
          L6_2(L7_2, L8_2, L9_2)
        else
          L6_2 = log
          L6_2 = L6_2.error
          L7_2 = "autostart"
          L8_2 = "military_missions"
          L9_2 = "failed complete"
          L6_2(L7_2, L8_2, L9_2)
        end
      end
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L4_2.start_at
      L5_2(L6_2, L7_2)
    else
      L5_2 = L4_2.need_start
      if L5_2 then
        L5_2 = L1_1.start_action
        L6_2 = {}
        L6_2.action = "military_missions"
        L5_2 = L5_2(L6_2)
        L7_2 = A1_2
        L6_2 = A1_2.execute
        L8_2 = L5_2
        L6_2 = L6_2(L7_2, L8_2)
        if L6_2 then
          L6_2 = log
          L6_2 = L6_2.info
          L7_2 = "autostart"
          L8_2 = "military_missions"
          L9_2 = "start"
          L6_2(L7_2, L8_2, L9_2)
        else
          L6_2 = log
          L6_2 = L6_2.error
          L7_2 = "autostart"
          L8_2 = "military_missions"
          L9_2 = "failed start"
          L6_2(L7_2, L8_2, L9_2)
        end
        L7_2 = A0_2
        L6_2 = A0_2.schedule_tick
        L8_2 = L4_2.end_at
        L6_2(L7_2, L8_2)
      else
        L6_2 = A0_2
        L5_2 = A0_2.schedule_tick
        L7_2 = L4_2.start_at
        L5_2(L6_2, L7_2)
      end
    end
  end
end

L2_1.process_clanwar = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.equality_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = L3_2.end_at
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.need_complete
    if L4_2 then
      L4_2 = L1_1.complete_action
      L5_2 = {}
      L5_2.action = "equality_arena"
      L4_2 = L4_2(L5_2)
      L6_2 = A1_2
      L5_2 = A1_2.execute
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "autostart"
        L7_2 = "equality_arena"
        L8_2 = "complete"
        L5_2(L6_2, L7_2, L8_2)
      else
        L5_2 = log
        L5_2 = L5_2.error
        L6_2 = "autostart"
        L7_2 = "equality_arena"
        L8_2 = "failed complete"
        L5_2(L6_2, L7_2, L8_2)
      end
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L3_2.start_at
      L5_2(L6_2, L7_2)
    else
      L4_2 = L3_2.need_start
      if L4_2 then
        L4_2 = L1_1.start_action
        L5_2 = {}
        L5_2.action = "equality_arena"
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "equality_arena"
          L8_2 = "start"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "equality_arena"
          L8_2 = "failed start"
          L5_2(L6_2, L7_2, L8_2)
        end
        L6_2 = A0_2
        L5_2 = A0_2.schedule_tick
        L7_2 = L3_2.end_at
        L5_2(L6_2, L7_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.schedule_tick
        L6_2 = L3_2.start_at
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L2_1.process_equality_arena = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.titans_pve
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = L3_2.end_at
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.need_complete
    if L4_2 then
      L4_2 = L1_1.complete_action
      L5_2 = {}
      L5_2.action = "titans_pve"
      L4_2 = L4_2(L5_2)
      L6_2 = A1_2
      L5_2 = A1_2.execute
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "autostart"
        L7_2 = "titans_pve"
        L8_2 = "complete"
        L5_2(L6_2, L7_2, L8_2)
      else
        L5_2 = log
        L5_2 = L5_2.error
        L6_2 = "autostart"
        L7_2 = "titans_pve"
        L8_2 = "failed complete"
        L5_2(L6_2, L7_2, L8_2)
      end
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L3_2.start_at
      L5_2(L6_2, L7_2)
    else
      L4_2 = L3_2.need_start
      if L4_2 then
        L4_2 = L1_1.start_action
        L5_2 = {}
        L5_2.action = "titans_pve"
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "titans_pve"
          L8_2 = "start"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "titans_pve"
          L8_2 = "failed start"
          L5_2(L6_2, L7_2, L8_2)
        end
        L6_2 = A0_2
        L5_2 = A0_2.schedule_tick
        L7_2 = L3_2.end_at
        L5_2(L6_2, L7_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.schedule_tick
        L6_2 = L3_2.start_at
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L2_1.process_titans = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.calendar_event
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = L3_2.end_at
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.need_complete
    if L4_2 then
      L4_2 = L1_1.complete_action
      L5_2 = {}
      L5_2.action = "calendar_event"
      L4_2 = L4_2(L5_2)
      L6_2 = A1_2
      L5_2 = A1_2.execute
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "autostart"
        L7_2 = "calendar_event"
        L8_2 = "complete"
        L5_2(L6_2, L7_2, L8_2)
      else
        L5_2 = log
        L5_2 = L5_2.error
        L6_2 = "autostart"
        L7_2 = "calendar_event"
        L8_2 = "failed complete"
        L5_2(L6_2, L7_2, L8_2)
      end
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L3_2.start_at
      L5_2(L6_2, L7_2)
    else
      L4_2 = L3_2.need_start
      if L4_2 then
        L4_2 = L1_1.start_action
        L5_2 = {}
        L5_2.action = "calendar_event"
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "calendar_event"
          L8_2 = "start"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "calendar_event"
          L8_2 = "failed start"
          L5_2(L6_2, L7_2, L8_2)
        end
        L6_2 = A0_2
        L5_2 = A0_2.schedule_tick
        L7_2 = L3_2.end_at
        L5_2(L6_2, L7_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.schedule_tick
        L6_2 = L3_2.start_at
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L2_1.process_calendar_event = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.titans_story
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = L3_2.end_at
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.need_complete
    if L4_2 then
      L4_2 = L3_2.need_collect_rewards
      if L4_2 then
        L4_2 = log
        L4_2 = L4_2.info
        L5_2 = "autostart"
        L6_2 = "titans_story"
        L7_2 = "wait collect rewards"
        L4_2(L5_2, L6_2, L7_2)
      else
        L4_2 = L1_1.complete_action
        L5_2 = {}
        L5_2.action = "titans_story"
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "titans_story"
          L8_2 = "complete"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "titans_story"
          L8_2 = "failed complete"
          L5_2(L6_2, L7_2, L8_2)
        end
      end
      L5_2 = A0_2
      L4_2 = A0_2.schedule_tick
      L6_2 = L3_2.start_at
      L4_2(L5_2, L6_2)
    else
      L4_2 = L3_2.need_start
      if L4_2 then
        L4_2 = L1_1.start_action
        L5_2 = {}
        L5_2.action = "titans_story"
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "titans_story"
          L8_2 = "start"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "titans_story"
          L8_2 = "failed start"
          L5_2(L6_2, L7_2, L8_2)
        end
        L6_2 = A0_2
        L5_2 = A0_2.schedule_tick
        L7_2 = L3_2.end_at
        L5_2(L6_2, L7_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.schedule_tick
        L6_2 = L3_2.start_at
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L2_1.process_titans_story = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.festive_event
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = L3_2.end_at
    L4_2(L5_2, L6_2)
    L4_2 = A1_2.model
    L4_2 = L4_2.festive_quests
    L6_2 = L4_2
    L5_2 = L4_2.need_reset
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = L1_1.festive_update_daily_quests
      L6_2 = {}
      L5_2 = L5_2(L6_2)
      L7_2 = A1_2
      L6_2 = A1_2.execute_drop
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L8_2 = L4_2
    L7_2 = L4_2.get_reset_time
    L7_2, L8_2 = L7_2(L8_2)
    L5_2(L6_2, L7_2, L8_2)
  else
    L4_2 = L3_2.need_complete
    if L4_2 then
      L4_2 = L3_2.need_collect_rewards
      if L4_2 then
        L4_2 = log
        L4_2 = L4_2.info
        L5_2 = "autostart"
        L6_2 = "festive_event"
        L7_2 = "wait collect rewards"
        L4_2(L5_2, L6_2, L7_2)
      else
        L4_2 = L1_1.complete_action
        L5_2 = {}
        L5_2.action = "festive_event"
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "festive_event"
          L8_2 = "complete"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "festive_event"
          L8_2 = "failed complete"
          L5_2(L6_2, L7_2, L8_2)
        end
      end
      L5_2 = A0_2
      L4_2 = A0_2.schedule_tick
      L6_2 = L3_2.start_at
      L4_2(L5_2, L6_2)
    else
      L4_2 = L3_2.need_start
      if L4_2 then
        L4_2 = L1_1.start_action
        L5_2 = {}
        L5_2.action = "festive_event"
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "festive_event"
          L8_2 = "start"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "festive_event"
          L8_2 = "failed start"
          L5_2(L6_2, L7_2, L8_2)
        end
        L6_2 = A0_2
        L5_2 = A0_2.schedule_tick
        L7_2 = L3_2.end_at
        L5_2(L6_2, L7_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.schedule_tick
        L6_2 = L3_2.start_at
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L2_1.process_festive_event = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hike_event
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = L3_2.end_at
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.need_complete
    if L4_2 then
      L4_2 = L1_1.complete_action
      L5_2 = {}
      L5_2.action = "hike_event"
      L4_2 = L4_2(L5_2)
      L6_2 = A1_2
      L5_2 = A1_2.execute
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "autostart"
        L7_2 = "hike_event"
        L8_2 = "complete"
        L5_2(L6_2, L7_2, L8_2)
      else
        L5_2 = log
        L5_2 = L5_2.error
        L6_2 = "autostart"
        L7_2 = "hike_event"
        L8_2 = "failed complete"
        L5_2(L6_2, L7_2, L8_2)
      end
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L3_2.start_at
      L5_2(L6_2, L7_2)
    else
      L4_2 = L3_2.need_start
      if L4_2 then
        L4_2 = L1_1.start_action
        L5_2 = {}
        L5_2.action = "hike_event"
        L4_2 = L4_2(L5_2)
        L6_2 = A1_2
        L5_2 = A1_2.execute
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.info
          L6_2 = "autostart"
          L7_2 = "hike_event"
          L8_2 = "start"
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = "autostart"
          L7_2 = "hike_event"
          L8_2 = "failed start"
          L5_2(L6_2, L7_2, L8_2)
        end
        L6_2 = A0_2
        L5_2 = A0_2.schedule_tick
        L7_2 = L3_2.end_at
        L5_2(L6_2, L7_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.schedule_tick
        L6_2 = L3_2.start_at
        L4_2(L5_2, L6_2)
      end
    end
  end
end

L2_1.process_hike_event = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.legend_hero_offer
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.schedule_tick
    L6_2 = L3_2.end_at
    L4_2(L5_2, L6_2)
  else
    L4_2 = L3_2.need_start
    if L4_2 then
      L4_2 = L1_1.start_action
      L5_2 = {}
      L5_2.action = "legend_hero_offer"
      L4_2 = L4_2(L5_2)
      L6_2 = A1_2
      L5_2 = A1_2.execute
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "[legend_hero_offer]"
        L7_2 = "action started"
        L5_2(L6_2, L7_2)
      else
        L5_2 = log
        L5_2 = L5_2.error
        L6_2 = "[legend_hero_offer]"
        L7_2 = "failed start action"
        L5_2(L6_2, L7_2)
      end
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L3_2.end_at
      L5_2(L6_2, L7_2)
    end
  end
end

L2_1.process_legend_hero_offer = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.titans_arena
  L5_2 = L3_2
  L4_2 = L3_2.is_active
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.daily_reward_is_ready
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = L1_1.titans_arena_take_reward
      L5_2 = {}
      L5_2.type = "daily"
      L5_2.reward_id = nil
      L4_2 = L4_2(L5_2)
      L6_2 = A1_2
      L5_2 = A1_2.execute
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "autostart send titans_arena_daily"
        L5_2(L6_2)
      else
        L5_2 = log
        L5_2 = L5_2.error
        L6_2 = "autostart titans_arena_daily failed send"
        L5_2(L6_2)
      end
    end
    L5_2 = L3_2
    L4_2 = L3_2.get_daily_update
    L4_2 = L4_2(L5_2)
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L2_1.process_titans_arena_daily = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.twiste_choose
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L1_1.start_action
    L6_2 = {}
    L6_2.action = "twiste_choose"
    L5_2 = L5_2(L6_2)
    L7_2 = A1_2
    L6_2 = A1_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "twiste_choose"
      L8_2 = "action started"
      L6_2(L7_2, L8_2)
    else
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "twiste_choose"
      L8_2 = "failed start action"
      L6_2(L7_2, L8_2)
    end
  else
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L2_1.process_twiste_choose = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.is_active
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = A1_2.model
  L3_2 = L3_2.depths_chaos_quests
  L5_2 = L3_2
  L4_2 = L3_2.need_reset
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.execute
    L6_2 = L1_1.depths_chaos_update_daily_quests
    L7_2 = {}
    L6_2, L7_2 = L6_2(L7_2)
    L4_2(L5_2, L6_2, L7_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.schedule_tick
  L7_2 = L3_2
  L6_2 = L3_2.get_reset_time
  L6_2, L7_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2)
end

L2_1.process_depths_chaos_quests = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2[A3_2]
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2.end_at
    L5_2(L6_2, L7_2)
  else
    L5_2 = L4_2.need_complete
    if L5_2 then
      L5_2 = L4_2.need_collect_rewards
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "autostart"
        L7_2 = A3_2
        L8_2 = "wait collect rewards"
        L5_2(L6_2, L7_2, L8_2)
      else
        L5_2 = L1_1.complete_action
        L6_2 = {}
        L6_2.action = A3_2
        L5_2 = L5_2(L6_2)
        L7_2 = A1_2
        L6_2 = A1_2.execute
        L8_2 = L5_2
        L6_2 = L6_2(L7_2, L8_2)
        if L6_2 then
          L6_2 = log
          L6_2 = L6_2.info
          L7_2 = "autostart"
          L8_2 = A3_2
          L9_2 = "complete"
          L6_2(L7_2, L8_2, L9_2)
        else
          L6_2 = log
          L6_2 = L6_2.error
          L7_2 = "autostart"
          L8_2 = A3_2
          L9_2 = "failed complete"
          L6_2(L7_2, L8_2, L9_2)
        end
      end
      L6_2 = A0_2
      L5_2 = A0_2.schedule_tick
      L7_2 = L4_2.start_at
      L5_2(L6_2, L7_2)
    else
      L5_2 = L4_2.need_start
      if L5_2 then
        L5_2 = L1_1.start_action
        L6_2 = {}
        L6_2.action = A3_2
        L5_2 = L5_2(L6_2)
        L7_2 = A1_2
        L6_2 = A1_2.execute
        L8_2 = L5_2
        L6_2 = L6_2(L7_2, L8_2)
        if L6_2 then
          L6_2 = log
          L6_2 = L6_2.info
          L7_2 = "autostart"
          L8_2 = A3_2
          L9_2 = "start"
          L6_2(L7_2, L8_2, L9_2)
        else
          L6_2 = log
          L6_2 = L6_2.error
          L7_2 = "autostart"
          L8_2 = A3_2
          L9_2 = "failed start"
          L6_2(L7_2, L8_2, L9_2)
        end
        L7_2 = A0_2
        L6_2 = A0_2.schedule_tick
        L8_2 = L4_2.end_at
        L6_2(L7_2, L8_2)
      else
        L6_2 = A0_2
        L5_2 = A0_2.schedule_tick
        L7_2 = L4_2.start_at
        L5_2(L6_2, L7_2)
      end
    end
  end
end

L2_1.process_event = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.event_cache_win
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L1_1.start_action
    L6_2 = {}
    L6_2.action = "event_cache_win"
    L5_2 = L5_2(L6_2)
    L7_2 = A1_2
    L6_2 = A1_2.execute
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "event_cache_win"
      L8_2 = "action started"
      L6_2(L7_2, L8_2)
      L7_2 = A1_2
      L6_2 = A1_2.set_user_profile_data
      L8_2 = "event_cache_win_choose"
      L9_2 = {}
      L6_2(L7_2, L8_2, L9_2)
    else
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "event_cache_win"
      L8_2 = "failed start action"
      L6_2(L7_2, L8_2)
    end
  else
    L6_2 = A0_2
    L5_2 = A0_2.schedule_tick
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L2_1.process_event_cache_win = L6_1
return L2_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.actions.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.action_trophy_road_base"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.endless_bank_model"
L5_1 = L5_1(L6_1)
L6_1 = L2_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = pairs
L8_1 = L4_1
L7_1, L8_1, L9_1 = L7_1(L8_1)
for L10_1, L11_1 in L7_1, L8_1, L9_1 do
  L6_1[L10_1] = L11_1
end
L6_1.name = "hero_event"
L7_1 = 86400

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0
  L3_2 = A1_2 + L2_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L6_1.get_local_time = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  return L3_2
end

L6_1.is_active = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = L0_1.actions
  L1_2 = L1_2.by_name
  L1_2 = L1_2.hero_event
  return L1_2
end

L6_1.get_def = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.level
  if L3_2 then
    L3_2 = L2_2.level
    if L3_2 ~= 0 then
      L3_2 = A0_2.root
      L3_2 = L3_2.user
      L3_2 = L3_2.team
      L3_2 = L3_2.level
      L4_2 = L2_2.level
      if L3_2 < L4_2 then
        L3_2 = {}
        L4_2 = L2_2.name
        L3_2.name = L4_2
        L3_2.def = L2_2
        L3_2.active = false
        return L3_2
      end
    end
  end
  L3_2 = A0_2.season_id
  L4_2 = L0_1
  L5_2 = L4_2
  L4_2 = L4_2.get_event_season
  L6_2 = A1_2
  L7_2 = A0_2.name
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if 0 < L3_2 and (not L4_2 or L3_2 ~= L4_2) then
    L6_2 = A0_2
    L5_2 = A0_2.get_last_active_def
    L5_2 = L5_2(L6_2)
    L6_2 = false
    if L5_2 then
      L8_2 = A0_2
      L7_2 = A0_2.has_avail_trophy_reward
      L9_2 = L5_2.from
      L9_2 = L9_2 + 1
      L7_2 = L7_2(L8_2, L9_2)
      L6_2 = L7_2
    end
    L7_2 = {}
    L8_2 = L2_2.name
    L7_2.name = L8_2
    L7_2.def = L2_2
    L7_2.active = false
    L7_2.need_complete = true
    L7_2.need_collect_rewards = L6_2
    L9_2 = A0_2
    L8_2 = A0_2.get_next_start
    L10_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.start_at = L8_2
    return L7_2
  end
  if L4_2 then
    L5_2 = L0_1.hero_event_seasons
    L5_2 = L5_2.by_id
    L5_2 = L5_2[L4_2]
    L6_2 = {}
    L7_2 = L2_2.name
    L6_2.name = L7_2
    L6_2.def = L2_2
    L7_2 = L3_2 == L4_2
    L6_2.active = L7_2
    L7_2 = L3_2 == 0
    L6_2.need_start = L7_2
    L6_2.current_season = L5_2
    L7_2 = L5_2.from
    L6_2.start_at = L7_2
    L7_2 = L5_2.to
    L6_2.end_at = L7_2
    return L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_last_finished_season
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = L2_2.name
  L6_2.name = L7_2
  L6_2.def = L2_2
  L6_2.active = false
  L8_2 = A0_2
  L7_2 = A0_2.get_next_start
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.start_at = L7_2
  L7_2 = L5_2 or L7_2
  if L5_2 then
    L7_2 = L5_2.to
    L8_2 = L0_1.hero_event_settings
    L8_2 = L8_2.state_results_length
    L7_2 = L7_2 + L8_2
  end
  L6_2.completed_view_time = L7_2
  L6_2.last_finished_season = L5_2
  return L6_2
end

L6_1.get_info = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = nil
  L3_2 = nil
  L4_2 = L0_1.hero_event_seasons
  L4_2 = L4_2.by_id_sorted
  L4_2 = #L4_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L0_1.hero_event_seasons
    L8_2 = L8_2.by_id_sorted
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.from
    if A1_2 <= L9_2 then
      L2_2 = L8_2.from
      L3_2 = L8_2
    else
      break
    end
  end
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L6_1.get_next_start = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.hero_event_seasons
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.hero_event_seasons
    L7_2 = L7_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.to
    if A1_2 > L8_2 then
      L2_2 = L7_2
      break
    end
  end
  return L2_2
end

L6_1.get_last_finished_season = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.hero_event_seasons
  L1_2 = L1_2.by_id
  L2_2 = A0_2.season_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L6_1.get_last_active_def = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_active_def
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.from
    if A1_2 >= L3_2 then
      L3_2 = L2_2.to
      if A1_2 <= L3_2 then
        return L2_2
      end
    end
  end
  L3_2 = nil
  return L3_2
end

L6_1.get_active_at_time_season = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = L3_2.need_start
    if L4_2 then
      goto lbl_13
    end
  end
  L4_2 = A2_2.throw
  L5_2 = "no need start hero_event"
  L4_2(L5_2)
  ::lbl_13::
  L4_2 = L3_2.current_season
  L4_2 = L4_2.id
  A0_2.season_id = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.calc_group
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.team
  L6_2 = L6_2.level
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.group_id = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.reset_cache
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.reset_road
  L4_2(L5_2)
  L4_2 = A1_2.ds
  L5_2 = L4_2
  L4_2 = L4_2.remove_key
  L6_2 = "hero_event_offers"
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.reset_my_squad
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.reset_battle_buffs
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.hero_event_enemy_map
  L5_2 = L4_2
  L4_2 = L4_2.do_reset
  L6_2 = A1_2
  L7_2 = true
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.presale_attacks
  L5_2 = L0_1.hero_event_settings
  L5_2 = L5_2.max_attacks
  L5_2 = L4_2 + L5_2
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.set_he_attack
  L8_2 = L5_2
  L9_2 = A1_2.exec_time
  L6_2(L7_2, L8_2, L9_2)
  A0_2.presale_attacks = 0
  L7_2 = A0_2
  L6_2 = A0_2.send_start_attacks
  L8_2 = A1_2
  L9_2 = L3_2.current_season
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.shop_hero_event
  L7_2 = L6_2
  L6_2 = L6_2.get_coins
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2.ds
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.spend_he_coins
  L9_2 = L6_2
  L10_2 = A2_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A1_2.ds
  L7_2 = L7_2.hero_event_used_units
  L8_2 = L7_2
  L7_2 = L7_2.clear
  L7_2(L8_2)
  L7_2 = A1_2.ds
  L7_2 = L7_2.hero_event_mercenary
  L8_2 = L7_2
  L7_2 = L7_2.set_season_seed
  L9_2 = A1_2.exec_time
  L7_2(L8_2, L9_2)
end

L6_1.start = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.prev_group
  return L1_2
end

L6_1.get_prev_league = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.prev_season
  return L1_2
end

L6_1.get_prev_season = L8_1

function L8_1(A0_2)
  local L1_2
  A0_2.video_count = 0
  A0_2.last_reset_day = 0
  A0_2.reset_times = 0
  A0_2.full_resets = 0
  A0_2.rerolls = 0
  A0_2.rerolls_by_gems = 0
  A0_2.pity_mercenary = 0
end

L6_1.reset_cache = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = L0_1.hero_event_leagues
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.level_from
    if A1_2 >= L7_2 then
      L7_2 = L6_2.level_to
      if L7_2 then
        L7_2 = L6_2.level_to
        if not (A1_2 <= L7_2) then
          goto lbl_17
        end
      end
      L7_2 = L6_2.id
      return L7_2
    end
    ::lbl_17::
  end
  L2_2 = nil
  return L2_2
end

L6_1.calc_group = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.hero_event_leagues
  L1_2 = L1_2.by_id
  L2_2 = A0_2.group_id
  L1_2 = L1_2[L2_2]
  L2_2 = L0_1.hero_event_leagues
  L2_2 = L2_2.by_id
  L3_2 = A0_2.prev_group
  L2_2 = L2_2[L3_2]
  if not L1_2 then
    L3_2 = L0_1.hero_event_leagues
    L3_2 = L3_2.by_id
    L4_2 = L0_1.hero_event_leagues
    L4_2 = L4_2.by_id_sorted
    L4_2 = #L4_2
    L1_2 = L3_2[L4_2]
  end
  L3_2 = L1_2.league
  if L2_2 then
    L4_2 = L2_2.league
    if L4_2 then
      goto lbl_24
    end
  end
  L4_2 = nil
  ::lbl_24::
  return L3_2, L4_2
end

L6_1.get_league = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L0_1.hero_event_settings
  L3_2 = L3_2.start_mail_attacks
  if 0 < L3_2 then
    L4_2 = {}
    L5_2 = L3_1.mail_type
    L5_2 = L5_2.default
    L4_2.type = L5_2
    L4_2.title = "action.hero_event.mail_attacks_title"
    L4_2.text = "action.hero_event.mail_attacks_text"
    L4_2.accept_action = "get_mail_reward"
    L5_2 = A1_2.exec_time
    L4_2.created_at = L5_2
    L5_2 = A2_2.to
    L4_2.remove_at = L5_2
    L5_2 = {}
    L6_2 = {}
    L7_2 = L3_1.reward_type
    L7_2 = L7_2.he_attack
    L6_2.type = L7_2
    L6_2.id = 0
    L6_2.amount = L3_2
    L5_2[1] = L6_2
    L4_2.rewards = L5_2
    L5_2 = {}
    L5_2.is_action = "hero_event"
    L6_2 = A2_2.id
    L5_2.season_id = L6_2
    L4_2.text_params = L5_2
    L5_2 = A1_2.ds
    L5_2 = L5_2.inbox
    L6_2 = L5_2
    L5_2 = L5_2.add_mail
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L6_1.send_start_attacks = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = L3_2.need_complete
    if L4_2 then
      goto lbl_13
    end
  end
  L4_2 = A2_2.throw
  L5_2 = "no need complete hero_event"
  L4_2(L5_2)
  ::lbl_13::
  L5_2 = A0_2
  L4_2 = A0_2.collect_road_rewards
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.season_id
  A0_2.prev_season = L4_2
  L4_2 = A0_2.group_id
  A0_2.prev_group = L4_2
  A0_2.season_id = 0
  A0_2.group_id = 0
end

L6_1.complete = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A3_2
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[hero_event] not active at: "
    L6_2 = A3_2
    L5_2 = L5_2 .. L6_2
    L4_2(L5_2)
    return
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_he_attack
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.set_he_attack
  L7_2 = L4_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L0_1.hero_event_pass
  L5_2 = L5_2.by_donate_id
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L5_2 = L5_2[L6_2]
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = ipairs
  L7_2 = L5_2.rewards
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L3_1.extra_reward_type
    L12_2 = L12_2.gems
    if L11_2 == L12_2 then
      L11_2 = L10_2.amount
      if 0 < L11_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A2_2.rewards
        L13_2 = {}
        L14_2 = L3_1.extra_reward_type
        L14_2 = L14_2.gems
        L13_2.type = L14_2
        L14_2 = A1_2.ds
        L14_2 = L14_2.user
        L15_2 = L14_2
        L14_2 = L14_2.get_vip_bonus_gems
        L16_2 = L10_2.amount
        L14_2 = L14_2(L15_2, L16_2)
        L13_2.amount = L14_2
        L11_2(L12_2, L13_2)
    end
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A2_2.rewards
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
end

L6_1.do_purchase = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.hero_event_squad
  L3_2 = L2_2
  L2_2 = L2_2.do_reset
  L2_2(L3_2)
end

L6_1.reset_my_squad = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.hero_event_battle_buffs
  L3_2 = L2_2
  L2_2 = L2_2.clear
  L2_2(L3_2)
  L2_2 = A1_2.ds
  L2_2 = L2_2.hero_event_battle_buffs
  L3_2 = L2_2
  L2_2 = L2_2.reset_seed_counter
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.ds
  L2_2 = L2_2.hero_event_battle_tags
  L3_2 = L2_2
  L2_2 = L2_2.clear
  L2_2(L3_2)
  L2_2 = A1_2.ds
  L2_2 = L2_2.hero_event_mercenary
  L3_2 = L2_2.state
  L3_2 = L3_2.drop_count
  L4_2 = L2_2.state
  L4_2 = L4_2.season_seed
  L6_2 = L2_2
  L5_2 = L2_2.clear
  L5_2(L6_2)
  L5_2 = L2_2.state
  L5_2.drop_count = L3_2
  L5_2 = L2_2.state
  L5_2.season_seed = L4_2
  L6_2 = L2_2
  L5_2 = L2_2.set_seed
  L7_2 = A1_2.exec_time
  L5_2(L6_2, L7_2)
end

L6_1.reset_battle_buffs = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = {}
  L3_2 = L0_1.hero_event_settings
  L3_2 = L3_2.pass_rerolls
  L2_2.pass_rerolls = L3_2
  L3_2 = L0_1.hero_event_settings
  L3_2 = L3_2.advanced_pass_rerolls
  L2_2.advanced_pass_rerolls = L3_2
  L3_2 = nil
  L4_2 = nil
  L5_2 = nil
  L7_2 = A0_2
  L6_2 = A0_2.get_pass
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L0_1.hero_event_settings
    L7_2 = L7_2.advanced_pass_donate_id
    if L6_2 == L7_2 then
      L3_2 = L2_2.advanced_pass_rerolls
    else
      L3_2 = L2_2.pass_rerolls
      L7_2 = L0_1.hero_event_settings
      L5_2 = L7_2.advanced_pass_donate_id
    end
    L7_2 = L0_1.hero_event_settings
    L7_2 = L7_2.reroll_by_gems
    L8_2 = A0_2.rerolls_by_gems
    L8_2 = L8_2 + 1
    L9_2 = L7_2[L8_2]
    if not L9_2 then
      L9_2 = #L7_2
      L9_2 = L7_2[L9_2]
    end
    L2_2.gems_price = L9_2
  end
  L2_2.max = L3_2
  if L3_2 then
    L7_2 = A0_2.rerolls
    L4_2 = L3_2 - L7_2
    if L4_2 < 0 then
      L4_2 = 0
    end
  end
  L2_2.count = L4_2
  L2_2.next = L5_2
  return L2_2
end

L6_1.get_rerolls_info = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2
  L4_2 = A0_2.get_rerolls_info
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.count
  if L5_2 then
    L5_2 = L4_2.count
    if not (L5_2 < 1) then
      goto lbl_37
    end
  end
  L5_2 = L4_2.gems_price
  if L5_2 then
    L5_2 = A1_2.ds
    L5_2 = L5_2.user
    L5_2 = L5_2.resources
    L5_2 = L5_2.gems
    L6_2 = L4_2.gems_price
    if L5_2 < L6_2 then
      L6_2 = false
      return L6_2
    else
      L6_2 = A1_2.ds
      L6_2 = L6_2.user
      L7_2 = L6_2
      L6_2 = L6_2.spend_gems
      L8_2 = L4_2.gems_price
      L9_2 = A3_2
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = A0_2.rerolls_by_gems
      L6_2 = L6_2 + 1
      A0_2.rerolls_by_gems = L6_2
      L6_2 = true
      return L6_2
    end
  else
    L5_2 = false
    return L5_2
  end
  ::lbl_37::
  L5_2 = A0_2.rerolls
  L5_2 = L5_2 + 1
  A0_2.rerolls = L5_2
  L5_2 = true
  return L5_2
end

L6_1.do_reroll = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.reset_times
  L4_2 = A0_2
  L3_2 = A0_2.get_next_reset_time
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if A1_2 >= L3_2 then
    L2_2 = 0
  end
  L4_2 = L0_1.hero_event_settings
  L4_2 = L4_2.reset_price
  L5_2 = L2_2 + 1
  L5_2 = L4_2[L5_2]
  if not L5_2 then
    L6_2 = #L4_2
    L5_2 = L4_2[L6_2]
  end
  L6_2 = L5_2
  L7_2 = L2_2
  return L6_2, L7_2
end

L6_1.get_reset_cost = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.exec_time
  L3_2 = A0_2.reset_times
  L5_2 = A0_2
  L4_2 = A0_2.get_next_reset_time
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L2_2 >= L4_2 then
    L3_2 = 0
    A0_2.last_reset_day = L2_2
  end
  L5_2 = L3_2 + 1
  A0_2.reset_times = L5_2
  L5_2 = A1_2.ds
  L5_2 = L5_2.hero_event_enemy_map
  L6_2 = L5_2
  L5_2 = L5_2.do_reset
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.reset_my_squad
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.reset_battle_buffs
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.full_resets
  L5_2 = L5_2 + 1
  A0_2.full_resets = L5_2
  A0_2.rerolls = 0
  A0_2.rerolls_by_gems = 0
end

L6_1.do_reset = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.hero_event_settings
  L3_2 = L3_2.reset_time
  if not L3_2 then
    L3_2 = 0
  end
  L5_2 = L2_2
  L4_2 = L2_2.get_begin_of_the_day
  L6_2 = L3_2
  L7_2 = A0_2.last_reset_day
  L8_2 = L7_1
  L7_2 = L7_2 + L8_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2.last_reset_day
  if L4_2 < L5_2 then
    L4_2 = A0_2.last_reset_day
  end
  return L4_2
end

L6_1.get_next_reset_time = L8_1

function L8_1(A0_2)
  local L1_2
  A0_2.scores = 0
  A0_2.trophy_rewards = 0
  A0_2.endless_chest_taken = 0
end

L6_1.reset_road = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.scores
  return L1_2
end

L6_1.get_current_progress = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.scores
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = 0
  end
  L2_2 = L2_2 + L3_2
  A0_2.scores = L2_2
end

L6_1.add_scores = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = tonumber
  L2_2 = A0_2.season_id
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.hero_event_seasons
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L3_2 = L2_2
  L4_2 = L1_2 or L4_2
  if not L2_2 or not L1_2 then
    L4_2 = nil
  end
  return L3_2, L4_2
end

L6_1.get_season_def = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = "trophy_rewards"
  return L1_2
end

L6_1.get_trophy_road_field = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.name
  return L1_2
end

L6_1.get_event_name = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = "hero_event_road"
  return L1_2
end

L6_1.get_trophy_road_mechanic = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L1_2 = A0_2.get_season_def
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = nil
    L3_2 = L1_2.hero_def
    if L3_2 then
      L3_2 = ipairs
      L4_2 = L1_2.hero_def
      L4_2 = L4_2.tags
      if not L4_2 then
        L4_2 = {}
      end
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        if L7_2 ~= "fly" then
          L8_2 = L0_1
          L9_2 = L8_2
          L8_2 = L8_2.get_common_stone_for_tag
          L10_2 = L7_2
          L8_2 = L8_2(L9_2, L10_2)
          L2_2 = L8_2
          break
        end
      end
    end
    L3_2 = L1_2.road
    if L3_2 then
      if L2_2 then
        L3_2 = L1_2.road
        L3_2 = L3_2.list
        if L3_2 then
          L3_2 = {}
          L4_2 = {}
          L5_2 = ipairs
          L6_2 = L1_2.road
          L6_2 = L6_2.list
          L6_2 = L6_2.by_id_sorted
          L5_2, L6_2, L7_2 = L5_2(L6_2)
          for L8_2, L9_2 in L5_2, L6_2, L7_2 do
            L10_2 = L9_2.reward_type
            L11_2 = L3_1.reward_type
            L11_2 = L11_2.item
            if L10_2 == L11_2 then
              L10_2 = L9_2.reward_tag
              if L10_2 == "common_soul" then
                L10_2 = L9_2.id
                L11_2 = setmetatable
                L12_2 = {}
                L12_2.reward_id = L2_2
                L13_2 = {}
                L13_2.__index = L9_2
                L11_2 = L11_2(L12_2, L13_2)
                L3_2[L10_2] = L11_2
            end
            else
              L10_2 = L9_2.id
              L3_2[L10_2] = L9_2
            end
            L10_2 = L9_2.id
            L11_2 = L9_2.id
            L11_2 = L3_2[L11_2]
            L4_2[L10_2] = L11_2
          end
          L4_2.by_id_sorted = L3_2
          L4_2.by_id = L3_2
          return L4_2
      end
      else
        L3_2 = L1_2.road
        L3_2 = L3_2.list
        return L3_2
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L6_1.get_trophy_rewards = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_season_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    L4_2 = "season not active"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_trophy_rewards
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.by_id
    L4_2 = L4_2[A1_2]
    if L4_2 then
      goto lbl_19
    end
  end
  L4_2 = false
  L5_2 = "no road"
  do return L4_2, L5_2 end
  ::lbl_19::
  if L3_2 then
    L4_2 = L3_2.by_id
    L4_2 = L4_2[A1_2]
    L5_2 = L4_2.reward_type
    L6_2 = L3_1.reward_type
    L6_2 = L6_2.he_attack
    if L5_2 == L6_2 then
      L5_2 = false
      L6_2 = "event reward"
      return L5_2, L6_2
    else
      L5_2 = L4_2.reward_type
      L6_2 = L3_1.reward_type
      L6_2 = L6_2.he_coins
      if L5_2 == L6_2 then
        L5_2 = false
        L6_2 = "event reward"
        return L5_2, L6_2
      end
    end
  end
  L4_2 = true
  return L4_2
end

L6_1.is_trophy_available_after_end = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.has_pass
  L4_2 = A1_2
  L5_2 = nil
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_endless_bank_progress
    L5_2 = A1_2
    L3_2, L4_2 = L3_2(L4_2, L5_2)
    L5_2 = L0_1.endless_bank_rewards
    L5_2 = L5_2.by_action_name
    L5_2 = L5_2.hero_event
    L6_2 = L5_1
    L7_2 = L6_2
    L6_2 = L6_2.get_progress_endless_bank
    L8_2 = L5_2
    L9_2 = A0_2.endless_chest_taken
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = L5_1
    L8_2 = L7_2
    L7_2 = L7_2.get_chest_price
    L9_2 = L5_2
    L10_2 = A0_2.endless_chest_taken
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L4_2 - L3_2
    L8_2 = L8_2 - L6_2
    if L7_2 <= L8_2 then
      L9_2 = true
      return L9_2
    end
  end
  L3_2 = false
  return L3_2
end

L6_1.endless_bank_ready = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_season_def
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.hero_def
    if not L3_2 then
      L3_2 = {}
    end
    L3_2 = L3_2.soul_stone_id
    if L3_2 then
      L4_2 = A1_2.type
      L5_2 = L3_1.reward_type
      L5_2 = L5_2.item
      if L4_2 == L5_2 then
        L4_2 = setmetatable
        L5_2 = {}
        L5_2.id = L3_2
        L6_2 = {}
        L6_2.__index = A1_2
        return L4_2(L5_2, L6_2)
      end
    end
  end
end

L6_1.path_endless_bank_reward = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2
  L4_2 = A0_2.path_endless_bank_reward
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L4_2.type
    L6_2 = L3_1.reward_type
    L6_2 = L6_2.item
    if L5_2 == L6_2 then
      L5_2 = 1
      L7_2 = A0_2
      L6_2 = A0_2.has_pass
      L8_2 = A1_2.exec_time
      L10_2 = A0_2
      L9_2 = A0_2.get_advanced_pass_donate_id
      L9_2, L10_2 = L9_2(L10_2)
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      if L6_2 then
        L6_2 = L0_1.hero_event_settings
        L5_2 = L6_2.advanced_pass_endless_bank_multiplier
      end
      L6_2 = A2_2.rewards
      if not L6_2 then
        L6_2 = {}
      end
      A2_2.rewards = L6_2
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = A2_2.rewards
      L8_2 = {}
      L9_2 = L4_2.type
      L8_2.type = L9_2
      L9_2 = L4_2.amount
      L9_2 = L9_2 * L5_2
      L8_2.amount = L9_2
      L9_2 = L4_2.id
      L8_2.id = L9_2
      L6_2(L7_2, L8_2)
    end
  end
end

L6_1.do_take_endless_bank_reward = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = L0_1.hero_event_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L6_1.get_pass_donate_id = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = L0_1.hero_event_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L6_1.get_advanced_pass_donate_id = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_at_time_season
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.donate
  L5_2 = A0_2
  L4_2 = A0_2.get_advanced_pass_donate_id
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.last_purchased_at
  L4_2 = L2_2.to
  if A1_2 < L4_2 then
    L4_2 = 0 < L3_2
    return L4_2
  else
    L4_2 = false
    return L4_2
  end
end

L6_1.has_advance_donate_pass = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = L0_1.hero_event_settings
  L2_2 = L2_2.advanced_pass_donate_id
  L3_2 = L0_1.hero_event_settings
  L3_2 = L3_2.pass_donate_id
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L6_1.get_donate_list = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = 1
    return L3_2
  else
    L3_2 = L0_1.hero_event_settings
    L3_2 = L3_2.advanced_pass_donate_id
    if L2_2 == L3_2 then
      L3_2 = L0_1.hero_event_settings
      L3_2 = L3_2.advanced_coins_mult
      return L3_2
    else
      L3_2 = L0_1.hero_event_settings
      L3_2 = L3_2.coins_mult
      return L3_2
    end
  end
end

L6_1.get_modifier = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = nil
  if A2_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_info
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2.current_season
  else
    L5_2 = A0_2
    L4_2 = A0_2.get_active_at_time_season
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  end
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_donate_list
    L4_2 = L4_2(L5_2)
    L5_2 = ipairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = A0_2.root
      L10_2 = L10_2.donate
      L10_2 = L10_2[L9_2]
      L10_2 = L10_2.last_purchased_at
      L11_2 = 0 < L10_2
      if L11_2 then
        return L9_2
      end
    end
  end
  L4_2 = nil
  return L4_2
end

L6_1.get_pass = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.get_active_at_time_season
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.donate
  L6_2 = A0_2
  L5_2 = A0_2.get_pass_donate_id
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.last_purchased_at
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L7_2 = A0_2
  L6_2 = A0_2.get_advanced_pass_donate_id
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.last_purchased_at
  L6_2 = 0 < L4_2
  L7_2 = 0 < L5_2
  L8_2 = L6_2 or L8_2
  if not L6_2 then
    L8_2 = L7_2
  end
  L9_2 = nil
  if A2_2 then
    L11_2 = A0_2
    L10_2 = A0_2.get_advanced_pass_donate_id
    L10_2 = L10_2(L11_2)
    if A2_2 == L10_2 then
      L9_2 = L7_2
    else
      L11_2 = A0_2
      L10_2 = A0_2.get_pass_donate_id
      L10_2 = L10_2(L11_2)
      if A2_2 == L10_2 then
        L9_2 = L8_2
      end
    end
  else
    L9_2 = L8_2
  end
  L10_2 = L9_2
  L11_2 = L8_2
  return L10_2, L11_2
end

L6_1.has_pass = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = math
  L1_2 = L1_2.min
  L2_2 = A0_2.video_count
  L4_2 = A0_2
  L3_2 = A0_2.get_def_video_views_count
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 - L3_2
  L3_2 = 0
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.video_count = L1_2
end

L6_1.substrate_video_views_count = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.video_count
  L2_2 = L2_2 + A1_2
  A0_2.video_count = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_def_video_views_count
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.video_count
  if L2_2 <= L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.substrate_video_views_count
    L3_2(L4_2)
    L3_2 = true
    return L3_2
  end
end

L6_1.add_video_views_count = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.video_count
  return L1_2
end

L6_1.get_video_views_count = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = L0_1.hero_event_settings
  L1_2 = L1_2.video_ad_count
  return L1_2
end

L6_1.get_def_video_views_count = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  A1_2.relics_chain = L2_2
  L2_2 = {}
  A1_2.relics_slots = L2_2
  A1_2.relic = nil
  A1_2.relic_tag = nil
end

L6_1.path_unit_proto = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = L0_1.hero_event_settings
  L4_2 = L4_2.season_top_reward_places
  if A2_2 > L4_2 then
    return
  end
  L5_2 = L0_1.hero_event_seasons
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A1_2]
  L6_2 = L5_2 or L6_2
  if L5_2 then
    L6_2 = L5_2.top_rewards
  end
  L7_2 = L6_2.leagues
  L7_2 = L7_2.by_league
  L7_2 = L7_2[A3_2]
  if L7_2 then
    L8_2 = 1
    L9_2 = L7_2.places
    L9_2 = #L9_2
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L12_2 = L7_2.places
      L12_2 = L12_2[L11_2]
      L13_2 = L12_2.place_from
      if A2_2 >= L13_2 then
        L13_2 = L12_2.place_to
        if L13_2 then
          L13_2 = L12_2.place_to
          if not (A2_2 <= L13_2) then
            goto lbl_35
          end
        end
        L13_2 = L12_2.rewards
        return L13_2
      end
      ::lbl_35::
    end
  end
end

L6_1.get_season_rewards = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.pity_mercenary
  L1_2 = L1_2 == 0
  return L1_2
end

L6_1.can_pity_mercenary = L8_1

function L8_1(A0_2)
  local L1_2
  A0_2.pity_mercenary = 1
end

L6_1.on_pity_mercenary = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.get_active_at_time_season
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_trophy_rewards
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = {}
    end
    L5_2 = ipairs
    L6_2 = L4_2.by_id_sorted
    if not L6_2 then
      L6_2 = {}
    end
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.reward_type
      L11_2 = L3_1.reward_type
      L11_2 = L11_2.skin
      if L10_2 == L11_2 then
        L10_2 = L9_2.reward_id
        if L10_2 == A2_2 then
          L10_2 = "road"
          L11_2 = L3_2.to
          return L10_2, L11_2
        end
      end
    end
  end
  L4_2 = false
  return L4_2
end

L6_1.is_skin_in_action_available = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.hero_event_presale
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.is_used
  return L3_2(L4_2)
end

L6_1.used_presale = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.hero_event_presale
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.can_buy
  return L3_2(L4_2)
end

L6_1.can_buy_presale = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L2_2.name = "hero_event_presale"
  L3_2 = {}
  L3_2.window = "actions"
  L2_2.def = L3_2
  L2_2.active = false
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.current_season
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_next_start
    L6_2 = A1_2
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L3_2.current_season = L5_2
    L3_2.start_at = L4_2
  end
  L4_2 = L3_2.def
  L5_2 = L2_2.def
  L6_2 = L4_2.level
  L5_2.level = L6_2
  L5_2 = L3_2.current_season
  if L5_2 then
    L5_2 = L3_2.current_season
    L5_2 = L5_2.id
  end
  L2_2.season_id = L5_2
  L5_2 = L2_2.season_id
  if L5_2 then
    L5_2 = L3_2.need_complete
    if not L5_2 then
      goto lbl_35
    end
  end
  do return L2_2 end
  ::lbl_35::
  L5_2 = A0_2.root
  L5_2 = L5_2.hero_event_presale
  L6_2 = L2_2.season_id
  L5_2 = L5_2[L6_2]
  L7_2 = L5_2
  L6_2 = L5_2.get_presale_tier
  L6_2 = L6_2(L7_2)
  L7_2 = L0_1.hero_event_presale
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L6_2]
  L2_2.action_data = L7_2
  L7_2 = L3_2.active
  if L7_2 then
    return L2_2
  end
  L7_2 = L3_2.start_at
  if L7_2 then
    L7_2 = L3_2.start_at
    if A1_2 > L7_2 then
      return L2_2
    end
  end
  L7_2 = L3_2.current_season
  L8_2 = L7_2 or L8_2
  if L7_2 then
    L8_2 = L7_2.presale_timer
  end
  if not L8_2 or L8_2 == 0 then
    return L2_2
  end
  L9_2 = L2_2.action_data
  if not L9_2 then
    return L2_2
  end
  L9_2 = L2_2.def
  L10_2 = L7_2 or L10_2
  if L7_2 then
    L10_2 = L7_2.reskin
  end
  L9_2.reskin = L10_2
  L9_2 = L2_2.def
  L10_2 = L7_2 or L10_2
  if L7_2 then
    L10_2 = L7_2.presale_reskin
  end
  L9_2.presale_reskin = L10_2
  L9_2 = L3_2.start_at
  L9_2 = L9_2 - L8_2
  L2_2.start_at = L9_2
  L10_2 = L3_2.start_at
  L10_2 = L10_2 - 1
  L2_2.end_at = L10_2
  L10_2 = A1_2 >= L9_2
  L2_2.active = L10_2
  L10_2 = L2_2.def
  L10_2 = L10_2.level
  if L10_2 then
    L10_2 = L2_2.def
    L10_2 = L10_2.level
    if L10_2 ~= 0 then
      L10_2 = A0_2.root
      L10_2 = L10_2.user
      L10_2 = L10_2.team
      L10_2 = L10_2.level
      L11_2 = L2_2.def
      L11_2 = L11_2.level
      if L10_2 < L11_2 then
        L2_2.active = false
      end
    end
  end
  L10_2 = L3_2.start_at
  L2_2.event_start_at = L10_2
  return L2_2
end

L6_1.get_presale_info = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A0_2
  L4_2 = A0_2.get_presale_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.season_id
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[hero_event] wrong data"
    L5_2(L6_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.can_buy_presale
  L7_2 = L4_2.season_id
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[hero_event] cant buy presale"
    L5_2(L6_2)
    return
  end
  L5_2 = A0_2.root
  L5_2 = L5_2.hero_event_presale
  L6_2 = L4_2.season_id
  L5_2 = L5_2[L6_2]
  L7_2 = L5_2
  L6_2 = L5_2.is_used
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = A0_2.root
    L6_2 = L6_2.hero_event_presale
    L7_2 = L6_2
    L6_2 = L6_2.clear
    L6_2(L7_2)
    A0_2.presale_attacks = 0
  end
  L7_2 = L5_2
  L6_2 = L5_2.on_presale_purchase
  L6_2(L7_2)
  L6_2 = L4_2.action_data
  if not L6_2 then
    L6_2 = {}
  end
  L6_2 = L6_2.rewards
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[hero_event] no find presale donate pack_def"
    L7_2(L8_2)
    return
  end
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = L6_2.by_num_sorted
  if not L9_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.type
    L14_2 = L3_1.extra_reward_type
    L14_2 = L14_2.gems
    if L13_2 == L14_2 then
      L13_2 = L12_2.amount
      if 0 < L13_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A2_2.rewards
        L15_2 = {}
        L16_2 = L3_1.extra_reward_type
        L16_2 = L16_2.gems
        L15_2.type = L16_2
        L16_2 = A1_2.ds
        L16_2 = L16_2.user
        L17_2 = L16_2
        L16_2 = L16_2.get_vip_bonus_gems
        L18_2 = L12_2.amount
        L16_2 = L16_2(L17_2, L18_2)
        L15_2.amount = L16_2
        L13_2(L14_2, L15_2)
    end
    else
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2.rewards
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
      L13_2 = L12_2.type
      L14_2 = L3_1.extra_reward_type
      L14_2 = L14_2.he_attack
      if L13_2 == L14_2 then
        L13_2 = L12_2.amount
        L7_2 = L7_2 + L13_2
      end
    end
  end
  L8_2 = A0_2.presale_attacks
  L8_2 = L8_2 + L7_2
  A0_2.presale_attacks = L8_2
end

L6_1.do_presale_purchase = L8_1
return L6_1

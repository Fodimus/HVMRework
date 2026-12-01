local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.unit_utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.random"
L3_1 = L3_1(L4_1)
L4_1 = {}

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "bastion"
  return L1_2(L2_2, L3_2)
end

L4_1.is_unlocked = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L0_1
  L4_2 = L3_2
  L3_2 = L3_2.get_bastion_season
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.shop_bastion
  L5_2 = L4_2
  L4_2 = L4_2.on_event_start
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.ds
  L5_2 = L4_2
  L4_2 = L4_2.remove_key
  L6_2 = "bastion_offers"
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.ds
  L5_2 = L4_2
  L4_2 = L4_2.remove_key
  L6_2 = "bastion_hacks"
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.video
  L4_2.count = 0
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.add_bastion_tickets
  L6_2 = L0_1.bastion_settings
  L6_2 = L6_2.start_tickets_amount
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L4_1.start = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.level
  L2_2 = L0_1.bastion_settings
  L2_2 = L2_2.unit_min_level
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L4_1.is_hero_available = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.clear_tournament
  L3_2(L4_2)
  L3_2 = A0_2.last
  L4_2 = A1_2.id
  L3_2.type = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.get_season_id
  L3_2 = L3_2(L4_2)
  if A2_2 ~= L3_2 then
    L3_2 = A0_2.season
    L5_2 = A0_2
    L4_2 = A0_2.get_season_id
    L4_2 = L4_2(L5_2)
    L5_2 = A2_2 - 1
    if L4_2 == L5_2 then
      L4_2 = A0_2.season
      L4_2 = L4_2.league
      if L4_2 then
        goto lbl_21
      end
    end
    L4_2 = 0
    ::lbl_21::
    L3_2.prev_league = L4_2
    L3_2 = A0_2.season
    L3_2.season_id = A2_2
    L3_2 = A0_2.season
    L5_2 = A0_2
    L4_2 = A0_2.get_bastion_league
    L6_2 = A0_2.root
    L6_2 = L6_2.user
    L6_2 = L6_2.team
    L6_2 = L6_2.level
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.league = L4_2
  end
end

L4_1.join = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.last
  L2_2.place = A1_2
end

L4_1.set_result = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_id
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = A0_2.last
  L1_2 = L1_2.place
  if L1_2 == 0 then
    L2_2 = nil
    return L2_2
  end
  return L1_2
end

L4_1.get_place = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_id
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.last
  L1_2 = L1_2.place
  L1_2 = L1_2 ~= 0
  return L1_2
end

L4_1.is_completed = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.bastion_types
  L1_2 = L1_2.by_id
  L2_2 = A0_2.last
  L2_2 = L2_2.type
  L1_2 = L1_2[L2_2]
  return L1_2
end

L4_1.get_type_def = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.last
  L1_2 = L1_2.id
  L2_2 = type
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "number" and L1_2 == 0 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = tonumber
  L3_2 = L1_2
  return L2_2(L3_2)
end

L4_1.get_id = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.last
  L1_2.type = 0
end

L4_1.cancel = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.battle
  L3_2 = L3_2.num
  L3_2 = L3_2 + 1
  L4_2 = A0_2.battle
  L4_2.num = L3_2
  L4_2 = A0_2[L3_2]
  L6_2 = L4_2
  L5_2 = L4_2.start
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
end

L4_1.start_battle = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 0
  L2_2 = 1
  L3_2 = A0_2.battle
  L3_2 = L3_2.num
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2[L5_2]
    L8_2 = L6_2
    L7_2 = L6_2.get_scores
    L7_2 = L7_2(L8_2)
    L1_2 = L1_2 + L7_2
  end
  return L1_2
end

L4_1.get_scores = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = 1
  L3_2 = A0_2.battle
  L3_2 = L3_2.num
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2[L5_2]
    if L6_2 then
      L7_2 = L6_2.uid
      if L7_2 == A1_2 then
        return L6_2
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L4_1.get_battle = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = 1
  L3_2 = A0_2.battle
  L3_2 = L3_2.num
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2[L5_2]
    if L6_2 then
      L7_2 = L6_2.phase
      if L7_2 == A1_2 then
        return L6_2
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L4_1.get_phase_battle = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.get_unit_model
  L3_2 = A0_2.root
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L4_1.get_unit_model = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.root
  L2_2 = L2_2.bastion_squad
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2
  L2_2 = L2_2.dump
  return L2_2(L3_2)
end

L4_1.get_squad = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_unit_model
    L10_2 = L7_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    L11_2 = L8_2
    L10_2 = L8_2.is_unlocked
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L11_2 = L8_2
      L10_2 = L8_2.dump
      L10_2 = L10_2(L11_2)
      L10_2.id = L7_2
      L10_2.type = L9_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L2_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  return L2_2
end

L4_1.dump_units = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = L1_1.bastion_battles_count
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = A0_2
    L6_2 = A0_2.get_squad
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.id
      L1_2[L12_2] = true
    end
  end
  return L1_2
end

L4_1.get_used_defenders_map = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.season
  L1_2 = L1_2.season_id
  return L1_2
end

L4_1.get_season_id = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = nil
  L2_2 = L0_1.bastion_seasons
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L0_1.bastion_seasons
    L6_2 = L6_2.by_id_sorted
    L6_2 = L6_2[L5_2]
    L7_2 = L6_2.from
    if A0_2 >= L7_2 then
      L1_2 = L6_2.id
      break
    end
  end
  return L1_2
end

L4_1.get_last_season_id = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.get_last_season_id
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_season_id
  L3_2 = L3_2(L4_2)
  if L2_2 ~= L3_2 then
    L3_2 = 0
    return L3_2
  end
  L3_2 = A0_2.season
  L3_2 = L3_2.league
  return L3_2
end

L4_1.get_league = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.get_last_season_id
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_season_id
  L3_2 = L3_2(L4_2)
  if L3_2 == L2_2 then
    L4_2 = A0_2.season
    L4_2 = L4_2.prev_league
    return L4_2
  else
    L4_2 = L2_2 - 1
    if L3_2 == L4_2 then
      L4_2 = A0_2.season
      L4_2 = L4_2.league
      return L4_2
    else
      L4_2 = 0
      return L4_2
    end
  end
end

L4_1.get_prev_league = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.season
  L1_2 = L1_2.season_id
  L2_2 = A0_2.season
  L2_2 = L2_2.league
  L3_2 = A0_2.season
  L3_2 = L3_2.prev_league
  L4_2 = A0_2.video
  L4_2 = L4_2.count
  L5_2 = A0_2.season
  L5_2 = L5_2.last_completed
  L7_2 = A0_2
  L6_2 = A0_2.clear
  L6_2(L7_2)
  L6_2 = A0_2.season
  L6_2.season_id = L1_2
  L6_2 = A0_2.season
  L6_2.league = L2_2
  L6_2 = A0_2.season
  L6_2.prev_league = L3_2
  L6_2 = A0_2.video
  L6_2.count = L4_2
  L6_2 = A0_2.season
  L6_2.last_completed = L5_2
end

L4_1.clear_tournament = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = pairs
  L3_2 = L0_1.bastion_leagues
  L3_2 = L3_2.by_id
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.level_from
    if A1_2 >= L7_2 then
      L7_2 = L6_2.level_to
      if L7_2 then
        L7_2 = L6_2.level_to
        if not (A1_2 <= L7_2) then
          goto lbl_20
        end
      end
      L7_2 = L6_2.id
      return L7_2
    end
    ::lbl_20::
  end
  L2_2 = nil
  return L2_2
end

L4_1.get_bastion_league = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = L0_1
  L5_2 = L4_2
  L4_2 = L4_2.get_bastion_season
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[bastion] not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
    L5_2 = L4_1.get_last_season_id
    L6_2 = A3_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  end
  L5_2 = L0_1.bastion_seasons
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L7_2 = L0_1.bastion_settings
  L7_2 = L7_2.champion_pass_donate_id
  if L6_2 == L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.has_pass
    L9_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L7_2 = A2_2.throw
      L8_2 = "champion bastion pass is not available"
      L7_2(L8_2)
    end
  end
  L7_2 = L5_2.pass
  L7_2 = L7_2.list
  L7_2 = L7_2.by_donate_id
  L7_2 = L7_2[L6_2]
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = ipairs
  L9_2 = L7_2.rewards
  if not L9_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.type
    L14_2 = L1_1.extra_reward_type
    L14_2 = L14_2.gems
    if L13_2 == L14_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2.rewards
      L15_2 = {}
      L16_2 = L1_1.extra_reward_type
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
    else
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2.rewards
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
end

L4_1.do_purchase = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L4_1.get_last_season_id
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.bastion_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2.root
  L4_2 = L4_2.donate
  L5_2 = L0_1.bastion_settings
  L5_2 = L5_2.pass_donate_id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.last_purchased_at
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L6_2 = L0_1.bastion_settings
  L6_2 = L6_2.advanced_pass_donate_id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.last_purchased_at
  if 0 < L4_2 then
    L6_2 = L3_2.from
  end
  L6_2 = L4_2 >= L6_2
  return L6_2
end

L4_1.has_pass = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L4_1.get_last_season_id
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.bastion_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2.root
  L4_2 = L4_2.donate
  L5_2 = L0_1.bastion_settings
  L5_2 = L5_2.champion_pass_donate_id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.last_purchased_at
  L5_2 = 0 < L5_2
  return L5_2
end

L4_1.has_champion_pass = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = L0_1.bastion_settings
  L2_2 = L2_2.advanced_pass_donate_id
  L3_2 = L0_1.bastion_settings
  L3_2 = L3_2.pass_donate_id
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L4_1.get_donate_list = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.bastion
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.current_season
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.get_donate_list
      L3_2 = L3_2(L4_2)
      L4_2 = ipairs
      L5_2 = L3_2
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = A0_2.root
        L9_2 = L9_2.donate
        L9_2 = L9_2[L8_2]
        L9_2 = L9_2.last_purchased_at
        L10_2 = 0 < L9_2
        if L10_2 then
          return L8_2
        end
      end
    end
  end
  L3_2 = nil
  return L3_2
end

L4_1.get_pass = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.bastion
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.current_season
    if L3_2 then
      L3_2 = L0_1.bastion_settings
      L3_2 = L3_2.pass_donate_id
      L4_2 = A0_2.root
      L4_2 = L4_2.donate
      L4_2 = L4_2[L3_2]
      L4_2 = L4_2.last_purchased_at
      L5_2 = 0 < L4_2
      return L5_2
    end
  end
  L3_2 = false
  return L3_2
end

L4_1.have_common_pass = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = A0_2.battle
  L2_2 = L2_2.num
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2[L4_2]
    L7_2 = L5_2
    L6_2 = L5_2.is_loosed
    L6_2 = L6_2(L7_2)
    if L6_2 then
      return L5_2
    end
  end
end

L4_1.get_loosed_battle = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.clear_tournament
  L2_2(L3_2)
  L2_2 = {}
  L3_2 = L1_1.mail_type
  L3_2 = L3_2.default
  L2_2.type = L3_2
  L2_2.title = "bastion.cancel_mail.title"
  L2_2.text = "bastion.cancel_mail.text"
  L2_2.accept_action = "remove_mail"
  L3_2 = A1_2.exec_time
  L2_2.created_at = L3_2
  L3_2 = A1_2.exec_time
  L3_2 = L3_2 + 86400
  L2_2.remove_at = L3_2
  L3_2 = {}
  L3_2.is_action = "bastion"
  L4_2 = A0_2.season
  L4_2 = L4_2.season_id
  L3_2.season_id = L4_2
  L2_2.text_params = L3_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.inbox
  L4_2 = L3_2
  L3_2 = L3_2.add_mail
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L4_1.send_cancel_mail_mail = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.season
  L4_2 = A0_2.season
  L4_2 = L4_2.season_id
  L3_2.last_completed = L4_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.bastion_tickets
  if 0 < L3_2 then
    L4_2 = L0_1.bastion_settings
    L4_2 = L4_2.ticket_compensation_price
    L4_2 = L3_2 * L4_2
    L5_2 = {}
    L6_2 = L1_1.mail_type
    L6_2 = L6_2.default
    L5_2.type = L6_2
    L5_2.title = "bastion.compensation.mail.title"
    L5_2.text = "bastion.compensation.mail.descr"
    L5_2.accept_action = "get_mail_reward"
    L6_2 = A1_2.exec_time
    L5_2.created_at = L6_2
    L6_2 = A1_2.exec_time
    L7_2 = L0_1.bastion_settings
    L7_2 = L7_2.compensation_letter_time
    L6_2 = L6_2 + L7_2
    L5_2.remove_at = L6_2
    L6_2 = {}
    L6_2.is_action = "bastion"
    L7_2 = A0_2.season
    L7_2 = L7_2.last_completed
    L6_2.season_id = L7_2
    L5_2.text_params = L6_2
    L6_2 = {}
    L7_2 = {}
    L8_2 = L1_1.reward_type
    L8_2 = L8_2.money
    L7_2.type = L8_2
    L7_2.id = 0
    L7_2.amount = L4_2
    L6_2[1] = L7_2
    L5_2.rewards = L6_2
    L6_2 = A1_2.ds
    L6_2 = L6_2.inbox
    L7_2 = L6_2
    L6_2 = L6_2.add_mail
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L6_2 = A1_2.ds
    L6_2 = L6_2.user
    L7_2 = L6_2
    L6_2 = L6_2.spend_bastion_tickets
    L8_2 = L3_2
    L9_2 = A2_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

L4_1.send_complete_mail = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = 1
  L4_2 = A0_2.battle
  L4_2 = L4_2.num
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2[L6_2]
    L9_2 = L7_2
    L8_2 = L7_2.is_active
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.set_loosed
      L8_2(L9_2)
    end
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.actions
  L3_2 = L3_2.bastion
  L5_2 = A0_2
  L4_2 = A0_2.get_season_id
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.season_is_active
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_type_def
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.send_cancel_mail_mail
      L7_2 = A1_2
      L5_2(L6_2, L7_2)
    end
    L6_2 = A0_2
    L5_2 = A0_2.send_complete_mail
    L7_2 = A1_2
    L8_2 = A2_2
    L5_2(L6_2, L7_2, L8_2)
  else
    L5_2 = L0_1
    L6_2 = L5_2
    L5_2 = L5_2.get_bastion_season
    L7_2 = A1_2.exec_time
    L5_2 = L5_2(L6_2, L7_2)
    if L4_2 ~= L5_2 then
      L6_2 = A0_2.season
      L6_2 = L6_2.last_completed
      if L4_2 > L6_2 then
        L7_2 = A0_2
        L6_2 = A0_2.get_type_def
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L7_2 = A0_2
          L6_2 = A0_2.send_cancel_mail_mail
          L8_2 = A1_2
          L6_2(L7_2, L8_2)
        end
        L7_2 = A0_2
        L6_2 = A0_2.send_complete_mail
        L8_2 = A1_2
        L9_2 = A2_2
        L6_2(L7_2, L8_2, L9_2)
      end
    end
  end
end

L4_1.process_login = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L0_1
  L4_2 = L3_2
  L3_2 = L3_2.get_bastion_season
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2.root
    L4_2 = L4_2.user
    L4_2 = L4_2.resources
    L4_2 = L4_2.bastion_soul
    L5_2 = A0_2.root
    L5_2 = L5_2.user
    L5_2 = L5_2.resources
    L6_2 = L4_2 + A1_2
    L5_2.bastion_soul = L6_2
    L5_2 = A0_2.root
    L5_2 = L5_2.bastion_road
    L6_2 = L5_2
    L5_2 = L5_2.add_souls
    L7_2 = A1_2
    L8_2 = A2_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L4_1.add_souls = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.video
  L1_2 = L1_2.count
  return L1_2
end

L4_1.get_video_count = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = L0_1.bastion_settings
  L1_2 = L1_2.ticket_video_price
  return L1_2
end

L4_1.get_def_video_views_count = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = nil
  L4_2 = A0_2.video
  L4_2 = L4_2.count
  L4_2 = L4_2 + A2_2
  L6_2 = A0_2
  L5_2 = A0_2.get_def_video_views_count
  L5_2 = L5_2(L6_2)
  if L4_2 >= L5_2 then
    L5_2 = A0_2.video
    L5_2.count = 0
    L5_2 = {}
    L6_2 = L1_1.reward_type
    L6_2 = L6_2.bastion_tickets
    L5_2.type = L6_2
    L6_2 = A1_2.reward_amount
    L5_2.amount = L6_2
    L3_2 = L5_2
  else
    L5_2 = A0_2.video
    L5_2.count = L4_2
  end
  return L3_2
end

L4_1.on_video_show = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L2_2 = L2_2.bastion_hacks
  L2_2 = L2_2[A1_2]
  L3_2 = tonumber
  L4_2 = L2_2.used
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 == 0
  return L3_2
end

L4_1.check_hack = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  if A1_2 then
    L2_2 = A0_2.root
    L2_2 = L2_2.bastion_hacks
    L2_2 = L2_2[A1_2]
    L2_2.used = 1
  end
end

L4_1.add_hack = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = nil
  L3_2 = A1_2.relic_tags
  if L3_2 then
    L3_2 = next
    L4_2 = A1_2.relic_tags
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.random_element
      L5_2 = A1_2.relic_tags
      L3_2 = L3_2(L4_2, L5_2)
      L2_2 = L3_2
    end
  end
  L3_2 = L2_2 or L3_2
  if not L2_2 then
    L3_2 = "any"
  end
  return L3_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A2_2.relic_skill
  if L5_2 then
    L5_2 = A2_2.top_relic
    L5_2 = L5_2.leagues
    L5_2 = L5_2[A3_2]
    if L5_2 then
      L6_2 = L5_2.rewards
      if L6_2 then
        L6_2 = L5_2.rewards
        L6_2 = L6_2[A4_2]
        if L6_2 then
          L7_2 = L6_2.relic_stars
          if L7_2 then
            L7_2 = L6_2.relic_stars
            if L7_2 ~= 0 then
              L7_2 = L6_2.relic_quality
              if L7_2 then
                L7_2 = L6_2.relic_quality
                if L7_2 ~= 0 then
                  L7_2 = L0_1
                  L8_2 = L7_2
                  L7_2 = L7_2.get_relic_def
                  L9_2 = A2_2.relic_skill
                  L10_2 = L6_2.relic_quality
                  L11_2 = L6_2.relic_stars
                  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
                  if L7_2 then
                    L8_2 = {}
                    L9_2 = L1_1.reward_type
                    L9_2 = L9_2.relic
                    L8_2.type = L9_2
                    L9_2 = L7_2.id
                    L8_2.id = L9_2
                    L9_2 = L5_1
                    L10_2 = A1_2.rand
                    L11_2 = L6_2
                    L9_2 = L9_2(L10_2, L11_2)
                    L8_2.tag = L9_2
                    L8_2.amount = 1
                    return L8_2
                  else
                    L8_2 = log
                    L8_2 = L8_2.error
                    L9_2 = "not found relic"
                    L8_2(L9_2)
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end

L4_1.get_relic = L6_1
return L4_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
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

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A0_2
  L4_2 = A0_2.clear_tournament
  L4_2(L5_2)
  L4_2 = A0_2.last
  L5_2 = A1_2.id
  L4_2.type = L5_2
  L4_2 = A0_2.last
  L4_2.created_at = A3_2
  L5_2 = A0_2
  L4_2 = A0_2.get_season_id
  L4_2 = L4_2(L5_2)
  if A2_2 ~= L4_2 then
    L4_2 = A0_2.season
    L6_2 = A0_2
    L5_2 = A0_2.get_season_id
    L5_2 = L5_2(L6_2)
    L6_2 = A2_2 - 1
    if L5_2 == L6_2 then
      L5_2 = A0_2.season
      L5_2 = L5_2.league
      if L5_2 then
        goto lbl_23
      end
    end
    L5_2 = 0
    ::lbl_23::
    L4_2.prev_league = L5_2
    L4_2 = A0_2.season
    L4_2.season_id = A2_2
    L4_2 = A0_2.season
    L6_2 = A0_2
    L5_2 = A0_2.get_tournament_league
    L7_2 = A0_2.root
    L7_2 = L7_2.user
    L7_2 = L7_2.team
    L7_2 = L7_2.level
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.league = L5_2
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
  L1_2 = L0_1.tournament_types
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
  L2_2 = tostring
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

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.last
  L2_2 = L2_2.created_at
  L2_2 = A1_2 - L2_2
  L3_2 = L2_2 or L3_2
  if not (0 < L2_2) or not L2_2 then
    L3_2 = 0
  end
  return L3_2
end

L4_1.get_request_lifetime = L5_1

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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 0
  L3_2 = 1
  L4_2 = A0_2.battle
  L4_2 = L4_2.num
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2[L6_2]
    if L7_2 then
      L8_2 = L7_2.phase
      if A1_2 >= L8_2 then
        L2_2 = L2_2 + 1
      end
    end
  end
  return L2_2
end

L4_1.get_battle_count = L5_1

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

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L0_1.tournament_phase_rating
  L5_2 = L5_2.by_id
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.level_from
    if A2_2 >= L9_2 then
      L9_2 = L8_2.level_to
      if L9_2 then
        L9_2 = L8_2.level_to
        if not (A2_2 <= L9_2) then
          goto lbl_17
        end
      end
      L3_2 = L8_2
    end
    ::lbl_17::
  end
  if A1_2 then
    L4_2 = L3_2.phase_hi_min_rating
    if L4_2 then
      goto lbl_25
    end
  end
  L4_2 = L3_2.phase_lo_min_rating
  ::lbl_25::
  if A1_2 then
    L5_2 = L3_2.phase_hi_max_rating
    if L5_2 then
      goto lbl_31
    end
  end
  L5_2 = L3_2.phase_lo_max_rating
  ::lbl_31::
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L4_1.get_win_avard = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.get_unit_model
  L3_2 = A0_2.root
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L4_1.get_unit_model = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L1_2 = L1_2.squad
  L1_2 = L1_2.tournament
  L2_2 = L1_2
  L1_2 = L1_2.dump
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_2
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

L4_1.get_heroes = L5_1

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
  L2_2 = L0_1.tournament_seasons
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L0_1.tournament_seasons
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.season
  L1_2 = L1_2.season_id
  L2_2 = A0_2.season
  L2_2 = L2_2.league
  L3_2 = A0_2.season
  L3_2 = L3_2.prev_league
  L4_2 = A0_2.season
  L4_2 = L4_2.sale
  L6_2 = A0_2
  L5_2 = A0_2.clear
  L5_2(L6_2)
  L5_2 = A0_2.season
  L5_2.season_id = L1_2
  L5_2 = A0_2.season
  L5_2.league = L2_2
  L5_2 = A0_2.season
  L5_2.prev_league = L3_2
  L5_2 = A0_2.season
  L5_2.sale = L4_2
end

L4_1.clear_tournament = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = pairs
  L3_2 = L0_1.tournament_leagues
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

L4_1.get_tournament_league = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = L0_1
  L5_2 = L4_2
  L4_2 = L4_2.get_tournament_season
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[tournament] not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
    L5_2 = L4_1.get_last_season_id
    L6_2 = A3_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  end
  L5_2 = L0_1.tournament_seasons
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L6_2 = L5_2.sale_def
  if not L6_2 then
    L6_2 = A2_2.throw
    L7_2 = "tournament sale is not available at: "
    L8_2 = A3_2
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
  end
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L7_2 = L0_1.tournament_settings
  L7_2 = L7_2.champion_pass_donate_id
  if L6_2 == L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.has_pass
    L9_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L7_2 = A2_2.throw
      L8_2 = "champion tournament pass is not available"
      L7_2(L8_2)
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.sale_available
  L9_2 = A3_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = L0_1.tournament_settings
    L8_2 = L8_2.advanced_pass_donate_id
    L6_2 = L8_2 or L6_2
    if not L8_2 then
    end
    A2_2.pass_sale = "sale"
  end
  L8_2 = A0_2.season
  if L7_2 then
    L9_2 = 1
    if L9_2 then
      goto lbl_59
    end
  end
  L9_2 = 0
  ::lbl_59::
  L8_2.sale = L9_2
  L8_2 = L0_1.tournament_pass_rewards
  L8_2 = L8_2.by_donate_id
  L8_2 = L8_2[L6_2]
  if not L8_2 then
    L8_2 = {}
  end
  L9_2 = ipairs
  L10_2 = L8_2.rewards
  if not L10_2 then
    L10_2 = {}
  end
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = A2_2.rewards
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L9_2 = A0_2.root
  L9_2 = L9_2.tournament_sale
  L10_2 = L9_2
  L9_2 = L9_2.clear
  L9_2(L10_2)
end

L4_1.do_purchase = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L4_1.get_last_season_id
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.tournament_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2.root
  L4_2 = L4_2.donate
  L5_2 = L0_1.tournament_settings
  L5_2 = L5_2.pass_donate_id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.last_purchased_at
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L6_2 = L0_1.tournament_settings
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
  L3_2 = L0_1.tournament_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2.root
  L4_2 = L4_2.donate
  L5_2 = L0_1.tournament_settings
  L5_2 = L5_2.champion_pass_donate_id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.last_purchased_at
  L5_2 = 0 < L5_2
  return L5_2
end

L4_1.has_champion_pass = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.donate
  L3_2 = L0_1.tournament_settings
  L3_2 = L3_2.pass_donate_id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.last_purchased_at
  if L2_2 ~= 0 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.donate
  L3_2 = L0_1.tournament_settings
  L3_2 = L3_2.advanced_pass_donate_id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.last_purchased_at
  if L2_2 ~= 0 then
    L2_2 = false
    return L2_2
  end
  L2_2 = 86400
  L3_2 = L0_1
  L4_2 = L3_2
  L3_2 = L3_2.get_tournament_season
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = L4_1.get_last_season_id
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
  end
  L4_2 = L0_1.tournament_seasons
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L5_2 = L4_2.from
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = A0_2.root
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_init_time
  L7_2 = L7_2(L8_2)
  L7_2 = L5_2 - L7_2
  L7_2 = L7_2 / L2_2
  L6_2 = L6_2(L7_2)
  L7_2 = L0_1.tournament_settings
  L7_2 = L7_2.days_in_game
  L7_2 = L6_2 >= L7_2
  return L7_2
end

L4_1.sale_available = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L4_1.get_last_season_id
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.tournament_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2.root
  L4_2 = L4_2.donate
  L5_2 = L0_1.tournament_settings
  L5_2 = L5_2.champion_pass_donate_id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.last_purchased_at
  if 0 < L5_2 then
    L5_2 = L4_2.last_purchased_at
    L6_2 = L3_2.from
    if L5_2 > L6_2 then
      L5_2 = L0_1.tournament_settings
      L5_2 = L5_2.champion_pass_donate_id
      L6_2 = nil
      return L5_2, L6_2
    end
  end
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L6_2 = L0_1.tournament_settings
  L6_2 = L6_2.pass_donate_id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.last_purchased_at
  if 0 < L5_2 then
    L6_2 = L3_2.from
    if L5_2 > L6_2 then
      L6_2 = A0_2.season
      L6_2 = L6_2.sale
      if L6_2 == 1 then
        L6_2 = L0_1.tournament_settings
        L6_2 = L6_2.advanced_pass_donate_id
        L7_2 = true
        return L6_2, L7_2
      else
        L6_2 = L0_1.tournament_settings
        L6_2 = L6_2.pass_donate_id
        L7_2 = nil
        return L6_2, L7_2
      end
    end
  end
  L6_2 = A0_2.root
  L6_2 = L6_2.donate
  L7_2 = L0_1.tournament_settings
  L7_2 = L7_2.advanced_pass_donate_id
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.last_purchased_at
  if 0 < L6_2 then
    L7_2 = L3_2.from
    if L6_2 > L7_2 then
      L7_2 = L0_1.tournament_settings
      L7_2 = L7_2.advanced_pass_donate_id
      L8_2 = nil
      return L7_2, L8_2
    end
  end
  L7_2 = nil
  L8_2 = nil
  return L7_2, L8_2
end

L4_1.buyed_pass_id = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = L4_1.get_last_season_id
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.tournament_seasons
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L3_2 = nil
  L4_2 = nil
  L5_2 = 50
  L6_2 = 50
  if L2_2 then
    L7_2 = 2
    L8_2 = L2_2.tags
    if not L8_2 then
      L8_2 = {}
    end
    L9_2 = L2_2.tags_mod
    if not L9_2 then
      L9_2 = {}
    end
    L10_2 = L9_2[1]
    L5_2 = L10_2 or L5_2
    if not L10_2 then
    end
    L10_2 = L9_2[2]
    L6_2 = L10_2 or L6_2
    if not L10_2 then
    end
    L10_2 = L8_2[1]
    if L10_2 then
      L3_2 = L8_2[1]
      L7_2 = L7_2 - 1
    end
    L10_2 = L8_2[2]
    if L10_2 then
      L4_2 = L8_2[2]
      L7_2 = L7_2 - 1
    end
    if 0 < L7_2 then
      L10_2 = 100500 * L1_2
      L11_2 = L3_1
      L12_2 = L10_2
      L11_2 = L11_2(L12_2)
      L12_2 = {}
      L13_2 = ipairs
      L14_2 = L1_1.valid_battle_tags
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L12_2[L16_2] = L17_2
      end
      L13_2 = 1
      L14_2 = L7_2
      L15_2 = 1
      for L16_2 = L13_2, L14_2, L15_2 do
        L18_2 = L11_2
        L17_2 = L11_2.random
        L19_2 = 1
        L20_2 = #L12_2
        L17_2 = L17_2(L18_2, L19_2, L20_2)
        if not L3_2 then
          L3_2 = L12_2[L17_2]
        else
          L4_2 = L12_2[L17_2]
        end
        L18_2 = table
        L18_2 = L18_2.remove
        L19_2 = L12_2
        L20_2 = L17_2
        L18_2(L19_2, L20_2)
      end
    end
  end
  L7_2 = {}
  L7_2.positive_tag = L3_2
  L7_2.negative_tag = L4_2
  L7_2.positive_mod = L5_2
  L7_2.negative_mod = L6_2
  return L7_2
end

L4_1.get_tags_info = L5_1
return L4_1

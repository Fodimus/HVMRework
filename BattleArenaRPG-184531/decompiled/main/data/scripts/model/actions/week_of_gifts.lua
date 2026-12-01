local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.action_take_reward_base"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = require
L6_1 = "model.actions.base"
L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1)
L4_1.name = "week_of_gifts"
L5_1 = 15552000
L6_1 = 86400
L7_1 = 604800
L8_1 = 30

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2 + A1_2
  L4_2 = L6_1
  L3_2 = L3_2 / L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1
  L2_2 = L2_2 * L3_2
  L2_2 = L2_2 - A1_2
  return L2_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2[1]
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.price_from
    if A0_2 >= L8_2 then
      L8_2 = L7_2.price_to
      if A0_2 < L8_2 then
        return L7_2
      end
    end
    L8_2 = L7_2.price_from
    if A0_2 >= L8_2 then
      L2_2 = L7_2
    end
  end
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = 1
  L4_2 = ipairs
  L5_2 = A2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.id
    L10_2 = A0_2.id
    if L9_2 == L10_2 then
      L3_2 = L7_2
      break
    end
  end
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = 1
  L6_2 = L3_2 - A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = A2_2[L4_2]
  return L4_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = false
  L4_2 = 0
  L5_2 = pairs
  L6_2 = A0_2.root
  L6_2 = L6_2.donate
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.last_purchased_at
    if not L10_2 then
      L10_2 = 0
    end
    if 0 < L10_2 and A1_2 >= L10_2 then
      L3_2 = true
      if L4_2 < L10_2 then
        L4_2 = L10_2
      end
      L11_2 = L5_1
      L11_2 = A1_2 - L11_2
      if L10_2 >= L11_2 then
        L11_2 = L9_2.def
        if not L11_2 then
          L11_2 = L1_1.donate
          L11_2 = L11_2.by_id
          L12_2 = L9_2.id
          L11_2 = L11_2[L12_2]
        end
        if L11_2 then
          L12_2 = L11_2.price
          if L12_2 then
            L12_2 = #L2_2
            L12_2 = L12_2 + 1
            L13_2 = L11_2.price
            L2_2[L12_2] = L13_2
          end
        end
      end
    end
  end
  L5_2 = L1_1.week_of_gifts_tiers
  L5_2 = L5_2.by_id_sorted
  L6_2 = L5_2[1]
  if L3_2 then
    L7_2 = #L2_2
    if L7_2 ~= 0 then
      goto lbl_58
    end
  end
  if L6_2 then
    L7_2 = L6_2.id
    if L7_2 then
      goto lbl_57
    end
  end
  L7_2 = 1
  ::lbl_57::
  do return L7_2 end
  ::lbl_58::
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L2_2
  
  function L9_2(A0_3, A1_3)
    local L2_3
    L2_3 = A1_3 < A0_3
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = {}
  L8_2 = {}
  L9_2 = {}
  L10_2 = ipairs
  L11_2 = L2_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L7_2[L14_2]
    if not L15_2 then
      L15_2 = 0
    end
    L15_2 = L15_2 + 1
    L7_2[L14_2] = L15_2
    L15_2 = L8_2[L14_2]
    if not L15_2 then
      L15_2 = #L9_2
      L15_2 = L15_2 + 1
      L9_2[L15_2] = L14_2
      L8_2[L14_2] = true
    end
  end
  L10_2 = nil
  L11_2 = 1
  L12_2 = math
  L12_2 = L12_2.min
  L13_2 = 4
  L14_2 = #L9_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = 1
  for L14_2 = L11_2, L12_2, L13_2 do
    L15_2 = L9_2[L14_2]
    L15_2 = L7_2[L15_2]
    if 2 <= L15_2 then
      L10_2 = L9_2[L14_2]
      break
    end
  end
  if not L10_2 then
    L11_2 = L9_2[2]
    L10_2 = L11_2 or L10_2
    if not L11_2 then
      L10_2 = L9_2[1]
    end
  end
  L11_2 = L10_1
  L12_2 = L10_2
  L13_2 = L5_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A1_2 - L4_2
  if L11_2 then
    L13_2 = L6_1
    L13_2 = 60 * L13_2
    if L12_2 > L13_2 then
      L13_2 = L11_1
      L14_2 = L11_2
      L15_2 = 2
      L16_2 = L5_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L11_2 = L13_2
    else
      L13_2 = L6_1
      L13_2 = 21 * L13_2
      if L12_2 > L13_2 then
        L13_2 = L11_1
        L14_2 = L11_2
        L15_2 = 1
        L16_2 = L5_2
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L11_2 = L13_2
      end
    end
  end
  if L11_2 then
    L13_2 = L11_2.id
    if L13_2 then
      goto lbl_141
    end
  end
  L13_2 = 1
  ::lbl_141::
  return L13_2
end

L4_1.calculate_access_tier_id = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.donate
  L1_2 = L1_2.by_id
  L2_2 = A0_2.access_donate_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L4_1.get_access_donate_def = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.from
  L3_2 = L7_1
  L2_2 = L2_2 + L3_2
  L3_2 = A1_2.to
  if L3_2 then
    L3_2 = A1_2.to
    if L2_2 > L3_2 then
      L3_2 = A1_2.to
      return L3_2
    end
  end
  return L2_2
end

L4_1.get_buy_end_at = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.tz
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = L9_1
  L4_2 = L6_1
  L4_2 = A1_2 + L4_2
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L8_1
  L4_2 = L4_2 - 1
  L5_2 = L6_1
  L4_2 = L4_2 * L5_2
  L3_2 = L3_2 + L4_2
  return L3_2
end

L4_1.get_personal_end_at_by_purchase = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L2_2 = L2_2.donate
  L3_2 = A0_2.access_donate_id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L2_2.last_purchased_at
    if L3_2 then
      goto lbl_11
    end
  end
  L3_2 = 0
  ::lbl_11::
  L4_2 = A1_2.from
  if L3_2 >= L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_buy_end_at
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    if L3_2 < L4_2 then
      return L3_2
    end
  end
  L4_2 = 0
  return L4_2
end

L4_1.get_access_purchased_at_for_season = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.get_event_season
  L4_2 = A1_2
  L5_2 = A0_2.name
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L4_2 = A0_2.started_at
    L5_2 = L3_2.from
    if L4_2 == L5_2 then
      goto lbl_14
    end
  end
  L4_2 = 0
  do return L4_2 end
  ::lbl_14::
  L5_2 = A0_2
  L4_2 = A0_2.get_access_purchased_at_for_season
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L4_1.get_access_purchased_at = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.get_event_season
  L4_2 = A1_2
  L5_2 = A0_2.name
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_access_purchased_at_for_season
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2 == 0
  return L4_2
end

L4_1.can_buy_access = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_access_purchased_at
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = 0 < L2_2
  return L2_2
end

L4_1.has_access = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_access_purchased_at
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 == 0 then
    L3_2 = nil
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_personal_end_at_by_purchase
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L4_1.get_personal_end_at = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2.reward
  L1_2 = L1_2 + 1
  return L1_2
end

L4_1.get_next_reward_id = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_access_purchased_at
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 ~= 0 then
    L3_2 = A0_2.reward
    if L3_2 ~= 0 then
      goto lbl_10
    end
  end
  do return L2_2 end
  ::lbl_10::
  L3_2 = A0_2.reward
  L4_2 = L8_1
  if L3_2 >= L4_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = A0_2.last_reward_collected_at
  if 0 < L4_2 then
    L4_2 = A0_2.last_reward_collected_at
    if L4_2 then
      goto lbl_30
    end
  end
  L4_2 = L2_2
  ::lbl_30::
  L5_2 = L9_1
  L6_2 = L6_1
  L6_2 = L4_2 + L6_2
  L7_2 = L3_2
  return L5_2(L6_2, L7_2)
end

L4_1.get_next_reward_open_at = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  return L3_2
end

L4_1.is_active = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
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
  L3_2 = L1_1
  L4_2 = L3_2
  L3_2 = L3_2.get_event_season
  L5_2 = A1_2
  L6_2 = A0_2.name
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L5_2 = A0_2.started_at
    L6_2 = L4_2.from
    L5_2 = L5_2 == L6_2
    L7_2 = A0_2
    L6_2 = A0_2.get_buy_end_at
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    if L5_2 then
      L8_2 = A0_2
      L7_2 = A0_2.get_access_purchased_at_for_season
      L9_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        goto lbl_46
      end
    end
    L7_2 = 0
    ::lbl_46::
    L9_2 = A0_2
    L8_2 = A0_2.get_personal_end_at_by_purchase
    L10_2 = L7_2
    L8_2 = 0 < L7_2 and L8_2
    if L8_2 then
      L9_2 = math
      L9_2 = L9_2.min
      L10_2 = L8_2
      L11_2 = L4_2.to
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        goto lbl_64
      end
    end
    L9_2 = L6_2
    ::lbl_64::
    L10_2 = 0 < L7_2
    L11_2 = L5_2 or L11_2
    L11_2 = L5_2 and A1_2 < L9_2 and L11_2
    L12_2 = not L5_2 and A1_2 < L6_2
    if L11_2 or L12_2 then
      L13_2 = L4_2.from
      if L13_2 then
        goto lbl_96
      end
    end
    L14_2 = A0_2
    L13_2 = A0_2.get_next_start
    L15_2 = A1_2
    L13_2 = L13_2(L14_2, L15_2)
    ::lbl_96::
    L14_2 = {}
    L15_2 = L2_2.name
    L14_2.name = L15_2
    L14_2.def = L2_2
    L14_2.active = L11_2
    L14_2.need_start = L12_2
    L15_2 = L12_2 or L15_2
    if L11_2 or L12_2 then
      L15_2 = L4_2
    end
    L14_2.current_season = L15_2
    L14_2.start_at = L13_2
    L14_2.end_at = L9_2
    L15_2 = L4_2.to
    L14_2.season_end_at = L15_2
    L14_2.buy_end_at = L6_2
    L14_2.personal_end_at = L8_2
    L15_2 = 0 < L7_2
    L14_2.has_access = L15_2
    L15_2 = L4_2.variant
    L14_2.variant = L15_2
    L15_2 = L4_2.icon_season
    L14_2.icon_season = L15_2
    return L14_2
  end
  L5_2 = {}
  L6_2 = L2_2.name
  L5_2.name = L6_2
  L5_2.def = L2_2
  L5_2.active = false
  L7_2 = A0_2
  L6_2 = A0_2.get_next_start
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.start_at = L6_2
  return L5_2
end

L4_1.get_info = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = nil
  L3_2 = nil
  L4_2 = L1_1.week_of_gifts_seasons
  L4_2 = L4_2.by_id_sorted
  L4_2 = #L4_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L1_1.week_of_gifts_seasons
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

L4_1.get_next_start = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.need_start
  if L3_2 then
    L3_2 = L2_2.start_at
    if L3_2 then
      goto lbl_13
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_next_start
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  ::lbl_13::
  L4_2 = L2_2.need_start
  L5_2 = L3_2
  return L4_2, L5_2
end

L4_1.need_start = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.need_start
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "[week_of_gifts] false attempt to start"
    L3_2(L4_2)
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = "[week_of_gifts] action start"
  L6_2 = A1_2.exec_time
  L4_2(L5_2, L6_2)
  L4_2 = L3_2.start_at
  A0_2.started_at = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.calculate_access_tier_id
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.tier_id = L4_2
  L4_2 = L1_1.week_of_gifts_tiers
  L4_2 = L4_2.by_id
  L5_2 = A0_2.tier_id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.donate_id
  A0_2.access_donate_id = L5_2
  A0_2.last_reward_collected_at = 0
  A0_2.reward = 0
end

L4_1.start = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "week_of_gifts action not active"
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_current_reward
  L6_2 = A1_2.exec_time
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L5_2 == "past" then
    return
  elseif L5_2 == "no_config" then
    L6_2 = A2_2.throw
    L7_2 = "no reward for collect"
    L6_2(L7_2)
  elseif L5_2 == "no_access" then
    L6_2 = A2_2.throw
    L7_2 = "week_of_gifts access not purchased"
    L6_2(L7_2)
  elseif L5_2 == "locked" then
    L6_2 = A2_2.throw
    L7_2 = "reward locked"
    L6_2(L7_2)
  end
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L4_2.rewards
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L6_2
    L15_2 = A0_2
    L14_2 = A0_2.get_reward_with_vip_bonus
    L16_2 = L11_2
    L14_2, L15_2, L16_2 = L14_2(L15_2, L16_2)
    L12_2(L13_2, L14_2, L15_2, L16_2)
  end
  L7_2 = L3_1.take_reward_from_list
  L8_2 = L3_1
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = L6_2
  L12_2 = A0_2.name
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = L4_2.id
  A0_2.reward = L7_2
  L7_2 = A1_2.exec_time
  A0_2.last_reward_collected_at = L7_2
end

L4_1.accept = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.type
  L3_2 = L2_1.reward_type
  L3_2 = L3_2.gems
  if L2_2 == L3_2 then
    L2_2 = L0_1.copy_table
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    A1_2 = L2_2
    L2_2 = A0_2.root
    L2_2 = L2_2.user
    L3_2 = L2_2
    L2_2 = L2_2.get_vip_bonus_gems
    L4_2 = A1_2.amount
    L2_2 = L2_2(L3_2, L4_2)
    A1_2.amount = L2_2
  end
  return A1_2
end

L4_1.get_reward_with_vip_bonus = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.current_season
  if not L3_2 then
    L4_2 = {}
    return L4_2
  end
  L4_2 = L1_1.week_of_gifts_complete_rewards
  L4_2 = L4_2.by_name
  L5_2 = L3_2.rewards_config
  L6_2 = "_tier_"
  L7_2 = A0_2.tier_id
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L5_2 = L1_1.week_of_gifts_complete_rewards
    L5_2 = L5_2.by_name
    L6_2 = L3_2.rewards_config
    L7_2 = "_tier_1"
    L6_2 = L6_2 .. L7_2
    L4_2 = L5_2[L6_2]
  end
  if L4_2 then
    L5_2 = L4_2.list
    L5_2 = L5_2.by_id_sorted
    if L5_2 then
      goto lbl_31
    end
  end
  L5_2 = {}
  ::lbl_31::
  return L5_2
end

L4_1.get_roads = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.reward
  L2_2 = L2_2 + 1
  L4_2 = A0_2
  L3_2 = A0_2.get_roads
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2[1]
  if not L4_2 then
    L4_2 = nil
    L5_2 = "past"
    return L4_2, L5_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.has_access
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = nil
    L5_2 = "no_access"
    return L4_2, L5_2
  end
  L4_2 = L8_1
  if L2_2 > L4_2 then
    L4_2 = nil
    L5_2 = "no_config"
    return L4_2, L5_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_next_reward_open_at
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 and A1_2 < L4_2 then
    L5_2 = nil
    L6_2 = "locked"
    return L5_2, L6_2
  end
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    if L10_2 == L2_2 then
      return L9_2
    end
  end
  L5_2 = nil
  L6_2 = "no_config"
  return L5_2, L6_2
end

L4_1.get_current_reward = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_reward
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 ~= nil
  return L3_2
end

L4_1.has_rewards = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L3_2 = true
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.has_access
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.reward
  L4_2 = L8_1
  L3_2 = L3_2 >= L4_2
  return L3_2
end

L4_1.is_completed = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.has_access
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = "locked"
    return L3_2
  end
  L3_2 = A0_2.reward
  L4_2 = L3_2 + 1
  L5_2 = A1_2.id
  if L3_2 >= L5_2 then
    L5_2 = "completed"
    return L5_2
  else
    L5_2 = A1_2.id
    if L5_2 == L4_2 then
      L6_2 = A0_2
      L5_2 = A0_2.get_next_reward_open_at
      L7_2 = A2_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 and A2_2 < L5_2 then
        L6_2 = "locked"
        if L6_2 then
          goto lbl_30
        end
      end
      L6_2 = "active"
      ::lbl_30::
      return L6_2
    end
  end
  L5_2 = "locked"
  return L5_2
end

L4_1.get_reward_state = L12_1
return L4_1

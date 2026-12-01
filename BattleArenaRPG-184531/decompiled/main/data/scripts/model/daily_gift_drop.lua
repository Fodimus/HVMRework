local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "model.drop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.random"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = {}

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = {}
  L5_2 = nil
  L6_2 = L1_1.daily_gift
  L6_2 = L6_2.by_year
  L6_2 = L6_2[A1_2]
  if L6_2 then
    L6_2 = L1_1.daily_gift
    L6_2 = L6_2.by_year
    L6_2 = L6_2[A1_2]
    L6_2 = L6_2.months
    L6_2 = L6_2.by_month
    L6_2 = L6_2[A2_2]
    if L6_2 then
      L6_2 = L1_1.daily_gift
      L6_2 = L6_2.by_year
      L6_2 = L6_2[A1_2]
      L6_2 = L6_2.months
      L6_2 = L6_2.by_month
      L5_2 = L6_2[A2_2]
  end
  else
    L6_2 = L1_1.daily_gift
    L6_2 = L6_2.by_year
    L6_2 = L6_2[-1]
    L6_2 = L6_2.months
    L6_2 = L6_2.by_month
    L5_2 = L6_2[-1]
  end
  L6_2 = assert
  L7_2 = L1_1.daily_gift_types
  L7_2 = L7_2.by_id
  L8_2 = L5_2.type
  L7_2 = L7_2[L8_2]
  L6_2 = L6_2(L7_2)
  L7_2 = assert
  L8_2 = L6_2.days
  L8_2 = L8_2.by_day
  L8_2 = L8_2[A3_2]
  L9_2 = "not found day "
  L10_2 = A3_2
  L9_2 = L9_2 .. L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = tonumber
  L9_2 = L7_2.vip_level
  if not L9_2 then
    L9_2 = 0
  end
  L8_2 = L8_2(L9_2)
  L9_2 = L4_1
  L10_2 = A1_2 * 12
  L10_2 = L10_2 + A2_2
  L10_2 = L10_2 * 31
  L10_2 = L10_2 + A3_2
  L9_2 = L9_2(L10_2)
  L10_2 = assert
  L11_2 = L7_2.drop_type
  L12_2 = "not configured drop_type for "
  L13_2 = A3_2
  L14_2 = " "
  L15_2 = A2_2
  L16_2 = " "
  L17_2 = A1_2
  L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2 .. L17_2
  L10_2(L11_2, L12_2)
  L10_2 = L7_2.drop_type
  L11_2 = L2_1.drop_type
  L11_2 = L11_2.month_hero
  if L10_2 == L11_2 then
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = {}
    L13_2 = L2_1.reward_type
    L13_2 = L13_2.hero
    L12_2.type = L13_2
    L13_2 = L5_2.hero
    L12_2.id = L13_2
    L12_2.amount = 1
    L10_2(L11_2, L12_2)
  else
    L10_2 = L7_2.drop_type
    L11_2 = L2_1.drop_type
    L11_2 = L11_2.month_hero_stones
    if L10_2 == L11_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L4_2
      L12_2 = {}
      L13_2 = L2_1.reward_type
      L13_2 = L13_2.item
      L12_2.type = L13_2
      L13_2 = L5_2.stone
      L12_2.id = L13_2
      L13_2 = L7_2.count
      L12_2.amount = L13_2
      L10_2(L11_2, L12_2)
    else
      L10_2 = L7_2.drop_type
      L11_2 = L2_1.drop_type
      L11_2 = L11_2.unknown
      if L10_2 == L11_2 then
        L10_2 = L7_2.reward_type
        L11_2 = L2_1.extra_reward_type
        L11_2 = L11_2.pair_chest
        if L10_2 == L11_2 then
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L4_2
          L12_2 = {}
          L13_2 = L2_1.extra_reward_type
          L13_2 = L13_2.pair_chest
          L12_2.type = L13_2
          L13_2 = L7_2.reward_id
          L12_2.id = L13_2
          L13_2 = L7_2.count
          L12_2.amount = L13_2
          L10_2(L11_2, L12_2)
      end
      else
        L10_2 = L3_1
        L11_2 = {}
        L11_2.rand = L9_2
        L10_2 = L10_2(L11_2)
        L12_2 = L10_2
        L11_2 = L10_2.generate
        L13_2 = L4_2
        L14_2 = L7_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        if not L11_2 then
          L11_2 = error
          L12_2 = "failed generate drop "
          L13_2 = L0_1.tostring
          L14_2 = L7_2
          L13_2 = L13_2(L14_2)
          L12_2 = L12_2 .. L13_2
          L11_2(L12_2)
        end
      end
    end
  end
  if L8_2 ~= nil and L8_2 ~= 0 then
    L10_2 = A0_2.data_storage
    L11_2 = L10_2
    L10_2 = L10_2.get
    L12_2 = "user"
    L13_2 = "stats"
    L14_2 = "vip_level"
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    if L8_2 <= L10_2 then
      L11_2 = 1
      L12_2 = #L4_2
      L13_2 = 1
      for L14_2 = L11_2, L12_2, L13_2 do
        L15_2 = L4_2[L14_2]
        L15_2.vip_multiplier = 2
      end
    end
  end
  L10_2 = L4_2
  L11_2 = L8_2
  return L10_2, L11_2
end

L6_1.generate = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_begin_of_local_day
  L5_2 = L6_1.daily_gift_reset_time
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L5_1.timestamp_to_time
  L5_2 = A0_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.tz
  L5_2 = L3_2 + L5_2
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.generate
  L6_2 = A0_2
  L7_2 = L4_2.year
  L8_2 = L4_2.month
  L9_2 = A2_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L7_2 = L5_2
  L8_2 = L6_2
  return L7_2, L8_2
end

L6_1.generate_rewards_at = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2.get_begin_of_local_day
  L4_2 = L6_1.daily_gift_reset_time
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L5_1.timestamp_to_time
  L4_2 = A0_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L4_2 = L4_2.tz
  L4_2 = L2_2 + L4_2
  L3_2 = L3_2(L4_2)
  L4_2 = L5_1.days_in_month
  L5_2 = L3_2.year
  L6_2 = L3_2.month
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = 1
  L7_2 = L4_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L6_1.generate
    L11_2 = A0_2
    L12_2 = L3_2.year
    L13_2 = L3_2.month
    L14_2 = L9_2
    L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L12_2 = {}
    L12_2.gifts = L10_2
    L12_2.vip_level = L11_2
    L5_2[L9_2] = L12_2
  end
  return L5_2
end

L6_1.get_gifts_list = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_begin_of_local_day
  L4_2 = L6_1.daily_gift_reset_time
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L5_1.timestamp_to_time
  L4_2 = A0_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L4_2 = L4_2.tz
  L4_2 = L2_2 + L4_2
  L3_2 = L3_2(L4_2)
  L4_2 = nil
  L5_2 = L1_1.daily_gift
  L5_2 = L5_2.by_year
  L6_2 = L3_2.year
  L5_2 = L5_2[L6_2]
  if L5_2 then
    L5_2 = L1_1.daily_gift
    L5_2 = L5_2.by_year
    L6_2 = L3_2.year
    L5_2 = L5_2[L6_2]
    L5_2 = L5_2.months
    L5_2 = L5_2.by_month
    L6_2 = L3_2.month
    L5_2 = L5_2[L6_2]
    if L5_2 then
      L5_2 = L1_1.daily_gift
      L5_2 = L5_2.by_year
      L6_2 = L3_2.year
      L5_2 = L5_2[L6_2]
      L5_2 = L5_2.months
      L5_2 = L5_2.by_month
      L6_2 = L3_2.month
      L4_2 = L5_2[L6_2]
  end
  else
    L5_2 = L1_1.daily_gift
    L5_2 = L5_2.by_year
    L5_2 = L5_2[-1]
    L5_2 = L5_2.months
    L5_2 = L5_2.by_month
    L4_2 = L5_2[-1]
  end
  L5_2 = L4_2.hero
  return L5_2
end

L6_1.get_month_hero = L7_1

function L7_1()
  local L0_2, L1_2
  L0_2 = L1_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L6_1.daily_gift_reset_time = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.last_daily_gift_time
  L4_2 = A0_2
  L3_2 = A0_2.get_begin_of_local_day
  L5_2 = L6_1.daily_gift_reset_time
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_begin_of_local_day
  L6_2 = L6_1.daily_gift_reset_time
  L7_2 = A0_2
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2 < L4_2
  return L5_2
end

L6_1.is_time_to_get_gift = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_begin_of_local_day
  L4_2 = L6_1.daily_gift_reset_time
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L2_2 = L2_2 + 86400
  return L2_2
end

L6_1.time_next_reset = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L6_1.daily_gift_reset_time
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.last_daily_gift_time
  L5_2 = A0_2
  L4_2 = A0_2.get_begin_of_local_day
  L6_2 = L2_2
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_begin_of_local_day
  L7_2 = L2_2
  L8_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L4_2 < L5_2
  L7_2 = A0_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.stats
  L7_2 = L7_2.daily_gift_num
  L8_2 = L5_1.timestamp_to_time
  L9_2 = A0_2.ds
  L9_2 = L9_2.user
  L9_2 = L9_2.stats
  L9_2 = L9_2.tz
  L9_2 = L4_2 + L9_2
  L8_2 = L8_2(L9_2)
  L9_2 = L5_1.timestamp_to_time
  L10_2 = A0_2.ds
  L10_2 = L10_2.user
  L10_2 = L10_2.stats
  L10_2 = L10_2.tz
  L10_2 = L5_2 + L10_2
  L9_2 = L9_2(L10_2)
  L10_2 = L9_2.month
  L11_2 = L8_2.month
  if L10_2 == L11_2 then
    L10_2 = L9_2.year
    L11_2 = L8_2.year
    if L10_2 == L11_2 then
      goto lbl_48
    end
  end
  L7_2 = 1
  goto lbl_51
  ::lbl_48::
  if L6_2 then
    L7_2 = L7_2 + 1
  end
  ::lbl_51::
  L10_2 = L7_2
  L11_2 = L6_2
  return L10_2, L11_2
end

L6_1.current_gift_day = L7_1
return L6_1

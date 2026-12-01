local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.need_generate
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.generate
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L3_1.process_login = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L0_1
  L4_2 = L3_2
  L3_2 = L3_2.is_monthly_avaliable
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.stat
  L3_2 = L3_2.last_announce_at
  if A2_2 < L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.stat
  L3_2 = L3_2.next_generate_at_tz
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L4_2 = L4_2.tz
  L4_2 = A2_2 + L4_2
  if L3_2 > L4_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L1_1.timestamp_to_time
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L4_2 = L4_2.tz
  L4_2 = A2_2 + L4_2
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.timestamp_to_time
  L5_2 = A0_2.stat
  L5_2 = L5_2.last_announce_at
  L6_2 = A0_2.root
  L6_2 = L6_2.user
  L6_2 = L6_2.stats
  L6_2 = L6_2.tz
  L5_2 = L5_2 + L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.year
  L6_2 = L4_2.year
  if L5_2 == L6_2 then
    L5_2 = L3_2.month
    L6_2 = L4_2.month
    if L5_2 == L6_2 then
      L5_2 = false
      return L5_2
    end
  end
  L5_2 = true
  return L5_2
end

L3_1.need_generate = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.stat
  L3_2 = L0_1.action_settings
  L3_2 = L3_2.monthly_offer_chests
  L2_2.chests = L3_2
  L2_2 = L1_1.timestamp_to_time
  L3_2 = A1_2.exec_time
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L4_2 = L4_2.tz
  L3_2 = L3_2 + L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.inbox
  L4_2 = L3_2
  L3_2 = L3_2.add_mail
  L5_2 = {}
  L6_2 = L2_1.mail_type
  L6_2 = L6_2.default
  L5_2.type = L6_2
  L6_2 = {}
  L7_2 = "common.month."
  L8_2 = L2_2.month
  L7_2 = L7_2 .. L8_2
  L6_2.month = L7_2
  L6_2.button = "GO_TO"
  L5_2.text_params = L6_2
  L5_2.title = "pair_chests.mail.new.title"
  L5_2.text = "pair_chests.mail.new.text"
  L5_2.accept_action = "view_vip_shop_month_hero"
  L6_2 = A1_2.exec_time
  L6_2 = L6_2 + 86400
  L5_2.remove_at = L6_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.stat
  L4_2 = A1_2.exec_time
  L3_2.last_announce_at = L4_2
  L3_2 = A0_2.stat
  L5_2 = A0_2
  L4_2 = A0_2.next_generate_at
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.next_generate_at_tz = L4_2
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.type
    if L8_2 == "month_bonus" then
      L7_2.level = 0
    end
  end
end

L3_1.generate = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.stat
  L1_2 = L1_2.chests
  if L1_2 == 0 then
    L2_2 = L0_1.action_settings
    L1_2 = L2_2.monthly_offer_chests_default
  end
  L2_2 = {}
  L3_2 = string
  L3_2 = L3_2.gmatch
  L4_2 = tostring
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  L5_2 = "([^;]+)"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L2_2
    L9_2 = tonumber
    L10_2 = L6_2
    L9_2, L10_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2)
  end
  return L2_2
end

L3_1.chest_ids = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = ipairs
  L4_2 = L0_1.pair_chests
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L8_2 = A0_2[L8_2]
    L9_2 = L7_2.type
    if L9_2 == A2_2 then
      L10_2 = L8_2
      L9_2 = L8_2.is_free
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L10_2 = L8_2
        L9_2 = L8_2.is_available_to_get_now
        L11_2 = A1_2
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 then
          L9_2 = true
          return L9_2
        end
      end
    end
  end
end

L3_1.free_available = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = L0_1.pair_chests
  L2_2 = L2_2.by_type
  L2_2 = L2_2.month_bonus
  L2_2 = L2_2[1]
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.chest_ids
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.id
  L4_2 = A0_2[L4_2]
  L5_2 = L4_2.level
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = L5_2 + 1
  L8_2 = L2_2.level
  L8_2 = #L8_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = ipairs
  L8_2 = L3_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = A0_2[L11_2]
    L13_2 = L0_1.pair_chests
    L13_2 = L13_2.by_id
    L13_2 = L13_2[L11_2]
    L14_2 = L13_2.product_id
    if L14_2 then
      L14_2 = L13_2.product_id
      if L14_2 ~= 0 then
        L15_2 = L12_2
        L14_2 = L12_2.get_curr_month_taken
        L16_2 = A1_2
        L14_2 = L14_2(L15_2, L16_2)
        if L6_2 > L14_2 then
          L15_2 = false
          return L15_2
        end
      end
    end
  end
  L7_2 = true
  return L7_2
end

L3_1.can_open_month_bonus = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L1_1.timestamp_to_time
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  L3_2 = A1_2 + L3_2
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.days_in_month
  L4_2 = L2_2.year
  L5_2 = L2_2.month
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2.day_of_month
  L4_2 = L3_2 - L4_2
  L5_2 = L4_2 * 86400
  L6_2 = L1_1.secs_from_day_start
  L7_2 = A0_2.root
  L7_2 = L7_2.user
  L7_2 = L7_2.stats
  L7_2 = L7_2.tz
  L7_2 = A1_2 + L7_2
  L6_2 = L6_2(L7_2)
  L6_2 = 86400 - L6_2
  L5_2 = L5_2 + L6_2
  return L5_2
end

L3_1.time_for_next_month = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.exec_time
  L4_2 = A0_2
  L3_2 = A0_2.time_for_next_month
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2 + L3_2
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  L3_2 = L2_2 + L3_2
  return L3_2
end

L3_1.next_generate_at = L4_1
return L3_1

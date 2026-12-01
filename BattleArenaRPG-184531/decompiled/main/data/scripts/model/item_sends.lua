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
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands.base"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.item_requests"
L5_1 = L5_1(L6_1)
L6_1 = {}

function L7_1()
  local L0_2, L1_2
  L0_2 = L1_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L6_1.day_reset_time = L7_1
L7_1 = L5_1.get_request_def
L6_1.get_request_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_begin_of_local_day
  L5_2 = A0_2.day_reset_time
  L5_2 = L5_2()
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.stat
  L4_2 = L4_2.last_send_at
  if L3_2 > L4_2 then
    L4_2 = 0
    return L4_2
  end
  L4_2 = A0_2.stat
  L4_2 = L4_2.send_count
  return L4_2
end

L6_1.get_today_sended = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_begin_of_local_day
  L5_2 = A0_2.day_reset_time
  L5_2 = L5_2()
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2 + 86400
  L4_2 = L4_2 - A1_2
  return L4_2
end

L6_1.get_time_to_reset = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_current_league
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.item_requests
  L3_2 = L3_2.by_league
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_2.sends_limit
  L6_2 = A0_2
  L5_2 = A0_2.get_today_sended
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2 - L5_2
  L5_2 = 0 < L4_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L6_1.can_send_today = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2[A1_2]
  L4_2 = L3_2.request_id
  if L4_2 == A2_2 then
    L4_2 = L3_2.sended
    return L4_2
  end
  L4_2 = 0
  return L4_2
end

L6_1.get_request_sends = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L6_2 = L5_2
  L5_2 = L5_2.get_current_league
  L7_2 = A4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L1_1.items
  L6_2 = L6_2.by_id
  L6_2 = L6_2[A3_2]
  L7_2 = L5_1.get_request_def
  L8_2 = L5_2
  L9_2 = L6_2.category
  L10_2 = L6_2.quality
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if not L7_2 then
    L8_2 = false
    return L8_2
  end
  L8_2 = L7_2.send
  L10_2 = A0_2
  L9_2 = A0_2.get_request_sends
  L11_2 = A1_2
  L12_2 = A2_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L8_2 = L8_2 - L9_2
  L9_2 = 0 < L8_2
  L10_2 = L8_2
  return L9_2, L10_2
end

L6_1.can_answer_request = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A0_2.root
  L6_2 = L5_2.inventory
  L7_2 = L6_2
  L6_2 = L6_2.get_items_count
  L8_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 == 0 then
    L7_2 = false
    L8_2 = "items_not_available"
    return L7_2, L8_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.can_send_today
  L9_2 = A4_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L10_2 = A0_2
  L9_2 = A0_2.can_answer_request
  L11_2 = A1_2
  L12_2 = A2_2
  L13_2 = A3_2
  L14_2 = A4_2
  L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  if L7_2 and L9_2 then
    L11_2 = true
    L12_2 = math
    L12_2 = L12_2.min
    L13_2 = L6_2
    L14_2 = L8_2
    L15_2 = L10_2
    L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2, L14_2, L15_2)
    return L11_2, L12_2, L13_2, L14_2, L15_2
  end
  L11_2 = false
  if L7_2 then
    L12_2 = "dnt_can_answer_request"
    if L12_2 then
      goto lbl_39
    end
  end
  L12_2 = "dnt_can_send_today"
  ::lbl_39::
  return L11_2, L12_2
end

L6_1.check_send_allow = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2[A1_2]
  L7_2 = A0_2
  L6_2 = A0_2.get_request_sends
  L8_2 = A1_2
  L9_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L6_2 = A3_2 + L6_2
  L5_2.sended = L6_2
  L5_2.request_id = A2_2
  L5_2.last_send_at = A4_2
  L6_2 = A0_2.stat
  L8_2 = A0_2
  L7_2 = A0_2.get_today_sended
  L9_2 = A4_2
  L7_2 = L7_2(L8_2, L9_2)
  L7_2 = A3_2 + L7_2
  L6_2.send_count = L7_2
  L6_2 = A0_2.stat
  L6_2.last_send_at = A4_2
  L7_2 = A0_2
  L6_2 = A0_2.clear_old_sends
  L8_2 = A4_2
  L6_2(L7_2, L8_2)
end

L6_1.on_transfer = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L6_2 ~= "stat" then
      L8_2 = L7_2.last_send_at
      L9_2 = A1_2 - L8_2
      L10_2 = L9_2 / 60
      L10_2 = L10_2 / 60
      L10_2 = L10_2 / 24
      if 7 <= L10_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L2_2
        L12_2 = L6_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2[L7_2]
    L9_2 = L8_2
    L8_2 = L8_2.clear
    L8_2(L9_2)
  end
end

L6_1.clear_old_sends = L7_1
return L6_1

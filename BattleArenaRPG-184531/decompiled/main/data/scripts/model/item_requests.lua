local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
L5_1 = {}

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.stat
  L1_2 = L1_2.last_request_at
  return L1_2
end

L5_1.get_last_request_time = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_request_time
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = 0
  end
  L2_2 = A1_2 - L2_2
  L3_2 = L2_1.request_item_cd
  L3_2 = L3_2 - L2_2
  L4_2 = L3_2 <= 0
  L5_2 = L3_2
  return L4_2, L5_2
end

L5_1.check_request_allow = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.count
  L3_2 = A0_2.received
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L2_2 - L3_2
  if L4_2 <= 0 then
    L4_2 = false
    L5_2 = "already_full"
    return L4_2, L5_2
  end
  L4_2 = A0_2.at
  if L4_2 and A1_2 then
    L4_2 = A0_2.at
    L4_2 = A1_2 - L4_2
    L5_2 = L2_1.request_item_expiration
    L5_2 = L5_2 - L4_2
    if L5_2 <= 0 then
      L6_2 = false
      L7_2 = "timeout"
      return L6_2, L7_2
    end
  end
  L4_2 = true
  L5_2 = L2_2 - L3_2
  L6_2 = A0_2.item_id
  return L4_2, L5_2, L6_2
end

L5_1.check_recieve = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2[A1_2]
  if not L3_2 then
    L3_2 = tostring
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L3_2 = A0_2[L3_2]
  end
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "not found request"
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
    L4_2 = false
    L5_2 = "not_found_request"
    return L4_2, L5_2
  end
  L4_2 = L5_1.check_recieve
  L5_2 = L3_2
  return L4_2(L5_2)
end

L5_1.check_receive_allow = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L5_2 ~= "stat" then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = tonumber
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L7_2 = A0_2[L7_2]
    L8_2 = L7_2
    L7_2 = L7_2.clear
    L7_2(L8_2)
  end
end

L5_1.clear_all_requests = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L6_2 ~= "stat" then
      L8_2 = L7_2.requested_at
      L8_2 = A1_2 - L8_2
      L9_2 = L8_2 / 60
      L9_2 = L9_2 / 60
      L9_2 = L9_2 / 24
      if 7 <= L9_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L2_2
        L11_2 = L6_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = tonumber
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    L8_2 = A0_2[L8_2]
    L9_2 = L8_2
    L8_2 = L8_2.clear
    L8_2(L9_2)
  end
end

L5_1.clear_old_requests = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L1_1.item_requests
  L3_2 = L3_2.by_league
  L3_2 = L3_2[A0_2]
  if not L3_2 then
    return
  end
  L4_2 = L3_2.categories
  L4_2 = L4_2.by_category
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    return
  end
  L5_2 = L0_1.ifind
  L6_2 = L4_2.qualities
  
  function L7_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.quality
    L2_3 = A2_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  return L6_2
end

L5_1.get_request_def = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L1_1.items
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L5_1.get_request_def
  L6_2 = L4_2
  L7_2 = L3_2.category
  L8_2 = L3_2.quality
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L6_2 = L5_2.request
    return L6_2
  end
  L6_2 = 0
  return L6_2
end

L5_1.get_request_count = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A0_2
  L4_2 = A0_2.get_request_count
  L6_2 = A1_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_1.assert
  L6_2 = 0 < L4_2
  L7_2 = "can not request item"
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.clear_old_requests
  L7_2 = A3_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.stat
  L5_2 = L5_2.last_request_id
  L5_2 = L5_2 + 1
  L6_2 = A0_2[L5_2]
  L6_2.count = L4_2
  L6_2 = A0_2[L5_2]
  L6_2.received = 0
  L6_2 = A0_2[L5_2]
  L6_2.guild_id = A2_2
  L6_2 = A0_2[L5_2]
  L6_2.item_id = A1_2
  L6_2 = A0_2[L5_2]
  L6_2.requested_at = A3_2
  L6_2 = A0_2.stat
  L6_2.last_request_at = A3_2
  L6_2 = A0_2.stat
  L6_2.last_request_id = L5_2
  return L5_2
end

L5_1.ask_item = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2[A1_2]
  L4_2 = A0_2[A1_2]
  L4_2 = L4_2.received
  L4_2 = L4_2 + A2_2
  L3_2.received = L4_2
  L3_2 = A0_2[A1_2]
  L3_2 = L3_2.received
  L4_2 = A0_2[A1_2]
  L4_2 = L4_2.count
  if L3_2 >= L4_2 then
  end
end

L5_1.on_receive = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L6_2 ~= "stat" then
      L8_2 = L7_2.requested_at
      L8_2 = A2_2 - L8_2
      L9_2 = L2_1.request_item_cd
      if L8_2 < L9_2 then
        L9_2 = L7_2.received
        if L9_2 == 0 then
          L9_2 = A1_2
          L10_2 = tonumber
          L11_2 = L6_2
          L10_2 = L10_2(L11_2)
          L11_2 = L7_2
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
end

L5_1.process_sended_requests = L6_1
return L5_1

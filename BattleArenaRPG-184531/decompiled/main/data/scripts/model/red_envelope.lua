local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = string
  L1_2 = L1_2.match
  L2_2 = A0_2.name
  L3_2 = "^red_envelope_([%w_]+)"
  return L1_2(L2_2, L3_2)
end

L2_1.get_id = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = L0_1.red_envelope
  L1_2 = L1_2.by_id
  L1_2 = L1_2[A0_2]
  if not L1_2 then
    return
  end
  return L1_2
end

L2_1.get_envelope_def = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2.info
  L4_2 = A0_2.info
  L4_2 = L4_2.taken
  L4_2 = L4_2 + 1
  L3_2.taken = L4_2
  L3_2 = A0_2.stat
  L3_2[A1_2] = A2_2
end

L2_1.set_take_user = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = tonumber
  L2_2 = A0_2.info
  L2_2 = L2_2.item_id
  return L1_2(L2_2)
end

L2_1.get_reward_id = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2.stat
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
  end
  return L1_2
end

L2_1.get_members = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_members
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L7_2 == A1_2 then
      L8_2 = true
      return L8_2
    end
  end
  L3_2 = false
  return L3_2
end

L2_1.check_members = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L2_1.get_envelope_def
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.count
  L6_2 = L1_1.assert
  L7_2 = 0 < L5_2
  L8_2 = "can not send red envelope"
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_id
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.info
  L7_2.count = L5_2
  L7_2 = A0_2.info
  L7_2.taken = 0
  L7_2 = A0_2.info
  L7_2.item_id = A1_2
  L7_2 = A0_2.info
  L7_2.requested_at = A2_2
  L7_2 = A0_2.info
  L8_2 = A3_2 or L8_2
  if not A3_2 then
    L8_2 = 0
  end
  L7_2.expire_at = L8_2
  return L6_2
end

L2_1.send_item = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_max_count
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_taken
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2 > L2_2
  return L3_2
end

L2_1.check_avalible = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = tonumber
  L2_2 = A0_2.info
  L2_2 = L2_2.expire_at
  L1_2 = L1_2(L2_2)
  if 0 < L1_2 then
    return L1_2
  end
end

L2_1.get_expair_time = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_start_time
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.settings
  L3_2 = L3_2.red_envelope_chat_lifetime
  L3_2 = L2_2 + L3_2
  L5_2 = A0_2
  L4_2 = A0_2.get_expair_time
  L4_2 = L4_2(L5_2)
  if L4_2 and L3_2 > L4_2 then
    L3_2 = L4_2
  end
  L5_2 = A1_2 < L3_2
  return L5_2
end

L2_1.check_is_alive = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.info
  L1_2 = L1_2.requested_at
  L2_2 = tonumber
  L3_2 = L1_2
  return L2_2(L3_2)
end

L2_1.get_start_time = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.info
  L1_2 = L1_2.taken
  L2_2 = tonumber
  L3_2 = L1_2
  return L2_2(L3_2)
end

L2_1.get_taken = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.info
  L1_2 = L1_2.count
  L2_2 = tonumber
  L3_2 = L1_2
  return L2_2(L3_2)
end

L2_1.get_max_count = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_is_alive
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = A0_2
    L4_2 = L2_2
    L3_2 = L2_2.clear
    L3_2(L4_2)
    L3_2 = true
    return L3_2
  end
  L2_2 = nil
  return L2_2
end

L2_1.clear_old = L3_1
return L2_1

local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1()
  local L0_2, L1_2
  L0_2 = L2_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L3_1.day_reset_time = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.free_messages
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 0 < L2_2
  return L3_2
end

L3_1.can_post = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.free_messages
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if not (0 < L2_2) or not L2_2 then
    L3_2 = A0_2.common
    L3_2 = L3_2.msg_bought
  end
  return L3_2
end

L3_1.messages_left = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_limit
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_begin_of_local_day
  L6_2 = A0_2.day_reset_time
  L6_2 = L6_2()
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2.free
  L5_2 = L5_2.first_used_at
  if L4_2 > L5_2 then
    return L3_2
  end
  L5_2 = A0_2.free
  L5_2 = L5_2.used
  L5_2 = L3_2 - L5_2
  return L5_2
end

L3_1.free_messages = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.chat_limit
  return L1_2
end

L3_1.get_limit = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.free_messages
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_limit
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.common
  L4_2.last_used_at = A1_2
  if L2_2 == L3_2 then
    L4_2 = A0_2.free
    L4_2.first_used_at = A1_2
    L4_2 = A0_2.free
    L4_2.used = 0
    L4_2 = A0_2.common
    L4_2.msg_bought = 0
  end
  if 0 < L2_2 then
    L4_2 = A0_2.free
    L5_2 = L3_2 - L2_2
    L5_2 = L5_2 + 1
    L4_2.used = L5_2
  else
    L4_2 = A0_2.common
    L4_2 = L4_2.msg_bought
    if 0 < L4_2 then
      L4_2 = A0_2.common
      L5_2 = A0_2.common
      L5_2 = L5_2.msg_bought
      L5_2 = L5_2 - 1
      L4_2.msg_bought = L5_2
    end
  end
end

L3_1.post_global = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.blocked
  L3_2 = L3_2[A1_2]
  L4_2 = log
  L4_2 = L4_2.debug
  L5_2 = "is_user_blocked"
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = L3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  if L3_2 == 0 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L1_1.chat_user_block_days
  L4_2 = L4_2 * 60
  L4_2 = L4_2 * 60
  L4_2 = L4_2 * 24
  L4_2 = L3_2 + L4_2
  L5_2 = A2_2 >= L3_2 and A2_2 <= L4_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L3_1.is_user_blocked = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = pairs
  L4_2 = A0_2.blocked
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L1_1.chat_user_block_days
    L8_2 = L8_2 * 60
    L8_2 = L8_2 * 60
    L8_2 = L8_2 * 24
    L8_2 = L7_2 + L8_2
    if A2_2 > L8_2 then
      L8_2 = A0_2.blocked
      L8_2[L6_2] = 0
    end
  end
  L3_2 = A0_2.blocked
  L3_2[A1_2] = A2_2
end

L3_1.block_user = L4_1
return L3_1

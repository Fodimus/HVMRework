local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = "[resources]"
L4_1 = L0_1.class
L4_1 = L4_1()
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = assert
  L5_2 = A2_2 ~= 0
  L4_2(L5_2)
  A0_2._resource = A1_2
  A0_2._diff = A2_2
  A0_2._full_diff = A2_2
  if A3_2 then
    L4_2 = A3_2.name
    if L4_2 then
      goto lbl_16
    end
  end
  L4_2 = "unknown"
  ::lbl_16::
  A0_2._name = L4_2
  L5_2 = A1_2
  L4_2 = A1_2.add_locker
  L6_2 = A0_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_resource_name
  L1_2 = L1_2(L2_2)
  L2_2 = "_"
  L3_2 = A0_2._name
  L1_2 = L1_2 .. L2_2 .. L3_2
  return L1_2
end

L5_1.get_name = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2._resource
  return L1_2
end

L5_1.get_resource = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._resource
  L2_2 = L1_2
  L1_2 = L1_2.get_name
  return L1_2(L2_2)
end

L5_1.get_resource_name = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2._diff
  return L1_2
end

L5_1.get_diff = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._diff
  if A1_2 <= L2_2 then
    L2_2 = A0_2._diff
    L2_2 = L2_2 - A1_2
    A0_2._diff = L2_2
    L2_2 = L5_1
    L3_2 = A0_2._resource
    L4_2 = A1_2
    L5_2 = A0_2._resource
    L6_2 = L5_2
    L5_2 = L5_2.get_command
    L7_2 = A0_2
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    return L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  end
end

L5_1.extract = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._diff
  if 0 < L2_2 then
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = L3_1
    L4_2 = A0_2._resource
    L4_2 = L4_2._name
    L5_2 = "accept"
    L6_2 = A1_2
    L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = A0_2._diff
    L3_2 = math
    L3_2 = L3_2.floor
    L4_2 = A0_2._full_diff
    L4_2 = L4_2 * A1_2
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 - L3_2
    A0_2._diff = L2_2
    L2_2 = A0_2._diff
    if L2_2 <= 0 then
      A0_2._diff = 0
      L3_2 = A0_2
      L2_2 = A0_2.free
      L2_2(L3_2)
    else
      L2_2 = A0_2._resource
      L3_2 = L2_2
      L2_2 = L2_2.update_visual
      L2_2(L3_2)
    end
  end
end

L5_1.accept = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = L3_1
  L4_2 = A0_2._resource
  L4_2 = L4_2._name
  L5_2 = "accept fix"
  L6_2 = A1_2
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2._diff
  L2_2 = L2_2 - A1_2
  A0_2._diff = L2_2
  L2_2 = A0_2._diff
  if 0 <= L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.free
    L2_2(L3_2)
    L2_2 = A0_2._resource
    L3_2 = L2_2
    L2_2 = L2_2.free
    L2_2(L3_2)
  else
    L2_2 = A0_2._resource
    L3_2 = L2_2
    L2_2 = L2_2.update_visual
    L2_2(L3_2)
  end
end

L5_1.accept_spent = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._resource
  L2_2 = L1_2
  L1_2 = L1_2.remove_locker
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  A0_2._diff = 0
end

L5_1.free = L6_1
L6_1 = L0_1.class
L6_1 = L6_1()

function L7_1(A0_2)
  local L1_2
  L1_2 = {}
  A0_2._lockers = L1_2
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._lockers
  L4_2 = A1_2
  L3_2 = A1_2.get_resource_name
  L3_2 = L3_2(L4_2)
  L2_2[L3_2] = A1_2
end

L6_1.add_locker = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._lockers
  L2_2 = L2_2[A1_2]
  return L2_2
end

L6_1.get_locker = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A0_2._lockers
    L4_2 = A1_2
    L3_2 = A1_2.get_resource_name
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2[L3_2]
    if L2_2 == A1_2 then
      L2_2 = A0_2._lockers
      L4_2 = A1_2
      L3_2 = A1_2.get_resource_name
      L3_2 = L3_2(L4_2)
      L2_2[L3_2] = nil
    end
  end
end

L6_1.remove_locker = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2._lockers
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.free
    L6_2(L7_2)
  end
end

L6_1.free = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2._lockers
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.get_resource
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2
    L7_2 = L7_2.reward_affected
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      return L6_2
    end
  end
  L2_2 = nil
  return L2_2
end

L6_1.get_reward_locker = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L6_1
  L2_2 = L2_2()
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_reward_locker
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = log
      L9_2 = L9_2.debug
      L10_2 = L3_1
      L11_2 = "found locker for reward"
      L12_2 = L2_1.reward_type
      L12_2 = L12_2._tostring
      L13_2 = L7_2.type
      L12_2 = L12_2[L13_2]
      L9_2(L10_2, L11_2, L12_2)
      L10_2 = L8_2
      L9_2 = L8_2.extract
      L11_2 = L7_2.amount
      if not L11_2 then
        L11_2 = 1
      end
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L11_2 = L2_2
        L10_2 = L2_2.add_locker
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      else
        L10_2 = log
        L10_2 = L10_2.debug
        L11_2 = L3_1
        L12_2 = "locker not extracted"
        L14_2 = L8_2
        L13_2 = L8_2.get_diff
        L13_2, L14_2 = L13_2(L14_2)
        L10_2(L11_2, L12_2, L13_2, L14_2)
      end
    else
      L9_2 = log
      L9_2 = L9_2.debug
      L10_2 = L3_1
      L11_2 = "not found locker for reward"
      L12_2 = L2_1.reward_type
      L12_2 = L12_2._tostring
      L13_2 = L7_2.type
      L12_2 = L12_2[L13_2]
      L9_2(L10_2, L11_2, L12_2)
    end
  end
  return L2_2
end

L6_1.extract = L7_1
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2._name = A1_2
  A0_2._ctx = A2_2
  L3_2 = {}
  A0_2._lockers = L3_2
  L3_2 = {}
  A0_2._visual = L3_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2._name
  return L1_2
end

L7_1.get_name = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.resources
  L2_2 = A0_2._name
  L1_2 = L1_2[L2_2]
  return L1_2
end

L7_1.get = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.type
  L3_2 = L2_1.reward_type
  L4_2 = A0_2._name
  L3_2 = L3_2[L4_2]
  L2_2 = L2_2 == L3_2
  return L2_2
end

L7_1.reward_affected = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._stored = L2_2
end

L7_1.store_value = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._stored
  L2_2 = L2_2 - L3_2
  return L2_2
end

L7_1.get_diff = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = pairs
  L3_2 = A0_2._lockers
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.get_diff
    L7_2 = L7_2(L8_2)
    L1_2 = L1_2 - L7_2
  end
  return L1_2
end

L7_1.get_current = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2._lockers
  L3_2[A1_2] = A2_2
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = L3_1
  L5_2 = A0_2._name
  L6_2 = "add_locker"
  L8_2 = A1_2
  L7_2 = A1_2.get_name
  L7_2 = L7_2(L8_2)
  L9_2 = A1_2
  L8_2 = A1_2.get_diff
  L8_2, L9_2 = L8_2(L9_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
end

L7_1.add_locker = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = pairs
  L3_2 = A0_2._lockers
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if A1_2 == L5_2 then
      return L6_2
    end
  end
  L2_2 = nil
  return L2_2
end

L7_1.get_command = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = L3_1
  L4_2 = A0_2._name
  L5_2 = "remove_locker"
  L7_2 = A1_2
  L6_2 = A1_2.get_name
  L6_2 = L6_2(L7_2)
  L8_2 = A1_2
  L7_2 = A1_2.get_diff
  L7_2, L8_2 = L7_2(L8_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L2_2 = A0_2._lockers
  L2_2[A1_2] = nil
  L3_2 = A0_2
  L2_2 = A0_2.update_visual
  L2_2(L3_2)
end

L7_1.remove_locker = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  A0_2._lockers = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_visual
  L1_2(L2_2)
end

L7_1.free = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = L3_1
  L4_2 = A0_2._name
  L5_2 = "add_visual"
  L6_2 = A1_2.name
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2._visual
  L2_2[A1_2] = A1_2
  L3_2 = A1_2
  L2_2 = A1_2.set_value
  L5_2 = A0_2
  L4_2 = A0_2.get_current
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L7_1.add_visual = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = L3_1
  L4_2 = A0_2._name
  L5_2 = "remove_visual"
  L6_2 = A1_2.name
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2._visual
  L2_2[A1_2] = nil
end

L7_1.remove_visual = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = pairs
  L2_2 = A0_2._visual
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = log
    L6_2 = L6_2.debug
    L7_2 = L3_1
    L8_2 = A0_2._name
    L9_2 = "update_visual"
    L10_2 = L5_2.name
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L7_2 = L5_2
    L6_2 = L5_2.set_value
    L9_2 = A0_2
    L8_2 = A0_2.get_current
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
end

L7_1.update_visual = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = false
  L2_2 = pairs
  L3_2 = A0_2._visual
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.animate_spent
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L1_2 = true
    end
  end
  return L1_2
end

L7_1.spent = L8_1
L8_1 = L0_1.class
L9_1 = L7_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = A0_2._ctx
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
  end
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_resource_value
  L5_2 = A0_2._name
  L6_2 = L2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L8_1.get = L9_1
L9_1 = L0_1.class
L10_1 = L7_1
L9_1 = L9_1(L10_1)

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "exp"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.team
  L1_2 = L1_2.exp
  return L1_2
end

L9_1.get = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.get_current
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 < 0 then
    L2_2 = 0
    return L2_2
  end
  return L1_2
end

L9_1.get_current = L10_1
L10_1 = L0_1.class
L11_1 = L7_1
L10_1 = L10_1(L11_1)

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "gold"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.type
  L3_2 = L2_1.reward_type
  L3_2 = L3_2.money
  L2_2 = L2_2 == L3_2
  return L2_2
end

L10_1.reward_affected = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.tutorial
  L2_2 = L1_2
  L1_2 = L1_2.get_resource
  L3_2 = "gold"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    return L1_2
  end
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.get_current
  L3_2 = A0_2
  return L2_2(L3_2)
end

L10_1.get_current = L11_1
L11_1 = L0_1.class
L12_1 = L8_1
L11_1 = L11_1(L12_1)

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "energy"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L11_1._init = L12_1
L12_1 = L0_1.class
L13_1 = L8_1
L12_1 = L12_1(L13_1)

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "attackpoints"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L12_1._init = L13_1
L13_1 = L0_1.class
L14_1 = L7_1
L13_1 = L13_1(L14_1)

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "fortune_coins"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.fortune
  L2_2 = L1_2
  L1_2 = L1_2.get_coins
  return L1_2(L2_2)
end

L13_1.get = L14_1
L14_1 = L0_1.class
L15_1 = L7_1
L14_1 = L14_1(L15_1)

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "titan_trophy"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.titans_pve
  L2_2 = L1_2
  L1_2 = L1_2.get_trophy
  return L1_2(L2_2)
end

L14_1.get = L15_1
L15_1 = L0_1.class
L16_1 = L7_1
L15_1 = L15_1(L16_1)

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "excellence_points"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.vip_tree
  L1_2 = L1_2.points
  return L1_2
end

L15_1.get = L16_1
L16_1 = L0_1.class
L17_1 = L7_1
L16_1 = L16_1(L17_1)

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "valor_points"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.valor_tree
  L1_2 = L1_2.points
  return L1_2
end

L16_1.get = L17_1
L17_1 = L0_1.class
L18_1 = L8_1
L17_1 = L17_1(L18_1)

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "boss_attackpoints"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L17_1._init = L18_1
L18_1 = L0_1.class
L19_1 = L8_1
L18_1 = L18_1(L19_1)

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "arena_attack"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L18_1._init = L19_1
L19_1 = L0_1.class
L20_1 = L8_1
L19_1 = L19_1(L20_1)

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L19_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "titans_arena_attack"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L19_1._init = L20_1
L20_1 = L0_1.class
L21_1 = L8_1
L20_1 = L20_1(L21_1)

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L20_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "depths_chaos_attack"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L20_1._init = L21_1
L21_1 = L0_1.class
L22_1 = L8_1
L21_1 = L21_1(L22_1)

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L21_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "titan_attack"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L21_1._init = L22_1
L22_1 = L0_1.class
L23_1 = L8_1
L22_1 = L22_1(L23_1)

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L22_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "assignments_keys"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L22_1._init = L23_1
L23_1 = L0_1.class
L24_1 = L8_1
L23_1 = L23_1(L24_1)

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L23_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "pet_fragments"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L23_1._init = L24_1
L24_1 = L0_1.class
L25_1 = L8_1
L24_1 = L24_1(L25_1)

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L24_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "pet_coins"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L24_1._init = L25_1
L25_1 = L0_1.class
L26_1 = L7_1
L25_1 = L25_1(L26_1)

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L25_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "quest_start_point"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L25_1._init = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.start_quests_road
  L2_2 = L1_2
  L1_2 = L1_2.get_current_progress
  return L1_2(L2_2)
end

L25_1.get = L26_1
L26_1 = L0_1.class
L27_1 = L8_1
L26_1 = L26_1(L27_1)

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L26_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "hike_tickets"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L26_1._init = L27_1
L27_1 = L0_1.class
L28_1 = L7_1
L27_1 = L27_1(L28_1)

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L27_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "synergy"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L27_1._init = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.titans_story
  L2_2 = L1_2
  L1_2 = L1_2.get_progress
  return L1_2(L2_2)
end

L27_1.get = L28_1
L28_1 = L0_1.class
L29_1 = L7_1
L28_1 = L28_1(L29_1)

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L26_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "hike_points"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L28_1._init = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.hike_event
  L2_2 = L1_2
  L1_2 = L1_2.get_current_progress
  return L1_2(L2_2)
end

L28_1.get = L29_1
L29_1 = L0_1.class
L30_1 = L8_1
L29_1 = L29_1(L30_1)

function L30_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L29_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "he_attack"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L29_1._init = L30_1
L30_1 = L0_1.class
L31_1 = L7_1
L30_1 = L30_1(L31_1)

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L30_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "he_coins"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L30_1._init = L31_1
L31_1 = L0_1.class
L32_1 = L7_1
L31_1 = L31_1(L32_1)

function L32_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L31_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "depths_chaos_coins"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L31_1._init = L32_1
L32_1 = L0_1.class
L33_1 = L7_1
L32_1 = L32_1(L33_1)

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L32_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "depths_chaos_coins2"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L32_1._init = L33_1
L33_1 = L0_1.class
L34_1 = L7_1
L33_1 = L33_1(L34_1)

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L33_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "depths_chaos_souls"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L33_1._init = L34_1
L34_1 = L0_1.class
L35_1 = L7_1
L34_1 = L34_1(L35_1)

function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L34_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "titans_arena_road_progress"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L34_1._init = L35_1

function L35_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.titans_arena
  L2_2 = L1_2
  L1_2 = L1_2.get_current_progress
  return L1_2(L2_2)
end

L34_1.get = L35_1
L35_1 = L0_1.class
L36_1 = L7_1
L35_1 = L35_1(L36_1)

function L36_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L35_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "twiste_tickets"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L35_1._init = L36_1

function L36_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = A0_2._ctx
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
  end
  L3_2 = A0_2._ctx
  L3_2 = L3_2.model
  L3_2 = L3_2.twiste_choose
  L4_2 = L3_2
  L3_2 = L3_2.get_tickets
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L35_1.get = L36_1
L36_1 = L0_1.class
L37_1 = L8_1
L36_1 = L36_1(L37_1)

function L37_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L36_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "bingo_skip"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L36_1._init = L37_1

function L37_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  A0_2._ctx = A1_2
  L2_2 = {}
  L3_2 = L10_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.gold = L3_2
  L3_2 = L7_1
  L4_2 = "gems"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.gems = L3_2
  L3_2 = L7_1
  L4_2 = "spaceport_coins"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.spaceport_coins = L3_2
  L3_2 = L7_1
  L4_2 = "expedition_coins"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.expedition_coins = L3_2
  L3_2 = L7_1
  L4_2 = "arena_coins"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.arena_coins = L3_2
  L3_2 = L7_1
  L4_2 = "guild_coins"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.guild_coins = L3_2
  L3_2 = L7_1
  L4_2 = "honour_coins"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.honour_coins = L3_2
  L3_2 = L7_1
  L4_2 = "relic_coins"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.relic_coins = L3_2
  L3_2 = L7_1
  L4_2 = "relic_socket_coins"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.relic_socket_coins = L3_2
  L3_2 = L7_1
  L4_2 = "lab_coins"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.lab_coins = L3_2
  L3_2 = L11_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.energy = L3_2
  L3_2 = L9_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.exp = L3_2
  L3_2 = L7_1
  L4_2 = "elixir"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.elixir = L3_2
  L3_2 = L12_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.attackpoints = L3_2
  L3_2 = L7_1
  L4_2 = "tournament_coins"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.tournament_coins = L3_2
  L3_2 = L7_1
  L4_2 = "tournament_tickets"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.tournament_tickets = L3_2
  L3_2 = L7_1
  L4_2 = "converter_stone"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.converter_stone = L3_2
  L3_2 = L7_1
  L4_2 = "dungeon_coins"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.dungeon_coins = L3_2
  L3_2 = L7_1
  L4_2 = "sign_chaos"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.sign_chaos = L3_2
  L3_2 = L7_1
  L4_2 = "sign_order"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.sign_order = L3_2
  L3_2 = L7_1
  L4_2 = "sign_nature"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.sign_nature = L3_2
  L3_2 = L7_1
  L4_2 = "sign_darkness"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.sign_darkness = L3_2
  L3_2 = L7_1
  L4_2 = "sign_soul"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.sign_soul = L3_2
  L3_2 = L13_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.fortune_coins = L3_2
  L3_2 = L17_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.boss_attackpoints = L3_2
  L3_2 = L15_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.excellence_points = L3_2
  L3_2 = L16_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.valor_points = L3_2
  L3_2 = L7_1
  L4_2 = "pet_coins"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.pet_coins = L3_2
  L3_2 = L7_1
  L4_2 = "pet_fragments"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.pet_fragments = L3_2
  L3_2 = L22_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.assignments_keys = L3_2
  L3_2 = L7_1
  L4_2 = "paragon_mana"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.paragon_mana = L3_2
  L3_2 = L7_1
  L4_2 = "paragon_mana2"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.paragon_mana2 = L3_2
  L3_2 = L7_1
  L4_2 = "bastion_tickets"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.bastion_tickets = L3_2
  L3_2 = L7_1
  L4_2 = "essence"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.essence = L3_2
  L3_2 = L7_1
  L4_2 = "bastion_soul"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.bastion_soul = L3_2
  L3_2 = L25_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.quest_start_point = L3_2
  L3_2 = L18_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.arena_attack = L3_2
  L3_2 = L7_1
  L4_2 = "elemental_stone_1"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.elemental_stone_1 = L3_2
  L3_2 = L7_1
  L4_2 = "elemental_stone_2"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.elemental_stone_2 = L3_2
  L3_2 = L7_1
  L4_2 = "elemental_stone_3"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.elemental_stone_3 = L3_2
  L3_2 = L7_1
  L4_2 = "elemental_stone_4"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.elemental_stone_4 = L3_2
  L3_2 = L7_1
  L4_2 = "elemental_stone_5"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.elemental_stone_5 = L3_2
  L3_2 = L21_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.titan_attack = L3_2
  L3_2 = L14_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.titan_trophy = L3_2
  L3_2 = L7_1
  L4_2 = "titans_coins"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.titans_coins = L3_2
  L3_2 = L27_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.synergy = L3_2
  L3_2 = L26_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.hike_tickets = L3_2
  L3_2 = L28_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.hike_points = L3_2
  L3_2 = L29_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.he_attack = L3_2
  L3_2 = L30_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.he_coins = L3_2
  L3_2 = L19_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.titans_arena_attack = L3_2
  L3_2 = L35_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.twiste_tickets = L3_2
  L3_2 = L36_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.bingo_skip = L3_2
  L3_2 = L20_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.depths_chaos_attack = L3_2
  L3_2 = L31_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.depths_chaos_coins = L3_2
  L3_2 = L32_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.depths_chaos_coins2 = L3_2
  L3_2 = L33_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.depths_chaos_souls = L3_2
  L3_2 = L34_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2.titans_arena_road_progress = L3_2
  L3_2 = L7_1
  L4_2 = "titans_sign_chaos"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.titans_sign_chaos = L3_2
  L3_2 = L7_1
  L4_2 = "titans_sign_order"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.titans_sign_order = L3_2
  L3_2 = L7_1
  L4_2 = "titans_sign_nature"
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.titans_sign_nature = L3_2
  A0_2._res = L2_2
  L2_2 = pairs
  L3_2 = A0_2._res
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    A0_2[L5_2] = L6_2
  end
end

L4_1._init = L37_1

function L37_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = pairs
  L4_2 = A0_2._res
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.store_value
    L10_2 = A2_2
    L8_2(L9_2, L10_2)
  end
end

L4_1.on_command_begin = L37_1

function L37_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L6_1
  L3_2 = L3_2()
  L4_2 = pairs
  L5_2 = A0_2._res
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.get_diff
    L11_2 = A2_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 ~= 0 then
      L10_2 = L5_1
      L11_2 = L8_2
      L12_2 = L9_2
      L13_2 = A1_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      if L9_2 < 0 then
        L11_2 = A1_2.negative_lock
        if L11_2 then
          L11_2 = A1_2.negative_lock
          L11_2 = L11_2[L7_2]
          if L11_2 then
            L12_2 = L3_2
            L11_2 = L3_2.add_locker
            L13_2 = L10_2
            L11_2(L12_2, L13_2)
        end
        else
          L11_2 = L0_1.call_delayed
          L12_2 = application
          L12_2 = L12_2.thread
          L13_2 = 0.25
          L14_2 = L10_2.free
          L15_2 = L10_2
          L11_2(L12_2, L13_2, L14_2, L15_2)
          L11_2 = A1_2.dnt_show_spent
          if L11_2 then
            L11_2 = A1_2.dnt_show_spent
            L11_2 = L11_2[L7_2]
          end
          if not L11_2 then
            L12_2 = L8_2
            L11_2 = L8_2.spent
            L11_2 = L11_2(L12_2)
            if not L11_2 then
              L11_2 = require
              L12_2 = "ui.scene_manager"
              L11_2 = L11_2(L12_2)
              L11_2 = L11_2.current_scene
              if L11_2 then
                L13_2 = L11_2
                L12_2 = L11_2.on_spent_resource
                L14_2 = L7_2
                L12_2(L13_2, L14_2)
              end
            end
          end
        end
      else
        L12_2 = L3_2
        L11_2 = L3_2.add_locker
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  return L3_2
end

L4_1.on_command_end = L37_1

function L37_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L6_1
  L3_2 = L3_2()
  L4_2 = A0_2._res
  L4_2 = L4_2[A1_2]
  L6_2 = L4_2
  L5_2 = L4_2.get
  L5_2 = L5_2(L6_2)
  L4_2._stored = L5_2
  L5_2 = L5_1
  L6_2 = L4_2
  L7_2 = A2_2
  L8_2 = {}
  L8_2.name = ""
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_locker
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  return L3_2
end

L4_1.tutor_drop = L37_1

function L37_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = L6_1
  L3_2 = L3_2()
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2._res
    L9_2 = L9_2[L8_2]
    L11_2 = L9_2
    L10_2 = L9_2.get
    L10_2 = L10_2(L11_2)
    L9_2._stored = L10_2
    L10_2 = L5_1
    L11_2 = L9_2
    L12_2 = A2_2[L7_2]
    if not L12_2 then
      L12_2 = 0
    end
    L13_2 = {}
    L13_2.name = ""
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L12_2 = L3_2
    L11_2 = L3_2.add_locker
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  return L3_2
end

L4_1.test_drop = L37_1
return L4_1

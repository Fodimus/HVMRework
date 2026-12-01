local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = 10
L4_1 = 3600

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A1_2.exec_time
  L5_2 = A0_2
  L4_2 = A0_2.get_current_attempts
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1
  if L4_2 >= L5_2 then
    L5_2 = A2_2.throw
    L6_2 = "promocode attempts limit exceeded"
    L5_2(L6_2)
  end
  L5_2 = A2_2.args
  L5_2 = L5_2.code
  L6_2 = A0_2.info
  L7_2 = L4_2 + 1
  L6_2.attempts = L7_2
  if L4_2 == 0 then
    L6_2 = A0_2.info
    L7_2 = L4_1
    L7_2 = L3_2 + L7_2
    L6_2.next_reset_at = L7_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_code_def
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L6_2.rewards
    if L7_2 then
      L8_2 = A0_2
      L7_2 = A0_2.is_applayed
      L9_2 = L5_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L7_2 = A2_2.throw
        L8_2 = "promocode already applyed"
        L7_2(L8_2)
      end
      L7_2 = {}
      A2_2.rewards = L7_2
      L7_2 = ipairs
      L8_2 = L6_2.rewards
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = {}
        L13_2 = L11_2.type
        L12_2.type = L13_2
        L13_2 = L11_2.amount
        L12_2.amount = L13_2
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A2_2.rewards
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
        L14_2 = A2_2
        L13_2 = A2_2.add_item
        L15_2 = A1_2
        L16_2 = L12_2
        L17_2 = {}
        L13_2(L14_2, L15_2, L16_2, L17_2)
      end
      L7_2 = L6_2.id
      L7_2 = A0_2[L7_2]
      L7_2.last_taken_at = L3_2
    end
  end
end

L2_1.try_apply_code = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  if not A2_2 or A2_2 == "" then
    L3_2 = "not_exist"
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_apply_limit
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = "limit"
    return L3_2
  else
    L4_2 = A0_2
    L3_2 = A0_2.get_code_def
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L3_2 = "not_exist"
      return L3_2
    else
      L4_2 = A0_2
      L3_2 = A0_2.is_applayed
      L5_2 = A2_2
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L3_2 = "used"
        return L3_2
      end
    end
  end
  L3_2 = "ready"
  return L3_2
end

L2_1.get_code_status = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = pairs
  L3_2 = L0_1.promocodes
  L3_2 = L3_2.by_id
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L6_2 then
      L7_2 = L6_2.enabled
      if L7_2 then
        L7_2 = L6_2.code
        if L7_2 == A1_2 then
          return L6_2
        end
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L2_1.get_code_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_code_def
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.id
    L3_2 = A0_2[L3_2]
    L3_2 = L3_2.last_taken_at
    L3_2 = L3_2 ~= 0
    return L3_2
  end
  L3_2 = false
  return L3_2
end

L2_1.is_applayed = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_attempts
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1
  L3_2 = L2_2 >= L3_2
  return L3_2
end

L2_1.is_apply_limit = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.info
  L2_2 = L2_2.next_reset_at
  if L2_2 ~= 0 then
    L2_2 = A0_2.info
    L2_2 = L2_2.next_reset_at
    if A1_2 > L2_2 then
      L2_2 = 0
      return L2_2
    end
  end
  L2_2 = A0_2.info
  L2_2 = L2_2.attempts
  return L2_2
end

L2_1.get_current_attempts = L5_1
return L2_1

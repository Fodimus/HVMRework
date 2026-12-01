local L0_1, L1_1
L0_1 = {}

function L1_1(A0_2)
  local L1_2
  L1_2 = A0_2.taken_at
  L1_2 = 0 < L1_2
  return L1_2
end

L0_1.is_taken = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.parent
  L2_2 = L1_2
  L1_2 = L1_2.get_rewards
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.rewards
  L2_2 = L2_2.by_id
  L3_2 = tonumber
  L4_2 = A0_2.key
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  return L2_2
end

L0_1.get_def = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_taken
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.progress_target
  if A1_2 >= L3_2 then
    L3_2 = L2_2.is_donate
    if L3_2 then
      L3_2 = A0_2.parent
      L4_2 = L3_2
      L3_2 = L3_2.have_pass
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = true
        return L3_2
      else
        L3_2 = false
        L4_2 = "pass"
        return L3_2, L4_2
      end
    end
    L3_2 = true
    return L3_2
  end
  L3_2 = false
  L4_2 = "progress"
  return L3_2, L4_2
end

L0_1.can_be_taken = L1_1

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A0_2
  L4_2 = A0_2.get_def
  L4_2 = L4_2(L5_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A1_2.rewards
  L7_2 = {}
  L8_2 = L4_2.reward_type
  L7_2.type = L8_2
  L8_2 = A3_2 or L8_2
  if not A3_2 then
    L8_2 = L4_2.reward_id
  end
  L7_2.id = L8_2
  L8_2 = L4_2.reward_amount
  L7_2.amount = L8_2
  L5_2(L6_2, L7_2)
  A0_2.taken_at = A2_2
end

L0_1.take = L1_1

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L4_2 = false
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L3_2.reward_type
    if L10_2 == L11_2 then
      L10_2 = L9_2.id
      if L10_2 then
        L10_2 = L9_2.id
        L11_2 = L3_2.reward_id
        if L10_2 ~= L11_2 then
          goto lbl_24
        end
      end
      L10_2 = L9_2.amount
      L11_2 = L3_2.reward_amount
      L10_2 = L10_2 + L11_2
      L9_2.amount = L10_2
      L4_2 = true
    end
    ::lbl_24::
  end
  if not L4_2 then
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A1_2
    L7_2 = {}
    L8_2 = L3_2.reward_type
    L7_2.type = L8_2
    L8_2 = L3_2.reward_id
    L7_2.id = L8_2
    L8_2 = L3_2.reward_amount
    L7_2.amount = L8_2
    L5_2(L6_2, L7_2)
  end
  A0_2.taken_at = A2_2
end

L0_1.collect_in_mail = L1_1
return L0_1

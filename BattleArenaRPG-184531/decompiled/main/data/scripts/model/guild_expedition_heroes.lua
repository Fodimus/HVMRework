local L0_1, L1_1, L2_1
L0_1 = {}
L1_1 = 86400

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_reset_time
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2 - L2_2
  L4_2 = L1_1
  if L3_2 >= L4_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = false
  return L3_2
end

L0_1.need_reset = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_reset_time
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = A1_2 - L2_2
  L5_2 = L1_1
  L4_2 = L4_2 / L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1
  L4_2 = L3_2 * L4_2
  L4_2 = L2_2 + L4_2
  L4_2 = L4_2 - A1_2
  return L4_2
end

L0_1.time_to_reset = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.need_reset
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.clear_units
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.clear_mercenary
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = L2_2.guild
  L4_2 = L4_2.ds
  L4_2 = L4_2.expedition
  L4_2 = L4_2.info
  L4_2 = L4_2.started_at
  L4_2 = A1_2 - L4_2
  L5_2 = L1_1
  L4_2 = L4_2 / L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.info
  L5_2 = L2_2.guild
  L5_2 = L5_2.ds
  L5_2 = L5_2.expedition
  L5_2 = L5_2.info
  L5_2 = L5_2.started_at
  L6_2 = L1_1
  L6_2 = L3_2 * L6_2
  L5_2 = L5_2 + L6_2
  L4_2.last_reset_at = L5_2
end

L0_1.reset = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.get_context
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.guild
  L2_2 = L2_2.ds
  L2_2 = L2_2.expedition
  L2_2 = L2_2.info
  L2_2 = L2_2.started_at
  L3_2 = A0_2.info
  L3_2 = L3_2.last_reset_at
  if L2_2 > L3_2 then
    L2_2 = L1_2.guild
    L2_2 = L2_2.ds
    L2_2 = L2_2.expedition
    L2_2 = L2_2.info
    L2_2 = L2_2.started_at
    if L2_2 then
      goto lbl_22
    end
  end
  L2_2 = A0_2.info
  L2_2 = L2_2.last_reset_at
  ::lbl_22::
  return L2_2
end

L0_1.get_last_reset_time = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.extra_fields
    L6_2 = L6_2[L4_2]
    if not L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.clear
      L6_2(L7_2)
    end
  end
end

L0_1.clear_units = L2_1

function L2_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2.mercenary_block_for = 0
end

L0_1.clear_mercenary = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.need_reset
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = not L3_2
  return L3_2
end

L0_1.mercenary_blocked = L2_1
return L0_1

local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = 86400

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.need_reset
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L8_2 = A0_2[L8_2]
    L9_2 = L8_2.used
    if L9_2 ~= 0 then
      L9_2 = false
      return L9_2
    end
  end
  L3_2 = true
  return L3_2
end

L1_1.check_units = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.need_reset
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2[A1_2]
  L4_2 = L3_2.used
  L4_2 = L4_2 ~= 0
  return L4_2
end

L1_1.unit_is_used = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.state
  L2_2 = L2_2.next_reset
  L3_2 = A1_2 > L2_2
  return L3_2
end

L1_1.need_reset = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.root
  L3_2 = L3_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.get_season_units
  L3_2, L4_2 = L3_2(L4_2)
  L6_2 = A0_2
  L5_2 = A0_2.need_reset
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_next_reset_time
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.clear
    L6_2(L7_2)
    L6_2 = A0_2.state
    L6_2.next_reset = L5_2
  end
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    L10_2 = L4_2[L10_2]
    if not L10_2 then
      L10_2 = L9_2.id
      L10_2 = A0_2[L10_2]
      L10_2.used = 1
    end
  end
end

L1_1.save_units = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.depths_chaos_settings
  L3_2 = L3_2.used_units_reset_time
  if not L3_2 then
    L3_2 = 0
  end
  L5_2 = L2_2
  L4_2 = L2_2.get_begin_of_the_day
  L6_2 = L3_2
  L7_2 = L2_1
  L7_2 = A1_2 + L7_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2.state
  L5_2 = L5_2.next_reset
  if L4_2 < L5_2 then
    L5_2 = A0_2.state
    L4_2 = L5_2.next_reset
  end
  return L4_2
end

L1_1.get_next_reset_time = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.state
  L2_2 = L2_2.resets
  L4_2 = A0_2
  L3_2 = A0_2.need_reset
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L2_2 = 0
  end
  L3_2 = L0_1.depths_chaos_settings
  L3_2 = L3_2.used_units_reset_price
  L4_2 = L2_2 + 1
  L4_2 = L3_2[L4_2]
  if not L4_2 then
    L5_2 = #L3_2
    L4_2 = L3_2[L5_2]
  end
  L5_2 = L4_2
  L6_2 = L2_2
  return L5_2, L6_2
end

L1_1.get_reset_cost = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_reset_cost
  L4_2 = A1_2.exec_time
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2.state
  L4_2 = L4_2.next_reset
  L6_2 = A0_2
  L5_2 = A0_2.clear
  L5_2(L6_2)
  L5_2 = A0_2.state
  L5_2.next_reset = L4_2
  L5_2 = A0_2.state
  L6_2 = L3_2 + 1
  L5_2.resets = L6_2
end

L1_1.do_reset = L3_1
return L1_1

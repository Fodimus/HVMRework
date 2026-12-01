local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.def
  L3_2 = L3_2.chest_type_name
  if L3_2 == "titans_advanced" then
    L4_2 = A0_2.parent
    L4_2 = L4_2.stat
    L5_2 = A0_2.parent
    L5_2 = L5_2.stat
    L5_2 = L5_2.advanced
    L5_2 = L5_2 + A1_2
    L4_2.advanced = L5_2
  end
end

L1_1.add_chest_open = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2.parent
  L3_2 = L3_2.stat
  L3_2 = L3_2[A2_2]
  L3_2 = L3_2 - A1_2
  if L3_2 < 0 then
    L3_2 = 0
  end
  L4_2 = A0_2.parent
  L4_2 = L4_2.stat
  L4_2[A2_2] = L3_2
end

L1_1.spend_chest_stat = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.parent
  L2_2 = L2_2.stat
  L2_2 = L2_2[A1_2]
  L3_2 = tonumber
  L4_2 = L2_2
  return L3_2(L4_2)
end

L1_1.get_chest_stat = L2_1

function L2_1(A0_2)
  local L1_2
  if A0_2 == "gold" then
    L1_2 = L0_1.currency
    L1_2 = L1_2.gold
    return L1_2
  elseif A0_2 == "gems" then
    L1_2 = L0_1.currency
    L1_2 = L1_2.gems
    return L1_2
  end
end

L1_1.get_currency = L2_1

function L2_1(A0_2)
  local L1_2
  L1_2 = L0_1.currency
  L1_2 = L1_2._tostring
  L1_2 = L1_2[A0_2]
  if L1_2 == "titans_coins" then
    L1_2 = "coins"
  elseif L1_2 == "none" then
    L1_2 = "advanced"
  end
  return L1_2
end

L1_1.get_currency_name = L2_1

function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L6_2 = A0_2
  L5_2 = A0_2.get_price
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = 1
  L8_2 = L1_1.get_currency_name
  L9_2 = A3_2
  L8_2 = L8_2(L9_2)
  if A4_2 then
    L9_2 = L6_2[L8_2]
    if L9_2 then
      L7_2 = L6_2[L8_2]
    end
  end
  L9_2 = L5_2[L8_2]
  if L9_2 then
    L9_2 = L5_2[L8_2]
    L9_2 = L9_2 * L7_2
    if L9_2 then
      goto lbl_23
    end
  end
  L9_2 = nil
  ::lbl_23::
  L10_2 = L7_2
  return L9_2, L10_2
end

L1_1.get_price_by_currency = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.def
  L2_2 = L2_2.cooldown
  if not L2_2 then
    L2_2 = false
    L3_2 = nil
    return L2_2, L3_2
  end
  L2_2 = A0_2.next_free_at
  L3_2 = true
  L4_2 = 0
  if A1_2 < L2_2 then
    L3_2 = false
    L4_2 = L2_2 - A1_2
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L1_1.free_available = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.exec_time
  L4_2 = A0_2.def
  L4_2 = L4_2.cooldown
  L4_2 = L3_2 + L4_2
  A0_2.next_free_at = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.add_chest_open
  L6_2 = 1
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L1_1.on_free_opened = L2_1

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.exec_time
  L6_2 = A0_2
  L5_2 = A0_2.taken_today
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2 + A2_2
  A0_2.taken_during_day = L6_2
  L6_2 = A0_2.next_reset_at
  if L4_2 >= L6_2 then
    L7_2 = A1_2
    L6_2 = A1_2.get_begin_of_local_day
    L8_2 = 0
    L9_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = L6_2 + 86400
    A0_2.next_reset_at = L7_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.add_chest_open
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2(L7_2, L8_2, L9_2)
end

L1_1.on_opened = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = "gold"
  L3_2 = "gems"
  L4_2 = "coins"
  L5_2 = "advanced"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  return L1_2
end

L1_1.get_price_currency = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  if not A0_2 then
    return
  end
  L3_2 = A0_2.by_num
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L4_2 = A0_2.by_num
    L4_2 = L4_2[1]
    if L4_2 then
      L4_2 = A0_2.by_num
      L5_2 = A0_2.by_num_sorted
      L5_2 = #L5_2
      L3_2 = L4_2[L5_2]
    end
  end
  if L3_2 then
    L4_2 = L3_2.price
    if L4_2 then
      L4_2 = L3_2.price
      L4_2 = L4_2[1]
      if L4_2 then
        L4_2 = L3_2.price
        L4_2 = L4_2[A2_2]
        if not L4_2 then
          L4_2 = L3_2.price
          L5_2 = L3_2.price
          L5_2 = #L5_2
          L4_2 = L4_2[L5_2]
        end
        L5_2 = L3_2.mult
        return L4_2, L5_2
      end
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L3_2 = A0_2.get_price_currency
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.taken_today
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = ipairs
  L8_2 = L3_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L2_1
    L13_2 = A0_2.def
    L14_2 = L11_2
    L15_2 = "_price"
    L14_2 = L14_2 .. L15_2
    L13_2 = L13_2[L14_2]
    L14_2 = L6_2 + 1
    L15_2 = A2_2
    L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2)
    if L12_2 then
      L4_2[L11_2] = L12_2
      if L13_2 then
        L5_2[L11_2] = L13_2
      end
    end
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L1_1.get_price = L3_1

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.next_reset_at
  if A1_2 >= L2_2 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = A0_2.taken_during_day
  return L2_2
end

L1_1.taken_today = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.chest_type_name
  if L1_2 == "titans_mythical" then
    L1_2 = L0_1.currency
    L1_2 = L1_2.none
    return L1_2
  else
    L1_2 = L0_1.currency
    L1_2 = L1_2.titans_coins
    return L1_2
  end
end

L1_1.get_base_currency = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.parent
  L3_2 = L3_2.stat
  L4_2 = "seed_"
  L5_2 = A2_2
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  if L3_2 == 0 then
    L4_2 = A1_2.rand
    L5_2 = L4_2
    L4_2 = L4_2.rand32
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
  end
  return L3_2
end

L1_1.get_seed = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.parent
  L2_2 = L2_2.stat
  L3_2 = "seed_"
  L4_2 = A0_2.def
  L4_2 = L4_2.id
  L3_2 = L3_2 .. L4_2
  L2_2[L3_2] = A1_2
end

L1_1.set_seed = L3_1
return L1_1

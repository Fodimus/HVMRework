local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.actions.simple"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L2_1
L3_1 = L3_1(L4_1)
L3_1.name = "offer_shop_daily_pack"

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.started_at
  L3_2 = A1_2 - L3_2
  L4_2 = L2_2.def
  L4_2 = L4_2.length
  L3_2 = L3_2 < L4_2
  L4_2 = L2_2.active
  if L4_2 then
    L4_2 = not L3_2
  end
  L5_2 = nil
  L6_2 = L2_2.start_at
  if L6_2 then
    L6_2 = L2_2.start_at
    if 0 < L6_2 then
      L6_2 = L2_2.start_at
      L7_2 = L2_2.def
      L7_2 = L7_2.length
      L5_2 = L6_2 + L7_2
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L3_1.need_start = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.need_start
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "[offer_shop_daily_pack] false attempt to start"
    L2_2(L3_2)
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "[offer_shop_daily_pack] action start"
  L5_2 = A1_2.exec_time
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.start_at
  A0_2.started_at = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.next_pack
  L3_2 = L3_2(L4_2)
  A0_2.selected_pack = L3_2
end

L3_1.start = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = L1_1.daily_offer
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.disabled
    if not L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L1_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      L8_2 = L7_2.id
      L9_2 = A0_2.selected_pack
      if L8_2 > L9_2 then
        L2_2 = L7_2.id
        break
      end
    end
  end
  if L2_2 == 0 then
    L3_2 = L1_2[1]
    L3_2 = L3_2.id
    if L3_2 then
      goto lbl_31
    end
  end
  L3_2 = L2_2
  ::lbl_31::
  return L3_2
end

L3_1.next_pack = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = A0_2.started_at
  if A1_2 > L3_2 then
    L3_2 = A0_2.selected_pack
    if L3_2 then
      goto lbl_10
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.next_pack
  L3_2 = L3_2(L4_2)
  ::lbl_10::
  if L3_2 and L3_2 ~= 0 then
    L4_2 = L1_1.daily_offer
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    if L4_2 then
      L5_2 = L4_2.packs
      if L5_2 then
        L5_2 = ipairs
        L6_2 = L4_2.packs
        L5_2, L6_2, L7_2 = L5_2(L6_2)
        for L8_2, L9_2 in L5_2, L6_2, L7_2 do
          L10_2 = L1_1.daily_offer_items
          L10_2 = L10_2.by_pack_id
          L10_2 = L10_2[L9_2]
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L2_2
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
        end
      end
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L2_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  return L2_2
end

L3_1.get_packs = L4_1
return L3_1

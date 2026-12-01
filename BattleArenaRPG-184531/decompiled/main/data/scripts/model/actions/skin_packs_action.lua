local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = require
L5_1 = "model.actions.timetable_base"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)
L3_1.name = "skin_packs"

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A0_2
  L4_2 = A0_2.get_donate_pack
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A2_2.rewards
  L7_2 = {}
  L8_2 = L2_1.reward_type
  L8_2 = L8_2.skin
  L7_2.type = L8_2
  L8_2 = L4_2.item_id
  L7_2.id = L8_2
  L7_2.amount = 1
  L5_2(L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L2_1.skin_currency
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L4_2[L9_2]
    if 0 < L10_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A2_2.rewards
      L13_2 = {}
      L14_2 = L2_1.reward_type
      L14_2 = L14_2[L9_2]
      L13_2.type = L14_2
      L13_2.amount = L10_2
      L11_2(L12_2, L13_2)
    end
  end
end

L3_1.do_purchase = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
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
  L6_2 = A0_2
  L5_2 = A0_2.next_action_info
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2 or L6_2
  if L5_2 then
    L6_2 = L5_2.start_at
  end
  L7_2 = L4_2
  L8_2 = L6_2
  return L7_2, L8_2
end

L3_1.need_start = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_local_time
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.skin_packs
  L3_2 = L3_2.by_id_sorted
  L4_2 = #L3_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2[L7_2]
    L9_2 = L8_2.start_at
    if L2_2 >= L9_2 then
      L9_2 = L7_2 + 1
      L9_2 = L3_2[L9_2]
      return L9_2
    end
  end
end

L3_1.next_action_info = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.need_start
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "[skin_packs] false attempt to start"
    L2_2(L3_2)
    return
  end
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "[skin_packs] action start"
  L5_2 = A1_2.exec_time
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.start_at
  A0_2.started_at = L3_2
end

L3_1.start = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end

L3_1.get_info = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.start_at
  return L3_2
end

L3_1.need_anounce = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  if not A2_2 then
    L3_2 = {}
    L4_2 = A1_2.skins
    L3_2.items = L4_2
    A2_2 = L3_2
  end
  return A2_2
end

L3_1.patch_sale_def = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = pairs
  L5_2 = L3_2.sale_def
  L5_2 = L5_2.items
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.donate_id
    if A1_2 == L9_2 then
      return L8_2
    end
  end
  L4_2 = nil
  return L4_2
end

L3_1.get_donate_pack = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2.sale_def
  L5_2 = L5_2.items
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.skin
    L9_2 = L9_2.hero_id
    if L9_2 == A1_2 then
      L9_2 = true
      return L9_2
    end
  end
  L4_2 = false
  return L4_2
end

L3_1.was_used_recently = L4_1
return L3_1

local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.actions.simple"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = L2_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L3_1.name = "start_offer"

function L4_1()
  local L0_2, L1_2
  L0_2 = L0_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L3_1.day_reset_time = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_end_time
    L4_2 = L4_2(L5_2)
    L5_2 = {}
    L6_2 = L3_2.name
    L5_2.name = L6_2
    L5_2.def = L3_2
    L6_2 = L3_2.mul
    L5_2.mul = L6_2
    L5_2.active = true
    L6_2 = A0_2.started_at
    L5_2.start_at = L6_2
    L5_2.end_at = L4_2
    return L5_2
  end
  L4_2 = {}
  L5_2 = A0_2.name
  L4_2.name = L5_2
  L4_2.def = L3_2
  L4_2.active = false
  return L4_2
end

L3_1.get_info = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.started_at
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_end_time
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2 <= L2_2
  return L3_2
end

L3_1.is_active = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.started_at
  L3_2 = L1_2.length
  L2_2 = L2_2 + L3_2
  return L2_2
end

L3_1.get_end_time = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.started_at
  if 0 < L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = L0_1.action_settings
  L4_2 = L4_2.start_offer_max_level
  if L3_2 > L4_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L5_2 = L3_2.level
  if L4_2 < L5_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.tutorial
  L4_2 = L4_2.intro
  if L4_2 < 100 then
    L4_2 = false
    return L4_2
  end
  L4_2 = true
  return L4_2
end

L3_1.need_start = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.need_start
  L5_2 = A1_2
  L6_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L3_2 = A2_2.throw
    L4_2 = "[start_offer] action not need start"
    L3_2(L4_2)
  end
  L3_2 = A1_2.exec_time
  A0_2.started_at = L3_2
end

L3_1.start = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[start_offer] action not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
  end
  L5_2 = A2_2.args
  L5_2 = L5_2.product_id
  L6_2 = L0_1.start_offer_packs
  L6_2 = L6_2.by_donate_id
  L6_2 = L6_2[L5_2]
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[start_offer] not found pack def for product "
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
    return
  end
  L8_2 = A0_2
  L7_2 = A0_2.pack_can_buy
  L9_2 = A1_2
  L10_2 = L6_2.id
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if not L7_2 then
    L7_2 = A2_2.throw
    L8_2 = "[start_offer] cant buy pack"
    L7_2(L8_2)
  end
  L7_2 = ipairs
  L8_2 = L6_2.variants
  L8_2 = L8_2.by_n_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A2_2.rewards
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
end

L3_1.do_purchase = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = 1
  L4_2 = A2_2 - 1
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.start_offer_packs
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.donate_id
    L9_2 = A1_2.model
    L9_2 = L9_2.donate
    L9_2 = L9_2[L8_2]
    L10_2 = L9_2.last_purchased_at
    if L10_2 == 0 then
      L10_2 = false
      return L10_2
    end
  end
  L3_2 = true
  return L3_2
end

L3_1.pack_can_buy = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = L0_1.start_offer_packs
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.donate_id
    L8_2 = A1_2.model
    L8_2 = L8_2.donate
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.last_purchased_at
    if L9_2 == 0 then
      L9_2 = true
      return L9_2
    end
  end
  L2_2 = false
  return L2_2
end

L3_1.have_pack = L4_1
return L3_1

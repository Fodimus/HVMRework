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
L3_1.name = "titans_spark_pack"

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.action_settings
  L2_2 = L2_2.titans_spark_pack_global_time
  if L2_2 then
    L3_2 = 0
    if L3_2 then
      goto lbl_12
    end
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  ::lbl_12::
  L4_2 = A1_2 + L3_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L3_1.get_local_time = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = ipairs
  L5_2 = A3_2.sale
  L5_2 = L5_2.variants
  L5_2 = L5_2.by_n_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L2_1.reward_type
    L10_2 = L10_2.item
    if L9_2 == L10_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A2_2.rewards
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = L8_2.type
      L10_2 = L2_1.reward_type
      L10_2 = L10_2.gems
      if L9_2 == L10_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A2_2.rewards
        L11_2 = {}
        L12_2 = L2_1.reward_type
        L12_2 = L12_2.gems
        L11_2.type = L12_2
        L12_2 = A1_2.model
        L12_2 = L12_2.user
        L13_2 = L12_2
        L12_2 = L12_2.get_vip_bonus_gems
        L14_2 = L8_2.amount
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.amount = L12_2
        L9_2(L10_2, L11_2)
      end
    end
  end
end

L3_1.take_pack = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[titans_spark_pack] action not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
  end
  L5_2 = A2_2.args
  L5_2 = L5_2.product_id
  L7_2 = A0_2
  L6_2 = A0_2.get_pack_by_product_id
  L8_2 = L5_2
  L9_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[titans_spark_pack] not found action def for product "
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
    return
  end
  L8_2 = A0_2
  L7_2 = A0_2.take_pack
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = L6_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
end

L3_1.do_purchase = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    return
  end
  L4_2 = ipairs
  L5_2 = L3_2.def
  L5_2 = L5_2.packs
  L5_2 = L5_2.by_num_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.donate
    if L9_2 then
      L9_2 = L8_2.donate
      L9_2 = L9_2.id
      if L9_2 == A1_2 then
        return L8_2
      end
    end
  end
end

L3_1.get_pack_by_product_id = L4_1
return L3_1

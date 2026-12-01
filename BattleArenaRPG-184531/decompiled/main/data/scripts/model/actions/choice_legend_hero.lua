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
L3_1.name = "choice_legend_hero"

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.action_settings
  L2_2 = L2_2.choice_legend_hero_global_time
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
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2.stone_id
  if L4_2 == 0 then
    L5_2 = A2_2.throw
    L6_2 = "not found stone for purchase"
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_info
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.active
  if not L6_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[choice_legend_hero]: action not active"
    L6_2(L7_2)
  end
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L7_2 = nil
  L8_2 = ipairs
  L9_2 = L5_2.sale_def
  L9_2 = L9_2.variants
  L9_2 = L9_2.by_id_sorted
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.donate_id
    if L13_2 == L6_2 then
      L7_2 = L12_2.count
      break
    end
  end
  if not L7_2 then
    L8_2 = A2_2.throw
    L9_2 = "sale not exist"
    L8_2(L9_2)
  end
  L8_2 = table
  L8_2 = L8_2.insert
  L9_2 = A2_2.rewards
  L10_2 = {}
  L10_2.id = L4_2
  L10_2.amount = L7_2
  L11_2 = L2_1.reward_type
  L11_2 = L11_2.item
  L10_2.type = L11_2
  L8_2(L9_2, L10_2)
  A0_2.stone_id = 0
end

L3_1.do_purchase = L4_1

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
  A0_2.stone_id = A1_2
end

L3_1.set_stone = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L1_1
    L4_2 = L3_2
    L3_2 = L3_2.get_action_extra_data
    L5_2 = L2_2.def
    return L3_2(L4_2, L5_2)
  end
  L3_2 = {}
  return L3_2
end

L3_1.get_reward_data = L4_1
return L3_1

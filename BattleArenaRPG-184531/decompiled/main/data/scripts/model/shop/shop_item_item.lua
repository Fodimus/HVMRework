local L0_164658, L4_164662, L5_164663 = require, "model.constants", nil
L0_164658 = L0_164658(L4_164662)
L4_164662 = require
L5_164663 = "utils.common"
L4_164662 = L4_164662(L5_164663)
L5_164663 = require
local L5_164663, L3_164661 = L5_164663("model.defs"), "model.defs"

function L3_164661(A0_164665)
  L7_164672 = A0_164665
  local L1_164666, L6_164671, L7_164672, L8_164673, L9_164674 = "stone_by_", A0_164665.get_currency, A0_164665, nil, nil
  L6_164671 = L6_164671(L7_164672)
  L7_164672 = L0_164658.currency
  L7_164672 = L7_164672.relic_coins
  if L6_164671 == L7_164672 then
    L6_164671 = "expedition_coins"
    if L6_164671 then
      goto lbl_13
    end
  end
  L7_164672 = A0_164665
  L6_164671 = A0_164665.get_currency_name
  L6_164671 = L6_164671(L7_164672)
  ::lbl_13::
  L1_164666 = L1_164666 .. L6_164671
  L6_164671 = log
  L6_164671 = L6_164671.debug
  L7_164672 = "pricing_name:"
  L8_164673 = L1_164666
  L6_164671(L7_164672, L8_164673)
  L6_164671 = L2_164660.pricing_system
  L7_164672 = "max_"
  L8_164673 = L1_164666
  L9_164674 = "_times"
  L7_164672 = L7_164672 .. L8_164673 .. L9_164674
  L6_164671 = L6_164671[L7_164672]
  if not L6_164671 then
    L6_164671 = error
    L7_164672 = "not found max times for "
    L8_164673 = L1_164666
    L7_164672 = L7_164672 .. L8_164673
    L6_164671 = L6_164671(L7_164672)
  end
  L7_164672 = math
  L7_164672 = L7_164672.min
  L9_164674 = A0_164665
  L8_164673 = A0_164665.get_buy_count
  L8_164673 = L8_164673(L9_164674)
  L8_164673 = L8_164673 + 1
  L9_164674 = L6_164671
  L7_164672 = L7_164672(L8_164673, L9_164674)
  L8_164673 = L2_164660.pricing_system
  L8_164673 = L8_164673.by_times
  L8_164673 = L8_164673[L7_164672]
  L8_164673 = L8_164673[L1_164666]
  L9_164674 = L8_164673
  while L6_164671 > L7_164672 do
    L9_164674 = L9_164674 + L2_164660.pricing_system.by_times[L7_164672 + 1][L1_164666]
  end
  return L8_164673, L9_164674, L6_164671
end

local L6_164664 = L4_164662.class
L6_164664 = L6_164664(require("model.shop.shop_item"))

function L6_164664.get_def(A0_164675)
  local L1_164676 = L2_164660.items.by_id[A0_164675:get_id()]
  if not L2_164660.items.by_id[A0_164675:get_id()] then
    L1_164676 = error
    local L4_164679 = "unknown item in shop ", A0_164675:get_id()
    L4_164679 = L4_164679 .. A0_164675:get_id()
    L1_164676 = L1_164676(L4_164679)
  end
  return L1_164676
end

function L6_164664.get_unlock_level(A0_164680)
  local L1_164681, L2_164682 = A0_164680:get_shop():get_def(), A0_164680:get_shop()
  L2_164682 = L1_164681.slots
  L2_164682 = L2_164682.by_id
  local L3_164683, L4_164684 = A0_164680:get_slot_id(), A0_164680
  L2_164682 = L2_164682[L3_164683]
  if L2_164682 then
    L3_164683 = L2_164682.unlock_level
    if L3_164683 then
      goto lbl_16
    end
  end
  L3_164683 = nil
  ::lbl_16::
  return L3_164683
end

function L6_164664._get_progressive_price_accessor(A0_164685)
  local L1_164686, L2_164687 = A0_164685:get_def(), A0_164685
  L1_164686 = L1_164686.category
  L2_164687 = L0_164658.item_category_types
  L2_164687 = L2_164687.soul_stone
  if L1_164686 == L2_164687 then
    L1_164686 = L3_164661
    return L1_164686
  end
end

function L6_164664._get_rewards(A0_164688, A1_164689)
  local L2_164690
  L2_164690 = {}
  local L3_164691 = table.insert, L2_164690
  local L4_164692 = L2_164690, {
    type = L0_164658.reward_type.item
  }
  local L7_164694 = {
    type = L0_164658.reward_type.item
  }, A0_164688:get_id()
  L7_164694.id = A0_164688:get_id()
  L7_164694.amount = A1_164689
  L3_164691(L4_164692, L7_164694)
  return L2_164690
end

return L6_164664

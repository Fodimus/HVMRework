local L0_134640, L6_134646 = require, "utils.common"
L0_134640 = L0_134640(L6_134646)
L6_134646 = require
local L6_134646, L2_134642 = L6_134646("model.commands.base"), "model.commands.base"
L2_134642 = require
local L2_134642, L3_134643 = L2_134642("model.defs"), "model.defs"
L3_134643 = require
L3_134643 = L3_134643("model.constants")
local L4_134644 = L0_134640.class, L6_134646
local L4_134644, L5_134645 = L4_134644(L6_134646), L6_134646
L5_134645 = {}
L5_134645.relic_id = {type = "int"}
L5_134645.relic_tag = {type = "string"}
L5_134645.count = {type = "int"}
L5_134645.is_titan = {type = "boolean", optional = true}
L4_134644.arguments_def = L5_134645

function L5_134645(A0_134647, A1_134648)
  local L3_134649 = L4_134644.baseclass._init, A0_134647, "sell_relic"
  local L4_134650 = A0_134647, "sell_relic", A1_134648
  L3_134649(L4_134650, "sell_relic", A1_134648)
  local L5_134651 = "sell_relic"
end

L4_134644._init = L5_134645

function L5_134645(A0_134652, A1_134653)
  if A0_134652.args.is_titan then
    A0_134652:execute_impl_titan_relic(A1_134653)
  else
    local L3_134654 = A0_134652.execute_impl_hero_relic, A0_134652, A1_134653
    L3_134654(A0_134652, A1_134653)
    local L4_134655 = A0_134652
  end
end

L4_134644.execute_impl = L5_134645

function L5_134645(A0_134656, A1_134657)
  local L2_134658, L3_134659
  L2_134658 = A0_134656.args
  local L2_134658, L7_134663, L8_134664 = L2_134658.relic_id, nil, nil
  L3_134659 = A0_134656.args
  L3_134659 = L3_134659.count
  L7_134663 = A0_134656.assert
  L8_134664 = 0 < L3_134659
  L7_134663(L8_134664, "count must be positive")
  L7_134663 = L2_134642.relics
  L7_134663 = L7_134663.by_id
  L7_134663 = L7_134663[L2_134658]
  if not L7_134663 then
    L8_134664 = A0_134656.throw
    L8_134664("not found def relics for relic_id")
    local L6_134662 = "not found def relics for relic_id"
  end
  L8_134664 = L3_134643.currency
  L8_134664 = L8_134664.relic_coins
  L6_134662 = L7_134663.sell_price
  L6_134662 = L6_134662 or 0
  if L2_134642.relics_destroy.by_id[L7_134663.quality or 1] then
  end
  A0_134656.sell_currency = L8_134664
  A0_134656.currency_received = L6_134662 * L3_134659
  if {
    type = L3_134643.reward_type.item,
    id = L2_134642.relics_destroy.by_id[L7_134663.quality or 1].item_id,
    amount = L2_134642.relics_destroy.by_id[L7_134663.quality or 1].amount * L3_134659
  } then
    A0_134656.rewards = {
      {
        type = L3_134643.reward_type.item,
        id = L2_134642.relics_destroy.by_id[L7_134663.quality or 1].item_id,
        amount = L2_134642.relics_destroy.by_id[L7_134663.quality or 1].amount * L3_134659
      }
    }
    local L9_134665, L10_134666 = {
      type = L3_134643.reward_type.item,
      id = L2_134642.relics_destroy.by_id[L7_134663.quality or 1].item_id,
      amount = L2_134642.relics_destroy.by_id[L7_134663.quality or 1].amount * L3_134659
    }, L2_134642.relics_destroy.by_id[L7_134663.quality or 1], A0_134656.add_item, A0_134656, A1_134657
    local L11_134667 = A0_134656.add_item, A0_134656, A1_134657, L9_134665
    local L12_134668 = A0_134656, A1_134657, L9_134665, A0_134656
    L11_134667(L12_134668, A1_134657, L9_134665, A0_134656)
    local L13_134669 = A1_134657
  end
end

L4_134644.execute_impl_hero_relic = L5_134645

function L5_134645(A0_134670, A1_134671)
  local L2_134672, L3_134673
  L2_134672 = A0_134670.args
  L2_134672 = L2_134672.relic_id
  L3_134673 = A0_134670.args
  L3_134673 = L3_134673.count
  local L4_134674 = A0_134670.assert
  L4_134674(0 < L3_134673, "count must be positive")
  L4_134674 = L2_134642.titans_relics
  L4_134674 = L4_134674.by_id
  L4_134674 = L4_134674[L2_134672]
  if not L4_134674 then
    local L5_134675 = A0_134670.throw, "not found def titans_relics for relic_id"
    L5_134675("not found def titans_relics for relic_id")
    local L6_134676 = "not found def titans_relics for relic_id"
  end
  L5_134675 = L3_134643.currency
  L5_134675 = L5_134675.titans_coins
  L6_134676 = L4_134674.sell_price
  L6_134676 = L6_134676 or 0
  A0_134670.sell_currency = L5_134675
  A0_134670.currency_received = L6_134676 * L3_134673
  A1_134671.ds.inventory:subtract_titans_relic(L2_134672, A0_134670.args.relic_tag, L3_134673)
  local L7_134677, L8_134678 = A0_134670.add_item, A0_134670, A1_134671
  local L9_134679 = A1_134671, {
    type = L3_134643.reward_type.titans_coins,
    amount = A0_134670.currency_received
  }
  local L10_134680 = {
    type = L3_134643.reward_type.titans_coins,
    amount = A0_134670.currency_received
  }, A0_134670
  L7_134677(L8_134678, L9_134679, L10_134680, A0_134670)
  local L11_134681 = A0_134670
end

L4_134644.execute_impl_titan_relic = L5_134645
return L4_134644

local L0_134614, L7_134621 = require, "utils.common"
L0_134614 = L0_134614(L7_134621)
L7_134621 = require
local L7_134621, L2_134616 = L7_134621("model.commands.base"), "model.commands.base"
L2_134616 = require
local L2_134616, L3_134617 = L2_134616("model.defs"), "model.defs"
L3_134617 = require
local L3_134617, L4_134618 = L3_134617("model.hero"), "model.hero"
L4_134618 = require
L4_134618 = L4_134618("model.constants")
local L5_134619 = L0_134614.class, L7_134621
local L5_134619, L6_134620 = L5_134619(L7_134621), L7_134621
L6_134620 = {}
L6_134620.item_id = {type = "number"}
L6_134620.count = {type = "int"}
L5_134619.arguments_def = L6_134620

function L6_134620(A0_134622, A1_134623)
  local L3_134624 = L5_134619.baseclass._init, A0_134622, "sell_item"
  local L4_134625 = A0_134622, "sell_item", A1_134623
  L3_134624(L4_134625, "sell_item", A1_134623)
  local L5_134626 = "sell_item"
end

L5_134619._init = L6_134620

function L6_134620(A0_134627, A1_134628)
  local L2_134629, L3_134630
  L2_134629 = A0_134627.args
  local L2_134629, L7_134634 = L2_134629.item_id, nil
  L3_134630 = A0_134627.args
  L3_134630 = L3_134630.count
  L7_134634 = A0_134627.assert
  local L5_134632 = 0 < L3_134630, "count must be positive"
  L7_134634(L5_134632, "count must be positive")
  local L6_134633 = "count must be positive"
  L7_134634 = L2_134616.items
  L7_134634 = L7_134634.by_id
  L7_134634 = L7_134634[L2_134629]
  L5_134632 = nil
  if not L7_134634 then
    L6_134633 = L2_134616.titans_items
    L6_134633 = L6_134633.by_id
    L7_134634 = L6_134633[L2_134629]
    L5_134632 = true
  end
  L6_134633 = L4_134618.currency
  L6_134633 = L6_134633.gold
  A0_134627.sell_currency = L6_134633
  A0_134627.currency_received = (L7_134634.sell_price or 0) * L3_134630
  if L5_134632 then
    local L12_134639 = L7_134634.sell_price or 0, A1_134628.ds.inventory:subtract_titans_item(A0_134627, L2_134629, L3_134630)
    repeat
      do break end -- pseudo-goto
      A1_134628.ds.inventory:subtract_item(L2_134629, L3_134630)
    until true
  end
  local L9_134636 = A1_134628.ds.user.add_gold, A1_134628.ds.user, L12_134639 * L3_134630
  local L10_134637 = A1_134628.ds.user, L12_134639 * L3_134630, A0_134627
  L9_134636(L10_134637, L12_134639 * L3_134630, A0_134627)
  local L11_134638 = L12_134639 * L3_134630
end

L5_134619.execute_impl = L6_134620
return L5_134619

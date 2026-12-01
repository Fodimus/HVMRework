local L0_169175 = require, "utils.common"
local L0_169175, L1_169176 = L0_169175("utils.common"), "utils.common"
L1_169176 = require
local L1_169176, L2_169177 = L1_169176("model.defs"), "model.defs"
L2_169177 = require
L2_169177 = L2_169177("model.titans.shop.shop_item")
local L3_169178 = L0_169175.class, L2_169177
local L3_169178, L4_169179 = L3_169178(L2_169177), L2_169177

function L4_169179(A0_169180)
  local L1_169181, L2_169182, L3_169183
  L1_169181 = L1_169176.titans_shop_slots
  L1_169181 = L1_169181.by_type
  L2_169182 = A0_169180.slot_type
  L1_169181 = L1_169181[L2_169182]
  if L1_169181 then
    L2_169182 = L1_169181.variants
    L2_169182 = L2_169182.by_id
    L3_169183 = A0_169180.variant_id
    L2_169182 = L2_169182[L3_169183]
    return L2_169182
  end
end

L3_169178.get_def = L4_169179
return L3_169178

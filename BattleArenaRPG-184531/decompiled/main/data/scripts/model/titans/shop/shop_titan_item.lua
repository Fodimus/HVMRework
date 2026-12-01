local L0_169184 = require, "utils.common"
local L0_169184, L1_169185 = L0_169184("utils.common"), "utils.common"
L1_169185 = require
local L1_169185, L2_169186 = L1_169185("model.defs"), "model.defs"
L2_169186 = require
L2_169186 = L2_169186("model.titans.shop.shop_item")
local L3_169187 = L0_169184.class, L2_169186
local L3_169187, L4_169188 = L3_169187(L2_169186), L2_169186

function L4_169188(A0_169189)
  local L1_169190
  L1_169190 = L1_169185.titans_items
  L1_169190 = L1_169190.by_id
  local L2_169191, L3_169192 = A0_169189:get_id(), A0_169189
  L1_169190 = L1_169190[L2_169191]
  return L1_169190
end

L3_169187.get_def = L4_169188
return L3_169187

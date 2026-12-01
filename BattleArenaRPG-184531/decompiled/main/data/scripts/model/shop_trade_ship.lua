local L0_165230 = require, "utils.common"
local L0_165230, L1_165231 = L0_165230("utils.common"), "utils.common"
L1_165231 = require
local L1_165231, L2_165232 = L1_165231("model.defs"), "model.defs"
L2_165232 = require
local L2_165232, L3_165233 = L2_165232("model.constants"), "model.constants"
L3_165233 = require
L3_165233 = L3_165233("model.shop")
local L4_165234 = L0_165230.class, L3_165233
local L4_165234, L5_165235 = L4_165234(L3_165233), L3_165233
L4_165234.category = "trade_ship"

function L5_165235(A0_165236, A1_165237)
  local L3_165238 = L4_165234.baseclass._special_shop_available_for_roll, A0_165236, A1_165237
  do return L3_165238(A0_165236, A1_165237) end
  local L4_165239 = A0_165236
end

L4_165234.check_roll = L5_165235

function L5_165235(A0_165240, A1_165241, A2_165242)
  local L4_165243 = L4_165234.baseclass._roll_special_shop, A0_165240, A1_165241
  local L5_165244 = A0_165240, A1_165241, A2_165242
  do return L4_165243(L5_165244, A1_165241, A2_165242) end
  local L6_165245 = A1_165241
end

L4_165234.roll = L5_165235

function L5_165235(A0_165246, A1_165247)
  local L3_165248 = L4_165234.baseclass._is_special_summoned, A0_165246, A1_165247
  do return L3_165248(A0_165246, A1_165247) end
  local L4_165249 = A0_165246
end

L4_165234.is_summoned = L5_165235

function L5_165235(A0_165250, A1_165251)
  local L3_165252 = L4_165234.baseclass._lost_time, A0_165250, A1_165251
  do return L3_165252(A0_165250, A1_165251) end
  local L4_165253 = A0_165250
end

L4_165234.lost_time = L5_165235

function L5_165235(A0_165254)
  do return L4_165234.baseclass._can_summon_special_shop(A0_165254) end
  local L2_165255 = L4_165234.baseclass._can_summon_special_shop
end

L4_165234.can_summoned_permanently = L5_165235

function L5_165235(A0_165256, A1_165257)
  local L3_165258 = L4_165234.baseclass._summon_permanently_special_shop, A0_165256, A1_165257
  do return L3_165258(A0_165256, A1_165257) end
  local L4_165259 = A0_165256
end

L4_165234.summon_permanently = L5_165235
return L4_165234

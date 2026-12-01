local L0_145075 = require, "utils.common"
local L0_145075, L1_145076 = L0_145075("utils.common"), "utils.common"
L1_145076 = require
local L1_145076, L2_145077 = L1_145076("model.defs"), "model.defs"
L2_145077 = require
local L2_145077, L3_145078 = L2_145077("model.constants"), "model.constants"
L3_145078 = require
L3_145078 = L3_145078("model.depths_chaos.shop")
local L4_145079 = L0_145075.class, L3_145078
local L4_145079, L5_145080 = L4_145079(L3_145078), L3_145078
L4_145079.category = "depths_chaos_souls"

function L5_145080(A0_145081)
  return L1_145076.depths_chaos_souls_shop
end

L4_145079.get_def = L5_145080

function L5_145080(A0_145082)
  return L1_145076.depths_chaos_souls_shop_slots
end

L4_145079.get_slots_def = L5_145080

function L5_145080(A0_145083)
  local L1_145084
  L1_145084 = A0_145083.root
  local L1_145084, L4_145087 = L1_145084.depths_chaos, nil
  L4_145087 = L1_145084.get_active_season
  local L4_145087, L3_145086 = L4_145087(L1_145084)
  if L3_145086 then
    return L3_145086.souls_avatars_sale
  end
end

L4_145079.get_avatars_sale = L5_145080

function L5_145080(A0_145088)
  local L1_145089
  L1_145089 = L2_145077.currency
  L1_145089 = L1_145089.depths_chaos_souls
  return L1_145089
end

L4_145079.get_currency = L5_145080

function L5_145080(A0_145090, A1_145091)
  L9_145099 = A0_145090.root
  local L8_145098, L9_145099 = A0_145090.root.get_context, A0_145090.root
  L8_145098 = L8_145098(L9_145099)
  L9_145099 = L1_145076.depths_chaos_settings
  L9_145099 = L9_145099.shop_reset_time
  local L4_145094, L5_145095 = L8_145098.get_begin_of_the_day, L8_145098, L9_145099
  local L6_145096 = L9_145099, A1_145091
  local L4_145094, L7_145097 = L4_145094(L5_145095, L6_145096, A1_145091), A1_145091
  L5_145095 = nil
  L6_145096 = A0_145090.config
  L6_145096 = L6_145096.last_reset_at
  if L4_145094 > L6_145096 then
    L5_145095 = 1
  else
    L6_145096 = A0_145090.config
    L6_145096 = L6_145096.reset_times
    L5_145095 = L6_145096 + 1
  end
  L6_145096 = L1_145076.depths_chaos_settings
  L6_145096 = L6_145096.souls_shop_reset_price
  L7_145097 = L6_145096[L5_145095]
  L7_145097 = L7_145097 or L6_145096[#L6_145096]
  return L7_145097, L2_145077.currency.gems
end

L4_145079.get_paid_reset_price = L5_145080
return L4_145079

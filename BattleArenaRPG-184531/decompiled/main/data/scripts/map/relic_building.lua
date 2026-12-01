local L0_105566 = require, "utils.common"
local L0_105566, L1_105567 = L0_105566("utils.common"), "utils.common"
L1_105567 = require
local L1_105567, L2_105568 = L1_105567("map.market_building"), "map.market_building"
L2_105568 = require
L2_105568 = L2_105568("client.context")
local L3_105569 = L0_105566.class, L1_105567
local L3_105569, L4_105570 = L3_105569(L1_105567), L1_105567

function L4_105570(A0_105571)
  local L1_105572
  L1_105572 = L2_105568.instance
  local L4_105575 = L1_105572.server_time
  local L4_105575, L3_105574 = L4_105575(L1_105572), L1_105572
  L3_105574 = L1_105572.model
  L3_105574 = L3_105574.shop_relic
  if not L3_105574:need_refresh(L4_105575) then
    local L5_105576, L6_105577 = L1_105572.model.relic_cube, L1_105572.model.relic_cube.has_complete, L1_105572.model.relic_cube, L4_105575
    local L6_105577, L7_105578 = L6_105577(L1_105572.model.relic_cube, L4_105575), L1_105572.model.relic_cube
  end
  return L6_105577
end

L3_105569.is_shop_notification = L4_105570
return L3_105569

local L0_179966 = require, "utils.common"
local L0_179966, L1_179967 = L0_179966("utils.common"), "utils.common"
L1_179967 = require
local L1_179967, L2_179968 = L1_179967("scenes.portals_map_scene"), "scenes.portals_map_scene"
L2_179968 = require
L2_179968 = L2_179968("model.defs")
local L3_179969 = L0_179966.class, L1_179967
local L3_179969, L4_179970 = L3_179969(L1_179967), L1_179967
L3_179969.name = "PortalMapSceneTime"

function L4_179970(A0_179971, A1_179972)
  local L2_179973 = L3_179969.baseclass._init, A0_179971
  local L3_179974 = A0_179971, A1_179972
  L2_179973(L3_179974, A1_179972)
  local L4_179975 = A1_179972
  L2_179973 = L2_179968.portal_map_time
  L2_179973 = L2_179973.by_id
  A0_179971.map_defs = L2_179973
  A0_179971.map_image_prefix = "images/scenes/portals/map/time/"
  A0_179971.map_background = "bg_time"
  A0_179971.name = "timeportal"
end

L3_179969._init = L4_179970
return L3_179969

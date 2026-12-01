local L0_179956 = require, "utils.common"
local L0_179956, L1_179957 = L0_179956("utils.common"), "utils.common"
L1_179957 = require
local L1_179957, L2_179958 = L1_179957("scenes.portals_map_scene"), "scenes.portals_map_scene"
L2_179958 = require
L2_179958 = L2_179958("model.defs")
local L3_179959 = L0_179956.class, L1_179957
local L3_179959, L4_179960 = L3_179959(L1_179957), L1_179957
L3_179959.name = "PortalMapSceneBosses"

function L4_179960(A0_179961, A1_179962)
  local L2_179963 = L3_179959.baseclass._init, A0_179961
  local L3_179964 = A0_179961, A1_179962
  L2_179963(L3_179964, A1_179962)
  local L4_179965 = A1_179962
  L2_179963 = L2_179958.portal_map_bosses
  L2_179963 = L2_179963.by_id
  A0_179961.map_defs = L2_179963
  A0_179961.map_image_prefix = "images/scenes/portals/map/bosses/"
  A0_179961.map_background = "bg_bosses"
  A0_179961.name = "bosses_portal"
end

L3_179959._init = L4_179960
return L3_179959

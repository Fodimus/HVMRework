local L0_179976 = require, "utils.common"
local L0_179976, L1_179977 = L0_179976("utils.common"), "utils.common"
L1_179977 = require
local L1_179977, L2_179978 = L1_179977("scenes.portals_map_scene"), "scenes.portals_map_scene"
L2_179978 = require
L2_179978 = L2_179978("model.defs")
local L3_179979 = L0_179976.class, L1_179977
local L3_179979, L4_179980 = L3_179979(L1_179977), L1_179977
L3_179979.name = "PortalMapSceneTrial"

function L4_179980(A0_179981, A1_179982)
  local L2_179983 = L3_179979.baseclass._init, A0_179981
  local L3_179984 = A0_179981, A1_179982
  L2_179983(L3_179984, A1_179982)
  local L4_179985 = A1_179982
  L2_179983 = L2_179978.portal_map_trial
  L2_179983 = L2_179983.by_id
  A0_179981.map_defs = L2_179983
  A0_179981.map_image_prefix = "images/scenes/portals/map/trial/"
  A0_179981.map_background = "bg_trial1"
  A0_179981.name = "trial_portal"
end

L3_179979._init = L4_179980
return L3_179979

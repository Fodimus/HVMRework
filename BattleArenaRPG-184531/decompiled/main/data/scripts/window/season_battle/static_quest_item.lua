local L0_283950 = require, "utils.common"
local L0_283950, L1_283951 = L0_283950("utils.common"), "utils.common"
L1_283951 = require
local L1_283951, L2_283952 = L1_283951("model.defs"), "model.defs"
L2_283952 = require
local L2_283952, L3_283953 = L2_283952("model.constants"), "model.constants"
L3_283953 = require
local L3_283953, L4_283954 = L3_283953("client.context"), "client.context"
L4_283954 = require
L4_283954 = L4_283954("window.season_battle.base_quest_item")
local L5_283955 = L0_283950.class, L4_283954
local L5_283955, L6_283956 = L5_283955(L4_283954), L4_283954
L5_283955.widgetType = 1

function L6_283956(A0_283957, A1_283958, A2_283959, A3_283960)
  L5_283955.baseclass._init(A0_283957, A1_283958)
  A0_283957.id = A2_283959.id
  A0_283957.category = A3_283960
  A0_283957.def = A2_283959.def
  A0_283957.progress_target = A2_283959:get_progress_target()
  local L5_283961 = A2_283959.get_level_name, A2_283959, A3_283960
  local L5_283961, L6_283962 = L5_283961(A2_283959, A3_283960), A2_283959
  A0_283957.pass_level = L5_283961
end

L5_283955._init = L6_283956

function L6_283956(A0_283963)
  local L1_283964, L2_283965
  L1_283964 = L3_283953.instance
  L1_283964 = L1_283964.model
  L1_283964 = L1_283964.season_static_quests
  L2_283965 = A0_283963.id
  L1_283964 = L1_283964[L2_283965]
  return L1_283964
end

L5_283955.get_info = L6_283956
return L5_283955

local L0_282458 = require, "utils.common"
local L0_282458, L1_282459 = L0_282458("utils.common"), "utils.common"
L1_282459 = require
local L1_282459, L2_282460 = L1_282459("model.defs"), "model.defs"
L2_282460 = require
local L2_282460, L3_282461 = L2_282460("model.constants"), "model.constants"
L3_282461 = require
local L3_282461, L4_282462 = L3_282461("client.context"), "client.context"
L4_282462 = require
L4_282462 = L4_282462("window.season_battle.base_quest_item")
local L5_282463 = L0_282458.class, L4_282462
local L5_282463, L6_282464 = L5_282463(L4_282462), L4_282462
L5_282463.widgetType = 1

function L6_282464(A0_282465, A1_282466, A2_282467)
  L5_282463.baseclass._init(A0_282465, A1_282466)
  local L5_282469 = L5_282463.baseclass._init
  L5_282469 = A2_282467.id
  A0_282465.id = L5_282469
  A0_282465.category = "daily"
  L5_282469 = A2_282467.def
  A0_282465.def = L5_282469
  L5_282469 = A2_282467.get_progress_target
  L5_282469 = L5_282469(A2_282467)
  A0_282465.progress_target = L5_282469
end

L5_282463._init = L6_282464

function L6_282464(A0_282470)
  local L1_282471, L2_282472
  L1_282471 = L3_282461.instance
  L1_282471 = L1_282471.model
  L1_282471 = L1_282471.season_daily_quests
  L2_282472 = A0_282470.id
  L1_282471 = L1_282471[L2_282472]
  return L1_282471
end

L5_282463.get_info = L6_282464
return L5_282463

local L0_128764 = require, "utils.common"
local L0_128764, L1_128765 = L0_128764("utils.common"), "utils.common"
L1_128765 = require
local L1_128765, L2_128766 = L1_128765("model.commands.base"), "model.commands.base"
L2_128766 = require
local L2_128766, L3_128767 = L2_128766("model.defs"), "model.defs"
L3_128767 = require
L3_128767 = L3_128767("model.constants")
local L4_128768 = L0_128764.class, L1_128765
local L4_128768, L5_128769 = L4_128768(L1_128765), L1_128765
L5_128769 = {}
L4_128768.arguments_def = L5_128769

function L5_128769(A0_128770, A1_128771)
  local L3_128772 = L4_128768.baseclass._init, A0_128770, "change_relic_craft"
  local L4_128773 = A0_128770, "change_relic_craft", A1_128771
  L3_128772(L4_128773, "change_relic_craft", A1_128771)
  local L5_128774 = "change_relic_craft"
end

L4_128768._init = L5_128769

function L5_128769(A0_128775, A1_128776)
  local L2_128777, L3_128778 = A1_128776.ds.relic_cube.get_active, A1_128776.ds.relic_cube, A1_128776.exec_time
  L2_128777, L3_128778 = L2_128777(L3_128778, A1_128776.exec_time)
  if L3_128778 ~= L3_128767.relic_cube_state.complete then
    A0_128775.throw("invalid state for change")
  end
  if not A1_128776.ds.relic_cube:change_avail(L2_128777, A1_128776) then
    A0_128775.throw("relic change not available")
  end
  local L4_128779 = A1_128776.ds.relic_cube.change, A1_128776.ds.relic_cube, L2_128777
  L4_128779 = L4_128779(A1_128776.ds.relic_cube, L2_128777, A1_128776)
  local L5_128780, L6_128781 = A1_128776.ds.video_ad.relic_craft.used, A1_128776.ds.video_ad.relic_craft, A1_128776.exec_time
  local L7_128782 = A1_128776.exec_time, A0_128775
  L5_128780(L6_128781, L7_128782, A0_128775)
  local L8_128783 = A0_128775
end

L4_128768.execute_impl = L5_128769
return L4_128768

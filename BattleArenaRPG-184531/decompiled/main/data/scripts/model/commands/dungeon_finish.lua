local L0_130682 = require, "utils.common"
local L0_130682, L1_130683 = L0_130682("utils.common"), "utils.common"
L1_130683 = require
L1_130683 = L1_130683("model.commands.base")
local L2_130684 = L0_130682.class, L1_130683
local L2_130684, L3_130685 = L2_130684(L1_130683), L1_130683
L3_130685 = {}
L2_130684.arguments_def = L3_130685

function L3_130685(A0_130686, A1_130687)
  local L3_130688 = L2_130684.baseclass._init, A0_130686, "dungeon_finish"
  local L4_130689 = A0_130686, "dungeon_finish", A1_130687
  L3_130688(L4_130689, "dungeon_finish", A1_130687)
  local L5_130690 = "dungeon_finish"
end

L2_130684._init = L3_130685

function L3_130685(A0_130691, A1_130692)
  local L3_130693, L4_130694 = A1_130692.ds.dungeon, A1_130692.ds.dungeon.restart, A1_130692.ds.dungeon, A1_130692
  local L5_130695 = A1_130692.ds.dungeon, A1_130692, A0_130691
  L4_130694(L5_130695, A1_130692, A0_130691)
  local L6_130696 = A1_130692
end

L2_130684.execute_impl = L3_130685
return L2_130684

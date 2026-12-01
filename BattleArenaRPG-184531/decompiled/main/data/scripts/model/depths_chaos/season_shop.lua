local L0_144637 = require, "utils.common"
local L0_144637, L1_144638 = L0_144637("utils.common"), "utils.common"
L1_144638 = require
local L1_144638, L2_144639 = L1_144638("model.defs"), "model.defs"
L2_144639 = require
L2_144639 = L2_144639("model.depths_chaos.shop")
local L3_144640 = L0_144637.class, L2_144639
local L3_144640, L4_144641 = L3_144640(L2_144639), L2_144639
L3_144640.category = "depths_chaos_season"

function L4_144641(A0_144642)
  return L1_144638.depths_chaos_shop_season
end

L3_144640.get_def = L4_144641

function L4_144641(A0_144643, A1_144644)
  local L2_144645
  L2_144645 = A0_144643.config
  L2_144645 = L2_144645.last_reset_at
  if L2_144645 == 0 then
    return true
  end
  local L3_144646, L4_144647 = L1_144638.get_event_season, L1_144638, A1_144644
  local L5_144648 = A1_144644, "depths_chaos"
  local L3_144646, L6_144649 = L3_144646(L4_144647, L5_144648, "depths_chaos"), "depths_chaos"
  L3_144646 = L3_144646 or 0
  L4_144647 = L2_144645 ~= L3_144646
  return L4_144647
end

L3_144640.need_refresh = L4_144641

function L4_144641(A0_144650, A1_144651, A2_144652)
  local L3_144653 = L3_144640.baseclass.reset, A0_144650
  L3_144653 = L3_144653(A0_144650, A1_144651, A2_144652)
  local L4_144654, L5_144655 = L1_144638.get_event_season, L1_144638, A1_144651
  local L6_144656 = A1_144651, "depths_chaos"
  local L4_144654, L7_144657 = L4_144654(L5_144655, L6_144656, "depths_chaos"), "depths_chaos"
  if L4_144654 then
    L5_144655 = A0_144650.config
    L5_144655.last_reset_at = L4_144654
  end
  return L3_144653
end

L3_144640.reset = L4_144641
return L3_144640

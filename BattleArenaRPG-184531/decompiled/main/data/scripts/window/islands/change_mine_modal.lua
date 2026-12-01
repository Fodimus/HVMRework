local L0_265616 = require, "utils.common"
local L0_265616, L1_265617 = L0_265616("utils.common"), "utils.common"
L1_265617 = require
L1_265617 = L1_265617("window.islands.build_mine_modal")
local L2_265618 = L0_265616.class, L1_265617
local L2_265618, L3_265619 = L2_265618(L1_265617), L1_265617

function L3_265619(A0_265620, A1_265621)
  L2_265618.baseclass._init(A0_265620)
  local L3_265622 = L2_265618.baseclass._init
  A0_265620.old_type = A1_265621
end

L2_265618._init = L3_265619

function L3_265619(A0_265623)
  local L1_265624
  L1_265624 = TRSTR
  L1_265624 = L1_265624["islands.mine_building.change_btn"]
  return L1_265624
end

L2_265618.get_build_bnt_text = L3_265619

function L3_265619(A0_265625, A1_265626)
  if A0_265625.old_type == A1_265626 then
    return true
  end
  local L2_265627 = A0_265625.get_mines_count, A0_265625, A1_265626
  L2_265627 = L2_265627(A0_265625, A1_265626)
  local L3_265628, L4_265629 = A0_265625.get_builded_mines, A0_265625, A1_265626
  local L3_265628, L5_265630 = L3_265628(L4_265629, A1_265626), A1_265626
  L2_265627 = L2_265627 - L3_265628
  L3_265628 = 0 < L2_265627
  return L3_265628
end

L2_265618.check_mine_available = L3_265619
return L2_265618

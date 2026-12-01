local L0_133749, L6_133755 = require, "utils.common"
L0_133749 = L0_133749(L6_133755)
L6_133755 = require
local L6_133755, L2_133751 = L6_133755("model.commands.base"), "model.commands.base"
L2_133751 = require
local L2_133751, L3_133752 = L2_133751("model.defs"), "model.defs"
L3_133752 = require
L3_133752 = L3_133752("model.constants")
local L4_133753 = L0_133749.class, L6_133755
local L4_133753, L5_133754 = L4_133753(L6_133755), L6_133755

function L5_133754(A0_133756, A1_133757)
  local L3_133758 = L4_133753.baseclass._init, A0_133756, "place_mine"
  local L4_133759 = A0_133756, "place_mine", A1_133757
  L3_133758(L4_133759, "place_mine", A1_133757)
  local L5_133760 = "place_mine"
end

L4_133753._init = L5_133754
L5_133754 = {}
L5_133754.place_id = {
  type = "id",
  table = "islands_map"
}
L5_133754.mine_id = {
  type = "id",
  table = "islands_mines"
}
L4_133753.arguments_def = L5_133754

function L5_133754(A0_133761, A1_133762)
  local L2_133763, L3_133764
  L2_133763 = A1_133762.ds
  local L2_133763, L7_133768 = L2_133763.islands, nil
  L3_133764 = A1_133762.ds
  L3_133764 = L3_133764.user
  L7_133768 = L3_133764.check_area_unlock
  L7_133768 = L7_133768(L3_133764, "islands")
  if not L7_133768 then
    L7_133768 = A0_133761.throw
    L7_133768("islands locked")
  end
  L7_133768 = L2_133751.islands_mines
  L7_133768 = L7_133768.by_id
  L7_133768 = L7_133768[A0_133761.args.mine_id]
  local L5_133766, L6_133767 = L2_133763:get_level_def(), L2_133763
  L6_133767 = L2_133751.islands_map
  L6_133767 = L6_133767.by_id
  L6_133767 = L6_133767[A0_133761.args.place_id]
  local L8_133769 = L2_133763[L6_133767.id], L2_133763[L6_133767.id].get_state, L2_133763[L6_133767.id], A1_133762.exec_time
  if L2_133763[L6_133767.id]:get_state(A1_133762.exec_time) ~= L3_133752.islands_mining_state.none then
  end
  local L9_133770, L10_133771 = L2_133763[L6_133767.id]:get_state(A1_133762.exec_time), L2_133763.get_mine_count, L2_133763, L7_133768.type
  L10_133771 = L10_133771(L2_133763, L7_133768.type)
  if L10_133771 >= L5_133766[L7_133768.type .. "_mines"] then
  end
  if L10_133771(L2_133763, L7_133768.type) >= L5_133766.mines_limit then
  end
  A0_133761.spent_resource = L7_133768.levels[1].cost
  local L14_133775 = L10_133771(L2_133763, L7_133768.type)
  local L12_133773 = L8_133769.place, L8_133769, L7_133768
  L12_133773(L8_133769, L7_133768)
  local L13_133774 = L8_133769
end

L4_133753.execute_impl = L5_133754
return L4_133753

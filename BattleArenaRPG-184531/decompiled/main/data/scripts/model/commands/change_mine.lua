local L0_128717, L5_128722 = require, "utils.common"
L0_128717 = L0_128717(L5_128722)
L5_128722 = require
local L5_128722, L2_128719 = L5_128722("model.commands.base"), "model.commands.base"
L2_128719 = require
L2_128719 = L2_128719("model.defs")
local L3_128720 = L0_128717.class, L5_128722
local L3_128720, L4_128721 = L3_128720(L5_128722), L5_128722

function L4_128721(A0_128723, A1_128724)
  local L3_128725 = L3_128720.baseclass._init, A0_128723, "change_mine"
  local L4_128726 = A0_128723, "change_mine", A1_128724
  L3_128725(L4_128726, "change_mine", A1_128724)
  local L5_128727 = "change_mine"
end

L3_128720._init = L4_128721
L4_128721 = {}
L4_128721.place_id = {
  type = "id",
  table = "islands_map"
}
L4_128721.mine_id = {
  type = "id",
  table = "islands_mines"
}
L3_128720.arguments_def = L4_128721

function L4_128721(A0_128728, A1_128729)
  local L2_128730, L3_128731, L4_128732, L5_128733
  L2_128730 = A1_128729.ds
  L2_128730 = L2_128730.islands
  L3_128731 = L2_128719.islands_map
  L3_128731 = L3_128731.by_id
  L4_128732 = A0_128728.args
  L4_128732 = L4_128732.place_id
  L3_128731 = L3_128731[L4_128732]
  L4_128732 = L3_128731.id
  L4_128732 = L2_128730[L4_128732]
  L5_128733 = L2_128719.islands_mines
  L5_128733 = L5_128733.by_id
  L5_128733 = L5_128733[A0_128728.args.mine_id]
  local L6_128734 = L2_128730:get_level_def()
  if not L4_128732:place_unlocked() then
    A0_128728.throw("place locked")
  end
  local L7_128735, L8_128736 = L2_128730.get_mine_count, L2_128730, L5_128733.type
  L7_128735, L8_128736 = L7_128735(L8_128736, L5_128733.type)
  if L7_128735 > L6_128734[L5_128733.type .. "_mines"] then
    A0_128728.throw("mine type limit")
  end
  local L9_128737 = L4_128732:get_returned_cost()
  A0_128728.rewards = L9_128737
  A0_128728:drop_rewards(A1_128729, A0_128728.rewards)
  L4_128732:change(L5_128733)
  A0_128728.spent_resource = L5_128733.levels[1].cost
  A0_128728:spend_requred_resources(A1_128729, L5_128733.levels[1].cost)
  local L10_128738 = L4_128732:has_defenders()
  if L10_128738 then
    local L14_128742 = {
      L4_128732:start(A1_128729.exec_time)
    }
    A0_128728.mines_active = L14_128742
    L14_128742 = A0_128728.emmit_quest_event
    local L12_128740 = A0_128728, "event_start_mine"
    L14_128742(L12_128740, "event_start_mine")
    local L13_128741 = "event_start_mine"
  end
end

L3_128720.execute_impl = L4_128721
return L3_128720

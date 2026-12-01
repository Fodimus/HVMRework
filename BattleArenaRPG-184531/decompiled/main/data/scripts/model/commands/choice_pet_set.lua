local L0_128847, L5_128852 = require, "utils.common"
L0_128847 = L0_128847(L5_128852)
L5_128852 = require
local L5_128852, L2_128849 = L5_128852("model.commands.base"), "model.commands.base"
L2_128849 = require
L2_128849 = L2_128849("model.defs")
local L3_128850 = L0_128847.class, L5_128852
local L3_128850, L4_128851 = L3_128850(L5_128852), L5_128852

function L4_128851(A0_128853, A1_128854)
  local L3_128855 = L3_128850.baseclass._init, A0_128853, "choice_pet_set"
  local L4_128856 = A0_128853, "choice_pet_set", A1_128854
  L3_128855(L4_128856, "choice_pet_set", A1_128854)
  local L5_128857 = "choice_pet_set"
end

L3_128850._init = L4_128851
L4_128851 = {}
L4_128851.donate_id = {type = "number"}
L4_128851.stone_id = {type = "number"}
L3_128850.arguments_def = L4_128851

function L4_128851(A0_128858, A1_128859)
  local L2_128860, L3_128861, L4_128862
  L2_128860 = A0_128858.args
  L2_128860 = L2_128860.donate_id
  L3_128861 = A0_128858.args
  L3_128861 = L3_128861.stone_id
  L4_128862 = L2_128849.donate
  L4_128862 = L4_128862.by_id
  L4_128862 = L4_128862[L2_128860]
  if not L4_128862 then
    local L5_128863 = A0_128858.throw, "donate def not exist"
    L5_128863("donate def not exist")
  end
  L5_128863 = L2_128849.items
  L5_128863 = L5_128863.by_id
  L5_128863 = L5_128863[L3_128861]
  if not L5_128863 then
    local L6_128864 = A0_128858.throw, "item def not exist"
    L6_128864("item def not exist")
  end
  L6_128864 = A1_128859.ds
  L6_128864 = L6_128864.actions
  L6_128864 = L6_128864.choice_pet
  if not L6_128864:get_reward_by_stone(L3_128861, A1_128859.exec_time) then
    A0_128858.throw("stone_id not in sale")
  end
  local L7_128865 = L6_128864.get_info, L6_128864, A1_128859.exec_time
  L7_128865 = L7_128865(L6_128864, A1_128859.exec_time)
  if not L7_128865.active then
    A0_128858.throw("action not active")
  end
  local L8_128866, L9_128867 = L6_128864.set_stone_id, L6_128864, L3_128861
  L8_128866(L9_128867, L3_128861)
  local L10_128868 = L3_128861
end

L3_128850.execute_impl = L4_128851
return L3_128850

local L0_132734 = require, "utils.common"
local L0_132734, L1_132735 = L0_132734("utils.common"), "utils.common"
L1_132735 = require
L1_132735 = L1_132735("model.commands.base")
local L2_132736 = L0_132734.class, L1_132735
local L2_132736, L3_132737 = L2_132736(L1_132735), L1_132735
L3_132737 = {}
L2_132736.arguments_def = L3_132737

function L3_132737(A0_132738, A1_132739)
  local L3_132740 = L2_132736.baseclass._init, A0_132738, "login_quest_collect_reward"
  local L4_132741 = A0_132738, "login_quest_collect_reward", A1_132739
  L3_132740(L4_132741, "login_quest_collect_reward", A1_132739)
  local L5_132742 = "login_quest_collect_reward"
end

L2_132736._init = L3_132737

function L3_132737(A0_132743, A1_132744)
  local L2_132745
  L2_132745 = A1_132744.ds
  L2_132745 = L2_132745.actions
  L2_132745 = L2_132745.login_quest
  local L3_132746 = L2_132745.get_info, L2_132745, A1_132744.exec_time
  L3_132746 = L3_132746(L2_132745, A1_132744.exec_time)
  if not L3_132746.active then
    A0_132743.throw("login_quest action not active")
  end
  local L4_132747, L5_132748 = L2_132745.collect_reward, L2_132745, A1_132744
  local L6_132749 = A1_132744, A0_132743
  L4_132747(L5_132748, L6_132749, A0_132743)
  local L7_132750 = A0_132743
end

L2_132736.execute_impl = L3_132737
return L2_132736

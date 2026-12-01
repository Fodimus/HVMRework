local L0_128743, L6_128749 = require, "utils.common"
L0_128743 = L0_128743(L6_128749)
L6_128749 = require
local L6_128749, L2_128745 = L6_128749("model.commands.base"), "model.commands.base"
L2_128745 = require
local L2_128745, L3_128746 = L2_128745("model.defs"), "model.defs"
L3_128746 = require
L3_128746 = L3_128746("model.constants")
local L4_128747 = L0_128743.class, L6_128749
local L4_128747, L5_128748 = L4_128747(L6_128749), L6_128749
L5_128748 = {}
L5_128748.name = {type = "string"}
L4_128747.arguments_def = L5_128748

function L5_128748(A0_128750, A1_128751)
  local L3_128752 = L4_128747.baseclass._init, A0_128750, "change_name"
  local L4_128753 = A0_128750, "change_name", A1_128751
  L3_128752(L4_128753, "change_name", A1_128751)
  local L5_128754 = "change_name"
end

L4_128747._init = L5_128748

function L5_128748(A0_128755, A1_128756)
  if A1_128756.ds.user.stats.name_disabled ~= 0 then
    local L2_128757 = A0_128755.throw, "change name for user disabled"
    L2_128757("change name for user disabled")
  end
  L2_128757 = A1_128756.ds
  L2_128757 = L2_128757.user
  L2_128757 = L2_128757.stats
  L2_128757 = L2_128757.name_changed
  if L2_128757 == 1 then
    if A1_128756.data_storage:get("user", "resources", "gems") < L2_128745.settings.name_change_cost then
    end
  end
  local L3_128758, L4_128759 = A1_128756.data_storage.set, A1_128756.data_storage, "user"
  local L5_128760 = "user", "stats"
  local L6_128761 = "stats", "name_changed"
  local L7_128762 = "name_changed", 1
  L3_128758(L4_128759, L5_128760, L6_128761, L7_128762, 1)
  local L8_128763 = 1
end

L4_128747.execute_impl = L5_128748
return L4_128747

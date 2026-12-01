local L0_140035 = require, "utils.common"
local L0_140035, L1_140036 = L0_140035("utils.common"), "utils.common"
L1_140036 = require
local L1_140036, L2_140037 = L1_140036("model.commands.base"), "model.commands.base"
L2_140037 = require
L2_140037 = L2_140037("model.defs")
local L3_140038 = L0_140035.class, L1_140036
local L3_140038, L4_140039 = L3_140038(L1_140036), L1_140036

function L4_140039(A0_140040, A1_140041)
  local L3_140042 = L3_140038.baseclass._init, A0_140040, "upgrade_islands"
  local L4_140043 = A0_140040, "upgrade_islands", A1_140041
  L3_140042(L4_140043, "upgrade_islands", A1_140041)
  local L5_140044 = "upgrade_islands"
end

L3_140038._init = L4_140039
L4_140039 = {}
L3_140038.arguments_def = L4_140039

function L4_140039(A0_140045, A1_140046)
  local L2_140047, L3_140048
  L2_140047 = A1_140046.ds
  L2_140047 = L2_140047.islands
  L3_140048 = A1_140046.ds
  L3_140048 = L3_140048.user
  local L6_140051 = L3_140048:check_area_unlock("islands")
  if not L6_140051 then
    L6_140051 = A0_140045.throw
    L6_140051("islands locked")
  end
  L6_140051 = L2_140047.get_level_def
  local L6_140051, L5_140050 = L6_140051(L2_140047), L2_140047
  L5_140050 = L6_140051.level
  L5_140050 = L5_140050 + 1
  if not L2_140037.islands_levels.by_level[L5_140050] then
  end
  A0_140045.spent_resource = L2_140037.islands_levels.by_level[L5_140050].cost
  local L7_140052, L8_140053 = L2_140037.islands_levels.by_level[L5_140050], A0_140045.spend_requred_resources, A0_140045, A1_140046
  local L9_140054 = A0_140045, A1_140046, L7_140052.cost
  L8_140053(L9_140054, A1_140046, L7_140052.cost)
  local L10_140055 = A1_140046
  L8_140053 = L2_140047.info
  L8_140053.level = L5_140050
end

L3_140038.execute_impl = L4_140039
return L3_140038

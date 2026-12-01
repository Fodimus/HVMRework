local L0_140056, L6_140062 = require, "utils.common"
L0_140056 = L0_140056(L6_140062)
L6_140062 = require
local L6_140062, L2_140058 = L6_140062("model.commands.base"), "model.commands.base"
L2_140058 = require
local L2_140058, L3_140059 = L2_140058("model.defs"), "model.defs"
L3_140059 = require
L3_140059 = L3_140059("model.constants")
local L4_140060 = L0_140056.class, L6_140062
local L4_140060, L5_140061 = L4_140060(L6_140062), L6_140062

function L5_140061(A0_140063, A1_140064)
  local L3_140065 = L4_140060.baseclass._init, A0_140063, "upgrade_mine"
  local L4_140066 = A0_140063, "upgrade_mine", A1_140064
  L3_140065(L4_140066, "upgrade_mine", A1_140064)
  local L5_140067 = "upgrade_mine"
end

L4_140060._init = L5_140061
L5_140061 = {}
L5_140061.place_id = {
  type = "id",
  table = "islands_map"
}
L4_140060.arguments_def = L5_140061

function L5_140061(A0_140068, A1_140069)
  local L2_140070, L3_140071, L4_140072
  L2_140070 = A1_140069.ds
  L2_140070 = L2_140070.islands
  L3_140071 = L2_140058.islands_map
  L3_140071 = L3_140071.by_id
  L4_140072 = A0_140068.args
  L4_140072 = L4_140072.place_id
  L3_140071 = L3_140071[L4_140072]
  L4_140072 = L3_140071.id
  L4_140072 = L2_140070[L4_140072]
  local L5_140073 = L4_140072.get_state, L4_140072, A1_140069.exec_time
  L5_140073 = L5_140073(L4_140072, A1_140069.exec_time)
  if L5_140073 == L3_140059.islands_mining_state.none then
    A0_140068.throw("mine not placed")
  end
  local L6_140074 = L4_140072:get_def()
  local L7_140075, L8_140076 = L4_140072:get_level_def(), L4_140072
  L8_140076 = L7_140075.level
  L8_140076 = L8_140076 + 1
  local L9_140077 = L2_140070:get_level_def()
  if L8_140076 > L9_140077.mine_level then
    local L10_140078 = A0_140068.throw, "mine level limit"
    L10_140078("mine level limit", {next_level = L8_140076})
  end
  L10_140078 = L6_140074.levels
  L10_140078 = L10_140078[L8_140076]
  if not L10_140078 then
    A0_140068.throw("max upgraded", {next_level = L8_140076})
  end
  A0_140068.spent_resource = L10_140078.cost
  A0_140068:spend_requred_resources(A1_140069, L10_140078.cost)
  local L11_140079, L12_140080 = L4_140072.upgrade, L4_140072, L8_140076
  local L13_140081 = L8_140076, A1_140069.exec_time
  L11_140079(L12_140080, L13_140081, A1_140069.exec_time)
  local L14_140082 = A1_140069.exec_time
end

L4_140060.execute_impl = L5_140061
return L4_140060

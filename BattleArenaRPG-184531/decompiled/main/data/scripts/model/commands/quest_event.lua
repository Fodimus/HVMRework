local L0_133981, L4_133985 = require, "utils.common"
L0_133981 = L0_133981(L4_133985)
L4_133985 = require
L4_133985 = L4_133985("model.commands.base")
local L2_133983 = L0_133981.class, L4_133985
local L2_133983, L3_133984 = L2_133983(L4_133985), L4_133985
L3_133984 = {}
L3_133984.event = {type = "string"}
L2_133983.arguments_def = L3_133984

function L3_133984(A0_133986, A1_133987)
  local L3_133988 = L2_133983.baseclass._init, A0_133986, "quest_event"
  local L4_133989 = A0_133986, "quest_event", A1_133987
  L3_133988(L4_133989, "quest_event", A1_133987)
  local L5_133990 = "quest_event"
end

L2_133983._init = L3_133984

function L3_133984(A0_133991, A1_133992)
  local L4_133993 = A0_133991.emmit_quest_event, A0_133991, A0_133991.args.event, {}
  L4_133993(A0_133991, A0_133991.args.event, {})
  local L5_133994 = A0_133991
end

L2_133983.execute_impl = L3_133984
return L2_133983

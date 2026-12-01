local L0_138206, L4_138210 = require, "utils.common"
L0_138206 = L0_138206(L4_138210)
L4_138210 = require
L4_138210 = L4_138210("model.commands.base")
local L2_138208 = L0_138206.class, L4_138210
local L2_138208, L3_138209 = L2_138208(L4_138210), L4_138210
L3_138209 = {}
L3_138209.action_id = {type = "number"}
L3_138209.souls = {type = "number"}
L3_138209.action = {type = "string"}
L2_138208.arguments_def = L3_138209

function L3_138209(A0_138211, A1_138212)
  local L3_138213 = L2_138208.baseclass._init, A0_138211, "stop_guild_chest"
  local L4_138214 = A0_138211, "stop_guild_chest", A1_138212
  L3_138213(L4_138214, "stop_guild_chest", A1_138212)
  local L5_138215 = "stop_guild_chest"
end

L2_138208._init = L3_138209

function L3_138209(A0_138216, A1_138217)
  local L3_138218 = A1_138217.ds.actions[A0_138216.args.action].stop, A1_138217.ds.actions[A0_138216.args.action], A1_138217
  local L4_138219 = A1_138217.ds.actions[A0_138216.args.action], A1_138217, A0_138216
  L3_138218(L4_138219, A1_138217, A0_138216)
  local L5_138220 = A1_138217
end

L2_138208.execute_impl = L3_138209
return L2_138208

local L0_134113, L4_134117 = require, "utils.common"
L0_134113 = L0_134113(L4_134117)
L4_134117 = require
L4_134117 = L4_134117("model.commands.base")
local L2_134115 = L0_134113.class, L4_134117
local L2_134115, L3_134116 = L2_134115(L4_134117), L4_134117

function L3_134116(A0_134118, A1_134119)
  local L3_134120 = L2_134115.baseclass._init, A0_134118, "relic_sale_rewards_set"
  local L4_134121 = A0_134118, "relic_sale_rewards_set", A1_134119
  L3_134120(L4_134121, "relic_sale_rewards_set", A1_134119)
  local L5_134122 = "relic_sale_rewards_set"
end

L2_134115._init = L3_134116
L3_134116 = {}
L3_134116.pack_id = {type = "number"}
L3_134116.tag = {type = "string"}
L2_134115.arguments_def = L3_134116

function L3_134116(A0_134123, A1_134124)
  local L2_134125, L3_134126, L4_134127
  L2_134125 = A0_134123.args
  L2_134125 = L2_134125.pack_id
  L3_134126 = A0_134123.args
  L3_134126 = L3_134126.tag
  L4_134127 = A1_134124.ds
  L4_134127 = L4_134127.actions
  L4_134127 = L4_134127.relic_sale
  if not L4_134127:is_active(A1_134124.exec_time) then
    A0_134123.throw("action not active")
  end
  local L7_134130 = L4_134127.set_pack, L4_134127, L2_134125, L3_134126
  local L7_134130, L8_134131 = L7_134130(L4_134127, L2_134125, L3_134126), L4_134127
  if not L7_134130 then
    L7_134130 = A0_134123.throw
    L8_134131 = "wrong rewards"
    L7_134130(L8_134131)
  end
end

L2_134115.execute_impl = L3_134116
return L2_134115

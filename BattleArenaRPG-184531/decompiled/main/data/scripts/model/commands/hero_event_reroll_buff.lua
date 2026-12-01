local L0_132208, L4_132212 = require, "utils.common"
L0_132208 = L0_132208(L4_132212)
L4_132212 = require
L4_132212 = L4_132212("model.commands.base")
local L2_132210 = L0_132208.class, L4_132212
local L2_132210, L3_132211 = L2_132210(L4_132212), L4_132212
L3_132211 = {}
L3_132211.type = {type = "string"}
L3_132211.point_id = {type = "number", optional = true}
L2_132210.arguments_def = L3_132211

function L3_132211(A0_132213, A1_132214)
  local L3_132215 = L2_132210.baseclass._init, A0_132213, "hero_event_reroll_buff"
  local L4_132216 = A0_132213, "hero_event_reroll_buff", A1_132214
  L3_132215(L4_132216, "hero_event_reroll_buff", A1_132214)
  local L5_132217 = "hero_event_reroll_buff"
end

L2_132210._init = L3_132211

function L3_132211(A0_132218, A1_132219)
  local L2_132220
  L2_132220 = A1_132219.ds
  L2_132220 = L2_132220.actions
  L2_132220 = L2_132220.hero_event
  if not L2_132220:is_active(A1_132219.exec_time) then
    return
  end
  if not L2_132220:do_reroll(A1_132219, A1_132219.exec_time, A0_132218) then
    local L3_132221 = A0_132218.throw, "can not do reroll bufs"
    L3_132221("can not do reroll bufs")
  end
  L3_132221 = A0_132218.args
  L3_132221 = L3_132221.type
  if L3_132221 == "battle" then
  elseif L3_132221 == "tags" then
  elseif L3_132221 == "recover" then
    if not A0_132218.args.point_id then
      A0_132218.throw("need point")
    end
  elseif L3_132221 == "mercenary" then
    if not A0_132218.args.point_id then
      local L4_132222 = A0_132218.throw, "need point"
      L4_132222("need point")
    end
    L4_132222 = A1_132219.ds
    L4_132222 = L4_132222.hero_event_enemy_map
    local L5_132223, L6_132224 = L4_132222.reroll_mercenary, L4_132222, A1_132219
    local L7_132225 = A1_132219, A0_132218.args
    L5_132223(L6_132224, L7_132225, A0_132218.args.point_id)
    local L8_132226 = A0_132218.args.point_id
  end
end

L2_132210.execute_impl = L3_132211
return L2_132210

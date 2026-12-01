local L0_132531, L7_132538 = require, "utils.common"
L0_132531 = L0_132531(L7_132538)
L7_132538 = require
local L7_132538, L2_132533 = L7_132538("model.commands.base"), "model.commands.base"
L2_132533 = require
local L2_132533, L3_132534 = L2_132533("model.defs"), "model.defs"
L3_132534 = require
local L3_132534, L4_132535 = L3_132534("model.constants"), "model.constants"
L4_132535 = require
L4_132535 = L4_132535("utils.time")
local L5_132536 = L0_132531.class, L7_132538
local L5_132536, L6_132537 = L5_132536(L7_132538), L7_132538

function L6_132537(A0_132539, A1_132540)
  local L3_132541 = L5_132536.baseclass._init, A0_132539, "initiate_pvp_arena_chest"
  local L4_132542 = A0_132539, "initiate_pvp_arena_chest", A1_132540
  L3_132541(L4_132542, "initiate_pvp_arena_chest", A1_132540)
  local L5_132543 = "initiate_pvp_arena_chest"
end

L5_132536._init = L6_132537
L6_132537 = {}
L6_132537.chest_id = {type = "number"}
L5_132536.arguments_def = L6_132537

function L6_132537(A0_132544, A1_132545)
  if A0_132544.args.chest_id > L3_132534.pvp_arena_chest_slots then
    A0_132544.throw("wrong slot")
  end
  if A1_132545.ds.user.pvp_arena:is_automode() then
    local L2_132546 = A0_132544.throw, "in automode no manual initiate"
    L2_132546("in automode no manual initiate")
  end
  L2_132546 = A1_132545.ds
  L2_132546 = L2_132546.pvp_arena_chests
  L2_132546 = L2_132546[A0_132544.args.chest_id]
  local L3_132547 = L2_132546.get_state, L2_132546, A1_132545.exec_time
  L3_132547 = L3_132547(L2_132546, A1_132545.exec_time)
  if L3_132547 ~= L3_132534.pvp_arena_chest_state.closed then
    A0_132544.throw("wrong state")
  end
  local L4_132548 = A1_132545.ds.pvp_arena_chests.is_any_opening, A1_132545.ds.pvp_arena_chests, A1_132545.exec_time
  L4_132548 = L4_132548(A1_132545.ds.pvp_arena_chests, A1_132545.exec_time)
  if L4_132548 then
    A0_132544.throw("another chest is opening")
  end
  local L5_132549, L6_132550 = L2_132546.start_opening, L2_132546, A1_132545.exec_time
  local L7_132551 = A1_132545.exec_time, A0_132544
  L5_132549(L6_132550, L7_132551, A0_132544)
  local L8_132552 = A0_132544
end

L5_132536.execute_impl = L6_132537
return L5_132536

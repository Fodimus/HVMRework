local L0_127987, L6_127993 = require, "utils.common"
L0_127987 = L0_127987(L6_127993)
L6_127993 = require
local L6_127993, L2_127989 = L6_127993("model.commands.base"), "model.commands.base"
L2_127989 = require
local L2_127989, L3_127990 = L2_127989("model.defs"), "model.defs"
L3_127990 = require
L3_127990 = L3_127990("model.constants")
local L4_127991 = L0_127987.class, L6_127993
local L4_127991, L5_127992 = L4_127991(L6_127993), L6_127993
L5_127992 = {}
L5_127992.item_id = {type = "int"}
L5_127992.guild_id = {type = "int"}
L5_127992.send_notification = {type = "boolean"}
L4_127991.arguments_def = L5_127992

function L5_127992(A0_127994, A1_127995)
  local L3_127996 = L4_127991.baseclass._init, A0_127994, "ask_item"
  local L4_127997 = A0_127994, "ask_item", A1_127995
  L3_127996(L4_127997, "ask_item", A1_127995)
  local L5_127998 = "ask_item"
end

L4_127991._init = L5_127992

function L5_127992(A0_127999, A1_128000)
  if not A1_128000.ds.item_requests:check_request_allow(A1_128000.exec_time) then
    local L2_128001 = A0_127999.throw, "time limit"
    L2_128001("time limit")
  end
  L2_128001 = L2_127989.items
  L2_128001 = L2_128001.by_id
  L2_128001 = L2_128001[A0_127999.args.item_id]
  local L7_128006 = A1_128000.ds.item_requests:ask_item(A0_127999.args.item_id, A0_127999.args.guild_id, A1_128000.exec_time)
  A0_127999.request_id = L7_128006
  L7_128006 = A1_128000.emmit_event
  L7_128006(A1_128000, {
    name = "ask_item",
    item_id = A0_127999.args.item_id
  })
  L7_128006 = A0_127999.emmit_quest_event
  local L4_128003 = A0_127999, "ask_item"
  L7_128006(L4_128003, "ask_item")
  local L5_128004 = "ask_item"
end

L4_127991.execute_impl = L5_127992
return L4_127991

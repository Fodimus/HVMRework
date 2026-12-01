local L0_133583 = require, "utils.common"
local L0_133583, L1_133584 = L0_133583("utils.common"), "utils.common"
L1_133584 = require
local L1_133584, L2_133585 = L1_133584("model.commands.base"), "model.commands.base"
L2_133585 = require
local L2_133585, L3_133586 = L2_133585("model.defs"), "model.defs"
L3_133586 = require
L3_133586 = L3_133586("model.constants")
local L4_133587 = L0_133583.class, L1_133584
local L4_133587, L5_133588 = L4_133587(L1_133584), L1_133584

function L5_133588(A0_133589, A1_133590)
  local L3_133591 = L4_133587.baseclass._init, A0_133589, "open_subscribe_chest"
  local L4_133592 = A0_133589, "open_subscribe_chest", A1_133590
  L3_133591(L4_133592, "open_subscribe_chest", A1_133590)
  local L5_133593 = "open_subscribe_chest"
end

L4_133587._init = L5_133588
L5_133588 = {}
L4_133587.arguments_def = L5_133588

function L5_133588(A0_133594, A1_133595)
  local L2_133596 = A1_133595.ds.donate.get_subscriptions_chest_state, A1_133595.ds.donate, A1_133595.exec_time
  L2_133596 = L2_133596(A1_133595.ds.donate, A1_133595.exec_time)
  if L2_133596 ~= L3_133586.subscription_chest_state.available then
    local L3_133597 = A0_133594.throw, "chest is not available by state: "
    L3_133597("chest is not available by state: " .. L3_133586.subscription_chest_state._tostring[L2_133596])
  end
  L3_133597 = A1_133595.ds
  L3_133597 = L3_133597.pair_chests
  L3_133597 = L3_133597[L3_133586.subscription_chest_id]
  local L4_133598, L5_133599 = L3_133597.is_available_to_get_now, L3_133597, A1_133595.exec_time
  L4_133598, L5_133599 = L4_133598(L5_133599, A1_133595.exec_time)
  if not L4_133598 then
    A0_133594.throw("chest is not available: " .. L5_133599)
  end
  local L6_133600, L7_133601 = L3_133597.on_chest_got, L3_133597, A1_133595.exec_time
  local L8_133602 = A1_133595.exec_time, true
  L6_133600(L7_133601, L8_133602, true)
  local L9_133603 = true
  L6_133600 = A1_133595.ds
  L6_133600 = L6_133600.donate
  L6_133600 = L6_133600.info
  L7_133601 = A1_133595.exec_time
  L6_133600.last_subscr_chest_taken_at = L7_133601
  A0_133594.force_checker = "chest_select"
end

L4_133587.execute_impl = L5_133588
return L4_133587

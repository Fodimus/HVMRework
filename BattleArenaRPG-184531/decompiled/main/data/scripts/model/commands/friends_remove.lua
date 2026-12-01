local L0_131525, L5_131530 = require, "utils.common"
L0_131525 = L0_131525(L5_131530)
L5_131530 = require
local L5_131530, L2_131527 = L5_131530("model.commands.base"), "model.commands.base"
L2_131527 = require
L2_131527 = L2_131527("model.defs")
local L3_131528 = L0_131525.class, L5_131530
local L3_131528, L4_131529 = L3_131528(L5_131530), L5_131530
L4_131529 = {}
L4_131529.friend_uid = {type = "string"}
L4_131529.reply = {type = "boolean"}
L3_131528.arguments_def = L4_131529

function L4_131529(A0_131531, A1_131532)
  local L3_131533 = L3_131528.baseclass._init, A0_131531, "friends_remove"
  local L4_131534 = A0_131531, "friends_remove", A1_131532
  L3_131533(L4_131534, "friends_remove", A1_131532)
  local L5_131535 = "friends_remove"
end

L3_131528._init = L4_131529

function L4_131529(A0_131536, A1_131537)
  A1_131537.data_storage:remove_key("friends", A0_131536.args.friend_uid)
  if not A0_131536.args.reply then
    local L2_131538, L3_131539 = A0_131536.add_delayed_action, A0_131536, "friends_remove"
    local L4_131540 = "friends_remove", A0_131536.args
    local L5_131541 = A0_131536.args.friend_uid, {
      friend_uid = A1_131537.user_id
    }
    local L7_131543 = {
      friend_uid = A1_131537.user_id
    }
    L7_131543.reply = true
    L2_131538(L3_131539, L4_131540, L5_131541, L7_131543)
  end
end

L3_131528.execute_impl = L4_131529
return L3_131528

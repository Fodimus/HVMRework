local L0_131505, L5_131510 = require, "utils.common"
L0_131505 = L0_131505(L5_131510)
L5_131510 = require
local L5_131510, L2_131507 = L5_131510("model.commands.base"), "model.commands.base"
L2_131507 = require
L2_131507 = L2_131507("model.defs")
local L3_131508 = L0_131505.class, L5_131510
local L3_131508, L4_131509 = L3_131508(L5_131510), L5_131510
L4_131509 = {}
L4_131509.friend_uid = {type = "string"}
L4_131509.reply = {type = "boolean"}
L3_131508.arguments_def = L4_131509

function L4_131509(A0_131511, A1_131512)
  local L3_131513 = L3_131508.baseclass._init, A0_131511, "friends_add"
  local L4_131514 = A0_131511, "friends_add", A1_131512
  L3_131513(L4_131514, "friends_add", A1_131512)
  local L5_131515 = "friends_add"
end

L3_131508._init = L4_131509

function L4_131509(A0_131516, A1_131517)
  local L2_131518 = A1_131517.data_storage.get_key, A1_131517.data_storage, "friends"
  L2_131518 = L2_131518(A1_131517.data_storage, "friends")
  if L2_131518 and 1000 <= #L2_131518 then
    A1_131517:emmit_event({
      name = "too_many_friends",
      friend_uid = A0_131516.args.friend_uid
    })
    return
  end
  if A1_131517.ds.friends[A0_131516.args.friend_uid].added_at == 0 then
    A1_131517.ds.friends[A0_131516.args.friend_uid].added_at = A1_131517.exec_time
    A1_131517:emmit_event({
      name = "friends_add",
      friend_uid = A0_131516.args.friend_uid
    })
  end
  if not A0_131516.args.reply then
    local L3_131519, L4_131520 = A0_131516.add_delayed_action, A0_131516, "friends_add"
    local L5_131521 = "friends_add", A0_131516.args
    local L6_131522 = A0_131516.args.friend_uid, {
      friend_uid = A1_131517.user_id
    }
    local L8_131524 = {
      friend_uid = A1_131517.user_id
    }
    L8_131524.reply = true
    L3_131519(L4_131520, L5_131521, L6_131522, L8_131524)
  end
end

L3_131508.execute_impl = L4_131509
return L3_131508

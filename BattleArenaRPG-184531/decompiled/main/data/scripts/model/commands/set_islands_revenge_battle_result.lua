local L0_136056 = require, "utils.common"
local L0_136056, L1_136057 = L0_136056("utils.common"), "utils.common"
L1_136057 = require
local L1_136057, L2_136058 = L1_136057("model.commands.set_islands_battle_result"), "model.commands.set_islands_battle_result"
L2_136058 = require
local L2_136058, L3_136059 = L2_136058("model.defs"), "model.defs"
L3_136059 = require
L3_136059 = L3_136059("model.constants")
local L4_136060 = L0_136056.class, L1_136057
local L4_136060, L5_136061 = L4_136060(L1_136057), L1_136057

function L5_136061(A0_136062, A1_136063)
  local L3_136064 = L1_136057.baseclass._init, A0_136062, "set_islands_revenge_battle_result"
  local L4_136065 = A0_136062, "set_islands_revenge_battle_result", A1_136063
  L3_136064(L4_136065, "set_islands_revenge_battle_result", A1_136063)
  local L5_136066 = "set_islands_revenge_battle_result"
end

L4_136060._init = L5_136061

function L5_136061(A0_136067, A1_136068)
  local L2_136069 = L4_136060.baseclass.execute_impl, A0_136067
  L2_136069(A0_136067, A1_136068)
  L2_136069 = A1_136068.ds
  L2_136069 = L2_136069.islands
  if (A0_136067.args.result_code == L3_136059.battle_result_code.win or A0_136067.mine_looted) and not L2_136069:add_current_wins() then
    local L3_136070 = A0_136067.throw, "can't add current wins"
    L3_136070("can't add current wins")
    local L4_136071 = "can't add current wins"
  end
end

L4_136060.execute_impl = L5_136061

function L5_136061(A0_136072, A1_136073, A2_136074, A3_136075, A4_136076)
  local L5_136077
  L5_136077 = A2_136074.attacked_at
  L5_136077 = L5_136077 or A1_136073.exec_time
  A0_136072.mine_looted = true
  if not A1_136073.is_bot(A2_136074.uid) then
    local L12_136084 = A2_136074.locked_conquere_to and A2_136074.locked_conquere_to or nil
    A0_136072:add_delayed_action("islands_mine_attacked", A2_136074.uid, {
      place_id = A2_136074.place_id,
      revenge = true,
      win = true,
      conquered = A4_136076,
      attacked_at = L5_136077,
      attacker_uid = A1_136073.user_id,
      attacker = A2_136074.attacker,
      locked_conquere_to = L12_136084
    })
    A0_136072.update_mine = {
      uid = A2_136074.uid,
      place_id = A2_136074.place_id,
      conquered = A4_136076,
      locked_conquere_to = L12_136084,
      attacked_at = L5_136077
    }
  end
  L12_136084 = A1_136073.ds
  L12_136084 = L12_136084.islands_history
  L12_136084 = L12_136084.on_revenge_looted
  local L7_136079 = L12_136084, L5_136077
  local L8_136080 = L5_136077, A2_136074.uid
  local L9_136081 = A2_136074.uid, {A3_136075}
  local L10_136082 = {A3_136075}, A3_136075
  L12_136084(L7_136079, L8_136080, L9_136081, L10_136082, A2_136074.user)
  local L11_136083 = A2_136074.user
end

L4_136060.on_looted = L5_136061
return L4_136060

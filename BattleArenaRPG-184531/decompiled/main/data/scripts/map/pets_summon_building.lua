local L0_105396 = require, "utils.common"
local L0_105396, L1_105397 = L0_105396("utils.common"), "utils.common"
L1_105397 = require
local L1_105397, L2_105398 = L1_105397("map.game_building"), "map.game_building"
L2_105398 = require
L2_105398 = L2_105398("client.context")
local L3_105399 = L0_105396.class, L1_105397
local L3_105399, L4_105400 = L3_105399(L1_105397), L1_105397

function L4_105400(A0_105401, ...)
  local L1_105402, L2_105403, L3_105404
  L1_105402 = L3_105399.baseclass
  L1_105402 = L1_105402._init
  L2_105403 = A0_105401
  L3_105404 = ...
  L1_105402(L2_105403, L3_105404)
end

L3_105399._init = L4_105400

function L4_105400(A0_105405, ...)
  local L1_105406 = L3_105399.baseclass.update_visual, A0_105405
  L1_105406(A0_105405)
  L1_105406 = L3_105399.check_updated
  L1_105406 = L1_105406()
  local L2_105407, L3_105408 = A0_105405.set_notification, A0_105405, L1_105406
  L2_105407(L3_105408, L1_105406)
  local L4_105409 = L1_105406
end

L3_105399.update_visual = L4_105400

function L4_105400()
  local L0_105410, L1_105411
  L0_105410 = L2_105398.instance
  L1_105411 = L0_105410.model
  L1_105411 = L1_105411.user
  L1_105411 = L1_105411.resources
  L1_105411 = L1_105411.pet_coins
  L1_105411 = 0 < L1_105411
  return L1_105411
end

L3_105399.check_updated = L4_105400

function L4_105400(A0_105412)
  local L2_105413 = A0_105412.map.delegate.on_pets_summon_clicked, A0_105412.map.delegate, A0_105412
  L2_105413(A0_105412.map.delegate, A0_105412)
  local L3_105414 = A0_105412.map.delegate
end

L3_105399.on_click = L4_105400
return L3_105399

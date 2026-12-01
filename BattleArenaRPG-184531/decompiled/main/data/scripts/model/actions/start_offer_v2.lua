local L0_116286 = require, "model.defs"
local L0_116286, L1_116287 = L0_116286("model.defs"), "model.defs"
L1_116287 = require
local L1_116287, L2_116288 = L1_116287("model.actions.simple"), "model.actions.simple"
L2_116288 = require
L2_116288 = L2_116288("utils.common")
local L3_116289 = L2_116288.class, L1_116287
local L3_116289, L4_116290 = L3_116289(L1_116287), L1_116287
L3_116289.name = "start_offer_v2"

function L4_116290()
  local L0_116291, L1_116292
  L0_116291 = L0_116286.settings
  L0_116291 = L0_116291.day_reset
  L0_116291 = L0_116291 or 0
  return L0_116291
end

L3_116289.day_reset_time = L4_116290

function L4_116290(A0_116293, A1_116294, A2_116295)
  local L3_116296 = A0_116293:get_def()
  local L6_116299 = A0_116293:is_active(A1_116294)
  if L6_116299 then
    L6_116299 = A0_116293.get_end_time
    local L6_116299, L5_116298 = L6_116299(A0_116293), A0_116293
    L5_116298 = {}
    L5_116298.name = L3_116296.name
    L5_116298.def = L3_116296
    L5_116298.mul = L3_116296.mul
    L5_116298.active = true
    L5_116298.start_at = A0_116293.started_at
    L5_116298.end_at = L6_116299
    return L5_116298
  end
  L6_116299 = {}
  L5_116298 = A0_116293.name
  L6_116299.name = L5_116298
  L6_116299.def = L3_116296
  L6_116299.active = false
  return L6_116299
end

L3_116289.get_info = L4_116290

function L4_116290(A0_116300, A1_116301)
  if A0_116300.started_at == 0 then
    return false
  end
  local L2_116302, L3_116303 = A0_116300:get_end_time(), A0_116300
  L3_116303 = A1_116301 <= L2_116302
  return L3_116303
end

L3_116289.is_active = L4_116290

function L4_116290(A0_116304)
  local L1_116305, L2_116306, L3_116307 = A0_116304:get_def(), A0_116304, nil
  L2_116306 = A0_116304.started_at
  L3_116307 = L1_116305.length
  L2_116306 = L2_116306 + L3_116307
  return L2_116306
end

L3_116289.get_end_time = L4_116290

function L4_116290(A0_116308, A1_116309, A2_116310)
  if A0_116308.started_at > 0 then
    return false
  end
  local L3_116311 = A0_116308:get_def()
  if A0_116308.root.user.team.level < L3_116311.level then
    return false
  end
  if A0_116308.root.user.tutorial.intro < 100 then
    return false
  end
  local L4_116312, L5_116313 = A0_116308:get_extra_data(), A0_116308
  if L4_116312 then
    L5_116313 = L4_116312[1]
    if L5_116313 then
      goto lbl_34
    end
  end
  L5_116313 = false
  do return L5_116313 end
  ::lbl_34::
  L5_116313 = true
  return L5_116313
end

L3_116289.need_start = L4_116290

function L4_116290(A0_116314)
  local L1_116315 = A0_116314:get_def()
  local L2_116316, L3_116317 = L0_116286.get_action_extra_data, L0_116286, L1_116315
  local L2_116316, L4_116318 = L2_116316(L3_116317, L1_116315), L1_116315
  return L2_116316
end

L3_116289.get_extra_data = L4_116290

function L4_116290(A0_116319, A1_116320, A2_116321)
  local L5_116322 = A0_116319.need_start, A0_116319, A1_116320, A1_116320.exec_time
  local L5_116322, L6_116323 = L5_116322(A0_116319, A1_116320, A1_116320.exec_time), A0_116319
  if not L5_116322 then
    L5_116322 = A2_116321.throw
    L6_116323 = "[start_offer] action not need start"
    L5_116322(L6_116323)
  end
  L6_116323 = A0_116319
  L5_116322 = A0_116319.get_extra_data
  L5_116322 = L5_116322(L6_116323)
  L6_116323 = A1_116320.exec_time
  A0_116319.started_at = L6_116323
  L6_116323 = L5_116322[1]
  A0_116319.donate_id = L6_116323
end

L3_116289.start = L4_116290

function L4_116290(A0_116324, A1_116325, A2_116326, A3_116327)
  local L4_116328 = A0_116324.get_info, A0_116324, A3_116327
  L4_116328 = L4_116328(A0_116324, A3_116327)
  if not L4_116328.active then
    local L5_116329 = log.error, "[start_offer v2] action not active at: "
    L5_116329("[start_offer v2] action not active at: " .. A3_116327)
  end
  L5_116329 = A2_116326.args
  L5_116329 = L5_116329.product_id
  if L5_116329 ~= A0_116324.donate_id then
    log.error("[start_offer v2] wrong product " .. L5_116329)
    return
  end
  local L8_116332 = A0_116324:have_pack(A1_116325)
  if not L8_116332 then
    L8_116332 = A2_116326.throw
    L8_116332("[start_offer v2] cant buy pack")
    local L7_116331 = "[start_offer v2] cant buy pack"
  end
end

L3_116289.do_purchase = L4_116290

function L4_116290(A0_116333, A1_116334)
  local L2_116335, L3_116336, L4_116337
  L2_116335 = A0_116333.donate_id
  L3_116336 = A1_116334.model
  L3_116336 = L3_116336.donate
  L3_116336 = L3_116336[L2_116335]
  L4_116337 = L3_116336.last_purchased_at
  L4_116337 = L4_116337 == 0
  return L4_116337
end

L3_116289.have_pack = L4_116290
return L3_116289

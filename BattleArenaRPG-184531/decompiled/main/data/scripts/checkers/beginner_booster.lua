local L0_81238 = require, "checkers.base"
local L0_81238, L1_81239 = L0_81238("checkers.base"), "checkers.base"
L1_81239 = require
local L1_81239, L2_81240 = L1_81239("utils.common"), "utils.common"
L2_81240 = require
local L2_81240, L3_81241 = L2_81240("ui.scene_manager"), "ui.scene_manager"
L3_81241 = require
local L3_81241, L4_81242 = L3_81241("client.context"), "client.context"
L4_81242 = require
local L4_81242, L5_81243 = L4_81242("model.defs"), "model.defs"
L5_81243 = require
local L5_81243, L6_81244 = L5_81243("client.iap"), "client.iap"
L6_81244 = require
L6_81244 = L6_81244("model.constants")
local L7_81245 = L1_81239.class, L0_81238
local L7_81245, L8_81246 = L7_81245(L0_81238), L0_81238
L7_81245.name = "beginner_booster"

function L8_81246(A0_81247)
  L7_81245.baseclass._init(A0_81247)
  local L2_81248 = L7_81245.baseclass._init
end

L7_81245._init = L8_81246

function L8_81246(A0_81249, A1_81250, A2_81251)
  L7_81245.baseclass.process(A0_81249, A1_81250, A2_81251)
  if not A1_81250.instance:is_payments_available() then
    return
  end
  local L3_81252 = A1_81250.get_user_profile_data, A1_81250, "beginner_booster_view"
  L3_81252 = L3_81252(A1_81250, "beginner_booster_view")
  if L3_81252 then
    return
  end
  local L4_81253 = A1_81250.exec_time or A1_81250:server_time()
  local L5_81254, L6_81255 = A1_81250.model.actions.get, A1_81250.model.actions, "beginner_booster"
  L5_81254 = L5_81254(L6_81255, "beginner_booster", L4_81253)
  if L5_81254 then
    L6_81255 = L5_81254.active
    if L6_81255 then
      goto lbl_36
    end
  end
  do return end
  ::lbl_36::
  L6_81255 = A1_81250.model
  L6_81255 = L6_81255.actions
  L6_81255 = L6_81255.beginner_booster
  if L6_81255:bonus_is_active(L4_81253) then
    return
  end
  local L7_81256 = log.debug, "[beginner_booster]"
  local L8_81257 = "[beginner_booster]", "checker schedule modal"
  L7_81256(L8_81257, "checker schedule modal")
  local L9_81258 = "checker schedule modal"
  A0_81249.triggered = true
end

L7_81245.process = L8_81246

function L8_81246(A0_81259)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  if not L2_81240.current_scene or not L2_81240.current_scene.is_static_scene then
    return
  end
  local L1_81260, L2_81261 = L5_81243.is_localized_price_loaded, L5_81243, L4_81242.donate
  L1_81260 = L1_81260(L2_81261, L4_81242.donate.by_type[L6_81244.donate_type.begin_booster])
  if not L1_81260 then
    return
  end
  L1_81260 = L3_81241.instance
  L2_81261 = L1_81260.model
  L2_81261 = L2_81261.actions
  L2_81261 = L2_81261.beginner_booster
  local L3_81262 = L1_81260:server_time()
  if not L2_81261:is_active(L3_81262) then
    return
  end
  L7_81245.baseclass.present(A0_81259)
  log.debug("[beginner_booster]", "checker show modal")
  local L4_81263 = L1_81260.set_user_profile_data, L1_81260, "beginner_booster_view"
  L4_81263(L1_81260, "beginner_booster_view", L3_81262)
  L4_81263 = require
  L4_81263 = L4_81263("window.actions.beginner_booster")
  local L5_81264 = L4_81263()
  L5_81264:show()
  local L6_81265, L7_81266 = L5_81264.show, L5_81264
end

L7_81245.present = L8_81246
return L7_81245

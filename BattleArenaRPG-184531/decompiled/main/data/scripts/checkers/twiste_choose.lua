local L0_82231 = require, "checkers.base"
local L0_82231, L1_82232 = L0_82231("checkers.base"), "checkers.base"
L1_82232 = require
local L1_82232, L2_82233 = L1_82232("utils.common"), "utils.common"
L2_82233 = require
local L2_82233, L3_82234 = L2_82233("ui.scene_manager"), "ui.scene_manager"
L3_82234 = require
local L3_82234, L4_82235 = L3_82234("client.actions.special_actions"), "client.actions.special_actions"
L4_82235 = require
local L4_82235, L5_82236 = L4_82235("model.defs"), "model.defs"
L5_82236 = require
local L5_82236, L6_82237 = L5_82236("client.iap"), "client.iap"
L6_82237 = require
L6_82237 = L6_82237("model.constants")
local L7_82238 = L1_82232.class, L0_82231
local L7_82238, L8_82239 = L7_82238(L0_82231), L0_82231
L7_82238.name = "twiste_choose"

function L8_82239(A0_82240)
  L7_82238.baseclass._init(A0_82240)
  local L2_82241 = L7_82238.baseclass._init
  A0_82240.last_show = nil
end

L7_82238._init = L8_82239

function L8_82239(A0_82242, A1_82243, A2_82244)
  L7_82238.baseclass.process(A0_82242, A1_82243, A2_82244)
  local L3_82245 = A1_82243.instance:is_payments_available()
  if not L3_82245 then
    return
  end
  L3_82245 = A1_82243.model
  L3_82245 = L3_82245.actions
  L3_82245 = L3_82245.twiste_choose
  local L4_82246 = A1_82243:server_time()
  local L5_82247 = L3_82245.get_info, L3_82245, L4_82246
  L5_82247 = L5_82247(L3_82245, L4_82246)
  if not L5_82247.active then
    return
  end
  if A0_82242.last_show and A0_82242.last_show == L5_82247.def.id then
    return
  end
  local L6_82248 = A1_82243.get_user_profile_data, A1_82243, "twiste_choose_view"
  L6_82248 = L6_82248(A1_82243, "twiste_choose_view")
  L6_82248 = L6_82248 or 0
  if L6_82248 < L5_82247.def.id then
    local L7_82249 = log.info, "[checkers] twiste_choose triggered"
    L7_82249("[checkers] twiste_choose triggered")
    local L8_82250 = "[checkers] twiste_choose triggered"
    repeat
      L7_82249 = L5_82247.def
      L7_82249 = L7_82249.id
      A0_82242.last_show = L7_82249
      A0_82242.triggered = true
      do break end -- pseudo-goto
      A0_82242.triggered = false
    until true
  end
end

L7_82238.process = L8_82239

function L8_82239(A0_82251)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  if not L2_82233.current_scene or L2_82233.current_scene.name ~= "MainScene" then
    return
  end
  local L4_82255 = L5_82236.is_localized_price_loaded, L5_82236, L4_82235.donate.by_type[L6_82237.donate_type.twiste_choose]
  L4_82255 = L4_82255(L5_82236, L4_82235.donate.by_type[L6_82237.donate_type.twiste_choose])
  if not L4_82255 then
    return
  end
  L4_82255 = L7_82238.baseclass
  L4_82255 = L4_82255.present
  L4_82255(A0_82251)
  L4_82255 = L3_82234.twiste_choose
  L4_82255:on_click()
  local L2_82253, L3_82254 = L4_82255.on_click, L4_82255
end

L7_82238.present = L8_82239
return L7_82238

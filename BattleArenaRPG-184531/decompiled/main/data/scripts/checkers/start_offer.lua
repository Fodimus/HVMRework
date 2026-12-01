local L0_82028 = require, "checkers.base"
local L0_82028, L1_82029 = L0_82028("checkers.base"), "checkers.base"
L1_82029 = require
local L1_82029, L2_82030 = L1_82029("utils.common"), "utils.common"
L2_82030 = require
local L2_82030, L3_82031 = L2_82030("ui.scene_manager"), "ui.scene_manager"
L3_82031 = require
local L3_82031, L4_82032 = L3_82031("client.actions.special_actions"), "client.actions.special_actions"
L4_82032 = require
local L4_82032, L5_82033 = L4_82032("model.defs"), "model.defs"
L5_82033 = require
local L5_82033, L6_82034 = L5_82033("client.iap"), "client.iap"
L6_82034 = require
L6_82034 = L6_82034("model.constants")
local L7_82035 = L1_82029.class, L0_82028
local L7_82035, L8_82036 = L7_82035(L0_82028), L0_82028
L7_82035.name = "start_offer"

function L8_82036(A0_82037)
  L7_82035.baseclass._init(A0_82037)
  local L2_82038 = L7_82035.baseclass._init
  A0_82037.last_show = nil
end

L7_82035._init = L8_82036

function L8_82036(A0_82039, A1_82040, A2_82041)
  L7_82035.baseclass.process(A0_82039, A1_82040, A2_82041)
  local L3_82042 = A1_82040.instance:is_payments_available()
  if not L3_82042 then
    return
  end
  L3_82042 = A1_82040.model
  L3_82042 = L3_82042.actions
  L3_82042 = L3_82042.start_offer
  local L4_82043 = A1_82040:server_time()
  local L5_82044 = L3_82042.get_info, L3_82042, L4_82043
  L5_82044 = L5_82044(L3_82042, L4_82043)
  if not L5_82044.active then
    return
  end
  if A0_82039.last_show and A0_82039.last_show == L5_82044.start_at then
    return
  end
  local L6_82045 = A1_82040.get_user_profile_data, A1_82040, "start_offer_view"
  L6_82045 = L6_82045(A1_82040, "start_offer_view")
  L6_82045 = L6_82045 or 0
  if L6_82045 < L5_82044.start_at then
    local L7_82046 = log.info, "[checkers] start_offer triggered"
    L7_82046("[checkers] start_offer triggered")
    local L8_82047 = "[checkers] start_offer triggered"
    repeat
      L7_82046 = L5_82044.start_at
      A0_82039.last_show = L7_82046
      A0_82039.triggered = true
      do break end -- pseudo-goto
      A0_82039.triggered = false
    until true
  end
end

L7_82035.process = L8_82036

function L8_82036(A0_82048)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  if not L2_82030.current_scene or L2_82030.current_scene.name ~= "MainScene" then
    return
  end
  local L4_82052 = L5_82033.is_localized_price_loaded, L5_82033, L4_82032.donate.by_type[L6_82034.donate_type.start_offer]
  L4_82052 = L4_82052(L5_82033, L4_82032.donate.by_type[L6_82034.donate_type.start_offer])
  if not L4_82052 then
    return
  end
  L4_82052 = L7_82035.baseclass
  L4_82052 = L4_82052.present
  L4_82052(A0_82048)
  L4_82052 = L3_82031.start_offer
  L4_82052:on_click()
  local L2_82050, L3_82051 = L4_82052.on_click, L4_82052
end

L7_82035.present = L8_82036
return L7_82035

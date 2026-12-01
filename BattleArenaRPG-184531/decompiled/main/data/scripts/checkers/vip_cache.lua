local L0_82484 = require, "checkers.base"
local L0_82484, L1_82485 = L0_82484("checkers.base"), "checkers.base"
L1_82485 = require
local L1_82485, L2_82486 = L1_82485("utils.common"), "utils.common"
L2_82486 = require
local L2_82486, L3_82487 = L2_82486("ui.scene_manager"), "ui.scene_manager"
L3_82487 = require
local L3_82487, L4_82488 = L3_82487("client.actions.special_actions"), "client.actions.special_actions"
L4_82488 = require
local L4_82488, L5_82489 = L4_82488("model.defs"), "model.defs"
L5_82489 = require
local L5_82489, L6_82490 = L5_82489("client.iap"), "client.iap"
L6_82490 = require
L6_82490 = L6_82490("model.constants")
local L7_82491 = L1_82485.class, L0_82484
local L7_82491, L8_82492 = L7_82491(L0_82484), L0_82484
L7_82491.name = "vip_cache"

function L8_82492(A0_82493)
  L7_82491.baseclass._init(A0_82493)
  local L2_82494 = L7_82491.baseclass._init
  A0_82493.last_show = nil
end

L7_82491._init = L8_82492

function L8_82492(A0_82495, A1_82496, A2_82497)
  L7_82491.baseclass.process(A0_82495, A1_82496, A2_82497)
  local L3_82498 = A1_82496.instance:is_payments_available()
  if not L3_82498 then
    return
  end
  L3_82498 = A1_82496.model
  L3_82498 = L3_82498.actions
  L3_82498 = L3_82498.vip_cache
  local L4_82499 = A1_82496:server_time()
  local L5_82500 = L3_82498.get_info, L3_82498, L4_82499
  L5_82500 = L5_82500(L3_82498, L4_82499)
  if not L5_82500.active then
    return
  end
  if A0_82495.last_show and A0_82495.last_show == L5_82500.start_at then
    return
  end
  local L6_82501 = A1_82496.get_user_profile_data, A1_82496, "vip_cache_view"
  L6_82501 = L6_82501(A1_82496, "vip_cache_view")
  L6_82501 = L6_82501 or 0
  if L6_82501 < L5_82500.start_at then
    local L7_82502 = log.info, "[checkers] vip_cache triggered"
    L7_82502("[checkers] vip_cache triggered")
    local L8_82503 = "[checkers] vip_cache triggered"
    repeat
      L7_82502 = L5_82500.start_at
      A0_82495.last_show = L7_82502
      A0_82495.triggered = true
      do break end -- pseudo-goto
      A0_82495.triggered = false
    until true
  end
end

L7_82491.process = L8_82492

function L8_82492(A0_82504)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  if not L2_82486.current_scene or L2_82486.current_scene.name ~= "MainScene" then
    return
  end
  local L4_82508 = L5_82489.is_localized_price_loaded, L5_82489, L4_82488.donate.by_type[L6_82490.donate_type.vip_cache]
  L4_82508 = L4_82508(L5_82489, L4_82488.donate.by_type[L6_82490.donate_type.vip_cache])
  if not L4_82508 then
    return
  end
  L4_82508 = L7_82491.baseclass
  L4_82508 = L4_82508.present
  L4_82508(A0_82504)
  L4_82508 = L3_82487.vip_cache
  L4_82508:on_click()
  local L2_82506, L3_82507 = L4_82508.on_click, L4_82508
end

L7_82491.present = L8_82492
return L7_82491

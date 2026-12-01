local L0_81327 = require, "checkers.base"
local L0_81327, L1_81328 = L0_81327("checkers.base"), "checkers.base"
L1_81328 = require
local L1_81328, L2_81329 = L1_81328("utils.common"), "utils.common"
L2_81329 = require
local L2_81329, L3_81330 = L2_81329("ui.scene_manager"), "ui.scene_manager"
L3_81330 = require
local L3_81330, L4_81331 = L3_81330("client.actions.special_actions"), "client.actions.special_actions"
L4_81331 = require
local L4_81331, L5_81332 = L4_81331("model.defs"), "model.defs"
L5_81332 = require
local L5_81332, L6_81333 = L5_81332("client.iap"), "client.iap"
L6_81333 = require
L6_81333 = L6_81333("model.constants")
local L7_81334 = L1_81328.class, L0_81327
local L7_81334, L8_81335 = L7_81334(L0_81327), L0_81327
L7_81334.name = "event_cache"

function L8_81335(A0_81336)
  L7_81334.baseclass._init(A0_81336)
  local L2_81337 = L7_81334.baseclass._init
  A0_81336.last_show = nil
end

L7_81334._init = L8_81335

function L8_81335(A0_81338, A1_81339, A2_81340)
  local L5_81343 = L7_81334.baseclass.process, A0_81338, A1_81339, A2_81340
  L5_81343(A0_81338, A1_81339, A2_81340)
  L5_81343 = A1_81339.instance
  L5_81343 = L5_81343.is_payments_available
  L5_81343 = L5_81343(L5_81343)
  if not L5_81343 then
    return
  end
  L5_81343 = A1_81339.server_time
  local L5_81343, L4_81342 = L5_81343(A1_81339), A1_81339
  L4_81342 = nil
  if A1_81339:get_platform() == "winrt" and A1_81339.model.actions.event_cache_win:get_info(L5_81343).active then
    L4_81342 = "event_cache_win"
  end
  if not A1_81339.model.actions.event_cache_win:get_info(L5_81343) then
    L4_81342 = "event_cache"
  end
  if not A1_81339.model.actions.event_cache:get_info(L5_81343).active then
    A0_81338.triggered = false
    return
  end
  A0_81338.action_name = L4_81342
  if A0_81338.last_show == A1_81339.model.actions.event_cache:get_info(L5_81343).def.id and A0_81338.last_action_name == L4_81342 then
    return
  end
  local L6_81344 = A1_81339.model.actions.event_cache:get_info(L5_81343), A1_81339.get_user_profile_data, A1_81339, L4_81342
  if (A1_81339:get_user_profile_data(L4_81342 .. "_view") or 0) < L6_81344.def.id then
    local L7_81345 = A1_81339:get_user_profile_data(L4_81342 .. "_view") or 0, log.info, "[checkers] "
    local L9_81347 = log.info, "[checkers] ", L4_81342, " triggered"
    local L10_81348 = "[checkers] " .. L4_81342 .. " triggered"
    L9_81347(L10_81348)
    repeat
      L9_81347 = L6_81344.def
      L9_81347 = L9_81347.id
      A0_81338.last_show = L9_81347
      A0_81338.last_action_name = L4_81342
      A0_81338.triggered = true
      do break end -- pseudo-goto
      A0_81338.triggered = false
    until true
  end
end

L7_81334.process = L8_81335

function L8_81335(A0_81349)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  if not L2_81329.current_scene or L2_81329.current_scene.name ~= "MainScene" then
    return
  end
  local L4_81353 = L5_81332.is_localized_price_loaded, L5_81332, L4_81331.donate.by_type[L6_81333.donate_type.event_cache]
  L4_81353 = L4_81353(L5_81332, L4_81331.donate.by_type[L6_81333.donate_type.event_cache])
  if not L4_81353 then
    return
  end
  L4_81353 = L7_81334.baseclass
  L4_81353 = L4_81353.present
  L4_81353(A0_81349)
  L4_81353 = A0_81349.action_name
  L4_81353 = L3_81330[L4_81353]
  L4_81353:on_click()
  local L2_81351, L3_81352 = L4_81353.on_click, L4_81353
end

L7_81334.present = L8_81335
return L7_81334

local L0_82207 = require, "checkers.base"
local L0_82207, L1_82208 = L0_82207("checkers.base"), "checkers.base"
L1_82208 = require
local L1_82208, L2_82209 = L1_82208("utils.common"), "utils.common"
L2_82209 = require
local L2_82209, L3_82210 = L2_82209("model.defs"), "model.defs"
L3_82210 = require
L3_82210 = L3_82210("ui.scene_manager")
local L4_82211 = L1_82208.class, L0_82207
local L4_82211, L5_82212 = L4_82211(L0_82207), L0_82207
L4_82211.name = "trophy_road"

function L5_82212(A0_82213)
  L4_82211.baseclass._init(A0_82213)
  local L2_82214 = L4_82211.baseclass._init
end

L4_82211._init = L5_82212

function L5_82212(A0_82215, A1_82216, A2_82217)
  L4_82211.baseclass.process(A0_82215, A1_82216, A2_82217)
  local L3_82218, L4_82219 = A1_82216:server_time(), A1_82216
  L4_82219 = A1_82216.model
  L4_82219 = L4_82219.trophy_road
  local L5_82220 = L4_82219:get_reward_season_id()
  if not L5_82220 or L5_82220 == -1 then
    return
  end
  local L6_82221 = L4_82219:get_id()
  local L7_82222, L8_82223 = L4_82219.get_current, L4_82219, L3_82218
  L7_82222 = L7_82222(L8_82223, L3_82218)
  L8_82223 = L2_82209.trophy_road_seasons
  L8_82223 = L8_82223.by_id
  L8_82223 = L8_82223[L7_82222]
  if L6_82221 ~= L7_82222 then
    return
  end
  if not L8_82223 then
    return
  end
  if L3_82218 < L8_82223.from then
    return
  end
  if A0_82215.last_season_present and A0_82215.last_season_present == L5_82220 then
    return
  end
  A0_82215.last_season_show = L7_82222
  A0_82215.last_season_present = L5_82220
  local L9_82224 = log.debug, "[trophy_road]"
  local L10_82225 = "[trophy_road]", "checker schedule modal"
  L9_82224(L10_82225, "checker schedule modal")
  local L11_82226 = "checker schedule modal"
  A0_82215.triggered = true
end

L4_82211.process = L5_82212

function L5_82212(A0_82227)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  if not L3_82210.current_scene or not L3_82210.current_scene.is_static_scene then
    return
  end
  L4_82211.baseclass.present(A0_82227)
  log.debug("[trophy_road]", "checker show modal")
  local L1_82228 = require("window.trophy_road.trophy_road_start_modal"), A0_82227.last_season_present
  L1_82228 = L1_82228(A0_82227.last_season_present)
  L1_82228:show()
  local L2_82229, L3_82230 = L1_82228.show, L1_82228
end

L4_82211.present = L5_82212
return L4_82211

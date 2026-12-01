local L0_81414 = require, "checkers.base"
local L0_81414, L1_81415 = L0_81414("checkers.base"), "checkers.base"
L1_81415 = require
local L1_81415, L2_81416 = L1_81415("utils.common"), "utils.common"
L2_81416 = require
local L2_81416, L3_81417 = L2_81416("ui.scene_manager"), "ui.scene_manager"
L3_81417 = require
local L3_81417, L4_81418 = L3_81417("client.context"), "client.context"
L4_81418 = require
local L4_81418, L5_81419 = L4_81418("window.actions.hero_event.choose_buffs_alert"), "window.actions.hero_event.choose_buffs_alert"
L5_81419 = require
local L5_81419, L6_81420 = L5_81419("window.actions.hero_event.choose_tags_alert"), "window.actions.hero_event.choose_tags_alert"
L6_81420 = require
L6_81420 = L6_81420("window.actions.hero_event.choose_res_alert")
local L7_81421 = L1_81415.class, L0_81414
local L7_81421, L8_81422 = L7_81421(L0_81414), L0_81414
L7_81421.name = "he_choose_buffs"

function L8_81422(A0_81423)
  L7_81421.baseclass._init(A0_81423)
  local L2_81424 = L7_81421.baseclass._init
end

L7_81421._init = L8_81422

function L8_81422(A0_81425, A1_81426, A2_81427)
  L7_81421.baseclass.process(A0_81425, A1_81426, A2_81427)
  local L3_81428 = A1_81426:server_time()
  if not A1_81426.hero_event:action_is_active(L3_81428) then
    return
  end
  local L4_81429, L5_81430 = A1_81426.hero_event:get_buffs_for_choose()
  if not L5_81430 then
    L4_81429, L5_81430 = A1_81426.hero_event:get_tags_for_choose()
    if not L5_81430 then
      local L6_81431, L7_81432 = A1_81426.hero_event:get_resources_for_choose()
      L5_81430 = L7_81432
      L4_81429 = L6_81431
    end
  end
  A0_81425.triggered = L5_81430
end

L7_81421.process = L8_81422

function L8_81422(A0_81433)
  local L1_81434 = MyGUI.InputManager.getInstancePtr():getTopModalWidget()
  if L1_81434 then
    return
  end
  L1_81434 = L2_81416.current_scene
  if L1_81434 then
    L1_81434 = L2_81416.current_scene
    L1_81434 = L1_81434.name
    if L1_81434 == "HeroEventScene" then
      goto lbl_18
    end
  end
  do return end
  ::lbl_18::
  L1_81434 = L3_81417.instance
  local L4_81437 = L1_81434.hero_event.action_is_active
  L4_81437 = L4_81437(L1_81434.hero_event, L1_81434:server_time())
  if not L4_81437 then
    L4_81437 = L7_81421.baseclass
    L4_81437 = L4_81437.present
    L4_81437(A0_81433)
    local L3_81436 = A0_81433
    return
  end
  L4_81437 = nil
  L3_81436 = nil
  local L5_81438, L6_81439 = nil, L1_81434.hero_event:get_buffs_for_choose()
  if L1_81434.hero_event:get_buffs_for_choose() then
    L4_81437 = true
  else
    L6_81439 = L1_81434.hero_event:get_tags_for_choose()
    if L1_81434.hero_event:get_tags_for_choose() then
      L3_81436 = true
    else
      L6_81439 = L1_81434.hero_event:get_resources_for_choose()
      if L1_81434.hero_event:get_resources_for_choose() then
        L5_81438 = true
      end
    end
  end
  if not L4_81437 and not L3_81436 and not L5_81438 then
    if not L1_81434.hero_event:get_resources_for_choose() then
    end
    return
  end
  if L4_81437 then
  elseif L3_81436 then
  elseif L5_81438 then
    local L7_81440, L8_81441 = L1_81434.hero_event:get_resources_for_choose()
  end
end

L7_81421.present = L8_81422
return L7_81421

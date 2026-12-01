local L0_186089 = require, "utils.common"
local L0_186089, L1_186090 = L0_186089("utils.common"), "utils.common"
L1_186090 = require
local L1_186090, L2_186091 = L1_186090("tutorial.mehanics_stage"), "tutorial.mehanics_stage"
L2_186091 = require
local L2_186091, L3_186092 = L2_186091("ui.scene_manager"), "ui.scene_manager"
L3_186092 = require
local L3_186092, L4_186093 = L3_186092("client.utils"), "client.utils"
L4_186093 = require
local L4_186093, L5_186094 = L4_186093("ui.tutorial_fader"), "ui.tutorial_fader"
L5_186094 = require
L5_186094 = L5_186094("model.defs")
local L6_186095 = L0_186089.class, L1_186090
local L6_186095, L7_186096 = L6_186095(L1_186090), L1_186090

function L7_186096(A0_186097)
  L6_186095.baseclass._init(A0_186097)
  local L2_186098 = L6_186095.baseclass._init
end

L6_186095._init = L7_186096

function L7_186096(A0_186099, A1_186100)
  local L3_186101 = A1_186100.model.user.check_area_unlock, A1_186100.model.user, A0_186099._line
  do return L3_186101(A1_186100.model.user, A0_186099._line) end
  local L4_186102 = A1_186100.model.user
end

L6_186095.check_mehanics_ready = L7_186096

function L7_186096(A0_186103)
  local L4_186107 = L6_186095.baseclass.start
  L4_186107(A0_186103)
  L4_186107 = require
  L4_186107 = L4_186107("alerts.mechanics_unlock")
  local L2_186105, L3_186106 = application.thread.AddThread, application.thread, function()
    local L0_186108
    L0_186108 = nil
    local L8_186116 = A0_186103._data
    if L8_186116 then
      L8_186116 = L0_186089.copy
      L8_186116 = L8_186116(A0_186103._data)
      L0_186108 = L8_186116
    else
      L8_186116 = {}
      L0_186108 = L8_186116
    end
    L8_186116 = A0_186103._line
    L0_186108.mechanics = L8_186116
    L8_186116 = L1_186104
    L8_186116 = L8_186116(L0_186108)
    L8_186116:show()
    L8_186116:wait_close()
    if L8_186116.show_mechanics then
      L2_186091:pop_to("MainScene", {drop_modals = true})
      local L4_186112 = assert(L3_186092.get_building_id("pvp")), L4_186093(), L2_186091.current_scene:get_fight_rect(), coroutine
      local L5_186113 = L4_186093(), L2_186091.current_scene:get_fight_rect(), false, application
      while not false do
      end
      local L6_186114, L7_186115 = L2_186091.current_scene:get_fight_rect(), false, L5_186113:close()
    end
    L4_186112 = A0_186103
    L5_186113 = L4_186112
    L4_186112 = L4_186112.complete
    L4_186112(L5_186113)
  end
  L2_186105(L3_186106, function()
    local L0_186108
    L0_186108 = nil
    local L8_186116 = A0_186103._data
    if L8_186116 then
      L8_186116 = L0_186089.copy
      L8_186116 = L8_186116(A0_186103._data)
      L0_186108 = L8_186116
    else
      L8_186116 = {}
      L0_186108 = L8_186116
    end
    L8_186116 = A0_186103._line
    L0_186108.mechanics = L8_186116
    L8_186116 = L1_186104
    L8_186116 = L8_186116(L0_186108)
    L8_186116:show()
    L8_186116:wait_close()
    if L8_186116.show_mechanics then
      L2_186091:pop_to("MainScene", {drop_modals = true})
      local L4_186112 = assert(L3_186092.get_building_id("pvp")), L4_186093(), L2_186091.current_scene:get_fight_rect(), coroutine
      local L5_186113 = L4_186093(), L2_186091.current_scene:get_fight_rect(), false, application
      while not false do
      end
      local L6_186114, L7_186115 = L2_186091.current_scene:get_fight_rect(), false, L5_186113:close()
    end
    L4_186112 = A0_186103
    L5_186113 = L4_186112
    L4_186112 = L4_186112.complete
    L4_186112(L5_186113)
  end)
end

L6_186095.start = L7_186096

function L7_186096(A0_186118, A1_186119)
  local L2_186120, L3_186121, L4_186122
  L2_186120 = L5_186094.settings
  L2_186120 = L2_186120.campaign_task_available
  if L2_186120 then
    L2_186120 = A1_186119.model
    L2_186120 = L2_186120.user
    L2_186120 = L2_186120.team
    L2_186120 = L2_186120.level
    L3_186121 = L5_186094.settings
    L3_186121 = L3_186121.campaign_mechanics_hide_level
    if L2_186120 <= L3_186121 then
      L2_186120 = {L3_186121}
      L3_186121 = "MainScene"
      return L2_186120
  end
  else
    L2_186120 = {L3_186121, L4_186122}
    L3_186121 = "MainScene"
    L4_186122 = "CampaignScene"
    return L2_186120
  end
end

L6_186095.patch_scenes = L7_186096
return L6_186095

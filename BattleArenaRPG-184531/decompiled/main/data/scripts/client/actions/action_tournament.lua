local L0_85224, L4_85228 = require, "client.context"
L0_85224 = L0_85224(L4_85228)
L4_85228 = require
local L4_85228, L2_85226 = L4_85228("utils.common"), "utils.common"
L2_85226 = require
local L2_85226, L3_85227 = L2_85226("model.defs"), "model.defs"
L3_85227 = L4_85228.class
local L5_85229 = require("client.actions.action_base")
L3_85227 = L3_85227(L5_85229, require("client.actions.action_base"))
L3_85227.place_area = "right_actions"
L3_85227.main_btn_layout = "ui/main/tournament_icon.layout"
L5_85229 = L4_85228.class
local L6_85230 = require("client.actions.action_btn_tournament")
L5_85229 = L5_85229(L6_85230, require("client.actions.action_btn_tournament"))
L3_85227.btn = L5_85229
L3_85227.priority = 1
L3_85227.line = 2

function L5_85229(A0_85231)
  local L2_85232 = L3_85227.baseclass._init, A0_85231, "tournament"
  L2_85232(A0_85231, "tournament")
  local L3_85233 = A0_85231
end

L3_85227._init = L5_85229

function L5_85229(A0_85234)
  local L2_85235, L3_85236 = require("window.tournament.tournament_building_controller")(), require("window.tournament.tournament_building_controller")():on_tournament_click()
end

L3_85227.on_click = L5_85229

function L5_85229(A0_85237)
  local L1_85238 = L3_85227.baseclass.get, A0_85237
  local L1_85238, L2_85239 = L1_85238(A0_85237), A0_85237
  L2_85239 = L0_85224.instance
  local L3_85240 = L2_85239:server_time()
  local L4_85241 = L2_85239.get_user_profile_data, L2_85239, "last_tournament_season"
  L4_85241 = L4_85241(L2_85239, "last_tournament_season")
  local L5_85242 = L2_85226.get_tournament_season, L2_85226, L3_85240
  L5_85242 = L5_85242(L2_85226, L3_85240)
  local L6_85243, L7_85244 = L2_85239.model.tournament_road.has_avail_trophy_reward, L2_85239.model.tournament_road, L3_85240
  local L6_85243, L8_85245 = L6_85243(L7_85244, L3_85240), L3_85240
  L7_85244 = L6_85243 or not L4_85241 or L5_85242 and L4_85241 ~= L5_85242
  L1_85238.need_notification = L7_85244
  return L1_85238
end

L3_85227.get = L5_85229

function L5_85229(A0_85246)
  local L1_85247
  L1_85247 = L0_85224.instance
  local L2_85248 = L1_85247:server_time()
  local L3_85249 = L1_85247.model.user.check_area_unlock, L1_85247.model.user, "tournament"
  L3_85249 = L3_85249(L1_85247.model.user, "tournament")
  local L4_85250, L5_85251 = L1_85247.model.actions.tournament.season_is_active, L1_85247.model.actions.tournament, L2_85248
  local L4_85250, L6_85252 = L3_85249 and L4_85250(L5_85251, L2_85248), L2_85248
  return L4_85250
end

L3_85227.need_show_btn = L5_85229

function L5_85229(A0_85253, A1_85254)
  local L2_85255 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), A0_85253.main_btn_layout
  L2_85255 = L2_85255(MyGUI.LayoutManager.getInstancePtr(), A0_85253.main_btn_layout, "", A1_85254)
  L2_85255 = L2_85255[1]
  local L3_85256 = L2_85255.findWidget, L2_85255, "image"
  L3_85256 = L3_85256(L2_85255, "image")
  local L4_85257 = A0_85253:get()
  local L5_85258 = L3_85256.eventMouseButtonClick, L3_85256, function()
    A0_85253:on_click()
    local L1_85264 = A0_85253.on_click
  end
  L5_85258(L3_85256, function()
    A0_85253:on_click()
    local L1_85264 = A0_85253.on_click
  end)
  L5_85258 = L3_85227.btn
  L5_85258 = L5_85258(A0_85253, L2_85255)
  local L6_85259, L7_85260 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/main/tournament_icon_status_bubble.layout"
  local L8_85261 = "ui/main/tournament_icon_status_bubble.layout", ""
  L6_85259 = L6_85259(L7_85260, L8_85261, "", A1_85254)
  L6_85259 = L6_85259[1]
  L5_85258._status_bubble = L6_85259
  L7_85260 = L5_85258
  L6_85259 = L5_85258.update
  L8_85261 = L4_85257
  local L9_85262, L10_85263 = L0_85224.instance:server_time()
  L6_85259(L7_85260, L8_85261, L9_85262, L10_85263)
  return L5_85258
end

L3_85227.create_gui_btn = L5_85229
return L3_85227

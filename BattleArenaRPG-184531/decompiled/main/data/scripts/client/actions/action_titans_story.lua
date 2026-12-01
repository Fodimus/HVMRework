local L0_85186, L4_85190 = require, "utils.common"
L0_85186 = L0_85186(L4_85190)
L4_85190 = require
local L4_85190, L2_85188 = L4_85190("ui.scene_manager"), "ui.scene_manager"
L2_85188 = require
local L2_85188, L3_85189 = L2_85188("client.context"), "client.context"
L3_85189 = L0_85186.class
local L5_85191 = require("client.actions.action_base")
L3_85189 = L3_85189(L5_85191, require("client.actions.action_base"))
L3_85189.place_area = "right_actions"
L5_85191 = L0_85186.class
local L6_85192 = require("client.actions.action_btn_collection")
L5_85191 = L5_85191(L6_85192, require("client.actions.action_btn_collection"))
L3_85189.btn = L5_85191
L3_85189.main_btn_layout = "ui/main/titans_story_icon.layout"
L3_85189.priority = 1.1

function L5_85191(A0_85193)
  local L2_85194 = L3_85189.baseclass._init, A0_85193, "titans_story"
  L2_85194(A0_85193, "titans_story")
  local L3_85195 = A0_85193
end

L3_85189._init = L5_85191

function L5_85191(A0_85196)
  local L1_85197 = L3_85189.baseclass.get, A0_85196
  local L1_85197, L2_85198 = L1_85197(A0_85196), A0_85196
  L2_85198 = L1_85197.active
  if not L2_85198 then
    return L1_85197
  end
  L2_85198 = TRSTR
  L2_85198 = L2_85198["action.titans_story.title"]
  L1_85197.override_title = L2_85198
  L2_85198 = TRSTR
  L2_85198 = L2_85198["action.titans_story.text"]
  L1_85197.override_text = L2_85198
  L2_85198 = L2_85188.instance
  local L3_85199, L4_85200 = L2_85198:server_time(), L2_85198
  L4_85200 = L2_85198.model
  L4_85200 = L4_85200.actions
  L4_85200 = L4_85200.titans_story
  if L4_85200:has_advance_donate_pass(L3_85199) then
    L1_85197.btn_icon = "titans_story/icon_pass_advance.nxi"
    L1_85197.icon = "titans_story/icon_pass_advance.nxi"
  elseif L4_85200:has_donate_pass(L3_85199) then
    L1_85197.btn_icon = "titans_story/icon_pass.nxi"
    L1_85197.icon = "titans_story/icon_pass.nxi"
  else
    L1_85197.btn_icon = "titans_story/icon.nxi"
    L1_85197.icon = "titans_story/icon.nxi"
  end
  local L5_85201, L6_85202 = L4_85200.has_reward, L4_85200, L3_85199
  local L5_85201, L7_85203 = L5_85201(L6_85202, L3_85199), L3_85199
  L1_85197.need_notification = L5_85201
  return L1_85197
end

L3_85189.get = L5_85191

function L5_85191(A0_85204)
  local L1_85205 = A0_85204:get()
  if L1_85205.active then
    local L2_85206 = require("window.actions.titans_story.modal")()
    L2_85206:show()
    local L3_85207, L4_85208 = L2_85206.show, L2_85206
  end
end

L3_85189.on_click = L5_85191

function L5_85191(A0_85209)
  local L1_85210, L2_85211 = A0_85209:get(), A0_85209
  L2_85211 = L1_85210.active
  return L2_85211
end

L3_85189.need_show_btn = L5_85191

function L5_85191(A0_85212, A1_85213)
  local L8_85220 = MyGUI.LayoutManager
  L8_85220 = L8_85220.getInstancePtr
  L8_85220 = L8_85220()
  L8_85220 = L8_85220.loadLayout
  L8_85220 = L8_85220(L8_85220, A0_85212.main_btn_layout, "", A1_85213)
  L8_85220 = L8_85220[1]
  local L3_85215 = L8_85220.findWidget, L8_85220, "action_icon_root"
  L3_85215 = L3_85215(L8_85220, "action_icon_root")
  local L4_85216 = A0_85212:get()
  local L5_85217 = L3_85215.eventMouseButtonClick, L3_85215, function()
    A0_85212:on_click()
    local L1_85223 = A0_85212.on_click
  end
  L5_85217(L3_85215, function()
    A0_85212:on_click()
    local L1_85223 = A0_85212.on_click
  end)
  L5_85217 = L3_85189.btn
  local L6_85218 = A0_85212, L8_85220
  local L5_85217, L7_85219 = L5_85217(L6_85218, L8_85220), L8_85220
  L7_85219 = L5_85217
  L6_85218 = L5_85217.update
  local L9_85221, L10_85222 = L4_85216, L2_85188.instance:server_time()
  L6_85218(L7_85219, L9_85221, L10_85222, L2_85188.instance:server_time())
  return L5_85217
end

L3_85189.create_gui_btn = L5_85191
return L3_85189

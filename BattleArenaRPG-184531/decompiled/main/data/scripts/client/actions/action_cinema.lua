local L0_83123, L4_83127 = require, "utils.common"
L0_83123 = L0_83123(L4_83127)
L4_83127 = require
local L4_83127, L2_83125 = L4_83127("model.defs"), "model.defs"
L2_83125 = require
local L2_83125, L3_83126 = L2_83125("client.context"), "client.context"
L3_83126 = L0_83123.class
local L5_83128 = require("client.actions.action_base")
L3_83126 = L3_83126(L5_83128, require("client.actions.action_base"))
L3_83126.place_area = "right_actions"
L3_83126.main_btn_layout = "ui/main/fortune_icon.layout"
L5_83128 = L0_83123.class
local L6_83129 = require("client.actions.action_btn")
L5_83128 = L5_83128(L6_83129, require("client.actions.action_btn"))
L3_83126.btn = L5_83128
L3_83126.priority = 6
L3_83126.line = 1

function L5_83128(A0_83130)
  local L2_83131 = L3_83126.baseclass._init, A0_83130, "cinema"
  L2_83131(A0_83130, "cinema")
  local L3_83132 = A0_83130
end

L3_83126._init = L5_83128

function L5_83128(A0_83133)
  local L1_83134 = A0_83133:get()
  local L2_83135 = L1_83134.active
  if L1_83134.active then
    L2_83135 = require
    L2_83135 = L2_83135("window.actions.cinema.cinema_modal")
    local L3_83136 = L2_83135()
    L3_83136:show()
    local L4_83137, L5_83138 = L3_83136.show, L3_83136
  end
end

L3_83126.on_click = L5_83128

function L5_83128(A0_83139)
  local L1_83140 = L3_83126.baseclass.get, A0_83139
  local L1_83140, L2_83141 = L1_83140(A0_83139), A0_83139
  L1_83140.need_notification = false
  L2_83141 = L2_83125.instance
  if L2_83141.video_ad:is_enabled("cinema") then
    local L3_83142, L4_83143 = L2_83141.model.actions.cinema.available_for_platform, L2_83141.model.actions.cinema, L2_83141
    local L3_83142, L5_83144 = L3_83142(L4_83143, L2_83141), L2_83141
  end
  L4_83143 = L3_83142 and L1_83140.active
  L1_83140.active = L4_83143
  if L3_83142 then
    L4_83143 = L1_83140.start_at
    if L4_83143 then
      goto lbl_29
    end
  end
  L4_83143 = nil
  ::lbl_29::
  L1_83140.start_at = L4_83143
  return L1_83140
end

L3_83126.get = L5_83128

function L5_83128(A0_83145)
  local L1_83146, L2_83147 = A0_83145:get(), A0_83145
  L2_83147 = L1_83146.active
  return L2_83147
end

L3_83126.need_show_btn = L5_83128

function L5_83128(A0_83148, A1_83149)
  local L2_83150 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), A0_83148.main_btn_layout
  L2_83150 = L2_83150(MyGUI.LayoutManager.getInstancePtr(), A0_83148.main_btn_layout, "", A1_83149)
  L2_83150 = L2_83150[1]
  local L3_83151 = L2_83150.findWidget, L2_83150, "image"
  L3_83151 = L3_83151(L2_83150, "image")
  local L4_83152 = A0_83148:get()
  L3_83151:eventMouseButtonClick(function()
    A0_83148:on_click()
    local L1_83159 = A0_83148.on_click
  end)
  local L8_83156 = L3_83151:findSkinWidget("icon"), application.resources:GetDelayedImage("gamedata/art/" .. L4_83152.icon)
  L8_83156.image = application.resources:GetDelayedImage("gamedata/art/" .. L4_83152.icon)
  L8_83156 = L3_83126.btn
  local L6_83154 = A0_83148, L2_83150
  local L8_83156, L7_83155 = L8_83156(L6_83154, L2_83150), L2_83150
  L7_83155 = L8_83156
  L6_83154 = L8_83156.update
  local L9_83157, L10_83158 = L4_83152, L2_83125.instance:server_time()
  L6_83154(L7_83155, L9_83157, L10_83158, L2_83125.instance:server_time())
  return L8_83156
end

L3_83126.create_gui_btn = L5_83128
return L3_83126

local L0_75256 = require, "model.defs"
local L0_75256, L1_75257 = L0_75256("model.defs"), "model.defs"
L1_75257 = require
local L1_75257, L2_75258 = L1_75257("utils.common"), "utils.common"
L2_75258 = require
local L2_75258, L3_75259 = L2_75258("ui.modal_base"), "ui.modal_base"
L3_75259 = require
local L3_75259, L4_75260 = L3_75259("ui.scene_manager"), "ui.scene_manager"
L4_75260 = require
local L4_75260, L5_75261 = L4_75260("ui.item_cell"), "ui.item_cell"
L5_75261 = require
L5_75261 = L5_75261("ui.notification_popup")
local L6_75262 = L1_75257.class, L2_75258
local L6_75262, L7_75263 = L6_75262(L2_75258), L2_75258
L6_75262.name = "return_dust"
L6_75262.parent_visible = true

function L7_75263(A0_75264, A1_75265)
  L6_75262.baseclass._init(A0_75264)
  local L3_75266 = L6_75262.baseclass._init
  A0_75264.layout = "ui/alerts/return_dust.layout"
  A0_75264.dust_info = A1_75265
end

L6_75262._init = L7_75263

function L7_75263(A0_75267)
  L6_75262.baseclass.on_show(A0_75267)
  A0_75267.item_popup = L5_75261(MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/baloon_title.layout", "", A0_75267.root)[1])
  local L1_75268, L2_75269 = A0_75267.root.findWidget, A0_75267.root, "container"
  L1_75268 = L1_75268(L2_75269, "container")
  L2_75269 = L4_75260.animated_delegate
  local L5_75272 = A0_75267.dust_info, A0_75267, "nx_item_51x46", L1_75268
  local L6_75273 = A0_75267, "nx_item_51x46", L1_75268, A0_75267.item_popup
  local L2_75269, L7_75274 = L2_75269(L5_75272, L6_75273, "nx_item_51x46", L1_75268, A0_75267.item_popup), "nx_item_51x46"
  L1_75268.delegate = L2_75269
  L6_75273 = L2_75269
  L5_75272 = L2_75269.wait
  L5_75272(L6_75273)
end

L6_75262.on_show = L7_75263

function L7_75263(A0_75275)
  A0_75275.item_popup:close()
  local L1_75276 = L6_75262.baseclass.on_close, A0_75275
  L1_75276(A0_75275)
  local L2_75277 = A0_75275
end

L6_75262.on_close = L7_75263

function L7_75263(A0_75278, A1_75279, A2_75280)
  local L4_75281 = A0_75278.item_popup.show_on_widget, A0_75278.item_popup, A1_75279
  local L5_75282 = A0_75278.item_popup, A1_75279, A2_75280
  L4_75281(L5_75282, A1_75279, A2_75280)
  local L6_75283 = A1_75279
end

L6_75262.show_baloon_popup = L7_75263

function L7_75263(A0_75284, ...)
  A0_75284:close()
end

L6_75262.on_ok_MouseButtonClick = L7_75263

function L7_75263(A0_75285)
  A0_75285:close()
end

L6_75262.on_window_cancel_pressed = L7_75263
return L6_75262

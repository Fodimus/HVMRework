local L0_215461 = require, "utils.common"
local L0_215461, L1_215462 = L0_215461("utils.common"), "utils.common"
L1_215462 = require
local L1_215462, L2_215463 = L1_215462("ui.modal_base"), "ui.modal_base"
L2_215463 = require
L2_215463 = L2_215463("client.context")
local L3_215464 = L0_215461.class, L1_215462
local L3_215464, L4_215465 = L3_215464(L1_215462), L1_215462
L3_215464.parent_visible = true
L3_215464.name = "hike_rules_modal"

function L4_215465(A0_215466, A1_215467)
  L3_215464.baseclass._init(A0_215466)
  local L3_215468 = L3_215464.baseclass._init
  A0_215466.layout = "ui/actions/hike_event/rules_window.layout"
  A0_215466._reskin = A1_215467
end

L3_215464._init = L4_215465

function L4_215465(A0_215469)
  local L1_215470 = L3_215464.baseclass.on_show, A0_215469
  L1_215470(A0_215469)
  L1_215470 = L2_215463.instance
  local L2_215471 = L1_215470:server_time()
  local L3_215472 = L1_215470.model.actions.get, L1_215470.model.actions, "festive_event"
  L3_215472 = L3_215472(L1_215470.model.actions, "festive_event", L2_215471)
  if L3_215472.active then
    A0_215469._festive_reskin = L3_215472.def.reskin
  end
  A0_215469.root:findWidget("_Main").caption = TRSTR["mercenary.rules"]
  A0_215469:fill_data()
  local L4_215473, L5_215474 = A0_215469.root.findWidget, A0_215469.root, "scroll_area"
  L4_215473 = L4_215473(L5_215474, "scroll_area")
  L5_215474 = L4_215473.top
  L5_215474 = L5_215474 + L4_215473.canvasSize.height
  L5_215474 = L5_215474 + 6
  local L8_215477 = A0_215469.root, MyGUI.IntSize, A0_215469.root.width, L5_215474
  local L9_215478 = MyGUI.IntSize(A0_215469.root.width, L5_215474)
  L8_215477.size = L9_215478
  L9_215478 = A0_215469
  L8_215477 = A0_215469.center_root
  L8_215477(L9_215478)
end

L3_215464.on_show = L4_215465

function L4_215465(A0_215479)
  L5_215484 = A0_215479.root
  local L4_215483, L5_215484 = A0_215479.root.findWidget, A0_215479.root
  local L4_215483, L3_215482 = L4_215483(L5_215484, "scroll_area"), "scroll_area"
  L5_215484 = 6
  L3_215482 = 6
  local L6_215485 = 4, L0_215461.format, {
    TRSTR["hike_event.rules_info_2"]
  }, TRSTR
  L3_215482 = L3_215482 + L3_215464.create_text_widget(L4_215483, L5_215484, L3_215482, 368, 80, "nx_label_h4_ol", L0_215461.format({
    TRSTR["hike_event.rules_info_2"]
  }), 368).height
  local L7_215486 = L0_215461.format({
    TRSTR["hike_event.rules_info_1"]
  })
  if A0_215479._festive_reskin then
    L5_215484 = L5_215484 + 180 + 8
    L7_215486 = L0_215461.format({
      TRSTR["hike_event.rules_info_3"],
      festive_item = TRSTR["festive_element." .. A0_215479._festive_reskin],
      festive_event = TRSTR["festive_event." .. A0_215479._festive_reskin]
    })
    local L11_215490 = L3_215464.create_text_widget(L4_215483, L5_215484 + 44, L3_215482, 136, 50, "nx_label_h4_ol", L7_215486, 136), L3_215464.create_image_widget(L4_215483, L5_215484, L3_215482 + 5, 40, "festive_event/" .. A0_215479._festive_reskin .. "/elements_rnd"), L3_215464.create_text_widget, L4_215483, L5_215484 + 40, L3_215482, 140
    local L12_215491 = L3_215464.create_image_widget(L4_215483, L5_215484, L3_215482 + 5, 40, "festive_event/" .. A0_215479._festive_reskin .. "/elements_rnd"), L3_215464.create_text_widget, L4_215483, L5_215484 + 40, L3_215482, 140, 50
    local L13_215492 = L3_215464.create_text_widget, L4_215483, L5_215484 + 40, L3_215482, 140, 50, "nx_label_h4_ol"
    local L14_215493 = L4_215483, L5_215484 + 40, L3_215482, 140, 50, "nx_label_h4_ol", L7_215486
    local L15_215494 = L5_215484 + 40, L3_215482, 140, 50, "nx_label_h4_ol", L7_215486, 140
    local L13_215492, L16_215495 = L13_215492(L14_215493, L15_215494, L3_215482, 140, 50, "nx_label_h4_ol", L7_215486, 140), L3_215482
    L11_215490 = L13_215492
  end
  L13_215492 = L11_215490.height
  L13_215492 = L3_215482 + L13_215492
  L3_215482 = L13_215492 + L6_215485
  L13_215492 = MyGUI
  L13_215492 = L13_215492.IntSize
  L14_215493 = L4_215483.canvasSize
  L14_215493 = L14_215493.width
  L15_215494 = L3_215482
  L13_215492 = L13_215492(L14_215493, L15_215494)
  L4_215483.canvasSize = L13_215492
end

L3_215464.fill_data = L4_215465

function L4_215465(A0_215496, A1_215497, A2_215498, A3_215499, A4_215500, A5_215501, A6_215502, A7_215503)
  local L8_215504 = A0_215496.createWidget, A0_215496, "TextWidget"
  local L15_215511 = A0_215496, "TextWidget", A5_215501, MyGUI.IntCoord, A1_215497, A2_215498, A3_215499, A4_215500
  local L16_215512 = "TextWidget", A5_215501, MyGUI.IntCoord(A1_215497, A2_215498, A3_215499, A4_215500)
  L8_215504 = L8_215504(L15_215511, L16_215512, A5_215501, MyGUI.IntCoord(A1_215497, A2_215498, A3_215499, A4_215500), MyGUI.Align(), "")
  L16_215512 = L8_215504
  L15_215511 = L8_215504.setProperty
  L15_215511(L16_215512, "WordWrap", "true")
  L16_215512 = L8_215504
  L15_215511 = L8_215504.setProperty
  L15_215511(L16_215512, "TextAlign", "Center Left")
  L8_215504.caption = A6_215502
  L15_215511 = L8_215504.width
  while true do
    L16_215512 = L8_215504.textSize
    L16_215512 = L16_215512.height
    if not (A4_215500 < L16_215512 and A7_215503 > L15_215511) then
      break
    end
    L15_215511 = L15_215511 + 20
    L16_215512 = MyGUI
    L16_215512 = L16_215512.IntSize
    L16_215512 = L16_215512(L15_215511, A4_215500)
    L8_215504.size = L16_215512
  end
  L16_215512 = L8_215504.textSize
  L16_215512 = L16_215512.height
  if A4_215500 < L16_215512 then
    L16_215512 = L8_215504.changeWidgetSkin
    L16_215512(L8_215504, "nx_label_h4_autosize")
    L16_215512 = L8_215504.setProperty
    L16_215512(L8_215504, "FontName", "ng_main_10_ol")
    L16_215512 = L8_215504.setProperty
    L16_215512(L8_215504, "TextOutlineColour", "#382c18")
    L16_215512 = L8_215504.setProperty
    L16_215512(L8_215504, "WordWrap", "true")
    L16_215512 = L8_215504.setProperty
    L16_215512(L8_215504, "TextAlign", "Center Left")
    L8_215504.caption = A6_215502
  end
  L16_215512 = MyGUI
  L16_215512 = L16_215512.IntSize
  local L11_215507 = L8_215504.width, A4_215500
  local L16_215512, L12_215508 = L16_215512(L11_215507, A4_215500), A4_215500
  L8_215504.size = L16_215512
  return L8_215504
end

L3_215464.create_text_widget = L4_215465

function L4_215465(A0_215513, A1_215514, A2_215515, A3_215516, A4_215517)
  local L5_215518 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/image_cell.layout"
  L5_215518 = L5_215518(MyGUI.LayoutManager.getInstancePtr(), "ui/common/image_cell.layout", "", A0_215513)
  L5_215518 = L5_215518[1]
  L5_215518.size = MyGUI.IntSize(A3_215516, A3_215516)
  L5_215518.position = MyGUI.IntPoint(A1_215514, A2_215515)
  local L6_215519, L7_215520 = application.resources.GetDelayedImage, application.resources, "gamedata/art/"
  local L9_215522 = "gamedata/art/", A4_215517, ".nxi"
  local L9_215522, L10_215523 = L9_215522 .. A4_215517 .. ".nxi", A4_215517
  L6_215519 = L6_215519(L7_215520, L9_215522)
  L5_215518.image = L6_215519
  return L5_215518
end

L3_215464.create_image_widget = L4_215465
return L3_215464

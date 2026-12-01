local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.popup_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.load_ui"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.scene_manager"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.parent_visible = true
L9_1.item_size = 20
L9_1.name = "guild_choose_region_modal"

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L9_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/guild/choose_region_window.layout"
  A0_2.current = A2_2
  A0_2.regions = A1_2
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "region_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/guild/item_region.layout"
  L5_2 = ""
  L6_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L4_2 = L2_2
  L3_2 = L2_2.eventMouseButtonClick
  
  function L5_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.select_item
    L2_3 = L2_2
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.close
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
  return L2_2
end

L9_1.get_item_widget = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.old_select
  if L2_2 then
    L2_2 = A0_2.old_select
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "language_title"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.textColour = "#FFFFFF"
  end
  L2_2 = A0_2.widgets_data
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.value
  A0_2.current = L3_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "language_title"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.textColour = "#67EF54"
  A0_2.old_select = A1_2
end

L9_1.select_item = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "region_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 0
  L3_2 = {}
  A0_2.widgets_data = L3_2
  L3_2 = ipairs
  L4_2 = A0_2.regions
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_item_widget
    L8_2 = L8_2(L9_2)
    L9_2 = A0_2.widgets_data
    L9_2[L8_2] = L7_2
    L10_2 = L8_2
    L9_2 = L8_2.findWidget
    L11_2 = "language_title"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L7_2.title
    L9_2.caption = L10_2
    L9_2.textColour = "#FFFFFF"
    L10_2 = MyGUI
    L10_2 = L10_2.IntPoint
    L11_2 = 0
    L12_2 = L2_2
    L10_2 = L10_2(L11_2, L12_2)
    L8_2.position = L10_2
    L10_2 = L7_2.value
    L11_2 = A0_2.current
    if L10_2 == L11_2 then
      L11_2 = A0_2
      L10_2 = A0_2.select_item
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
    L10_2 = A0_2.item_size
    L10_2 = L2_2 + L10_2
    L2_2 = L10_2 + 10
  end
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = L2_2 + 2
  L6_2 = L1_2
  L5_2 = L1_2.findSkinWidget
  L7_2 = "Client"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2.height
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L1_2.canvasSize
  L5_2 = L5_2.width
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.canvasSize = L4_2
end

L9_1.fill_items = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.current
  return L1_2
end

L9_1.get_region = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_items
  L1_2(L2_2)
end

L9_1.on_show = L10_1
return L9_1

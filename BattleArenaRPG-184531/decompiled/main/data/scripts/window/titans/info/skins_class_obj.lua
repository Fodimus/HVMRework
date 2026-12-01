local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.attribs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.titan"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.titans.chests_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.defs"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.actions.hero_skin_list_class"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L12_1 = L12_1()
L13_1 = L11_1.skin_attrib_value
L12_1.skin_attrib_value = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  A0_2.root = A1_2
  A0_2.window = A2_2
  L4_2 = not A3_2
  A0_2.not_opened = L4_2
  L4_2 = A0_2.window
  L5_2 = {}
  L4_2.skin_list = L5_2
end

L12_1._init = L13_1

function L13_1(A0_2, A1_2)
  A0_2.unit_def = A1_2
end

L12_1.set_unit_def = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  A0_2.unit_data = A1_2
  if A2_2 then
    A0_2.titan = A2_2
  else
    L3_2 = A0_2.not_opened
    if not L3_2 then
      L3_2 = L8_1
      L4_2 = A0_2.unit_data
      L3_2 = L3_2(L4_2)
      if L3_2 then
        goto lbl_15
      end
    end
    L3_2 = nil
    ::lbl_15::
    A0_2.titan = L3_2
  end
end

L12_1.set_unit_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2 = L1_2.currency_popup
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.currency_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.window
  L1_2 = L1_2.skins_popup
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.skins_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L12_1.on_window_close = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.window
  L2_2 = L4_1
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/common/notification_popup_currency.layout"
  L6_2 = ""
  L7_2 = A0_2.window
  L7_2 = L7_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L2_2 = L2_2(L3_2)
  L1_2.currency_popup = L2_2
  L1_2 = A0_2.window
  L2_2 = L4_1
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/common/notification_popup_skins.layout"
  L6_2 = ""
  L7_2 = A0_2.window
  L7_2 = L7_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L2_2 = L2_2(L3_2)
  L1_2.skins_popup = L2_2
  L1_2 = A0_2.window
  L1_2 = L1_2.skins_popup
  L1_2 = L1_2.widget
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "params_skin_help"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = TRSTR
    L2_2 = L2_2["titans_skin.params_skin_help"]
    L1_2.caption = L2_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "skin_descr_info"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L7_1.setup_button_click
    L4_2 = L2_2
    
    function L5_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2.titan
      if not L0_3 then
        return
      end
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_skins_popup
      L0_3(L1_3)
      L0_3 = A0_2.window
      L0_3 = L0_3.skins_popup
      L1_3 = L0_3
      L0_3 = L0_3.show_on_widget_vert
      L2_3 = L2_2
      L0_3(L1_3, L2_3)
    end
    
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "get_sign"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L7_1.setup_button_click
    L5_2 = L3_2
    
    function L6_2()
      local L0_3, L1_3
      L0_3 = L9_1
      L0_3 = L0_3()
      L1_3 = L0_3
      L0_3 = L0_3.show
      L0_3(L1_3)
    end
    
    L4_2(L5_2, L6_2)
  end
end

L12_1.load_layout = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.resource_labels
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_sign_currency
    L1_2(L2_2)
    return
  end
  L1_2 = {}
  A0_2.resource_labels = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "currency_panel_bg"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.eventMouseButtonClick
    
    function L4_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_currency_popup
      L0_3(L1_3)
      L0_3 = A0_2.window
      L0_3 = L0_3.currency_popup
      L1_3 = L0_3
      L0_3 = L0_3.show_on_widget
      L2_3 = L1_2
      L0_3(L1_3, L2_3)
    end
    
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_sign_currency
    L2_2(L3_2)
  end
end

L12_1.fill_ressources = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "currency_panel_bg"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = ipairs
    L4_2 = L6_1.titans_skin_currency
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = L2_2
      L8_2 = L2_2.findWidget
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      L10_2 = L1_2
      L9_2 = L1_2.get_resource
      L11_2 = L6_1.currency
      L11_2 = L11_2[L7_2]
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = TRSTR
      L11_2 = "icon_"
      L12_2 = L7_2
      L11_2 = L11_2 .. L12_2
      L10_2 = L10_2[L11_2]
      L11_2 = L2_1.int_to_string
      L12_2 = L9_2
      L11_2 = L11_2(L12_2)
      L10_2 = L10_2 .. L11_2
      L8_2.caption = L10_2
    end
  end
end

L12_1.update_sign_currency = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2.window
  L1_2 = L1_2.currency_popup
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "currency_desc"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = 20
  L4_2 = L1_2.top
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  while true do
    L3_2 = L1_2
    L2_2 = L1_2.getChildCount
    L2_2 = L2_2(L3_2)
    if not (0 < L2_2) then
      break
    end
    L2_2 = MyGUI
    L2_2 = L2_2.Gui
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.destroyWidget
    L5_2 = L1_2
    L4_2 = L1_2.getChildAt
    L6_2 = 0
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L4_2(L5_2, L6_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  end
  L2_2 = 0
  L3_2 = 13
  L4_2 = {}
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = L6_1.titans_skin_currency
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L3_2 + 2
    L11_2 = L2_2 * L11_2
    L13_2 = L1_2
    L12_2 = L1_2.createWidget
    L14_2 = "TextWidget"
    L15_2 = "nx_label_h4_autosize"
    L16_2 = MyGUI
    L16_2 = L16_2.IntCoord
    L17_2 = 0
    L18_2 = L11_2
    L19_2 = L1_2.width
    L20_2 = L3_2
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L17_2 = MyGUI
    L17_2 = L17_2.Align
    L17_2 = L17_2.parse
    L18_2 = "Left Top"
    L17_2 = L17_2(L18_2)
    L18_2 = ""
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L13_2 = MyGUI
    L13_2 = L13_2.Align
    L13_2 = L13_2.parse
    L14_2 = "Left VCenter"
    L13_2 = L13_2(L14_2)
    L12_2.textAlign = L13_2
    L13_2 = TRSTR
    L14_2 = "icon_"
    L15_2 = L10_2
    L14_2 = L14_2 .. L15_2
    L13_2 = L13_2[L14_2]
    L14_2 = " - "
    L15_2 = TRSTR
    L15_2 = L15_2[L10_2]
    L13_2 = L13_2 .. L14_2 .. L15_2
    L12_2.caption = L13_2
    L2_2 = L2_2 + 1
    L4_2[L9_2] = L12_2
    L13_2 = math
    L13_2 = L13_2.min
    L14_2 = L1_2.width
    L15_2 = L12_2.textSize
    L15_2 = L15_2.width
    L13_2 = L13_2(L14_2, L15_2)
    if L5_2 < L13_2 then
      L5_2 = L13_2
    end
  end
  L6_2 = L1_2.width
  L6_2 = L6_2 - L5_2
  L6_2 = L6_2 * 0.5
  L7_2 = ipairs
  L8_2 = L4_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = MyGUI
    L12_2 = L12_2.IntPoint
    L13_2 = L6_2
    L14_2 = L11_2.top
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.position = L12_2
  end
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L1_2.width
  L9_2 = L2_2 * L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L1_2.size = L7_2
  L7_2 = A0_2.window
  L7_2 = L7_2.currency_popup
  L7_2 = L7_2.widget
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = 180
  L10_2 = L1_2.height
  L10_2 = 70 + L10_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.size = L8_2
end

L12_1.update_currency_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = A0_2.window
  L1_2 = L1_2.skins_popup
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_desc_attribs"
  L1_2 = L1_2(L2_2, L3_2)
  while true do
    L3_2 = L1_2
    L2_2 = L1_2.getChildCount
    L2_2 = L2_2(L3_2)
    if not (0 < L2_2) then
      break
    end
    L2_2 = MyGUI
    L2_2 = L2_2.Gui
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.destroyWidget
    L5_2 = L1_2
    L4_2 = L1_2.getChildAt
    L6_2 = 0
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L4_2(L5_2, L6_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
  end
  L2_2 = 0
  L3_2 = 0
  L4_2 = 13
  L5_2 = 3
  L6_2 = L5_1.attrib_names
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = A0_2.titan
    L12_2 = L12_2.skin_attribs
    L12_2 = L12_2[L11_2]
    if L12_2 then
      if L3_2 == 0 then
        L13_2 = 0
        if L13_2 then
          goto lbl_40
        end
      end
      L13_2 = 120
      ::lbl_40::
      L14_2 = L4_2 + 2
      L14_2 = L2_2 * L14_2
      L16_2 = L1_2
      L15_2 = L1_2.createWidget
      L17_2 = "TextBox"
      L18_2 = "nx_label_h4"
      L19_2 = MyGUI
      L19_2 = L19_2.IntCoord
      L20_2 = L13_2
      L21_2 = L14_2
      L22_2 = 120
      L23_2 = L4_2
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
      L20_2 = MyGUI
      L20_2 = L20_2.Align
      L20_2 = L20_2.parse
      L21_2 = "Left Top"
      L20_2 = L20_2(L21_2)
      L21_2 = ""
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
      L16_2 = MyGUI
      L16_2 = L16_2.Align
      L16_2 = L16_2.parse
      L17_2 = "Left VCenter"
      L16_2 = L16_2(L17_2)
      L15_2.textAlign = L16_2
      L16_2 = TRSTR
      L17_2 = "ATTR_"
      L18_2 = L11_2
      L17_2 = L17_2 .. L18_2
      L16_2 = L16_2[L17_2]
      L17_2 = ": #29FF4D+"
      L18_2 = L2_1.float_to_string
      L19_2 = L12_2.percent
      L18_2 = L18_2(L19_2)
      L19_2 = "% #0fe7ff(+"
      L20_2 = L2_1.int_to_string
      L21_2 = L12_2.value
      L20_2 = L20_2(L21_2)
      L21_2 = ")"
      L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2 .. L21_2
      L15_2.caption = L16_2
      L2_2 = L2_2 + 1
      if L5_2 <= L2_2 then
        L2_2 = 0
        L3_2 = L3_2 + 1
      end
    end
  end
  L7_2 = L5_2 or L7_2
  if not (1 <= L3_2) or not L5_2 then
    L7_2 = L2_2
  end
  L7_2 = L7_2 * L4_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L1_2.width
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L1_2.size = L8_2
  L8_2 = A0_2.window
  L8_2 = L8_2.skins_popup
  L8_2 = L8_2.widget
  L9_2 = MyGUI
  L9_2 = L9_2.IntSize
  L10_2 = 260
  L11_2 = 62 + L7_2
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.size = L9_2
end

L12_1.update_skins_popup = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "skin_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = A0_2.window
  L3_2 = L3_2.skin_list
  L2_2.skin_list = L3_2
  L3_2 = A0_2.window
  L2_2.window = L3_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.get_skin_item_layout
  L3_2 = L3_2(L4_2)
  L2_2.item_layout = L3_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.window
    L1_3 = L1_3.skin_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.skin_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = A0_3.item_layout
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    L4_3 = L3_3.position
    L5_3 = A1_3.height
    L6_3 = L3_3.height
    L5_3 = L5_3 - L6_3
    L5_3 = L5_3 / 2
    L4_3.top = L5_3
    L3_3.position = L4_3
    L6_3 = L3_3
    L5_3 = L3_3.eventMouseButtonClick
    
    function L7_3(A0_4, A1_4, A2_4, A3_4)
      local L4_4, L5_4, L6_4
      L4_4 = L2_2
      L5_4 = L4_4
      L4_4 = L4_4.on_mouse_click
      L6_4 = A1_3
      L4_4(L5_4, L6_4)
    end
    
    L5_3(L6_3, L7_3)
    L5_3 = A0_3.window
    L6_3 = L5_3
    L5_3 = L5_3.skin_list_create_widget
    L7_3 = A1_3
    L5_3(L6_3, L7_3)
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L4_3 = A0_3.window
    L5_3 = L4_3
    L4_3 = L4_3.skin_list_update_widget
    L6_3 = A1_3
    L7_3 = A2_3
    L8_3 = A3_3
    L4_3(L5_3, L6_3, L7_3, L8_3)
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
  end
  
  L2_2.onItemClick = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.getIndexByWidget
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    L4_3 = A0_3
    L3_3 = A0_3.getItemData
    L5_3 = L2_3
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = A0_3.window
    L5_3 = L4_3
    L4_3 = L4_3.select_skin
    L6_3 = A1_3
    L7_3 = L3_3
    L4_3(L5_3, L6_3, L7_3)
  end
  
  L2_2.on_mouse_click = L3_2
  
  function L3_2(A0_3)
    local L1_3
  end
  
  L2_2.onBeginScroll = L3_2
  L1_2.delegate = L2_2
end

L12_1.create_skin_list = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = A0_2.window
  L2_2 = {}
  L1_2.skin_list = L2_2
  L1_2 = L5_1.attrib_names
  L2_2 = L10_1.titans_skins
  L2_2 = L2_2.by_hero_id
  L3_2 = A0_2.unit_def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = ipairs
    L4_2 = L2_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = {}
      L9_2 = L7_2.id
      L8_2.id = L9_2
      L8_2.def = L7_2
      L9_2 = L7_2.icon
      L8_2.icon = L9_2
      L8_2.level = 0
      L9_2 = L7_2.skin_template_def
      L9_2 = L9_2.levels
      L9_2 = #L9_2
      L8_2.max_level = L9_2
      L9_2 = ipairs
      L10_2 = A0_2.unit_data
      L10_2 = L10_2.skins
      if not L10_2 then
        L10_2 = {}
      end
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = L13_2.id
        L15_2 = L8_2.id
        if L14_2 == L15_2 then
          L14_2 = L13_2.level
          L8_2.level = L14_2
          break
        end
      end
      L9_2 = L8_2.level
      if L9_2 then
        L9_2 = L8_2.level
      end
      L9_2 = 0 < L9_2 or L9_2
      L8_2.unlocked = L9_2
      L9_2 = {}
      L8_2.attribs = L9_2
      L9_2 = L8_2.unlocked
      if L9_2 then
        L9_2 = L7_2.skin_template_def
        L9_2 = L9_2.levels
        L10_2 = L8_2.level
        L9_2 = L9_2[L10_2]
        if L9_2 then
          goto lbl_67
        end
      end
      L9_2 = nil
      ::lbl_67::
      L10_2 = L7_2.skin_template_def
      L10_2 = L10_2.levels
      L11_2 = L8_2.max_level
      L10_2 = L10_2[L11_2]
      L11_2 = ipairs
      L12_2 = L1_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = A0_2.titan
        if L16_2 then
          L16_2 = A0_2.titan
          L16_2 = L16_2.orig_attribs
          L16_2 = L16_2[L15_2]
          if L16_2 then
            goto lbl_84
          end
        end
        L16_2 = 0
        ::lbl_84::
        L18_2 = A0_2
        L17_2 = A0_2.skin_attrib_value
        L19_2 = L9_2
        L20_2 = L15_2
        L21_2 = L16_2
        L17_2, L18_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
        L20_2 = A0_2
        L19_2 = A0_2.skin_attrib_value
        L21_2 = L10_2
        L22_2 = L15_2
        L23_2 = L16_2
        L19_2, L20_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
        if 0 < L17_2 or 0 < L19_2 then
          L21_2 = table
          L21_2 = L21_2.insert
          L22_2 = L8_2.attribs
          L23_2 = {}
          L23_2.name = L15_2
          L23_2.current = L17_2
          L23_2.current_percent = L18_2
          L23_2.max = L19_2
          L23_2.max_percent = L20_2
          L21_2(L22_2, L23_2)
        end
      end
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2.window
      L12_2 = L12_2.skin_list
      L13_2 = L8_2
      L11_2(L12_2, L13_2)
    end
    L3_2 = table
    L3_2 = L3_2.sort
    L4_2 = A0_2.window
    L4_2 = L4_2.skin_list
    
    function L5_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.def
      L2_3 = L2_3.is_default
      if not L2_3 then
        L2_3 = A1_3.def
        L2_3 = L2_3.is_default
        if not L2_3 then
          L2_3 = A0_3.def
          L2_3 = L2_3.slot_id
          L3_3 = A1_3.def
          L3_3 = L3_3.slot_id
          L2_3 = L2_3 < L3_3
          return L2_3
      end
      else
        L2_3 = A0_3.def
        L2_3 = L2_3.is_default
        return L2_3
      end
    end
    
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2.window
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "skin_list"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.updateData
  L4_2(L5_2)
end

L12_1.fill_skins = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "hero_icon"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.findSkinWidget
    L6_2 = "hero_icon"
    L4_2 = L4_2(L5_2, L6_2)
  end
  L5_2 = L3_1.get_avatar_icon
  L6_2 = A2_2.icon
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = {}
    L7_2 = math
    L7_2 = L7_2.abs
    L8_2 = math
    L8_2 = L8_2.min
    L9_2 = 0
    L10_2 = L5_2.TextureH
    L11_2 = L5_2.TextureW
    L10_2 = L10_2 - L11_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2 = L8_2(L9_2, L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
    L8_2 = math
    L8_2 = L8_2.max
    L9_2 = 0
    L10_2 = L5_2.TextureH
    L11_2 = L5_2.TextureW
    L10_2 = L10_2 - L11_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2 = L8_2(L9_2, L10_2)
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L6_2[3] = L9_2
    L6_2[4] = L10_2
    L6_2[5] = L11_2
    L6_2[6] = L12_2
    L6_2[7] = L13_2
    L6_2[8] = L14_2
    L6_2[9] = L15_2
    L6_2[10] = L16_2
    L6_2[11] = L17_2
    L6_2[12] = L18_2
    L6_2[13] = L19_2
    L6_2[14] = L20_2
    L6_2[15] = L21_2
    L6_2[16] = L22_2
    L6_2[17] = L23_2
    L6_2[18] = L24_2
    L6_2[19] = L25_2
    L6_2[20] = L26_2
    L6_2[21] = L27_2
    L8_2 = L5_2
    L7_2 = L5_2.SetTextureRect
    L9_2 = L5_2.TextureX
    L10_2 = L6_2[1]
    L10_2 = L10_2 / 2
    L9_2 = L9_2 + L10_2
    L10_2 = L5_2.TextureY
    L11_2 = L6_2[2]
    L11_2 = L11_2 / 2
    L10_2 = L10_2 + L11_2
    L11_2 = L5_2.TextureW
    L12_2 = L6_2[1]
    L11_2 = L11_2 - L12_2
    L12_2 = L5_2.TextureH
    L13_2 = L6_2[2]
    L12_2 = L12_2 - L13_2
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  end
  L4_2.image = L5_2
  L6_2 = L3_1.skin_type_to_color
  L7_2 = A2_2.def
  L7_2 = L7_2.type
  L6_2 = L6_2(L7_2)
  L8_2 = L4_2
  L7_2 = L4_2.findSkinWidget
  L9_2 = "hero_frame"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2.colour = L6_2
  end
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "name"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A2_2.level
  if 0 < L9_2 then
    L9_2 = A2_2.level
    if not L9_2 then
      L9_2 = 0
    end
    L10_2 = "/"
    L11_2 = A2_2.max_level
    if not L11_2 then
      L11_2 = 0
    end
    L9_2 = L9_2 .. L10_2 .. L11_2
    if L9_2 then
      goto lbl_79
    end
  end
  L9_2 = ""
  ::lbl_79::
  L10_2 = L3_1.get_skin_name
  L11_2 = A2_2.id
  L12_2 = true
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = " #0fe7ff"
  L12_2 = L9_2
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2.caption = L10_2
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "skin_type"
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L12_2 = A1_2
    L11_2 = A1_2.findWidget
    L13_2 = "skin_type"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L6_2
    L13_2 = TRSTR
    L14_2 = "hero_skin."
    L15_2 = L6_1.skin_types
    L15_2 = L15_2._tostring
    L16_2 = A2_2.def
    L16_2 = L16_2.type
    L15_2 = L15_2[L16_2]
    L16_2 = "_skin"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2 = L13_2[L14_2]
    L12_2 = L12_2 .. L13_2
    L11_2.caption = L12_2
  end
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "lock"
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L12_2 = A2_2.unlocked
    L12_2 = not L12_2
    L11_2.visible = L12_2
  end
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "hero_desc_attribs"
  L12_2 = L12_2(L13_2, L14_2)
  while true do
    L14_2 = L12_2
    L13_2 = L12_2.getChildCount
    L13_2 = L13_2(L14_2)
    if not (0 < L13_2) then
      break
    end
    L13_2 = MyGUI
    L13_2 = L13_2.Gui
    L13_2 = L13_2.getInstancePtr
    L13_2 = L13_2()
    L14_2 = L13_2
    L13_2 = L13_2.destroyWidget
    L16_2 = L12_2
    L15_2 = L12_2.getChildAt
    L17_2 = 0
    L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2 = L15_2(L16_2, L17_2)
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
  end
  L13_2 = 0
  L14_2 = ipairs
  L15_2 = A2_2.attribs
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L20_2 = L12_2
    L19_2 = L12_2.createWidget
    L21_2 = "TextBox"
    L22_2 = "nx_label_h4"
    L23_2 = MyGUI
    L23_2 = L23_2.IntCoord
    L24_2 = 0
    L25_2 = L13_2
    L26_2 = 117
    L27_2 = 12
    L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
    L24_2 = MyGUI
    L24_2 = L24_2.Align
    L24_2 = L24_2.parse
    L25_2 = "Left Top"
    L24_2 = L24_2(L25_2)
    L25_2 = ""
    L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
    L20_2 = MyGUI
    L20_2 = L20_2.Align
    L20_2 = L20_2.parse
    L21_2 = "Left VCenter"
    L20_2 = L20_2(L21_2)
    L19_2.textAlign = L20_2
    L20_2 = A2_2.level
    if 0 < L20_2 then
      L20_2 = TRSTR
      L21_2 = "ATTR_"
      L22_2 = L18_2.name
      L21_2 = L21_2 .. L22_2
      L20_2 = L20_2[L21_2]
      L21_2 = ":   #29FF4D+"
      L22_2 = L18_2.current_percent
      L23_2 = "% #0fe7ff(+"
      L24_2 = L2_1.int_to_string
      L25_2 = L18_2.current
      L24_2 = L24_2(L25_2)
      L25_2 = ")"
      L20_2 = L20_2 .. L21_2 .. L22_2 .. L23_2 .. L24_2 .. L25_2
      L19_2.caption = L20_2
    else
      L20_2 = L0_1.format
      L21_2 = {}
      L22_2 = TRSTR
      L22_2 = L22_2["hero_skin.attrib_up_to"]
      L23_2 = TRSTR
      L24_2 = "ATTR_"
      L25_2 = L18_2.name
      L24_2 = L24_2 .. L25_2
      L23_2 = L23_2[L24_2]
      L21_2.attrib_name = L23_2
      L21_2.color = "#29FF4D"
      L23_2 = L18_2.max_percent
      L21_2.value = L23_2
      L23_2 = A0_2.not_opened
      if L23_2 then
        L23_2 = ""
        if L23_2 then
          goto lbl_204
        end
      end
      L23_2 = "#0fe7ff(+"
      L24_2 = L2_1.int_to_string
      L25_2 = L18_2.max
      L24_2 = L24_2(L25_2)
      L25_2 = ")"
      L23_2 = L23_2 .. L24_2 .. L25_2
      ::lbl_204::
      L21_2.max_value = L23_2
      L21_2[1] = L22_2
      L20_2 = L20_2(L21_2)
      L19_2.caption = L20_2
    end
    L13_2 = L13_2 + 12
  end
  L14_2 = MyGUI
  L14_2 = L14_2.IntSize
  L15_2 = L12_2.width
  L16_2 = L13_2
  L14_2 = L14_2(L15_2, L16_2)
  L12_2.size = L14_2
end

L12_1.skin_list_update_widget = L13_1
return L12_1

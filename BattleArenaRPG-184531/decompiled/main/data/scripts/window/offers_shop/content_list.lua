local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.utils"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = require
L4_1 = "window.offers_shop.content_base"
L3_1, L4_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1)
L3_1 = L0_1.class
L4_1 = L1_1.scroll_list_with_popup_delegate
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L3_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  A0_2._parent = A1_2
  L3_2 = A1_2.action_name
  A0_2.action_name = L3_2
  L3_2 = A0_2._parent
  L4_2 = L3_2
  L3_2 = L3_2.get_element_layout
  L3_2 = L3_2(L4_2)
  A0_2.layout = L3_2
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2._parent
  L1_2 = L1_2.items
  L1_2 = #L1_2
  return L1_2
end

L3_1.getItemsCount = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._parent
  L2_2 = L2_2.items
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L3_1.getItemData = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "pack_base"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  if L3_2 then
    L6_2 = L3_2
    L5_2 = L3_2.eventMouseButtonClick
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      L0_3 = A0_2._list
      L1_3 = L0_3
      L0_3 = L0_3.getIndexByWidget
      L2_3 = A1_2
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.getItemData
      L3_3 = L0_3
      L1_3 = L1_3(L2_3, L3_3)
      L2_3 = L4_2._parent
      L3_3 = L2_3
      L2_3 = L2_3.check_avalible
      L4_3 = L1_3
      L2_3 = L2_3(L3_3, L4_3)
      if L2_3 then
        L2_3 = L4_2._parent
        L3_3 = L2_3
        L2_3 = L2_3.on_purchase_click
        L4_3 = L1_3
        L5_3 = L2_2
        L2_3(L3_3, L4_3, L5_3)
      else
        L2_3 = L4_2.window
        L2_3 = L2_3.item_popup
        L3_3 = L2_3
        L2_3 = L2_3.show_on_widget
        L4_3 = L2_2
        L5_3 = TRSTR
        L5_3 = L5_3["action.event_sale.bought.popup"]
        L2_3(L3_3, L4_3, L5_3)
      end
    end
    
    L5_2(L6_2, L7_2)
  end
  L5_2 = L4_2._parent
  L5_2 = L5_2.on_widget_create
  if L5_2 then
    L5_2 = L4_2._parent
    L6_2 = L5_2
    L5_2 = L5_2.on_widget_create
    L7_2 = L2_2
    L5_2(L6_2, L7_2)
  end
  return L2_2
end

L3_1.createWidget = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A2_2.root
  if not L4_2 then
    A2_2.root = A1_2
  end
  L4_2 = A3_2.update
  if L4_2 then
    L4_2 = A0_2._parent
    L5_2 = L4_2
    L4_2 = L4_2.update_item_widget
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L3_1.updateWidget = L4_1
L2_1.element_cls = L3_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.findSkinWidget
  L4_2 = "list"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._root = L2_2
end

L2_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2._root = nil
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.destroy
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._container
  if L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2._container
    L1_2(L2_2, L3_2)
    A0_2._container = nil
  end
end

L2_1.destroy = L4_1

function L4_1(A0_2)
  local L1_2
end

L2_1.fill_data = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._root
  if L1_2 then
    L1_2 = A0_2._root
    L2_2 = L1_2
    L1_2 = L1_2.updateData
    L1_2(L2_2)
    L1_2 = A0_2._root
    L2_2 = L1_2
    L1_2 = L1_2.redrawAllItems
    L1_2(L2_2)
  end
end

L2_1.on_purcased = L4_1

function L4_1(A0_2)
  local L1_2
end

L2_1.get_element_layout = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.findSkinWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.itemSize
  return L2_2
end

L2_1.get_sub_items_size = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.setup_offers_page
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._container
  if L1_2 then
    L1_2 = A0_2.items
    if L1_2 then
      L1_2 = next
      L2_2 = A0_2.items
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = L1_1.setup_scroll_list_as_static_container
        L2_2 = A0_2._root
        L1_2(L2_2)
        L1_2 = L3_1
        L2_2 = A0_2
        L3_2 = A0_2._root
        L1_2 = L1_2(L2_2, L3_2)
        L2_2 = A0_2._window
        L1_2.window = L2_2
        L2_2 = A0_2._root
        L2_2.delegate = L1_2
        L2_2 = true
        return L2_2
      end
    end
  end
  L1_2 = nil
  return L1_2
end

L2_1.setup_offers_page = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = 14
  L3_2 = A0_2._container
  L3_2.visible = true
  L4_2 = A0_2
  L3_2 = A0_2.get_sub_items_size
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_sub_items_count
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_size_path
  L5_2 = L5_2(L6_2)
  L6_2 = math
  L6_2 = L6_2.ceil
  L7_2 = A0_2.items
  L7_2 = #L7_2
  L7_2 = L7_2 / L4_2
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 * L3_2
  L6_2 = L6_2 + 2
  L6_2 = L6_2 + L5_2
  L7_2 = A0_2._container
  L8_2 = MyGUI
  L8_2 = L8_2.IntPoint
  L9_2 = A0_2._container
  L9_2 = L9_2.left
  L10_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.position = L8_2
  L7_2 = A0_2._container
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = A0_2._container
  L9_2 = L9_2.size
  L9_2 = L9_2.width
  L10_2 = L6_2 + L2_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.size = L8_2
  L7_2 = A0_2._root
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = A0_2._container
  L9_2 = L9_2.width
  L10_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.size = L8_2
  L7_2 = A0_2._root
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = A0_2._container
  L9_2 = L9_2.width
  L10_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.canvasSize = L8_2
  L7_2 = A1_2 + L6_2
  A1_2 = L7_2 + L2_2
  L7_2 = A0_2._root
  L8_2 = L7_2
  L7_2 = L7_2.redrawAllItems
  L7_2(L8_2)
  return A1_2
end

L2_1.update_content = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.items
  L1_2 = #L1_2
  L1_2 = 0 < L1_2
  return L1_2
end

L2_1.is_visible = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = 0
  return L1_2
end

L2_1.get_size_path = L4_1
return L2_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.unit_utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.modal_base"
L8_1 = L8_1(L9_1)
L9_1 = L1_1.class
L9_1 = L9_1()

function L10_1(A0_2, A1_2, A2_2)
  A0_2.window = A1_2
  A0_2.heroes = A2_2
  A0_2.widgetType = 1
  A0_2.size = 56
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/actions/quantum_converter/heroes_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = 1
  L4_2 = 3
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = MyGUI
    L7_2 = L7_2.LayoutManager
    L7_2 = L7_2.getInstancePtr
    L7_2 = L7_2()
    L8_2 = L7_2
    L7_2 = L7_2.loadLayout
    L9_2 = "ui/actions/quantum_converter/hero_item_cell.layout"
    L10_2 = ""
    L12_2 = L2_2
    L11_2 = L2_2.findWidget
    L13_2 = "cell"
    L14_2 = L6_2
    L13_2 = L13_2 .. L14_2
    L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L7_2 = L7_2[1]
    L7_2.inheritsPick = true
  end
  return L2_2
end

L9_1.createWidget = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "unavailable"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = not A1_2
  L2_2.visible = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "info_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "progress_icon"
  L2_2 = L2_2(L3_2, L4_2)
  if A1_2 then
    L3_2 = "#ffffff"
    if L3_2 then
      goto lbl_19
    end
  end
  L3_2 = "#969696"
  ::lbl_19::
  L2_2.colour = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "progress_bar"
  L2_2 = L2_2(L3_2, L4_2)
  if A1_2 then
    L3_2 = "#fe7100"
    if L3_2 then
      goto lbl_29
    end
  end
  L3_2 = "#7e3800"
  ::lbl_29::
  L2_2.colour = L3_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = 1
  L5_2 = 3
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "cell"
    L11_2 = L7_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2.heroes
    L9_2 = L9_2[L7_2]
    if L9_2 then
      L8_2.visible = true
      L10_2 = L6_1.fill_layout
      L12_2 = L8_2
      L11_2 = L8_2.findWidget
      L13_2 = "item_container"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L9_2
      L13_2 = {}
      L13_2.disabled = false
      L10_2(L11_2, L12_2, L13_2)
      L11_2 = L8_2
      L10_2 = L8_2.findWidget
      L12_2 = "item_name"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L3_1.get_hero_name
      L12_2 = L9_2.id
      L11_2 = L11_2(L12_2)
      L10_2.caption = L11_2
      L11_2 = L8_2
      L10_2 = L8_2.findWidget
      L12_2 = "progress_bar"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L9_2.need_stones
      if L11_2 then
        L11_2 = L9_2.need_stones
        if L11_2 then
          goto lbl_40
        end
      end
      L11_2 = 1
      ::lbl_40::
      L10_2.progressRange = L11_2
      L11_2 = L8_2
      L10_2 = L8_2.findWidget
      L12_2 = "progress_bar"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L9_2.need_stones
      if L11_2 then
        L11_2 = math
        L11_2 = L11_2.min
        L12_2 = L9_2.amount
        L13_2 = L9_2.need_stones
        L11_2 = L11_2(L12_2, L13_2)
        if L11_2 then
          goto lbl_55
        end
      end
      L11_2 = 1
      ::lbl_55::
      L10_2.progressPosition = L11_2
      L11_2 = L8_2
      L10_2 = L8_2.findWidget
      L12_2 = "progress_bar_label"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L9_2.need_stones
      if L11_2 then
        L11_2 = L5_1.int_to_string
        L12_2 = L9_2.amount
        L11_2 = L11_2(L12_2)
        L12_2 = "/"
        L13_2 = L5_1.int_to_string
        L14_2 = L9_2.need_stones
        L13_2 = L13_2(L14_2)
        L11_2 = L11_2 .. L12_2 .. L13_2
        if L11_2 then
          goto lbl_78
        end
      end
      L11_2 = "MAX (+"
      L12_2 = L5_1.int_to_string
      L13_2 = L9_2.amount
      L12_2 = L12_2(L13_2)
      L13_2 = ")"
      L11_2 = L11_2 .. L12_2 .. L13_2
      ::lbl_78::
      L10_2.caption = L11_2
      L10_2 = L7_1.is_legend
      L11_2 = L9_2.id
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L11_2 = L8_2
        L10_2 = L8_2.findWidget
        L12_2 = "progress_icon"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = images
        L11_2 = L11_2.icons
        L11_2 = L11_2.loot
        L11_2 = L11_2.icon_legend_sphere
        L10_2.image = L11_2
      else
        L11_2 = L8_2
        L10_2 = L8_2.findWidget
        L12_2 = "progress_icon"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = images
        L11_2 = L11_2.icons
        L11_2 = L11_2.loot
        L11_2 = L11_2.icon_stone
        L10_2.image = L11_2
      end
      L10_2 = L10_1
      L11_2 = L8_2
      L12_2 = true
      L10_2(L11_2, L12_2)
      L11_2 = L8_2
      L10_2 = L8_2.eventMouseButtonClick
      
      function L12_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2.window
        L1_3 = L0_3
        L0_3 = L0_3.select_hero
        L2_3 = A0_2.heroes
        L3_3 = L7_2
        L2_3 = L2_3[L3_3]
        L0_3(L1_3, L2_3)
      end
      
      L10_2(L11_2, L12_2)
    else
      L8_2.visible = false
    end
  end
end

L9_1.updateWidget = L11_1
L11_1 = L1_1.class
L12_1 = L8_1
L11_1 = L11_1(L12_1)
L11_1.name = "inventory_select_hero"
L11_1.parent_visible = true

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/inventory/hero_choose.layout"
  L2_2 = A1_2.tag
  A0_2._tag = L2_2
  A0_2.data = A1_2
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.rebuild_and_update
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = A0_2._items_list
  L1_2.items = L2_2
  A0_2._delegate = L1_2
  L2_2 = A0_2.container
  L2_2.delegate = L1_2
end

L11_1.on_show = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.rebuild_and_update
  L1_2(L2_2)
end

L11_1.on_show_modal = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.heroes
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.fill_items_list
    L1_2(L2_2)
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "header"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = TRSTR
    L2_2 = L2_2["common_soul.exchange_quantum.descr"]
    L1_2.caption = L2_2
    L2_2 = A0_2
    L1_2 = A0_2.update_layouts
    L1_2(L2_2)
  end
end

L11_1.rebuild_and_update = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = pairs
  L3_2 = A1_2.tags
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._tag
    if L6_2 == L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L11_1.fillter_hero = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = {}
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.heroes
  L5_2 = L2_2
  L4_2 = L2_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2.model
  L5_2 = L5_2.inventory
  L6_2 = L0_1.items
  L6_2 = L6_2.by_id
  L7_2 = A0_2.data
  L7_2 = L7_2.id
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2.category
  L8_2 = L4_1.item_category_types
  L8_2 = L8_2.legend_common_soul_stone
  L7_2 = L7_2 == L8_2
  L8_2 = pairs
  L9_2 = L0_1.units
  L9_2 = L9_2.by_id
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L7_1.is_unit_active
    L14_2 = L12_2
    L15_2 = L4_2
    L13_2 = L13_2(L14_2, L15_2)
    if L13_2 then
      L13_2 = L12_2.id
      L13_2 = L3_2[L13_2]
      if L7_2 then
        L14_2 = L7_1.is_legend
        L15_2 = L12_2.id
        L14_2 = L14_2(L15_2)
      end
      L14_2 = L7_1.is_premium
      L15_2 = L12_2.id
      L14_2 = L14_2(L15_2)
      L14_2 = L14_2 or not L7_2 and L14_2
      L16_2 = A0_2
      L15_2 = A0_2.fillter_hero
      L17_2 = L12_2
      L15_2 = L15_2(L16_2, L17_2)
      if L15_2 then
        L16_2 = L13_2
        L15_2 = L13_2.is_unlocked
        L15_2 = L15_2(L16_2)
        if L15_2 and L14_2 then
          L16_2 = L13_2
          L15_2 = L13_2.dump
          L15_2 = L15_2(L16_2)
          L17_2 = L13_2
          L16_2 = L13_2.get_stone_item_def
          L16_2 = L16_2(L17_2)
          L16_2 = L16_2.id
          L17_2 = L12_2.tags
          L15_2.tags = L17_2
          L18_2 = L13_2
          L17_2 = L13_2.get_stones_for_evolve
          L17_2 = L17_2(L18_2)
          L15_2.need_stones = L17_2
          L18_2 = L5_2
          L17_2 = L5_2.get_items_count
          L19_2 = L16_2
          L17_2 = L17_2(L18_2, L19_2)
          L15_2.amount = L17_2
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L1_2
          L19_2 = L15_2
          L17_2(L18_2, L19_2)
        end
      end
    end
  end
  L8_2 = table
  L8_2 = L8_2.sort
  L9_2 = L1_2
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.level
    L3_3 = A1_3.level
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.heroes
  if not L8_2 then
    A0_2.heroes = L1_2
  end
end

L11_1.fill_heroes = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  A0_2._items_list = L1_2
  L1_2 = 1
  L2_2 = A0_2.heroes
  L2_2 = #L2_2
  L3_2 = 3
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A0_2._items_list
    L7_2 = L9_1
    L8_2 = A0_2
    L9_2 = {}
    L10_2 = A0_2.heroes
    L10_2 = L10_2[L4_2]
    L11_2 = A0_2.heroes
    L12_2 = L4_2 + 1
    L11_2 = L11_2[L12_2]
    L12_2 = A0_2.heroes
    L13_2 = L4_2 + 2
    L12_2 = L12_2[L13_2]
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L9_2[3] = L12_2
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2(L8_2, L9_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  end
end

L11_1.fill_items_list = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._delegate
  if L1_2 then
    L1_2 = A0_2._items_list
    if L1_2 then
      L1_2 = A0_2._delegate
      L2_2 = A0_2._items_list
      L1_2.items = L2_2
    end
  end
  L1_2 = A0_2.container
  L2_2 = L1_2
  L1_2 = L1_2.updateData
  L1_2(L2_2)
end

L11_1.update_layouts = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.hide_modal
    L0_3(L1_3)
    L0_3 = require
    L1_3 = "window.inventory.exchange_quantum_modal"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L2_3 = A0_2.data
    L2_3 = L2_3.id
    L3_3 = A1_2
    L1_3 = L1_3(L2_3, L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = L1_3.accepted
    if L2_3 then
      A0_2.accepted = true
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.close
      L2_3(L3_3)
    else
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.show_modal
      L2_3(L3_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L11_1.select_hero = L12_1
return L11_1

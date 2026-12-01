local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.hero_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = L1_1.class
L8_1 = require
L9_1 = "ui.modal_base"
L8_1, L9_1 = L8_1(L9_1)
L7_1 = L7_1(L8_1, L9_1)
L7_1.parent_visible = true
L7_1.name = "quantum_converter_info"

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = L7_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.layout = "ui/actions/quantum_converter/hero_info.layout"
  A0_2.hero_id = A1_2
  A0_2.tag = A2_2
  A0_2.count = A3_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.on_close = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["quantum_converter_info.header"]
  L5_2 = A0_2.count
  L3_2.count = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = " "
  L4_2 = TRSTR
  L5_2 = "icon_"
  L6_2 = A0_2.tag
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2.caption = L2_2
  L1_2 = L5_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes_list
  L1_2(L2_2)
end

L7_1.on_show = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2.model
  L5_2 = L5_2.quantum_converter
  L6_2 = L5_2
  L5_2 = L5_2.get_heroes_for_converter
  L7_2 = L4_2
  L8_2 = A0_2.hero_id
  L9_2 = A0_2.tag
  L10_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L6_2 = pairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L2_2.model
    L11_2 = L11_2.heroes
    L11_2 = L11_2[L10_2]
    L13_2 = L11_2
    L12_2 = L11_2.dump
    L12_2 = L12_2(L13_2)
    L14_2 = L11_2
    L13_2 = L11_2.get_stone_item_def
    L13_2 = L13_2(L14_2)
    L13_2 = L13_2.id
    L14_2 = L12_2.level
    if L14_2 == 0 then
      L15_2 = L11_2
      L14_2 = L11_2.get_stones_for_open
      L14_2 = L14_2(L15_2)
      if L14_2 then
        goto lbl_39
      end
    end
    L15_2 = L11_2
    L14_2 = L11_2.get_stones_for_evolve
    L14_2 = L14_2(L15_2)
    ::lbl_39::
    L12_2.need_stones = L14_2
    L14_2 = L2_2.model
    L14_2 = L14_2.inventory
    L15_2 = L14_2
    L14_2 = L14_2.get_items_count
    L16_2 = L13_2
    L14_2 = L14_2(L15_2, L16_2)
    L12_2.amount = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L1_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  A0_2.heroes = L1_2
end

L7_1.fill_heroes = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L2_2.window = A0_2
  L3_2 = A0_2.heroes
  L2_2.items = L3_2
  L2_2.list_w = L1_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.items
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.items
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/guild/ask_item_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L2_3 = L2_3[1]
    return L2_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L4_3 = A2_3.level
    if L4_3 ~= 0 then
      L4_3 = L4_1.fill_layout
      L6_3 = A1_3
      L5_3 = A1_3.findWidget
      L7_3 = "item_container"
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = A2_3
      L4_3(L5_3, L6_3)
    else
      L4_3 = L4_1.fill_layout
      L6_3 = A1_3
      L5_3 = A1_3.findWidget
      L7_3 = "item_container"
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = {}
      L7_3 = A2_3.id
      L6_3.id = L7_3
      L7_3 = L0_1.units
      L7_3 = L7_3.by_id
      L8_3 = A2_3.id
      L7_3 = L7_3[L8_3]
      L6_3.def = L7_3
      L7_3 = {}
      L7_3.frame_color = "#969696"
      L7_3.disabled = true
      L4_3(L5_3, L6_3, L7_3)
    end
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "cell"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L4_3
    L4_3 = L4_3.eventMouseButtonClick
    
    function L6_3()
      local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4
      L0_4 = A0_3.window
      L0_4 = L0_4.popup
      L1_4 = L0_4
      L0_4 = L0_4.show_on_widget
      L2_4 = A1_3
      L3_4 = L1_1.format
      L4_4 = {}
      L5_4 = TRSTR
      L5_4 = L5_4["quantum_converter_info.popup"]
      L6_4 = A0_3.window
      L6_4 = L6_4.count
      L4_4.count = L6_4
      L4_4[1] = L5_4
      L3_4, L4_4, L5_4, L6_4 = L3_4(L4_4)
      L0_4(L1_4, L2_4, L3_4, L4_4, L5_4, L6_4)
    end
    
    L4_3(L5_3, L6_3)
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "item_name"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L6_1.get_hero_name
    L6_3 = A2_3.id
    L5_3 = L5_3(L6_3)
    L4_3.caption = L5_3
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "progress_bar"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = A2_3.need_stones
    if L5_3 then
      L5_3 = A2_3.need_stones
      if L5_3 then
        goto lbl_54
      end
    end
    L5_3 = 1
    ::lbl_54::
    L4_3.progressRange = L5_3
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "progress_bar"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = A2_3.need_stones
    if L5_3 then
      L5_3 = math
      L5_3 = L5_3.min
      L6_3 = A2_3.amount
      L7_3 = A2_3.need_stones
      L5_3 = L5_3(L6_3, L7_3)
      if L5_3 then
        goto lbl_69
      end
    end
    L5_3 = 1
    ::lbl_69::
    L4_3.progressPosition = L5_3
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "progress_bar_label"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = A2_3.need_stones
    if L5_3 then
      L5_3 = L3_1.int_to_string
      L6_3 = A2_3.amount
      L5_3 = L5_3(L6_3)
      L6_3 = "/"
      L7_3 = L3_1.int_to_string
      L8_3 = A2_3.need_stones
      L7_3 = L7_3(L8_3)
      L5_3 = L5_3 .. L6_3 .. L7_3
      if L5_3 then
        goto lbl_92
      end
    end
    L5_3 = "MAX (+"
    L6_3 = L3_1.int_to_string
    L7_3 = A2_3.amount
    L6_3 = L6_3(L7_3)
    L7_3 = ")"
    L5_3 = L5_3 .. L6_3 .. L7_3
    ::lbl_92::
    L4_3.caption = L5_3
  end
  
  L2_2.updateWidget = L3_2
  L2_2.window = A0_2
  L1_2.delegate = L2_2
end

L7_1.fill_heroes_list = L8_1
return L7_1

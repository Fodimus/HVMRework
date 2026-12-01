local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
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
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.heroes_tag_filter_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.unit_utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.inventory.use_relic_modal"
L9_1 = L9_1(L10_1)
L10_1 = L1_1.class
L10_1 = L10_1()

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  A0_2.window = A1_2
  A0_2.heroes = A2_2
  A0_2.disabled = A3_2
  A0_2.disabled_text = A4_2
  A0_2.widgetType = 1
  A0_2.size = 56
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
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

L10_1.createWidget = L11_1

function L11_1(A0_2, A1_2)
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

function L12_1(A0_2, A1_2, A2_2, A3_2)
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
      L14_2 = A0_2.disabled
      L13_2.disabled = L14_2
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
          goto lbl_41
        end
      end
      L11_2 = 1
      ::lbl_41::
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
          goto lbl_56
        end
      end
      L11_2 = 1
      ::lbl_56::
      L10_2.progressPosition = L11_2
      L11_2 = L8_2
      L10_2 = L8_2.findWidget
      L12_2 = "progress_bar_label"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L9_2.need_stones
      if L11_2 then
        L11_2 = L4_1.int_to_string
        L12_2 = L9_2.amount
        L11_2 = L11_2(L12_2)
        L12_2 = "/"
        L13_2 = L4_1.int_to_string
        L14_2 = L9_2.need_stones
        L13_2 = L13_2(L14_2)
        L11_2 = L11_2 .. L12_2 .. L13_2
        if L11_2 then
          goto lbl_79
        end
      end
      L11_2 = "MAX (+"
      L12_2 = L4_1.int_to_string
      L13_2 = L9_2.amount
      L12_2 = L12_2(L13_2)
      L13_2 = ")"
      L11_2 = L11_2 .. L12_2 .. L13_2
      ::lbl_79::
      L10_2.caption = L11_2
      L10_2 = L11_1
      L11_2 = L8_2
      L12_2 = L8_1.is_premium
      L13_2 = L9_2.id
      L12_2 = L12_2(L13_2)
      L12_2 = not L12_2
      L10_2(L11_2, L12_2)
      L10_2 = A0_2.disabled
      if L10_2 then
        L10_2 = A0_2.disabled_text
        if L10_2 then
          L11_2 = L8_2
          L10_2 = L8_2.eventMouseButtonClick
          
          function L12_2()
            local L0_3, L1_3, L2_3, L3_3
            L0_3 = A0_2.window
            L1_3 = L0_3
            L0_3 = L0_3.show_popup
            L2_3 = L8_2
            L3_3 = A0_2.disabled_text
            L0_3(L1_3, L2_3, L3_3)
          end
          
          L10_2(L11_2, L12_2)
      end
      else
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
      end
    else
      L8_2.visible = false
    end
  end
end

L10_1.updateWidget = L12_1
L12_1 = L1_1.class
L12_1 = L12_1()

function L13_1(A0_2, A1_2)
  A0_2.widgetType = 2
  A0_2.size = 20
  A0_2.caption = A1_2
end

L12_1._init = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.createWidget
  L4_2 = "TextBox"
  L5_2 = "nx_label_h3_ol"
  L6_2 = MyGUI
  L6_2 = L6_2.IntCoord
  L7_2 = 0
  L8_2 = 0
  L9_2 = A1_2.size
  L9_2 = L9_2.width
  L10_2 = A1_2.size
  L10_2 = L10_2.height
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.Align
  L7_2 = L7_2.parse
  L8_2 = "Center"
  L7_2 = L7_2(L8_2)
  L8_2 = "text"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  return L2_2
end

L12_1.createWidget = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.caption
  L4_2.caption = L5_2
end

L12_1.updateWidget = L13_1
L13_1 = L1_1.class
L14_1 = L7_1
L13_1 = L13_1(L14_1)
L13_1.name = "quantum_converter_heroes"
L13_1.parent_visible = true
L14_1 = L9_1.on_tab_change
L13_1.on_tab_change = L14_1
L14_1 = L9_1.resize
L13_1.resize = L14_1
L14_1 = L9_1.get_hero_fillter
L13_1.get_hero_fillter = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/quantum_converter/hero_choose.layout"
  L1_2 = {}
  L2_2 = {}
  L2_2.layout = "ui/actions/quantum_converter/tabs_panel.layout"
  L1_2[1] = L2_2
  A0_2.layout_subitems = L1_2
  L1_2 = L3_1.get_filter_tabs
  L1_2 = L1_2()
  A0_2.tabs = L1_2
  L1_2 = A0_2.tabs
  L2_2 = nill
  L1_2.filter_tag_all = L2_2
  L1_2 = A0_2.tabs
  L1_2 = L1_2.filter_tag_elf
  A0_2.active_filter = L1_2
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L13_1.baseclass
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
  L1_2 = A0_2.get_all_heroes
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
  L3_2 = A0_2
  L2_2 = A0_2.create_filter_tabs
  L2_2(L3_2)
end

L13_1.on_show = L14_1

function L14_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_all_heroes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.rebuild_and_update
  L1_2(L2_2)
end

L13_1.on_show_modal = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.create_filter_tabs
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.resize
  L1_2(L2_2)
end

L13_1.create_filter_tabs = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.all_heroes
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.fill_heroes_list
    L1_2(L2_2)
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "header"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = TRSTR
    L2_2 = L2_2["quantum_converter_heroes.caption"]
    L3_2 = " "
    L4_2 = TRSTR
    L5_2 = "icon_"
    L6_2 = A0_2.active_filter
    L6_2 = L6_2.tag
    L5_2 = L5_2 .. L6_2
    L4_2 = L4_2[L5_2]
    L2_2 = L2_2 .. L3_2 .. L4_2
    L1_2.caption = L2_2
    L2_2 = A0_2
    L1_2 = A0_2.update_layouts
    L1_2(L2_2)
  end
end

L13_1.rebuild_and_update = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = {}
  L4_2 = L2_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.heroes
  L7_2 = L4_2
  L6_2 = L4_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = L4_2.model
  L7_2 = L7_2.inventory
  L8_2 = L4_2.model
  L8_2 = L8_2.quantum_converter
  L9_2 = pairs
  L10_2 = L0_1.units
  L10_2 = L10_2.by_id
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.unit_type
    L15_2 = L5_1.unit_type
    L15_2 = L15_2.hero
    if L14_2 == L15_2 then
      L14_2 = L8_1.is_unit_active
      L15_2 = L13_2
      L16_2 = L6_2
      L14_2 = L14_2(L15_2, L16_2)
      if L14_2 then
        L14_2 = L8_1.is_drop_unlocked
        L15_2 = L13_2.id
        L16_2 = L6_2
        L14_2 = L14_2(L15_2, L16_2)
        if L14_2 then
          L14_2 = L13_2.id
          L14_2 = L5_2[L14_2]
          L16_2 = L14_2
          L15_2 = L14_2.is_unlocked
          L15_2 = L15_2(L16_2)
          if L15_2 then
            L16_2 = L14_2
            L15_2 = L14_2.dump
            L15_2 = L15_2(L16_2)
            L17_2 = L14_2
            L16_2 = L14_2.get_stone_item_def
            L16_2 = L16_2(L17_2)
            L16_2 = L16_2.id
            L17_2 = L13_2.tags
            L15_2.tags = L17_2
            L18_2 = L14_2
            L17_2 = L14_2.get_stones_for_evolve
            L17_2 = L17_2(L18_2)
            L15_2.need_stones = L17_2
            L18_2 = L7_2
            L17_2 = L7_2.get_items_count
            L19_2 = L16_2
            L17_2 = L17_2(L18_2, L19_2)
            L15_2.amount = L17_2
            L17_2 = L8_1.is_premium
            L18_2 = L13_2.id
            L17_2 = L17_2(L18_2)
            if L17_2 then
              L17_2 = table
              L17_2 = L17_2.insert
              L18_2 = L3_2
              L19_2 = L15_2
              L17_2(L18_2, L19_2)
            else
              L18_2 = L8_2
              L17_2 = L8_2.can_be_convert
              L19_2 = L4_2
              L20_2 = L13_2.id
              L17_2 = L17_2(L18_2, L19_2, L20_2)
              if L17_2 then
                L17_2 = table
                L17_2 = L17_2.insert
                L18_2 = L1_2
                L19_2 = L15_2
                L17_2(L18_2, L19_2)
              else
                L17_2 = table
                L17_2 = L17_2.insert
                L18_2 = L2_2
                L19_2 = L15_2
                L17_2(L18_2, L19_2)
              end
            end
          end
        end
      end
    end
  end
  L9_2 = table
  L9_2 = L9_2.sort
  L10_2 = L1_2
  
  function L11_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.level
    L3_3 = A1_3.level
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = A0_2.all_heroes
  if not L9_2 then
    A0_2.all_heroes = L1_2
  end
  L9_2 = A0_2.all_heroes_unavailable
  if not L9_2 then
    A0_2.all_heroes_unavailable = L2_2
  end
  L9_2 = A0_2.legend_heroes
  if not L9_2 then
    A0_2.all_legend_heroes = L3_2
  end
end

L13_1.get_all_heroes = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_fillter
  L3_2 = A0_2.all_heroes
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.heroes = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_fillter
  L3_2 = A0_2.all_heroes_unavailable
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.heroes_unavailable = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_fillter
  L3_2 = A0_2.all_legend_heroes
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.legend_heroes = L1_2
  L1_2 = {}
  A0_2._items_list = L1_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_current_league
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.quantum_converter
  L5_2 = L4_2
  L4_2 = L4_2.get_heroes_for_converter
  L6_2 = L3_2
  L7_2 = 0
  L8_2 = A0_2.active_filter
  L8_2 = L8_2.tag
  L9_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L5_2 = #L4_2
  if 2 <= L5_2 then
    L5_2 = 1
    L6_2 = A0_2.heroes
    L6_2 = #L6_2
    L7_2 = 3
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2._items_list
      L11_2 = L10_1
      L12_2 = A0_2
      L13_2 = {}
      L14_2 = A0_2.heroes
      L14_2 = L14_2[L8_2]
      L15_2 = A0_2.heroes
      L16_2 = L8_2 + 1
      L15_2 = L15_2[L16_2]
      L16_2 = A0_2.heroes
      L17_2 = L8_2 + 2
      L16_2 = L16_2[L17_2]
      L13_2[1] = L14_2
      L13_2[2] = L15_2
      L13_2[3] = L16_2
      L14_2 = false
      L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L11_2(L12_2, L13_2, L14_2)
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    end
    L5_2 = next
    L6_2 = A0_2.heroes_unavailable
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = L0_1.action_settings
      L5_2 = L5_2.quantum_converter_stone_count
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = A0_2._items_list
      L8_2 = L12_1
      L9_2 = L1_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L11_2 = L11_2["quantum_converter_heroes.separator"]
      L10_2.count = L5_2
      L10_2[1] = L11_2
      L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L9_2(L10_2)
      L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L6_2 = 1
      L7_2 = A0_2.heroes_unavailable
      L7_2 = #L7_2
      L8_2 = 3
      for L9_2 = L6_2, L7_2, L8_2 do
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = A0_2._items_list
        L12_2 = L10_1
        L13_2 = A0_2
        L14_2 = {}
        L15_2 = A0_2.heroes_unavailable
        L15_2 = L15_2[L9_2]
        L16_2 = A0_2.heroes_unavailable
        L17_2 = L9_2 + 1
        L16_2 = L16_2[L17_2]
        L17_2 = A0_2.heroes_unavailable
        L18_2 = L9_2 + 2
        L17_2 = L17_2[L18_2]
        L14_2[1] = L15_2
        L14_2[2] = L16_2
        L14_2[3] = L17_2
        L15_2 = true
        L16_2 = L1_1.format
        L17_2 = {}
        L18_2 = TRSTR
        L18_2 = L18_2["quantum_converter_heroes.popup.not_enough"]
        L17_2.count = L5_2
        L17_2[1] = L18_2
        L16_2, L17_2, L18_2 = L16_2(L17_2)
        L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      end
    end
    L5_2 = next
    L6_2 = A0_2.legend_heroes
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = A0_2._items_list
      L7_2 = L12_1
      L8_2 = TRSTR
      L8_2 = L8_2["quantum_converter_heroes.unavailable.separator"]
      L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2(L8_2)
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L5_2 = 1
      L6_2 = A0_2.legend_heroes
      L6_2 = #L6_2
      L7_2 = 3
      for L8_2 = L5_2, L6_2, L7_2 do
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A0_2._items_list
        L11_2 = L10_1
        L12_2 = A0_2
        L13_2 = {}
        L14_2 = A0_2.legend_heroes
        L14_2 = L14_2[L8_2]
        L15_2 = A0_2.legend_heroes
        L16_2 = L8_2 + 1
        L15_2 = L15_2[L16_2]
        L16_2 = A0_2.legend_heroes
        L17_2 = L8_2 + 2
        L16_2 = L16_2[L17_2]
        L13_2[1] = L14_2
        L13_2[2] = L15_2
        L13_2[3] = L16_2
        L14_2 = true
        L15_2 = TRSTR
        L15_2 = L15_2["quantum_converter_heroes.unavailable.popup"]
        L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
        L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      end
    end
  else
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A0_2._items_list
    L7_2 = L12_1
    L8_2 = TRSTR
    L8_2 = L8_2["quantum_converter_heroes.separator.no_available"]
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2(L8_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L5_2 = A0_2.heroes
    L6_2 = 1
    L7_2 = A0_2.heroes_unavailable
    L7_2 = #L7_2
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L5_2
      L12_2 = A0_2.heroes_unavailable
      L12_2 = L12_2[L9_2]
      L10_2(L11_2, L12_2)
    end
    L6_2 = 1
    L7_2 = #L5_2
    L8_2 = 3
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2._items_list
      L12_2 = L10_1
      L13_2 = A0_2
      L14_2 = {}
      L15_2 = L5_2[L9_2]
      L16_2 = L9_2 + 1
      L16_2 = L5_2[L16_2]
      L17_2 = L9_2 + 2
      L17_2 = L5_2[L17_2]
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L14_2[3] = L17_2
      L15_2 = true
      L16_2 = TRSTR
      L16_2 = L16_2["quantum_converter_heroes.popup.no_available"]
      L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    end
    L6_2 = next
    L7_2 = A0_2.legend_heroes
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = A0_2._items_list
      L8_2 = L12_1
      L9_2 = TRSTR
      L9_2 = L9_2["quantum_converter_heroes.unavailable"]
      L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L8_2(L9_2)
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L6_2 = 1
      L7_2 = A0_2.legend_heroes
      L7_2 = #L7_2
      L8_2 = 3
      for L9_2 = L6_2, L7_2, L8_2 do
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = A0_2._items_list
        L12_2 = L10_1
        L13_2 = A0_2
        L14_2 = {}
        L15_2 = A0_2.legend_heroes
        L15_2 = L15_2[L9_2]
        L16_2 = A0_2.legend_heroes
        L17_2 = L9_2 + 1
        L16_2 = L16_2[L17_2]
        L17_2 = A0_2.legend_heroes
        L18_2 = L9_2 + 2
        L17_2 = L17_2[L18_2]
        L14_2[1] = L15_2
        L14_2[2] = L16_2
        L14_2[3] = L17_2
        L15_2 = true
        L16_2 = TRSTR
        L16_2 = L16_2["quantum_converter_heroes.unavailable.popup"]
        L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      end
    end
  end
end

L13_1.fill_heroes_list = L14_1

function L14_1(A0_2)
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

L13_1.update_layouts = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.accepted = true
  L2_2 = A1_2.id
  A0_2.selected_id = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L13_1.select_hero = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.notification_popup
  if L3_2 then
    L3_2 = A0_2.notification_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L13_1.show_popup = L14_1
return L13_1

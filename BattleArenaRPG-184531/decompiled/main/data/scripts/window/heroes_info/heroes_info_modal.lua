local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.hero_info.hero_modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.heroes_info.hero_not_opened_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.heroes_info.legend_hero_not_opened_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.heroes_tag_filter_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.unit_utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.tab_bar"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.config"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.battle.unit"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.notification_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.string"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.heroes_info.separator_cell"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.heroes_info.opend_heroes_cell"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.heroes_info.not_opend_heroes_cell"
L17_1 = L17_1(L18_1)
L18_1 = L0_1.class
L19_1 = L8_1
L18_1 = L18_1(L19_1)
L18_1.name = "heroes_info_modal"

function L19_1()
  local L0_2, L1_2
  
  function L0_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L3_3 = A0_3
    L2_3 = A0_3.get_equip_available_for_hero
    L4_3 = A1_3.id
    return L2_3(L3_3, L4_3)
  end
  
  return L0_2
end

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L18_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.tabs
  L4_2 = {}
  L4_2.name = "filter_red_dot"
  L5_2 = L19_1
  L5_2 = L5_2()
  L4_2.filter = L5_2
  L3_2.filter_red_dot = L4_2
  A0_2.layout = "ui/heroes_info/window.layout"
  A0_2.bonus_damag_layout = "ui/heroes_info/bonus_damag_layout.layout"
  A0_2.bonus_offset = 0
  L3_2 = {}
  A0_2.opened_heroes = L3_2
  L3_2 = {}
  A0_2.can_be_opened_heroes = L3_2
  L3_2 = {}
  A0_2.not_opened_heroes = L3_2
  L3_2 = {}
  A0_2.no_drop_heroes = L3_2
  L3_2 = {}
  A0_2.caption_widgets = L3_2
  L3_2 = 1
  L4_2 = pairs
  L5_2 = L1_1.pvp_arena_leagues
  L5_2 = L5_2.by_id
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = A0_2.not_opened_heroes
    L9_2 = {}
    L8_2[L7_2] = L9_2
    L3_2 = L3_2 + 1
  end
  A0_2.unic_num = L3_2
  L4_2 = A0_2.not_opened_heroes
  L5_2 = A0_2.unic_num
  L6_2 = {}
  L4_2[L5_2] = L6_2
  L3_2 = L3_2 + 1
  A0_2.legend_num = L3_2
  L4_2 = A0_2.not_opened_heroes
  L5_2 = A0_2.legend_num
  L6_2 = {}
  L4_2[L5_2] = L6_2
  L4_2 = {}
  A0_2.not_opened_heroes_map = L4_2
end

L18_1._init = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L18_1.baseclass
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
  L1_2 = A0_2.rebuild
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = A0_2._items_list
  L1_2.items = L2_2
  A0_2._delegate = L1_2
  L2_2 = A0_2.container
  L2_2.delegate = L1_2
  A0_2.init_tabs = true
  L3_2 = A0_2
  L2_2 = A0_2.create_filter_tabs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.create_bonus_damag_info
  L2_2(L3_2)
  A0_2.init_tabs = nil
end

L18_1.on_show = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.info_popup
  if not L3_2 then
    L3_2 = L13_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/notification_popup.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.info_popup = L3_2
  end
  L3_2 = A0_2.info_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L18_1.show_info_popup = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = L11_1.gui_mechanics_lv_show
  L3_2 = L3_2.potential
  if L2_2 >= L3_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "_Main"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = A0_2.bonus_damag_layout
    L6_2 = ""
    L7_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    A0_2.bonus_damag_panel = L3_2
    L4_2 = L3_2.height
    L4_2 = L4_2 + 2
    A0_2.bonus_offset = L4_2
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "scroll_w"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = MyGUI
    L5_2 = L5_2.IntPoint
    L6_2 = 13
    L7_2 = A0_2.bonus_offset
    L7_2 = 31 + L7_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.position = L5_2
    L5_2 = {}
    L6_2 = L4_2.size
    L6_2 = L6_2.width
    L7_2 = A0_2.bonus_offset
    L7_2 = 283 - L7_2
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2.size = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.update_bonus_damag_info
    L5_2(L6_2)
    L6_2 = L3_2
    L5_2 = L3_2.eventMouseButtonClick
    
    function L7_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_info_popup
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3["bonus_dmg.descr.popup"]
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L5_2(L6_2, L7_2)
  end
end

L18_1.create_bonus_damag_info = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.bonus_damag_panel
  if L1_2 then
    L1_2 = L2_1.instance
    L2_2 = L1_2.model
    L2_2 = L2_2.user
    L3_2 = L2_2
    L2_2 = L2_2.get_potential
    L2_2 = L2_2(L3_2)
    L3_2 = L12_1.calc_potential_proc
    L4_2 = L2_2
    L3_2, L4_2 = L3_2(L4_2)
    L3_2 = L3_2 * 100
    L5_2 = "#ffe21d"
    L6_2 = L14_1.float_to_string2
    L7_2 = L3_2
    L6_2 = L6_2(L7_2)
    L7_2 = "%#ffffff"
    L5_2 = L5_2 .. L6_2 .. L7_2
    if L4_2 then
      L6_2 = L5_2
      L7_2 = " ("
      L8_2 = TRSTR
      L8_2 = L8_2.MAX
      L9_2 = ")"
      L5_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
    end
    L6_2 = A0_2.bonus_damag_panel
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "lable"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["bonus_dmg.descr"]
    L8_2.damag = L5_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2.caption = L7_2
  end
end

L18_1.update_bonus_damag_info = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2.active_filter = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.rebuild_and_update
  L2_2(L3_2)
  L2_2 = A0_2.container
  L2_2.scroll = 0
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "filter_tag_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = L2_2.left
  L5_2 = A0_2.bonus_offset
  L5_2 = 31 + L5_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.position = L3_2
  L3_2 = TRSTR
  L4_2 = "heroes_info."
  L5_2 = A1_2.name
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "scroll_w"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.name
  if L4_2 ~= "filter_tag_all" then
    L4_2 = A1_2.name
    if L4_2 ~= "filter_red_dot" then
      goto lbl_49
    end
  end
  L2_2.visible = false
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = 13
  L6_2 = A0_2.bonus_offset
  L6_2 = 31 + L6_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  L4_2 = {}
  L5_2 = L3_2.size
  L5_2 = L5_2.width
  L6_2 = A0_2.bonus_offset
  L6_2 = 283 - L6_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.size = L4_2
  goto lbl_64
  ::lbl_49::
  L2_2.visible = true
  L4_2 = {}
  L5_2 = L3_2.size
  L5_2 = L5_2.width
  L6_2 = A0_2.bonus_offset
  L6_2 = 263 - L6_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.size = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = 13
  L6_2 = A0_2.bonus_offset
  L6_2 = 51 + L6_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  ::lbl_64::
  L4_2 = true
  return L4_2
end

L18_1.on_tab_change = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = false
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "goto_filter_red_dot"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.visible
  L3_2 = next
  L4_2 = A0_2.can_be_opened_heroes
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L1_2 = true
  else
    L3_2 = ipairs
    L4_2 = A0_2.opened_heroes
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = A0_2
      L8_2 = A0_2.get_equip_available_for_hero
      L10_2 = L7_2.id
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L1_2 = true
        break
      end
    end
  end
  if L2_2 and not L1_2 then
    L3_2 = A0_2.tab_bar
    L4_2 = L3_2
    L3_2 = L3_2.activate
    L5_2 = A0_2.tab_bar
    L5_2 = L5_2._tabs
    L5_2 = L5_2.filter_tag_all
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.resize_tags_panel
    L5_2 = -1
    L3_2(L4_2, L5_2)
  elseif not L2_2 and L1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.resize_tags_panel
    L5_2 = 1
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "goto_filter_red_dot"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = L1_2
end

L18_1.check_red_dot_tab_visible = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = pairs
  L3_2 = A0_2.tabs
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    if L5_2 ~= "filter_tag_all" and L5_2 ~= "filter_red_dot" then
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "goto_"
      L9_2 = L5_2
      L8_2 = L8_2 .. L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L6_2.position
      L8_2 = MyGUI
      L8_2 = L8_2.IntPoint
      L9_2 = L7_2.left
      L10_2 = A1_2 * 10
      L9_2 = L9_2 + L10_2
      L10_2 = L7_2.top
      L8_2 = L8_2(L9_2, L10_2)
      L6_2.position = L8_2
    end
  end
end

L18_1.resize_tags_panel = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.redraw_not_opened
  if L1_2 then
    L1_2 = L2_1.instance
    L2_2 = L1_2.model
    L2_2 = L2_2.inventory
    L3_2 = L1_2.model
    L3_2 = L3_2.heroes
    L4_2 = A0_2.redraw_not_opened
    L3_2 = L3_2[L4_2]
    L5_2 = L2_2
    L4_2 = L2_2.get_hero_stones
    L6_2 = A0_2.redraw_not_opened
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L3_2
    L5_2 = L3_2.get_stones_for_open
    L5_2 = L5_2(L6_2)
    L6_2 = A0_2.not_opened_heroes_map
    L7_2 = A0_2.redraw_not_opened
    L6_2 = L6_2[L7_2]
    if not L6_2 or L4_2 >= L5_2 then
      L8_2 = A0_2
      L7_2 = A0_2.rebuild
      L7_2(L8_2)
      L7_2 = A0_2.container
      L8_2 = {}
      L9_2 = 0
      L10_2 = 0
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L7_2.scrollPos = L8_2
    end
    A0_2.redraw_not_opened = nil
  else
    L2_2 = A0_2
    L1_2 = A0_2.rebuild
    L1_2(L2_2)
  end
  L1_2 = A0_2.tab_bar
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.check_red_dot_tab_visible
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_layouts
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_bonus_damag_info
  L1_2(L2_2)
end

L18_1.on_show_modal = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.name
  if L2_2 == "hero_accepted" then
    L3_2 = A0_2
    L2_2 = A0_2.rebuild_and_update
    L2_2(L3_2)
  end
end

L18_1.process_event = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.init_tabs
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.rebuild
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_layouts
  L1_2(L2_2)
end

L18_1.rebuild_and_update = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L2_2 = L2_2[A1_2]
  L3_2 = L2_1.instance
  L3_2 = L3_2.available
  L4_2 = L3_2
  L3_2 = L3_2.get_hero_gs
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L4_2.id = A1_2
  L4_2.gs = L3_2
  L4_2.model = L2_2
  L5_2 = A0_2.soulstone_sale_heroes
  L5_2 = L5_2[A1_2]
  if not L5_2 then
    L5_2 = false
  end
  L4_2.soulstone_sale = L5_2
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A0_2.opened_heroes
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L18_1.add_opened_hero = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = ipairs
  L3_2 = A0_2._items_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.widgetType
    if L7_2 == 1 then
      L7_2 = L6_2.heroes
      L7_2 = L7_2[1]
      if L7_2 then
        L7_2 = L6_2.heroes
        L7_2 = L7_2[1]
        L7_2 = L7_2.id
        if L7_2 == A1_2 then
          L7_2 = A0_2.container
          L8_2 = MyGUI
          L8_2 = L8_2.IntPoint
          L9_2 = 0
          L10_2 = L6_2.offset
          L10_2 = -L10_2
          L8_2 = L8_2(L9_2, L10_2)
          L7_2.scrollPos = L8_2
          L8_2 = L6_2
          L7_2 = L6_2.get_hero1_layout
          L9_2 = A0_2.container
          L10_2 = L9_2
          L9_2 = L9_2.getWidgetByIndex
          L11_2 = L5_2 - 1
          L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
          return L7_2(L8_2, L9_2, L10_2, L11_2)
        end
      end
      L7_2 = L6_2.heroes
      L7_2 = L7_2[2]
      if L7_2 then
        L7_2 = L6_2.heroes
        L7_2 = L7_2[2]
        L7_2 = L7_2.id
        if L7_2 == A1_2 then
          L7_2 = A0_2.container
          L8_2 = MyGUI
          L8_2 = L8_2.IntPoint
          L9_2 = 0
          L10_2 = L6_2.offset
          L10_2 = -L10_2
          L8_2 = L8_2(L9_2, L10_2)
          L7_2.scrollPos = L8_2
          L8_2 = L6_2
          L7_2 = L6_2.get_hero2_layout
          L9_2 = A0_2.container
          L10_2 = L9_2
          L9_2 = L9_2.getWidgetByIndex
          L11_2 = L5_2 - 1
          L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
          return L7_2(L8_2, L9_2, L10_2, L11_2)
        end
      end
    end
  end
end

L18_1.get_opened_hero_widget = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = ipairs
  L3_2 = A0_2._items_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.widgetType
    if L7_2 == 2 then
      L7_2 = L6_2.heroes
      L7_2 = L7_2[1]
      if L7_2 then
        L7_2 = L6_2.heroes
        L7_2 = L7_2[1]
        L7_2 = L7_2.id
        if L7_2 == A1_2 then
          L7_2 = A0_2.container
          L8_2 = MyGUI
          L8_2 = L8_2.IntPoint
          L9_2 = 0
          L10_2 = L6_2.offset
          L10_2 = -L10_2
          L8_2 = L8_2(L9_2, L10_2)
          L7_2.scrollPos = L8_2
          L8_2 = L6_2
          L7_2 = L6_2.get_hero1_layout
          L9_2 = A0_2.container
          L10_2 = L9_2
          L9_2 = L9_2.getWidgetByIndex
          L11_2 = L5_2 - 1
          L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
          return L7_2(L8_2, L9_2, L10_2, L11_2)
        end
      end
      L7_2 = L6_2.heroes
      L7_2 = L7_2[2]
      if L7_2 then
        L7_2 = L6_2.heroes
        L7_2 = L7_2[2]
        L7_2 = L7_2.id
        if L7_2 == A1_2 then
          L7_2 = A0_2.container
          L8_2 = MyGUI
          L8_2 = L8_2.IntPoint
          L9_2 = 0
          L10_2 = L6_2.offset
          L10_2 = -L10_2
          L8_2 = L8_2(L9_2, L10_2)
          L7_2.scrollPos = L8_2
          L8_2 = L6_2
          L7_2 = L6_2.get_hero2_layout
          L9_2 = A0_2.container
          L10_2 = L9_2
          L9_2 = L9_2.getWidgetByIndex
          L11_2 = L5_2 - 1
          L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
          return L7_2(L8_2, L9_2, L10_2, L11_2)
        end
      end
    end
  end
end

L18_1.get_not_opened_hero_widget = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2._get_hero_widget
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = L2_1.instance
    L1_3 = L1_3.available
    L2_3 = L1_3
    L1_3 = L1_3.has_skill_upgrade_for_hero
    L3_3 = L2_1.instance
    L3_3 = L3_3.model
    L3_3 = L3_3.heroes
    L4_3 = A0_3.id
    L3_3 = L3_3[L4_3]
    return L1_3(L2_3, L3_3)
  end
  
  return L1_2(L2_2, L3_2)
end

L18_1.get_ready_for_upgrade_skill_hero_widget = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2._get_hero_widget
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = L2_1.instance
    L1_3 = L1_3.available
    L2_3 = L1_3
    L1_3 = L1_3.has_all_equip_for_hero
    L3_3 = L2_1.instance
    L3_3 = L3_3.model
    L3_3 = L3_3.heroes
    L4_3 = A0_3.id
    L3_3 = L3_3[L4_3]
    return L1_3(L2_3, L3_3)
  end
  
  return L1_2(L2_2, L3_2)
end

L18_1.get_ready_for_upgrade_hero_widget = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2._get_hero_widget_without_scroll
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.get_equip_available_for_hero
    L3_3 = A0_3.id
    L4_3 = A1_2
    return L1_3(L2_3, L3_3, L4_3)
  end
  
  return L2_2(L3_2, L4_2)
end

L18_1.get_ready_for_equip_hero_widget = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2._get_hero_widget_without_scroll
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.get_skill_update_for_hero
    L3_3 = A0_3.id
    return L1_3(L2_3, L3_3)
  end
  
  return L1_2(L2_2, L3_2)
end

L18_1.get_ready_for_skill_upgrade_widget = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = ipairs
  L3_2 = A0_2._items_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.widgetType
    if L7_2 == 1 then
      L7_2 = L6_2.heroes
      L7_2 = L7_2[1]
      if L7_2 then
        L7_2 = A1_2
        L8_2 = L6_2.heroes
        L8_2 = L8_2[1]
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L8_2 = L6_2
          L7_2 = L6_2.get_hero1_layout
          L9_2 = A0_2.container
          L10_2 = L9_2
          L9_2 = L9_2.getWidgetByIndex
          L11_2 = L5_2 - 1
          L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
          L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
          if L7_2 then
            return L7_2
          end
        end
      end
      L7_2 = L6_2.heroes
      L7_2 = L7_2[2]
      if L7_2 then
        L7_2 = A1_2
        L8_2 = L6_2.heroes
        L8_2 = L8_2[2]
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L8_2 = L6_2
          L7_2 = L6_2.get_hero2_layout
          L9_2 = A0_2.container
          L10_2 = L9_2
          L9_2 = L9_2.getWidgetByIndex
          L11_2 = L5_2 - 1
          L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
          L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
          if L7_2 then
            return L7_2
          end
        end
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L18_1._get_hero_widget_without_scroll = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = ipairs
  L3_2 = A0_2._items_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.widgetType
    if L7_2 == 1 then
      L7_2 = L6_2.heroes
      L7_2 = L7_2[1]
      if L7_2 then
        L7_2 = A1_2
        L8_2 = L6_2.heroes
        L8_2 = L8_2[1]
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L7_2 = A0_2.container
          L8_2 = MyGUI
          L8_2 = L8_2.IntPoint
          L9_2 = 0
          L10_2 = L6_2.offset
          L10_2 = -L10_2
          L8_2 = L8_2(L9_2, L10_2)
          L7_2.scrollPos = L8_2
          L8_2 = L6_2
          L7_2 = L6_2.get_hero1_layout
          L9_2 = A0_2.container
          L10_2 = L9_2
          L9_2 = L9_2.getWidgetByIndex
          L11_2 = L5_2 - 1
          L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
          return L7_2(L8_2, L9_2, L10_2, L11_2)
        end
      end
      L7_2 = L6_2.heroes
      L7_2 = L7_2[2]
      if L7_2 then
        L7_2 = A1_2
        L8_2 = L6_2.heroes
        L8_2 = L8_2[2]
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L7_2 = A0_2.container
          L8_2 = MyGUI
          L8_2 = L8_2.IntPoint
          L9_2 = 0
          L10_2 = L6_2.offset
          L10_2 = -L10_2
          L8_2 = L8_2(L9_2, L10_2)
          L7_2.scrollPos = L8_2
          L8_2 = L6_2
          L7_2 = L6_2.get_hero2_layout
          L9_2 = A0_2.container
          L10_2 = L9_2
          L9_2 = L9_2.getWidgetByIndex
          L11_2 = L5_2 - 1
          L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
          return L7_2(L8_2, L9_2, L10_2, L11_2)
        end
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L18_1._get_hero_widget = L20_1

function L20_1(A0_2, A1_2)
  local L2_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L2_2 = L2_2[A1_2]
  return L2_2
end

L18_1.get_model = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  A0_2.team_level = L2_2
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.soulstone_sale
  L4_2 = {}
  A0_2.soulstone_sale_heroes = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.is_active
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = pairs
    L5_2 = L1_2.model
    L5_2 = L5_2.heroes
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A0_2.soulstone_sale_heroes
      L10_2 = L8_2.id
      L12_2 = L3_2
      L11_2 = L3_2.can_buy_hero
      L13_2 = L8_2.id
      L14_2 = L2_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L9_2[L10_2] = L11_2
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.fill_units_lists
  L4_2(L5_2)
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = A0_2.opened_heroes
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A0_3.gs
    if not L2_3 then
      L2_3 = 0
    end
    L3_3 = A1_3.gs
    if not L3_3 then
      L3_3 = 0
    end
    L4_3 = A0_3.model
    L4_3 = L4_3.level
    L5_3 = A1_3.model
    L5_3 = L5_3.level
    L4_3 = L4_3 > L5_3
    return L4_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = A0_2.not_opened_heroes
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.sort
    L10_2 = L8_2
    
    function L11_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.have
      L3_3 = A1_3.have
      L2_3 = L2_3 > L3_3
      return L2_3
    end
    
    L9_2(L10_2, L11_2)
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = A0_2.no_drop_heroes
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.have
    L3_3 = A1_3.have
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
end

L18_1.fill_heroes_lists = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L1_1._heroes_with_stone
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2[1]
    L10_2 = A0_2
    L9_2 = A0_2.check_available_tag
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L9_2 = L9_1.is_unit_active
      L10_2 = L8_2
      L11_2 = L2_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L9_2 = L1_2.model
        L9_2 = L9_2.heroes
        L10_2 = L8_2.id
        L9_2 = L9_2[L10_2]
        L10_2 = L9_2.level
        if 0 < L10_2 then
          L11_2 = A0_2
          L10_2 = A0_2.add_opened_hero
          L12_2 = L9_2.id
          L10_2(L11_2, L12_2)
        else
          L10_2 = L1_2.model
          L10_2 = L10_2.inventory
          L11_2 = L10_2
          L10_2 = L10_2.get_hero_drop
          L12_2 = L8_2.id
          L10_2 = L10_2(L11_2, L12_2)
          if 0 < L10_2 then
          else
            L10_2 = L1_2.model
            L10_2 = L10_2.inventory
            L12_2 = L10_2
            L11_2 = L10_2.get_items_count
            L13_2 = L6_2
            L11_2 = L11_2(L12_2, L13_2)
            L13_2 = L9_2
            L12_2 = L9_2.get_stones_for_open
            L12_2 = L12_2(L13_2)
            if L11_2 >= L12_2 then
              L13_2 = table
              L13_2 = L13_2.insert
              L14_2 = A0_2.can_be_opened_heroes
              L15_2 = {}
              L16_2 = L8_2.id
              L15_2.id = L16_2
              L13_2(L14_2, L15_2)
            else
              L13_2 = L9_2.def
              L13_2 = L13_2.soul_stone
              if L13_2 then
                L14_2 = L8_2.get_level
                if L14_2 then
                  L14_2 = {}
                  L15_2 = L8_2.id
                  L14_2.id = L15_2
                  L14_2.need = L12_2
                  L14_2.have = L11_2
                  L15_2 = A0_2.not_opened_heroes_map
                  L16_2 = L14_2.id
                  L15_2[L16_2] = L14_2
                  L15_2 = L9_1.is_unic
                  L16_2 = L8_2.id
                  L15_2 = L15_2(L16_2)
                  if L15_2 then
                    L15_2 = table
                    L15_2 = L15_2.insert
                    L16_2 = A0_2.not_opened_heroes
                    L17_2 = A0_2.unic_num
                    L16_2 = L16_2[L17_2]
                    L17_2 = L14_2
                    L15_2(L16_2, L17_2)
                  else
                    L15_2 = L9_1.is_drop_unlocked
                    L16_2 = L8_2.id
                    L17_2 = L2_2
                    L15_2 = L15_2(L16_2, L17_2)
                    if not L15_2 then
                      L15_2 = table
                      L15_2 = L15_2.insert
                      L16_2 = A0_2.no_drop_heroes
                      L17_2 = L14_2
                      L15_2(L16_2, L17_2)
                    else
                      L15_2 = L9_1.is_legend
                      L16_2 = L8_2.id
                      L15_2 = L15_2(L16_2)
                      if L15_2 then
                        L15_2 = table
                        L15_2 = L15_2.insert
                        L16_2 = A0_2.not_opened_heroes
                        L17_2 = A0_2.legend_num
                        L16_2 = L16_2[L17_2]
                        L17_2 = L14_2
                        L15_2(L16_2, L17_2)
                      else
                        L15_2 = table
                        L15_2 = L15_2.insert
                        L16_2 = A0_2.not_opened_heroes
                        L17_2 = L8_2.get_level
                        L16_2 = L16_2[L17_2]
                        L17_2 = L14_2
                        L15_2(L16_2, L17_2)
                      end
                    end
                  end
              end
              else
                L14_2 = log
                L14_2 = L14_2.error
                L15_2 = "error incomplete hero"
                L16_2 = L8_2.id
                L17_2 = "chest level"
                L18_2 = L8_2.get_level
                L19_2 = "def"
                L20_2 = L13_2
                L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
              end
            end
          end
        end
      end
    end
  end
end

L18_1.fill_units_lists = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = L16_1
  return L1_2
end

L18_1.get_open_widget_class = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = L17_1
  return L1_2
end

L18_1.get_not_open_widget_class = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2.available_in_legend_chests
  return L1_2
end

L18_1.get_legend_caption = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2.unic_heroes_available
  return L1_2
end

L18_1.get_unic_caption = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = {}
  A0_2.opened_heroes = L1_2
  L1_2 = {}
  A0_2.can_be_opened_heroes = L1_2
  L1_2 = {}
  A0_2.not_opened_heroes = L1_2
  L1_2 = {}
  A0_2.not_opened_heroes_map = L1_2
  L1_2 = {}
  A0_2.no_drop_heroes = L1_2
  L1_2 = pairs
  L2_2 = L1_1.pvp_arena_leagues
  L2_2 = L2_2.by_id
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = A0_2.not_opened_heroes
    L6_2 = {}
    L5_2[L4_2] = L6_2
  end
  L1_2 = A0_2.not_opened_heroes
  L2_2 = A0_2.legend_num
  L3_2 = {}
  L1_2[L2_2] = L3_2
  L1_2 = A0_2.not_opened_heroes
  L2_2 = A0_2.unic_num
  L3_2 = {}
  L1_2[L2_2] = L3_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes_lists
  L1_2(L2_2)
  L1_2 = {}
  A0_2._items_list = L1_2
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = A0_2.can_be_opened_heroes
  L2_2 = #L2_2
  L2_2 = L2_2 + 1
  L2_2 = L2_2 / 2
  L1_2 = L1_2(L2_2)
  L2_2 = 1
  L3_2 = L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = A0_2
    L6_2 = A0_2.get_not_open_widget_class
    L6_2 = L6_2(L7_2)
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2._items_list
    L9_2 = L6_2
    L10_2 = A0_2
    L11_2 = {}
    L12_2 = A0_2.can_be_opened_heroes
    L13_2 = L5_2 * 2
    L13_2 = L13_2 - 1
    L12_2 = L12_2[L13_2]
    L13_2 = A0_2.can_be_opened_heroes
    L14_2 = L5_2 * 2
    L13_2 = L13_2[L14_2]
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L9_2(L10_2, L11_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  end
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2.opened_heroes
  L3_2 = #L3_2
  L3_2 = L3_2 + 1
  L3_2 = L3_2 / 2
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get_open_widget_class
    L7_2 = L7_2(L8_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2._items_list
    L10_2 = L7_2
    L11_2 = A0_2
    L12_2 = {}
    L13_2 = A0_2.opened_heroes
    L14_2 = L6_2 * 2
    L14_2 = L14_2 - 1
    L13_2 = L13_2[L14_2]
    L14_2 = A0_2.opened_heroes
    L15_2 = L6_2 * 2
    L14_2 = L14_2[L15_2]
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L10_2(L11_2, L12_2)
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.after_opened_create
  L3_2(L4_2)
  L3_2 = A0_2.not_opened_heroes
  L4_2 = A0_2.unic_num
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2[1]
  if L4_2 then
    L4_2 = L7_1.get_legend_hero_color
    L4_2 = L4_2()
    L6_2 = A0_2
    L5_2 = A0_2.get_unic_caption
    L5_2 = L5_2(L6_2)
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2._items_list
    L8_2 = L15_1
    L9_2 = L4_2
    L10_2 = L5_2
    L11_2 = "#ffffff"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L10_2 = "#382c18"
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L8_2(L9_2, L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    L6_2 = math
    L6_2 = L6_2.floor
    L7_2 = #L3_2
    L7_2 = L7_2 + 1
    L7_2 = L7_2 / 2
    L6_2 = L6_2(L7_2)
    L7_2 = 1
    L8_2 = L6_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L12_2 = A0_2
      L11_2 = A0_2.get_not_open_widget_class
      L11_2 = L11_2(L12_2)
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A0_2._items_list
      L14_2 = L11_2
      L15_2 = A0_2
      L16_2 = {}
      L17_2 = L10_2 * 2
      L17_2 = L17_2 - 1
      L17_2 = L3_2[L17_2]
      L18_2 = L10_2 * 2
      L18_2 = L3_2[L18_2]
      L16_2[1] = L17_2
      L16_2[2] = L18_2
      L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L14_2(L15_2, L16_2)
      L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    end
  end
  L4_2 = A0_2.not_opened_heroes
  L5_2 = A0_2.legend_num
  L4_2 = L4_2[L5_2]
  L5_2 = next
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = L7_1.get_legend_hero_color
    L5_2 = L5_2()
    L7_2 = A0_2
    L6_2 = A0_2.get_legend_caption
    L6_2 = L6_2(L7_2)
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2._items_list
    L9_2 = L15_1
    L10_2 = L5_2
    L11_2 = L6_2
    L12_2 = "#ffffff"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L11_2 = "#382c18"
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L9_2(L10_2, L11_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    L7_2 = math
    L7_2 = L7_2.floor
    L8_2 = #L4_2
    L8_2 = L8_2 + 1
    L8_2 = L8_2 / 2
    L7_2 = L7_2(L8_2)
    L8_2 = 1
    L9_2 = L7_2
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L13_2 = A0_2
      L12_2 = A0_2.get_not_open_widget_class
      L12_2 = L12_2(L13_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A0_2._items_list
      L15_2 = L12_2
      L16_2 = A0_2
      L17_2 = {}
      L18_2 = L11_2 * 2
      L18_2 = L18_2 - 1
      L18_2 = L4_2[L18_2]
      L19_2 = L11_2 * 2
      L19_2 = L4_2[L19_2]
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L15_2(L16_2, L17_2)
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    end
  end
  L5_2 = ipairs
  L6_2 = L1_1.pvp_arena_leagues
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    L11_2 = A0_2.not_opened_heroes
    L11_2 = L11_2[L10_2]
    L12_2 = next
    L13_2 = L11_2
    L12_2 = L12_2(L13_2)
    if L12_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A0_2._items_list
      L14_2 = L15_1
      L16_2 = A0_2
      L15_2 = A0_2.get_not_opened_separator_text
      L17_2 = L10_2
      L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L15_2(L16_2, L17_2)
      L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
      L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
      L12_2 = math
      L12_2 = L12_2.floor
      L13_2 = #L11_2
      L13_2 = L13_2 + 1
      L13_2 = L13_2 / 2
      L12_2 = L12_2(L13_2)
      L13_2 = 1
      L14_2 = L12_2
      L15_2 = 1
      for L16_2 = L13_2, L14_2, L15_2 do
        L18_2 = A0_2
        L17_2 = A0_2.get_not_open_widget_class
        L17_2 = L17_2(L18_2)
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = A0_2._items_list
        L20_2 = L17_2
        L21_2 = A0_2
        L22_2 = {}
        L23_2 = L16_2 * 2
        L23_2 = L23_2 - 1
        L23_2 = L11_2[L23_2]
        L24_2 = L16_2 * 2
        L24_2 = L11_2[L24_2]
        L22_2[1] = L23_2
        L22_2[2] = L24_2
        L20_2, L21_2, L22_2, L23_2, L24_2 = L20_2(L21_2, L22_2)
        L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
      end
    end
  end
  L5_2 = A0_2.no_drop_heroes
  L5_2 = L5_2[1]
  if L5_2 then
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A0_2._items_list
    L7_2 = L15_1
    L8_2 = TRSTR
    L8_2 = L8_2["how_to_get_quantum.no_drop"]
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L7_2(L8_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    L5_2 = math
    L5_2 = L5_2.floor
    L6_2 = A0_2.no_drop_heroes
    L6_2 = #L6_2
    L6_2 = L6_2 + 1
    L6_2 = L6_2 / 2
    L5_2 = L5_2(L6_2)
    L6_2 = 1
    L7_2 = L5_2
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L11_2 = A0_2
      L10_2 = A0_2.get_not_open_widget_class
      L10_2 = L10_2(L11_2)
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2._items_list
      L13_2 = L10_2
      L14_2 = A0_2
      L15_2 = {}
      L16_2 = A0_2.no_drop_heroes
      L17_2 = L9_2 * 2
      L17_2 = L17_2 - 1
      L16_2 = L16_2[L17_2]
      L17_2 = A0_2.no_drop_heroes
      L18_2 = L9_2 * 2
      L17_2 = L17_2[L18_2]
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L13_2(L14_2, L15_2)
      L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    end
  end
end

L18_1.rebuild = L20_1

function L20_1(A0_2)
  local L1_2
end

L18_1.after_opened_create = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2.available_in_chests
  L3_2.level = A1_2
  L3_2[1] = L4_2
  return L2_2(L3_2)
end

L18_1.get_not_opened_separator_text = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = A0_2.can_be_opened_heroes
  L1_2 = L1_2[1]
  if L1_2 then
    L1_2 = A0_2.can_be_opened_heroes
    L1_2 = L1_2[1]
    return L1_2
  end
end

L18_1.get_ready_for_summon_hero = L20_1

function L20_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.container
  L2_2.manualScroll = A1_2
end

L18_1.set_manual_scroll = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L2_2 = L2_2[A1_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_stones_for_open
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.unlock_hero
  L5_2 = {}
  L5_2.hero_id = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.execute
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = L2_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.force_checker
    L7_2 = "new_hero"
    L5_2(L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.rebuild_and_update
    L5_2(L6_2)
  else
    return
  end
  L5_2 = L7_1.spent_items_stat
  L6_2 = {}
  L7_2 = {}
  L8_2 = L2_2.def
  L8_2 = L8_2.soul_stone_id
  L7_2.id = L8_2
  L7_2.amount = L3_2
  L6_2[1] = L7_2
  L7_2 = {}
  L8_2 = "collect_hero"
  L9_2 = tostring
  L10_2 = A1_2
  L9_2 = L9_2(L10_2)
  L7_2.k1 = L9_2
  L7_2[1] = L8_2
  L5_2(L6_2, L7_2)
end

L18_1.unlock_hero = L20_1

function L20_1(A0_2)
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

L18_1.update_layouts = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.unlock_hero
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L2_2(L3_2, L4_2)
end

L18_1.process_open_hero = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_not_opened_hero_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.redraw_not_opened = A1_2
end

L18_1.process_show_not_opened_hero = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L2_1.instance
  L3_2 = L3_2.available
  L4_2 = L3_2
  L3_2 = L3_2.is_smth_new_for_hero
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L3_2 = L2_1.instance
    L3_2 = L3_2.available
    L4_2 = L3_2
    L3_2 = L3_2.has_new_skin_for_hero
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  return L3_2
end

L18_1.get_equip_available_for_hero = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.has_skill_upgrade_for_hero
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.heroes
  L4_2 = L4_2[A1_2]
  return L2_2(L3_2, L4_2)
end

L18_1.get_skill_update_for_hero = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_equip_info
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L18_1.get_equip_info = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L9_1.is_premium
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L6_1
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L2_2 = L2_2.show
    L2_2(L3_2)
  else
    L2_2 = L5_1
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L2_2 = L2_2.show
    L2_2(L3_2)
  end
end

L18_1.show_not_opened_hero_window = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2.opened_heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = tonumber
    L11_2 = L7_2.id
    L10_2, L11_2 = L10_2(L11_2)
    L8_2(L9_2, L10_2, L11_2)
  end
  L3_2 = L4_1
  L4_2 = L2_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L18_1.show_opened_hero_info_window = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = ui_event_sound
  L4_2 = A0_2.container
  L5_2 = L4_2
  L4_2 = L4_2.getUserString
  L6_2 = "ClickSound"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.container
  L4_2 = L3_2
  L3_2 = L3_2.scrollToWidget
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.show_opened_hero_info_window
  L5_2 = A2_2.id
  L3_2(L4_2, L5_2)
end

L18_1.on_opened_hero_click = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = ui_event_sound
  L4_2 = A0_2.container
  L5_2 = L4_2
  L4_2 = L4_2.getUserString
  L6_2 = "ClickSound"
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2, L6_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = A0_2.container
  L4_2 = L3_2
  L3_2 = L3_2.scrollToWidget
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_hero_stones
  L5_2 = A2_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.heroes
  L5_2 = A2_2.id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_stones_for_open
  L5_2 = L5_2(L6_2)
  if L3_2 >= L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.process_open_hero
    L8_2 = A2_2.id
    L6_2(L7_2, L8_2)
  else
    L7_2 = A0_2
    L6_2 = A0_2.process_show_not_opened_hero
    L8_2 = A2_2.id
    L6_2(L7_2, L8_2)
  end
end

L18_1.on_not_opened_hero_click = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.container
  L3_2 = L2_2
  L2_2 = L2_2.getIndexByWidget
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._items_list
  L4_2 = L2_2 + 1
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.on_cell1_click
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L18_1._on_unit_cell_item_click1 = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.container
  L3_2 = L2_2
  L2_2 = L2_2.getIndexByWidget
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._items_list
  L4_2 = L2_2 + 1
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.on_cell2_click
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L18_1._on_unit_cell_item_click2 = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.info_popup
  if L1_2 then
    L1_2 = A0_2.info_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L18_1.on_close = L20_1
return L18_1

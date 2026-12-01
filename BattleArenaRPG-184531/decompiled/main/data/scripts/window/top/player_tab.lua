local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.top.top_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.player_info_modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.player_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.highlighter"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.defs"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.time"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1.base_tab
L11_1 = L11_1(L12_1)
L11_1.name = "player"
L12_1 = 3

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.element_layout = "ui/top/player_cell.layout"
  L3_2 = {}
  A0_2._bottom_players = L3_2
  A0_2.time = 1
end

L11_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  A0_2.self_index = -1
  A0_2.self_place = "-"
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.create_bottom_views
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_header
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.configure_tabs
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.resize_tab
  L1_2(L2_2)
end

L11_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.is_china_build
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "btn_global_top"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "btn_local_top"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
  end
end

L11_1.configure_tabs = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "own_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_vip_level
  L3_2 = L3_2(L4_2)
  L4_2 = L6_1.fill_player_cell
  L5_2 = L1_2
  L6_2 = {}
  L6_2.vip = L3_2
  L6_2.level = L2_2
  L7_2 = L3_1.instance
  L7_2 = L7_2.avatar
  L6_2.avatar = L7_2
  L7_2 = L3_1.instance
  L7_2 = L7_2.user_id
  L6_2.uid = L7_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "own_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.get_user_name
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = L6_1.setup_guild_name
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "own_guild_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.get_guild_name
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = A0_2.self_index
  if L4_2 ~= -1 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "own_rating"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2.self_place
    L4_2.caption = L5_2
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "arrow"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = true
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "rating_diff"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = true
    L4_2 = A0_2.elements
    L5_2 = A0_2.self_index
    L4_2 = L4_2[L5_2]
    if not L4_2 then
      L5_2 = assert
      L6_2 = A0_2._bottom_players
      L6_2 = L6_2.elements
      L5_2 = L5_2(L6_2)
      L6_2 = A0_2.self_index
      L7_2 = A0_2.elements
      L7_2 = #L7_2
      L6_2 = L6_2 - L7_2
      L4_2 = L5_2[L6_2]
    end
    L6_2 = A0_2
    L5_2 = A0_2.fill_rating
    L7_2 = A0_2.root
    L8_2 = assert
    L9_2 = L4_2
    L8_2, L9_2 = L8_2(L9_2)
    L5_2(L6_2, L7_2, L8_2, L9_2)
  else
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "own_rating"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.caption = "-"
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "arrow"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "rating_diff"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
  end
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_region
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "btn_local_top"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["top.local"]
  L7_2.region = L4_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
end

L11_1.setup_header = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._bottom_players
  L1_2 = L1_2.layout
  if L1_2 then
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._bottom_players
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/top/bottom_players.layout"
  L6_2 = ""
  L7_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L2_2.layout = L3_2
  L2_2 = A0_2._bottom_players
  L2_2 = L2_2.layout
  L2_2.visible = false
  L2_2 = A0_2._bottom_players
  L3_2 = A0_2._bottom_players
  L3_2 = L3_2.layout
  L3_2 = L3_2.position
  L2_2.position = L3_2
  L2_2 = A0_2._bottom_players
  L3_2 = A0_2._bottom_players
  L3_2 = L3_2.layout
  L3_2 = L3_2.size
  L2_2.size = L3_2
  L2_2 = A0_2._bottom_players
  L3_2 = L1_2.contentMargins
  L3_2 = L3_2.bottom
  L2_2.bottom_margin = L3_2
  L2_2 = A0_2
  L3_2 = {}
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.getPageScroll
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = L2_2.elements
    L3_3 = #L3_3
    if A1_3 >= L3_3 then
      L3_3 = L2_2._bottom_players
      L3_3 = L3_3.size
      L3_3 = L3_3.height
      L2_3 = L2_3 + L3_3
    end
    return L2_3
  end
  
  L3_2.getPageScroll = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L2_2.elements
    L2_3 = #L2_3
    if A1_3 < L2_3 then
      L2_3 = L1_2
      L3_3 = L2_3
      L2_3 = L2_3.getWidgetByIndex
      L4_3 = A1_3
      return L2_3(L3_3, L4_3)
    end
    L2_3 = A1_3 + 1
    L3_3 = L2_2.elements
    L3_3 = #L3_3
    L2_3 = L2_3 - L3_3
    L3_3 = L2_2._bottom_players
    L3_3 = L3_3.layout
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "bottom_cell_"
    L6_3 = L2_3
    L5_3 = L5_3 .. L6_3
    return L3_3(L4_3, L5_3)
  end
  
  L3_2.getWidgetByIndex = L4_2
  L4_2 = A0_2._bottom_players
  L5_2 = setmetatable
  L6_2 = L3_2
  L7_2 = {}
  L7_2.__index = L1_2
  L7_2.__newindex = L1_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.scroll_wrapper = L5_2
end

L11_1.create_bottom_views = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2._bottom_players
  L1_2 = L1_2.layout
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.create_bottom_views
    L1_2(L2_2)
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._bottom_players
  L2_2 = L2_2.elements
  if not L2_2 then
    L2_2 = A0_2._bottom_players
    L2_2 = L2_2.layout
    L2_2.visible = false
    L2_2 = L1_2.contentMargins
    L3_2 = A0_2._bottom_players
    L3_2 = L3_2.bottom_margin
    L2_2.bottom = L3_2
    L1_2.contentMargins = L2_2
    return
  end
  L2_2 = L1_2.itemSize
  L3_2 = A0_2._bottom_players
  L3_2 = L3_2.layout
  L4_2 = A0_2._bottom_players
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L3_2.visible = true
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = A0_2._bottom_players
  L6_2 = L6_2.position
  L6_2 = L6_2.left
  L7_2 = A0_2._bottom_players
  L7_2 = L7_2.position
  L7_2 = L7_2.top
  L8_2 = A0_2.elements
  L8_2 = #L8_2
  L8_2 = L8_2 * L2_2
  L7_2 = L7_2 + L8_2
  L8_2 = L1_2.contentMargins
  L8_2 = L8_2.top
  L7_2 = L7_2 + L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.position = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = A0_2._bottom_players
  L6_2 = L6_2.size
  L6_2 = L6_2.width
  L7_2 = A0_2._bottom_players
  L7_2 = L7_2.elements
  L7_2 = #L7_2
  L7_2 = L7_2 * L2_2
  L7_2 = L4_2 + L7_2
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.size = L5_2
  L5_2 = ipairs
  L6_2 = A0_2._bottom_players
  L6_2 = L6_2.elements
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = "bottom_cell_"
    L11_2 = L8_2
    L10_2 = L10_2 .. L11_2
    L12_2 = L3_2
    L11_2 = L3_2.findWidget
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    if not L11_2 then
      L13_2 = L3_2
      L12_2 = L3_2.createWidget
      L14_2 = "Widget"
      L15_2 = "PanelEmpty"
      L16_2 = MyGUI
      L16_2 = L16_2.IntCoord
      L17_2 = 0
      L18_2 = L8_2 - 1
      L18_2 = L18_2 * L2_2
      L18_2 = L4_2 + L18_2
      L19_2 = L3_2.width
      L20_2 = L2_2
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
      L17_2 = MyGUI
      L17_2 = L17_2.Align
      L17_2 = L17_2()
      L18_2 = L10_2
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L11_2 = L12_2
      L12_2 = MyGUI
      L12_2 = L12_2.LayoutManager
      L12_2 = L12_2.getInstancePtr
      L12_2 = L12_2()
      L13_2 = L12_2
      L12_2 = L12_2.loadLayout
      L14_2 = A0_2.element_layout
      L15_2 = ""
      L16_2 = L11_2
      L12_2(L13_2, L14_2, L15_2, L16_2)
    end
    L13_2 = L11_2
    L12_2 = L11_2.findWidget
    L14_2 = "info"
    L12_2 = L12_2(L13_2, L14_2)
    L14_2 = L12_2
    L13_2 = L12_2.eventMouseButtonClick
    
    function L15_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_element_click
      L2_3 = L9_2
      L0_3(L1_3, L2_3)
    end
    
    L13_2(L14_2, L15_2)
    L14_2 = L11_2
    L13_2 = L11_2.eventMouseButtonClick
    
    function L15_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_element_click
      L2_3 = L9_2
      L0_3(L1_3, L2_3)
    end
    
    L13_2(L14_2, L15_2)
    L14_2 = A0_2
    L13_2 = A0_2.fill_element_layout
    L15_2 = L11_2
    L16_2 = L9_2
    L17_2 = A0_2.elements
    L17_2 = #L17_2
    L17_2 = L17_2 + L8_2
    L17_2 = L17_2 - 1
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L5_2 = L1_2.contentMargins
  L6_2 = A0_2._bottom_players
  L6_2 = L6_2.bottom_margin
  L7_2 = L3_2.height
  L6_2 = L6_2 + L7_2
  L5_2.bottom = L6_2
  L1_2.contentMargins = L5_2
end

L11_1.setup_bottom_heroes = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.setup_bottom_heroes
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_header
  L1_2(L2_2)
end

L11_1.on_data_loaded = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.setup_list
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L11_1.setup_bottom_heroes
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.setup_list = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.self_index
  if 0 < L1_2 then
    L1_2 = A0_2._bottom_players
    L1_2 = L1_2.scroll_wrapper
    if L1_2 then
      L1_2 = L7_1.animate_scroll_item
      L2_2 = A0_2
      L3_2 = A0_2._bottom_players
      L3_2 = L3_2.scroll_wrapper
      L4_2 = A0_2.self_index
      L1_2(L2_2, L3_2, L4_2)
    end
  end
end

L11_1.animate_self_find = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.top_type
  if L1_2 == "local" then
    L1_2 = L3_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.get_player_local_top
    L1_2 = L1_2(L2_2)
    A0_2.top_data = L1_2
  else
    L1_2 = A0_2.top_type
    if L1_2 ~= "global" then
      L1_2 = A0_2.top_type
      if L1_2 then
        goto lbl_20
      end
    end
    L1_2 = L3_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.get_player_top
    L1_2 = L1_2(L2_2)
    A0_2.top_data = L1_2
    goto lbl_24
    ::lbl_20::
    L1_2 = log
    L1_2 = L1_2.error
    L2_2 = "unknown top type"
    L1_2(L2_2)
  end
  ::lbl_24::
  L1_2 = A0_2.top_data
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = 0
  L2_2 = {}
  A0_2.elements = L2_2
  L2_2 = ipairs
  L3_2 = A0_2.top_data
  L3_2 = L3_2.top100
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L1_2 = L1_2 + 1
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2.elements
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2.top_data
  L2_2 = L2_2.top_excerpt
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.top_data
    L3_2 = L3_2.top_excerpt
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L1_2 = L1_2 + 1
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2.elements
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  A0_2.self_index = -1
  A0_2.self_place = "-"
  L2_2 = nil
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = A0_2.elements
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    if not L2_2 then
      L9_2 = tonumber
      L10_2 = L8_2.p
      L9_2 = L9_2(L10_2)
      if L3_2 then
        L10_2 = L9_2 - L3_2
        if 1 < L10_2 then
          L2_2 = L7_2
        end
      end
      L3_2 = L9_2
    end
    L9_2 = L8_2.uid
    L10_2 = L3_1.instance
    L10_2 = L10_2.user_id
    if L9_2 == L10_2 then
      A0_2.self_index = L7_2
      L9_2 = tostring
      L10_2 = L8_2.p
      L9_2 = L9_2(L10_2)
      if not L9_2 then
        L9_2 = A0_2.self_place
      end
      A0_2.self_place = L9_2
      break
    end
  end
  if L2_2 then
    L4_2 = A0_2._bottom_players
    L5_2 = {}
    L4_2.elements = L5_2
    L4_2 = A0_2.elements
    L4_2 = #L4_2
    L5_2 = L2_2
    L6_2 = L4_2
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2._bottom_players
      L10_2 = L10_2.elements
      L11_2 = A0_2.elements
      L11_2 = L11_2[L8_2]
      L9_2(L10_2, L11_2)
      L9_2 = A0_2.elements
      L9_2[L8_2] = nil
    end
  else
    L4_2 = A0_2._bottom_players
    L4_2.elements = nil
  end
  L4_2 = true
  return L4_2
end

L11_1.load_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.fill_data = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "arrow"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "rating_diff"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.op
  if not L5_2 then
    L5_2 = A2_2.p
  end
  L6_2 = A2_2.p
  L5_2 = L5_2 - L6_2
  if 0 < L5_2 then
    L3_2.visible = true
    L4_2.visible = true
    L7_2 = L3_2
    L6_2 = L3_2.changeWidgetSkin
    L8_2 = "nx_top_arrow_up"
    L6_2(L7_2, L8_2)
    L6_2 = "#25de43+"
    L7_2 = L4_1.int_to_string
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L4_2.caption = L6_2
  elseif L5_2 < 0 then
    L3_2.visible = true
    L4_2.visible = true
    L7_2 = L3_2
    L6_2 = L3_2.changeWidgetSkin
    L8_2 = "nx_top_arrow_down"
    L6_2(L7_2, L8_2)
    L6_2 = "#fc3e30"
    L7_2 = L4_1.int_to_string
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L4_2.caption = L6_2
  else
    L3_2.visible = false
    L4_2.visible = false
  end
end

L11_1.fill_rating = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A1_2
  L3_2 = A1_2.findSkinWidget
  L5_2 = "challenge_cups"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.destroyAllChilds
  L4_2(L5_2)
  L4_2 = A2_2.challenges_cups
  if L4_2 then
    L4_2 = next
    L5_2 = A2_2.challenges_cups
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_55
    end
  end
  L4_2 = A2_2.tournament_cups
  if L4_2 then
    L4_2 = next
    L5_2 = A2_2.tournament_cups
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_55
    end
  end
  L4_2 = A2_2.bastion_cups
  if L4_2 then
    L4_2 = next
    L5_2 = A2_2.bastion_cups
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_55
    end
  end
  L4_2 = A2_2.hero_event_cups
  if L4_2 then
    L4_2 = next
    L5_2 = A2_2.hero_event_cups
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_55
    end
  end
  L4_2 = A2_2.depths_chaos_cups
  if L4_2 then
    L4_2 = next
    L5_2 = A2_2.depths_chaos_cups
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_55
    end
  end
  L4_2 = A2_2.titans_arena_cups
  if L4_2 then
    L4_2 = A2_2.titans_arena_cups
    L4_2 = L4_2[1]
    if L4_2 then
      goto lbl_55
    end
  end
  L3_2.visible = false
  do return end
  ::lbl_55::
  L4_2 = {}
  L5_2 = nil
  L6_2 = pairs
  L7_2 = A2_2.challenges_cups
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L9_1.challenges
    L11_2 = L11_2.by_id
    L12_2 = L10_2.challenge_id
    L11_2 = L11_2[L12_2]
    if L11_2 then
      L5_2 = L11_2.season_id
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L4_2
      L14_2 = {}
      L15_2 = L10_2.league
      L14_2.league = L15_2
      L15_2 = L10_2.place
      L14_2.place = L15_2
      L14_2.cups = L10_2
      L14_2.type = "challenge"
      L15_2 = L11_2.task_id
      L14_2.task_id = L15_2
      L12_2(L13_2, L14_2)
    end
  end
  L6_2 = A2_2.tournament_cups
  if L6_2 then
    L6_2 = next
    L7_2 = A2_2.tournament_cups
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = 0
      
      function L7_2(A0_3, A1_3, A2_3)
        local L3_3, L4_3, L5_3, L6_3, L7_3
        L3_3 = table
        L3_3 = L3_3.insert
        L4_3 = A0_3
        L5_3 = 1
        L6_3 = {}
        L7_3 = A1_3.place
        L6_3.place = L7_3
        L6_3.cups = A1_3
        L7_3 = A1_3.season_id
        L6_3.season_id = L7_3
        L7_3 = A1_3.league
        L6_3.league = L7_3
        L6_3.type = "tournament"
        L7_3 = A2_3.reskin
        L6_3.reskin = L7_3
        L3_3(L4_3, L5_3, L6_3)
      end
      
      L8_2 = {}
      L9_2 = pairs
      L10_2 = A2_2.tournament_cups
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = L9_1.tournament_seasons
        L14_2 = L14_2.by_id
        L15_2 = L13_2.season_id
        L14_2 = L14_2[L15_2]
        if L14_2 then
          L15_2 = L14_2.global_season_id
          if L5_2 == nil then
            L16_2 = L8_2[L15_2]
            if L16_2 == nil then
              L16_2 = {}
              L8_2[L15_2] = L16_2
            end
            if L6_2 < L15_2 then
              L6_2 = L15_2
            end
            L16_2 = L7_2
            L17_2 = L8_2[L15_2]
            L18_2 = L13_2
            L19_2 = L14_2
            L16_2(L17_2, L18_2, L19_2)
          elseif L5_2 == L15_2 then
            L16_2 = L7_2
            L17_2 = L4_2
            L18_2 = L13_2
            L19_2 = L14_2
            L16_2(L17_2, L18_2, L19_2)
          end
        end
      end
      if L5_2 == nil then
        L4_2 = L8_2[L6_2]
      end
    end
  end
  L6_2 = A2_2.bastion_cups
  if L6_2 then
    L6_2 = next
    L7_2 = A2_2.bastion_cups
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = 0
      
      function L7_2(A0_3, A1_3, A2_3)
        local L3_3, L4_3, L5_3, L6_3, L7_3
        L3_3 = table
        L3_3 = L3_3.insert
        L4_3 = A0_3
        L5_3 = 1
        L6_3 = {}
        L7_3 = A1_3.place
        L6_3.place = L7_3
        L6_3.cups = A1_3
        L7_3 = A1_3.season_id
        L6_3.season_id = L7_3
        L7_3 = A1_3.league
        L6_3.league = L7_3
        L6_3.type = "bastion"
        L7_3 = A2_3.reskin
        L6_3.reskin = L7_3
        L3_3(L4_3, L5_3, L6_3)
      end
      
      L8_2 = {}
      L9_2 = pairs
      L10_2 = A2_2.bastion_cups
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = L9_1.bastion_seasons
        L14_2 = L14_2.by_id
        L15_2 = L13_2.season_id
        L14_2 = L14_2[L15_2]
        if L14_2 then
          L15_2 = L14_2.global_season_id
          if L5_2 == nil then
            L16_2 = L8_2[L15_2]
            if L16_2 == nil then
              L16_2 = {}
              L8_2[L15_2] = L16_2
            end
            if L6_2 < L15_2 then
              L6_2 = L15_2
            end
            L16_2 = L7_2
            L17_2 = L8_2[L15_2]
            L18_2 = L13_2
            L19_2 = L14_2
            L16_2(L17_2, L18_2, L19_2)
          elseif L5_2 == L15_2 then
            L16_2 = L7_2
            L17_2 = L4_2
            L18_2 = L13_2
            L19_2 = L14_2
            L16_2(L17_2, L18_2, L19_2)
          end
        end
      end
      if L5_2 == nil then
        L4_2 = L8_2[L6_2]
      end
    end
  end
  L6_2 = A2_2.hero_event_cups
  if L6_2 then
    L6_2 = next
    L7_2 = A2_2.hero_event_cups
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = 0
      
      function L7_2(A0_3, A1_3, A2_3)
        local L3_3, L4_3, L5_3, L6_3, L7_3
        L3_3 = table
        L3_3 = L3_3.insert
        L4_3 = A0_3
        L5_3 = 1
        L6_3 = {}
        L7_3 = A1_3.place
        L6_3.place = L7_3
        L6_3.cups = A1_3
        L7_3 = A1_3.season_id
        L6_3.season_id = L7_3
        L7_3 = A1_3.group_league
        if not L7_3 then
          L7_3 = A1_3.league
        end
        L6_3.league = L7_3
        L6_3.type = "hero_event"
        L7_3 = A2_3.reskin
        L6_3.reskin = L7_3
        L3_3(L4_3, L5_3, L6_3)
      end
      
      L8_2 = {}
      L9_2 = pairs
      L10_2 = A2_2.hero_event_cups
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = L9_1.hero_event_seasons
        L14_2 = L14_2.by_id
        L15_2 = L13_2.season_id
        L14_2 = L14_2[L15_2]
        if L14_2 then
          L15_2 = L9_1.hero_event_leagues
          L15_2 = L15_2.by_id
          L16_2 = L13_2.league
          L15_2 = L15_2[L16_2]
          if L15_2 then
            L16_2 = L15_2.league
            L13_2.group_league = L16_2
          end
          L16_2 = L14_2.global_season_id
          if L5_2 == nil then
            L17_2 = L8_2[L16_2]
            if L17_2 == nil then
              L17_2 = {}
              L8_2[L16_2] = L17_2
            end
            if L6_2 < L16_2 then
              L6_2 = L16_2
            end
            L17_2 = L7_2
            L18_2 = L8_2[L16_2]
            L19_2 = L13_2
            L20_2 = L14_2
            L17_2(L18_2, L19_2, L20_2)
          elseif L5_2 == L16_2 then
            L17_2 = L7_2
            L18_2 = L4_2
            L19_2 = L13_2
            L20_2 = L14_2
            L17_2(L18_2, L19_2, L20_2)
          end
        end
      end
      if L5_2 == nil then
        L4_2 = L8_2[L6_2]
      end
    end
  end
  L6_2 = A2_2.depths_chaos_cups
  if L6_2 then
    L6_2 = next
    L7_2 = A2_2.depths_chaos_cups
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = 0
      
      function L7_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3, L5_3, L6_3
        L2_3 = table
        L2_3 = L2_3.insert
        L3_3 = A0_3
        L4_3 = 1
        L5_3 = {}
        L6_3 = A1_3.place
        L5_3.place = L6_3
        L5_3.cups = A1_3
        L6_3 = A1_3.season_id
        L5_3.season_id = L6_3
        L6_3 = A1_3.group_league
        if not L6_3 then
          L6_3 = A1_3.league
        end
        L5_3.league = L6_3
        L5_3.type = "depths_chaos"
        L6_3 = A1_3.reskin
        if not L6_3 then
          L6_3 = "common"
        end
        L5_3.reskin = L6_3
        L2_3(L3_3, L4_3, L5_3)
      end
      
      L8_2 = {}
      L9_2 = pairs
      L10_2 = A2_2.depths_chaos_cups
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = L9_1.depths_chaos_leagues
        L14_2 = L14_2.by_id
        L15_2 = L13_2.league
        L14_2 = L14_2[L15_2]
        if L14_2 then
          L15_2 = L14_2.league
          L13_2.group_league = L15_2
        end
        L15_2 = L13_2.global_season_id
        if not L15_2 then
          L15_2 = 8
        end
        if L5_2 == nil then
          L16_2 = L8_2[L15_2]
          if L16_2 == nil then
            L16_2 = {}
            L8_2[L15_2] = L16_2
          end
          if L6_2 < L15_2 then
            L6_2 = L15_2
          end
          L16_2 = L7_2
          L17_2 = L8_2[L15_2]
          L18_2 = L13_2
          L16_2(L17_2, L18_2)
        elseif L5_2 == L15_2 then
          L16_2 = L7_2
          L17_2 = L4_2
          L18_2 = L13_2
          L16_2(L17_2, L18_2)
        end
      end
      if L5_2 == nil then
        L4_2 = L8_2[L6_2]
      end
    end
  end
  L6_2 = A2_2.titans_arena_cups
  if L6_2 then
    L6_2 = A2_2.titans_arena_cups
    L6_2 = L6_2[1]
    if L6_2 then
      L6_2 = 0
      
      function L7_2(A0_3, A1_3, A2_3)
        local L3_3, L4_3, L5_3, L6_3, L7_3
        L3_3 = table
        L3_3 = L3_3.insert
        L4_3 = A0_3
        L5_3 = 1
        L6_3 = {}
        L7_3 = A1_3.place
        L6_3.place = L7_3
        L6_3.cups = A1_3
        L7_3 = A1_3.season_id
        L6_3.season_id = L7_3
        L6_3.type = "titans_arena"
        L3_3(L4_3, L5_3, L6_3)
      end
      
      L8_2 = {}
      L9_2 = pairs
      L10_2 = A2_2.titans_arena_cups
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = L9_1.titans_arena_seasons
        L14_2 = L14_2.by_id
        L15_2 = L13_2.season_id
        L14_2 = L14_2[L15_2]
        if L14_2 then
          L15_2 = L14_2.global_season_id
          if L5_2 == nil then
            L16_2 = L8_2[L15_2]
            if L16_2 == nil then
              L16_2 = {}
              L8_2[L15_2] = L16_2
            end
            if L6_2 < L15_2 then
              L6_2 = L15_2
            end
            L16_2 = L7_2
            L17_2 = L8_2[L15_2]
            L18_2 = L13_2
            L19_2 = L14_2
            L16_2(L17_2, L18_2, L19_2)
          elseif L5_2 == L15_2 then
            L16_2 = L7_2
            L17_2 = L4_2
            L18_2 = L13_2
            L19_2 = L14_2
            L16_2(L17_2, L18_2, L19_2)
          end
        end
      end
      if L5_2 == nil then
        L4_2 = L8_2[L6_2]
      end
    end
  end
  L6_2 = L8_1.merge_same_cups_array
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L4_2 = L6_2
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L12_1
    if L9_2 <= L11_2 then
      L11_2 = L9_2 - 1
      L12_2 = L3_2.size
      L12_2 = L12_2.width
      L12_2 = L12_2 - 24
      L12_2 = L12_2 / 3
      L12_2 = L12_2 + 6
      L11_2 = L11_2 * L12_2
      L11_2 = 6 + L11_2
      L12_2 = {}
      L13_2 = {}
      L14_2 = L11_2
      L15_2 = 3
      L13_2[1] = L14_2
      L13_2[2] = L15_2
      L12_2.pos = L13_2
      L13_2 = {}
      L14_2 = 22
      L15_2 = 24
      L13_2[1] = L14_2
      L13_2[2] = L15_2
      L12_2.size = L13_2
      L12_2.cup = L10_2
      L12_2.skin = "nx_challenge_top_cup_league"
      L12_2.text_size = "nx_label_h4"
      L12_2.small_icon = true
      L13_2 = L8_1.create_cup_widget
      L14_2 = L3_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L3_2.visible = true
end

L11_1.fill_cups = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "self_selected_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L5_1.setup_top_element_bg
  L6_2 = L4_2
  L7_2 = A2_2.uid
  L8_2 = L3_1.instance
  L8_2 = L8_2.user_id
  L7_2 = L7_2 == L8_2
  L5_2(L6_2, L7_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "cell"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findSkinWidget
  L8_2 = "cell_bg"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.findSkinWidget
  L9_2 = "highligt"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.findWidget
  L10_2 = "index"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L5_2
  L9_2 = L5_2.findWidget
  L11_2 = "user_name"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L6_1.fill_player_cell
  L12_2 = L5_2
  L11_2 = L5_2.findWidget
  L13_2 = "player_icon"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = {}
  L13_2 = A2_2.v
  L12_2.vip = L13_2
  L13_2 = A2_2.lvl
  L12_2.level = L13_2
  L13_2 = A2_2.a
  L12_2.avatar = L13_2
  L13_2 = A2_2.uid
  L12_2.uid = L13_2
  L10_2(L11_2, L12_2)
  L11_2 = L5_2
  L10_2 = L5_2.findWidget
  L12_2 = "guild_name"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L5_2
  L11_2 = L5_2.findWidget
  L13_2 = "user_rating"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L5_2
  L13_2 = tonumber
  L14_2 = A2_2.p
  L13_2 = L13_2(L14_2)
  L14_2 = A0_2.self_index
  L14_2 = L14_2 - 1
  L14_2 = A3_2 == L14_2
  L6_2.selected = L14_2
  if not L14_2 then
    L7_2.visible = false
  end
  L15_2 = L4_1.int_to_string
  L16_2 = L13_2
  L15_2 = L15_2(L16_2)
  L8_2.caption = L15_2
  L15_2 = L5_1.get_name_or_banned_name
  L16_2 = A2_2.n
  L17_2 = A2_2.uid
  L18_2 = L3_1.instance
  L18_2 = L18_2.user_id
  L17_2 = L17_2 == L18_2
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L5_1.name_shrinker
  L17_2 = L9_2
  L18_2 = L15_2
  L16_2 = L16_2(L17_2, L18_2)
  L9_2.caption = L16_2
  L17_2 = A0_2
  L16_2 = A0_2.fill_rating
  L18_2 = L5_2
  L19_2 = A2_2
  L16_2(L17_2, L18_2, L19_2)
  L16_2 = nil
  L17_2 = A2_2.i
  if L17_2 then
    L17_2 = A2_2.i
    if 0 < L17_2 then
      if L14_2 then
        L17_2 = L3_1.instance
        L18_2 = L17_2
        L17_2 = L17_2.get_guild_name
        L17_2 = L17_2(L18_2)
        L16_2 = L17_2
      else
        L17_2 = A0_2.top_data
        L17_2 = L17_2.squads
        L18_2 = tostring
        L19_2 = A2_2.i
        L18_2 = L18_2(L19_2)
        L17_2 = L17_2[L18_2]
        L16_2 = L17_2.n
        if L16_2 then
          L17_2 = L5_1.get_guild_name_or_banned_name
          L18_2 = L16_2
          L19_2 = L3_1.instance
          L19_2 = L19_2.guild
          L20_2 = L19_2
          L19_2 = L19_2.is_my_guild
          L21_2 = A2_2.i
          L19_2, L20_2, L21_2 = L19_2(L20_2, L21_2)
          L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
          L16_2 = L17_2
        end
      end
    end
  end
  L17_2 = L6_1.setup_guild_name
  L18_2 = L10_2
  L19_2 = L16_2
  L17_2(L18_2, L19_2)
  L17_2 = L4_1.int_to_string
  L18_2 = A2_2.f
  L17_2 = L17_2(L18_2)
  L18_2 = "#ffffff"
  L19_2 = TRSTR
  L19_2 = L19_2.icon_sword
  L17_2 = L17_2 .. L18_2 .. L19_2
  L11_2.caption = L17_2
  L18_2 = A0_2
  L17_2 = A0_2.fill_cups
  L19_2 = L5_2
  L20_2 = A2_2
  L17_2(L18_2, L19_2, L20_2)
  L18_2 = L12_2
  L17_2 = L12_2.updateChilds
  L17_2(L18_2)
end

L11_1.fill_element_layout = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L2_1.load_and_show
  L3_2 = A1_2.uid
  L2_2(L3_2)
end

L11_1.on_element_click = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.self_index
  if L1_2 then
    L1_2 = A0_2.self_index
    if 0 < L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.animate_self_find
      L1_2(L2_2)
  end
  else
    L1_2 = A0_2.window
    L2_2 = L1_2
    L1_2 = L1_2.show_error_msg
    L3_2 = TRSTR
    L3_2 = L3_2["top.you_isnt_in_top"]
    L1_2(L2_2, L3_2)
  end
end

L11_1.on_find_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.top_type
  if L2_2 == A1_2 then
    L2_2 = A0_2.top_data
    if L2_2 then
      goto lbl_32
    end
  end
  A0_2.top_type = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  if A1_2 == "global" then
    L2_2 = "btn_global_top"
    if L2_2 then
      goto lbl_16
    end
  end
  L2_2 = "btn_local_top"
  ::lbl_16::
  if A1_2 == "global" then
    L3_2 = "btn_local_top"
    if L3_2 then
      goto lbl_22
    end
  end
  L3_2 = "btn_global_top"
  ::lbl_22::
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.stateSelected = false
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.stateSelected = true
  ::lbl_32::
end

L11_1.set_top = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.set_top
  L3_2 = "global"
  L1_2(L2_2, L3_2)
end

L11_1.on_btn_global_top_MouseButtonClick = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.set_top
  L3_2 = "local"
  L1_2(L2_2, L3_2)
end

L11_1.on_btn_local_top_MouseButtonClick = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.trophy_road
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "trophy_road_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "scroll_w"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "user_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.position
  L6_2 = L6_2.top
  L7_2 = L5_2.size
  L7_2 = L7_2.height
  L6_2 = L6_2 + L7_2
  L8_2 = L1_2
  L7_2 = L1_2.need_show_next_info
  L9_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L3_2.visible = true
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = L5_2.position
    L8_2 = L8_2.left
    L9_2 = L6_2 + 2
    L7_2 = L7_2(L8_2, L9_2)
    L3_2.position = L7_2
    L7_2 = L6_2 + 2
    L8_2 = L3_2.size
    L8_2 = L8_2.height
    L7_2 = L7_2 + L8_2
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = L4_2.position
    L9_2 = L9_2.left
    L10_2 = L7_2 + 2
    L8_2 = L8_2(L9_2, L10_2)
    L4_2.position = L8_2
    L8_2 = MyGUI
    L8_2 = L8_2.IntSize
    L9_2 = L4_2.size
    L9_2 = L9_2.width
    L10_2 = 166
    L8_2 = L8_2(L9_2, L10_2)
    L4_2.size = L8_2
    L9_2 = L1_2
    L8_2 = L1_2.get_id
    L8_2 = L8_2(L9_2)
    L9_2 = L9_1.trophy_road_seasons
    L9_2 = L9_2.by_id
    L10_2 = L8_2 + 1
    L9_2 = L9_2[L10_2]
    L10_2 = L9_2.from
    L10_2 = L10_2 - 1
    L12_2 = L3_2
    L11_2 = L3_2.findWidget
    L13_2 = "season_finish"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = TRSTR
    L12_2 = L12_2["trophy_road.top.timer_text"]
    L13_2 = " #5cc6ff"
    L14_2 = L10_1.timediff_tostring
    L15_2 = L10_2 - L2_2
    L14_2 = L14_2(L15_2)
    L12_2 = L12_2 .. L13_2 .. L14_2
    L11_2.caption = L12_2
    L11_2 = L3_1.instance
    L11_2 = L11_2.model
    L11_2 = L11_2.user
    L11_2 = L11_2.pvp_arena
    L11_2 = L11_2.rating
    L13_2 = L1_2
    L12_2 = L1_2.need_rating_decrease
    L12_2 = L12_2(L13_2)
    if L12_2 then
      L12_2 = L3_1.instance
      L12_2 = L12_2.model
      L12_2 = L12_2.trophy_road
      L13_2 = L12_2
      L12_2 = L12_2.calc_new_arena_raiting
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      L11_2 = L12_2
    end
    L13_2 = L3_2
    L12_2 = L3_2.findWidget
    L14_2 = "season_rating"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = TRSTR
    L13_2 = L13_2["trophy_road.top.next_season_rating.text"]
    L14_2 = " #5cc6ff"
    L15_2 = L11_2
    L16_2 = "#ffffff"
    L17_2 = TRSTR
    L17_2 = L17_2.icon_sword
    L13_2 = L13_2 .. L14_2 .. L15_2 .. L16_2 .. L17_2
    L12_2.caption = L13_2
  else
    L3_2.visible = false
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = L4_2.position
    L8_2 = L8_2.left
    L9_2 = L6_2 + 2
    L7_2 = L7_2(L8_2, L9_2)
    L4_2.position = L7_2
    L7_2 = MyGUI
    L7_2 = L7_2.IntSize
    L8_2 = L4_2.size
    L8_2 = L8_2.width
    L9_2 = 192
    L7_2 = L7_2(L8_2, L9_2)
    L4_2.size = L7_2
  end
end

L11_1.resize_tab = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = require
  L3_2 = "ui.notification_popup"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L2_2
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.popup = L3_2
  end
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L3_2 = L3_2.rating
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.trophy_road
  L7_2 = L5_2
  L6_2 = L5_2.need_rating_decrease
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L6_2 = L3_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.trophy_road
    L7_2 = L6_2
    L6_2 = L6_2.calc_new_arena_raiting
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2 = L6_2
  end
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["trophy_road.top.next_season_info"]
  L7_2.rating = L3_2
  L7_2.arena = L4_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.popup
  L8_2 = L7_2
  L7_2 = L7_2.show_on_widget
  L9_2 = A1_2
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
end

L11_1.on_trophy_road_info_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 <= 0 then
    A0_2.time = 1
    L2_2 = A0_2.update_timer
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_timer
      L2_2(L3_2)
    end
  end
end

L11_1.update = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.name
  if L1_2 ~= "player" then
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "trophy_road_panel"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.trophy_road
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.need_show_next_info
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.get_id
    L4_2 = L4_2(L5_2)
    L5_2 = L9_1.trophy_road_seasons
    L5_2 = L5_2.by_id
    L6_2 = L4_2 + 1
    L5_2 = L5_2[L6_2]
    L6_2 = L5_2.from
    L6_2 = L6_2 - 1
    L8_2 = L1_2
    L7_2 = L1_2.findWidget
    L9_2 = "season_finish"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = TRSTR
    L8_2 = L8_2["trophy_road.top.timer_text"]
    L9_2 = " #5cc6ff"
    L10_2 = L10_1.timediff_tostring
    L11_2 = L6_2 - L3_2
    L10_2 = L10_2(L11_2)
    L8_2 = L8_2 .. L9_2 .. L10_2
    L7_2.caption = L8_2
  else
    L5_2 = A0_2
    L4_2 = A0_2.resize_tab
    L4_2(L5_2)
  end
end

L11_1.update_timer = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L11_1.on_window_close = L13_1
return L11_1

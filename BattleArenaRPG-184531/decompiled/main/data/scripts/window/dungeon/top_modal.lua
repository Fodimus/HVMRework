local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.busy_indicator"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.player_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.top.player_tab"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = require
L11_1 = "ui.modal_base"
L10_1, L11_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1)
L9_1.name = "dungeon_top_wnd"
L10_1 = L6_1.on_data_loaded
L9_1.on_data_loaded = L10_1
L10_1 = L6_1.setup_list
L9_1.setup_list = L10_1
L10_1 = L6_1.on_element_click
L9_1.on_element_click = L10_1
L10_1 = L6_1.animate_self_find
L9_1.animate_self_find = L10_1
L10_1 = L6_1.create_bottom_views
L9_1.create_bottom_views = L10_1
L10_1 = L6_1.fill_rating
L9_1.fill_rating = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/dungeon/top_window.layout"
  A0_2.element_layout = "ui/top/player_cell.layout"
  L1_2 = {}
  A0_2._bottom_players = L1_2
  A0_2.self_index = -1
  L1_2 = {}
  A0_2.elements = L1_2
  L1_2 = {}
  A0_2.animated_elements = L1_2
  A0_2.self_place = "-"
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "_Main"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["dungeon.top.caption"]
  L1_2.caption = L2_2
  L1_2 = L1_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.busy = L1_2
  L1_2 = L4_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_header
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "own_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = L5_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_vip_level
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.fill_player_cell
  L5_2 = L1_2
  L6_2 = {}
  L6_2.vip = L3_2
  L6_2.level = L2_2
  L7_2 = L5_1.instance
  L7_2 = L7_2.avatar
  L6_2.avatar = L7_2
  L7_2 = L5_1.instance
  L7_2 = L7_2.user_id
  L6_2.uid = L7_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "own_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L5_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.get_user_name
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = L3_1.setup_guild_name
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "own_guild_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.get_guild_name
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = A0_2.self_index
  if L4_2 ~= -1 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "own_place"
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
    L6_2 = "own_place"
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
end

L9_1.setup_header = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.load_data
    L0_3 = L0_3(L1_3)
    L1_3 = A0_2.busy
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    if not L0_3 then
      L1_3 = TRSTR
      L1_3 = L1_3["top.load_error.player"]
      L2_3 = L7_1.show
      L3_3 = {}
      L3_3.text = L1_3
      L2_3(L3_3)
    else
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.setup_list
      L1_3(L2_3)
      L1_3 = A0_2.root
      L2_3 = L1_3
      L1_3 = L1_3.findWidget
      L3_3 = "scroll_w"
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L3_3 = L1_3
        L2_3 = L1_3.updateData
        L2_3(L3_3)
      end
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.on_data_loaded
      L2_3(L3_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L9_1.fill_data = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.dungeon
  L3_2 = L1_2
  L2_2 = L1_2.get_level
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.get_dungeons_top
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "not res in get_dungeon_top "
    L7_2 = L4_2.code
    L5_2(L6_2, L7_2)
    L5_2 = nil
    return L5_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.parse_data
  L7_2 = L3_2
  return L5_2(L6_2, L7_2)
end

L9_1.load_data = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if not A1_2 then
    return
  end
  L2_2 = 0
  L3_2 = {}
  A0_2.elements = L3_2
  A0_2.top_data = A1_2
  L3_2 = ipairs
  L4_2 = A1_2.top100
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L2_2 = L2_2 + 1
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.elements
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = A1_2.top_excerpt
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A1_2.top_excerpt
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L2_2 = L2_2 + 1
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.elements
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  A0_2.self_index = -1
  A0_2.self_place = "-"
  L3_2 = nil
  L4_2 = nil
  L5_2 = ipairs
  L6_2 = A0_2.elements
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if not L3_2 then
      L10_2 = tonumber
      L11_2 = L9_2.p
      L10_2 = L10_2(L11_2)
      if L4_2 then
        L11_2 = L10_2 - L4_2
        if 1 < L11_2 then
          L3_2 = L8_2
        end
      end
      L4_2 = L10_2
    end
    L10_2 = L9_2.uid
    L11_2 = L5_1.instance
    L11_2 = L11_2.user_id
    if L10_2 == L11_2 then
      A0_2.self_index = L8_2
      L10_2 = tostring
      L11_2 = L9_2.p
      L10_2 = L10_2(L11_2)
      if not L10_2 then
        L10_2 = A0_2.self_place
      end
      A0_2.self_place = L10_2
      break
    end
  end
  if L3_2 then
    L5_2 = A0_2._bottom_players
    L6_2 = {}
    L5_2.elements = L6_2
    L5_2 = A0_2.elements
    L5_2 = #L5_2
    L6_2 = L3_2
    L7_2 = L5_2
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2._bottom_players
      L11_2 = L11_2.elements
      L12_2 = A0_2.elements
      L12_2 = L12_2[L9_2]
      L10_2(L11_2, L12_2)
      L10_2 = A0_2.elements
      L10_2[L9_2] = nil
    end
  else
    L5_2 = A0_2._bottom_players
    L5_2.elements = nil
  end
  L5_2 = true
  return L5_2
end

L9_1.parse_data = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "self_selected_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.setup_top_element_bg
  L6_2 = L4_2
  L7_2 = A2_2.uid
  L8_2 = L5_1.instance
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
  L10_2 = L3_1.fill_player_cell
  L12_2 = L5_2
  L11_2 = L5_2.findWidget
  L13_2 = "player_icon"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = {}
  L13_2 = A2_2.v
  L12_2.vip = L13_2
  L13_2 = A2_2.level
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
  L13_2 = L5_2
  L12_2 = L5_2.findWidget
  L14_2 = "user_rating_caption"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = TRSTR
  L13_2 = L13_2["hero_info.level"]
  L12_2.caption = L13_2
  L13_2 = L5_2
  L14_2 = tonumber
  L15_2 = A2_2.p
  L14_2 = L14_2(L15_2)
  L15_2 = A0_2.self_index
  L15_2 = L15_2 - 1
  L15_2 = A3_2 == L15_2
  L6_2.selected = L15_2
  if not L15_2 then
    L7_2.visible = false
  end
  L16_2 = L8_1.int_to_string
  L17_2 = L14_2
  L16_2 = L16_2(L17_2)
  L8_2.caption = L16_2
  L16_2 = L2_1.get_name_or_banned_name
  L17_2 = A2_2.n
  L18_2 = A2_2.uid
  L19_2 = L5_1.instance
  L19_2 = L19_2.user_id
  L18_2 = L18_2 == L19_2
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = L2_1.name_shrinker
  L18_2 = L9_2
  L19_2 = L16_2
  L17_2 = L17_2(L18_2, L19_2)
  L9_2.caption = L17_2
  L17_2 = nil
  L18_2 = A2_2.i
  if L18_2 then
    L18_2 = A2_2.i
    if 0 < L18_2 then
      if L15_2 then
        L18_2 = L5_1.instance
        L19_2 = L18_2
        L18_2 = L18_2.get_guild_name
        L18_2 = L18_2(L19_2)
        L17_2 = L18_2
      else
        L18_2 = A0_2.top_data
        L18_2 = L18_2.squads
        L19_2 = tostring
        L20_2 = A2_2.i
        L19_2 = L19_2(L20_2)
        L18_2 = L18_2[L19_2]
        L17_2 = L18_2.n
        L18_2 = L2_1.get_guild_name_or_banned_name
        L19_2 = L17_2
        L20_2 = L5_1.instance
        L20_2 = L20_2.guild
        L21_2 = L20_2
        L20_2 = L20_2.is_my_guild
        L22_2 = A2_2.i
        L20_2, L21_2, L22_2 = L20_2(L21_2, L22_2)
        L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
        L17_2 = L18_2
      end
    end
  end
  L18_2 = L3_1.setup_guild_name
  L19_2 = L10_2
  L20_2 = L17_2
  L18_2(L19_2, L20_2)
  L18_2 = L8_1.int_to_string
  L19_2 = A2_2.d
  L18_2 = L18_2(L19_2)
  L11_2.caption = L18_2
  L19_2 = L13_2
  L18_2 = L13_2.updateChilds
  L18_2(L19_2)
end

L9_1.fill_element_layout = L10_1

function L10_1(A0_2, ...)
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
    L1_2 = TRSTR
    L1_2 = L1_2["top.you_isnt_in_top"]
    L2_2 = L7_1.show
    L3_2 = {}
    L3_2.text = L1_2
    L2_2(L3_2)
  end
end

L9_1.on_find_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L10_1
return L9_1

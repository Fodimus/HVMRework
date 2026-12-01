local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.time"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.modal_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.season_battle.reward_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.challenge.all_rewards_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.top.player_tab"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.player_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.string"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.rewards_fill"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.rewards_info_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.busy_indicator"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.anim.highlighter"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "model.defs"
L16_1 = L16_1(L17_1)
L17_1 = L0_1.class
L18_1 = L3_1
L17_1 = L17_1(L18_1)
L17_1.name = "titans_arena_top_modal"
L18_1 = L9_1.setup_list
L17_1.setup_list = L18_1
L18_1 = L9_1.create_bottom_views
L17_1.create_bottom_views = L18_1
L18_1 = L9_1.on_element_click
L17_1.on_element_click = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.season_id = A1_2
  A0_2.layout = "ui/titans/top_modal.layout"
  A0_2.element_layout = "ui/titans/top_player_cell.layout"
  A0_2.self_index = -1
  L2_2 = {}
  A0_2.elements = L2_2
  L2_2 = {}
  A0_2.animated_elements = L2_2
  A0_2.animate_phase = 0
  L2_2 = {}
  A0_2._bottom_players = L2_2
  A0_2.time = 0
end

L17_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = MyGUI
  L1_2 = L1_2.LayoutManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L4_1
  L4_2 = L1_2
  L3_2 = L1_2.loadLayout
  L5_2 = "ui/season_battle/titled_popup.layout"
  L6_2 = ""
  L7_2 = A0_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L4_2 = {}
  L4_2.resizable = true
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.battle_pass_popup = L2_2
  L2_2 = L7_1
  L3_2 = A0_2.root
  L4_2 = "titans_arena"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.sb_popup = L2_2
  L2_2 = L8_1
  L3_2 = A0_2.root
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.all_rewards_popup = L2_2
  L2_2 = L4_1
  L4_2 = L1_2
  L3_2 = L1_2.loadLayout
  L5_2 = "ui/season_battle/simple_popup.layout"
  L6_2 = ""
  L7_2 = A0_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L4_2 = {}
  L4_2.resizable = true
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.timer_popup = L2_2
  L2_2 = L14_1
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "busy"
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  A0_2.busy = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "user_league"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = 76
  L5_2 = 12
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.size = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "league_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = 230
  L6_2 = 0
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = 24
  L6_2 = 24
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  A0_2.self_index = -1
  A0_2.self_place = "-"
  L4_2 = L16_1.titans_arena_seasons
  L4_2 = L4_2.by_id
  L5_2 = A0_2.season_id
  L4_2 = L4_2[L5_2]
  A0_2.season_def = L4_2
  L4_2 = L1_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.titans_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L4_2 = L4_2(L5_2)
  A0_2.league = L4_2
  L4_2 = A0_2.season_id
  if L4_2 then
    L4_2 = A0_2.season_def
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.setup_header
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.fill_data
      L4_2(L5_2)
    end
  end
end

L17_1.on_show = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.elements
  if not L1_2 then
    L1_2 = {}
  end
  A0_2.elements = L1_2
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.load_data
    
    function L2_3()
      local L0_4, L1_4
      L0_4 = A0_2.closed
      return L0_4
    end
    
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = A0_2.busy
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    A0_2._loading_thread = nil
    if not L0_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_error_msg
      L3_3 = TRSTR
      L3_3 = L3_3["top.load_error.player"]
      L1_3(L2_3, L3_3)
    else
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
  
  L1_2 = L1_2(L2_2)
  A0_2._loading_thread = L1_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2._loading_thread
  L1_2(L2_2, L3_2)
end

L17_1.fill_data = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.titans_arena
  L2_2 = L1_2
  L1_2 = L1_2.get_season_top
  L3_2 = A0_2.season_id
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "not res in hero event top"
    L5_2 = L2_2.error
    L3_2(L4_2, L5_2)
    L3_2 = nil
    return L3_2
  end
  return L2_2
end

L17_1.get_top = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = nil
  if A2_2 then
    L4_2 = L1_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.get_guild_name
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
  else
    L4_2 = A1_2.squad_id
    if L4_2 then
      L4_2 = A1_2.squad_id
      if 0 < L4_2 then
        L4_2 = A1_2.squad_name
        L3_2 = L4_2 or L3_2
        if not L4_2 then
          L3_2 = ""
        end
      end
    end
  end
  L4_2 = {}
  L5_2 = A1_2.uid
  L4_2.uid = L5_2
  L5_2 = A1_2.level
  L4_2.lvl = L5_2
  L5_2 = A1_2.name
  L4_2.n = L5_2
  L5_2 = A1_2.place
  L4_2.p = L5_2
  L5_2 = A1_2.rating
  L4_2.s = L5_2
  L5_2 = A1_2.vip_level
  L4_2.v = L5_2
  L5_2 = A1_2.avatar
  L4_2.a = L5_2
  L4_2.i = L3_2
  return L4_2
end

L17_1.parse_data = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L1_2 = A0_2.get_top
  L1_2 = L1_2(L2_2)
  A0_2.top_data = L1_2
  L1_2 = A0_2.top_data
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.top_data
  L1_2 = L1_2.top100
  L2_2 = A0_2.top_data
  L2_2 = L2_2.top_excerpt
  L3_2 = {}
  A0_2.elements = L3_2
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.uid
    L9_2 = L1_1.instance
    L9_2 = L9_2.user_id
    L8_2 = L8_2 == L9_2
    L9_2 = A0_2.elements
    L11_2 = A0_2
    L10_2 = A0_2.parse_data
    L12_2 = L7_2
    L13_2 = L8_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L9_2[L6_2] = L10_2
    if L8_2 then
      A0_2.self_index = L6_2
    end
  end
  if L2_2 then
    L3_2 = L2_2[1]
    if L3_2 then
      L3_2 = #L1_2
      L4_2 = A0_2._bottom_players
      L5_2 = {}
      L4_2.elements = L5_2
      L4_2 = ipairs
      L5_2 = L2_2
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L8_2.uid
        L10_2 = L1_1.instance
        L10_2 = L10_2.user_id
        L9_2 = L9_2 == L10_2
        L10_2 = A0_2._bottom_players
        L10_2 = L10_2.elements
        L12_2 = A0_2
        L11_2 = A0_2.parse_data
        L13_2 = L8_2
        L14_2 = L9_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L10_2[L7_2] = L11_2
        if L9_2 then
          L10_2 = L7_2 + L3_2
          A0_2.self_index = L10_2
        end
      end
  end
  else
    L3_2 = A0_2._bottom_players
    L3_2.elements = nil
  end
  L3_2 = true
  return L3_2
end

L17_1.load_data = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "user_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_vip_level
  L3_2 = L3_2(L4_2)
  L4_2 = L10_1.fill_player_cell
  L5_2 = L1_2
  L6_2 = {}
  L6_2.vip = L3_2
  L6_2.level = L2_2
  L7_2 = L1_1.instance
  L7_2 = L7_2.avatar
  L6_2.avatar = L7_2
  L7_2 = L1_1.instance
  L7_2 = L7_2.user_id
  L6_2.uid = L7_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "user_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.get_user_name
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = L10_1.setup_guild_name
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "user_guild_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L1_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.get_guild_name
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "user_league"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "league_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A0_2.league
  if L6_2 then
    L4_2.visible = true
    L6_2 = TRSTR
    L7_2 = "challenge.league."
    L8_2 = A0_2.league
    L9_2 = ".name"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L6_2 = L6_2[L7_2]
    L4_2.caption = L6_2
    L6_2 = A0_2.league_icon
    if not L6_2 then
      L6_2 = L12_1.create_image_widget
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "user_panel"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = {}
      L9_2 = L5_2.size
      L9_2 = L9_2.width
      L8_2.w = L9_2
      L9_2 = L5_2.size
      L9_2 = L9_2.height
      L8_2.h = L9_2
      L6_2 = L6_2(L7_2, L8_2)
      A0_2.league_icon = L6_2
      L6_2 = A0_2.league_icon
      L7_2 = MyGUI
      L7_2 = L7_2.IntPoint
      L8_2 = L5_2.left
      L9_2 = L5_2.top
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.position = L7_2
    end
    L6_2 = A0_2.league_icon
    L6_2.visible = true
    L6_2 = "league_"
    L7_2 = A0_2.league
    L6_2 = L6_2 .. L7_2
    L7_2 = application
    L7_2 = L7_2.resources
    L8_2 = L7_2
    L7_2 = L7_2.GetDelayedImage
    L9_2 = "gamedata/art/titans_arena/leagues/"
    L10_2 = L6_2
    L11_2 = "_mini.nxi"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.league_icon
    L8_2.image = L7_2
    L8_2 = L4_2.textSize
    L8_2 = L8_2.width
    L9_2 = L4_2.width
    if L8_2 < L9_2 then
      L8_2 = A0_2.league_icon
      L9_2 = MyGUI
      L9_2 = L9_2.IntPoint
      L10_2 = L4_2.left
      L11_2 = L4_2.textSize
      L11_2 = L11_2.width
      L10_2 = L10_2 + L11_2
      L11_2 = A0_2.league_icon
      L11_2 = L11_2.top
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.position = L9_2
    end
  else
    L4_2.visible = false
    L6_2 = A0_2.league_icon
    if L6_2 then
      L6_2 = A0_2.league_icon
      L6_2.visible = false
    end
  end
end

L17_1.setup_header = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_header
  L1_2(L2_2)
end

L17_1.on_data_loaded = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = "-"
  L2_2 = A0_2.self_index
  if L2_2 ~= -1 then
    L2_2 = A0_2.elements
    L3_2 = A0_2.self_index
    L2_2 = L2_2[L3_2]
    if not L2_2 then
      L3_2 = assert
      L4_2 = A0_2._bottom_players
      L4_2 = L4_2.elements
      L3_2 = L3_2(L4_2)
      L4_2 = A0_2.self_index
      L5_2 = A0_2.elements
      L5_2 = #L5_2
      L4_2 = L4_2 - L5_2
      L2_2 = L3_2[L4_2]
    end
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "user_place"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = TRSTR
    L4_2 = L4_2["tournament.user_place_lable"]
    L5_2 = " "
    L6_2 = L2_2.p
    L4_2 = L4_2 .. L5_2 .. L6_2
    L3_2.caption = L4_2
    L3_2 = L11_1.int_to_string
    L4_2 = L2_2.s
    if not L4_2 then
      L4_2 = 0
    end
    L3_2 = L3_2(L4_2)
    L1_2 = L3_2
  else
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "user_place"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = TRSTR
    L3_2 = L3_2["tournament.user_place_lable"]
    L4_2 = " -"
    L3_2 = L3_2 .. L4_2
    L2_2.caption = L3_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "user_rating"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L3_2 = L3_2["eq_arena.rating_title"]
  L4_2 = " "
  L5_2 = L1_2
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "prev_season"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.get_active_season
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 - 1
  L4_2 = 0 < L3_2
  L2_2.stateSelected = L4_2
end

L17_1.update_header = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "cell"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "cell_bg"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findSkinWidget
  L8_2 = "highligt"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "index"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L4_2
  L8_2 = L4_2.findWidget
  L10_2 = "rating_panel"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.findWidget
  L11_2 = "user_rating"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L4_2
  L10_2 = L4_2.findWidget
  L12_2 = "reward_container"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L4_2
  L11_2 = L4_2.findWidget
  L13_2 = "info"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = L4_2
  L12_2 = L4_2.findWidget
  L14_2 = "user_rating_caption"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = A0_2
  L13_2 = A0_2.update_cell
  L15_2 = L4_2
  L16_2 = A2_2
  L13_2(L14_2, L15_2, L16_2)
  L13_2 = tonumber
  L14_2 = A2_2.p
  L13_2 = L13_2(L14_2)
  L14_2 = tonumber
  L15_2 = A2_2.s
  L14_2 = L14_2(L15_2)
  L14_2 = L14_2 ~= 0
  L15_2 = A0_2.self_index
  L15_2 = L15_2 - 1
  L15_2 = A3_2 == L15_2
  L5_2.selected = L15_2
  if not L15_2 then
    L6_2.visible = false
  end
  L17_2 = A0_2
  L16_2 = A0_2.get_rating_caption
  L16_2 = L16_2(L17_2)
  L12_2.caption = L16_2
  L16_2 = L0_1.iif
  L17_2 = L13_2 or L17_2
  if L13_2 then
    L17_2 = L14_2
  end
  L18_2 = A2_2.p
  L19_2 = "-"
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  L7_2.caption = L16_2
  L8_2.visible = true
  L11_2.visible = true
  L16_2 = L11_1.int_to_string
  L17_2 = A2_2.s
  if not L17_2 then
    L17_2 = 0
  end
  L16_2 = L16_2(L17_2)
  L9_2.caption = L16_2
  L17_2 = A0_2
  L16_2 = A0_2.get_rewards
  L18_2 = L13_2
  L16_2 = L16_2(L17_2, L18_2)
  if L16_2 and L14_2 then
    L18_2 = A0_2
    L17_2 = A0_2.fill_list_rewards
    L19_2 = L4_2
    L20_2 = L16_2
    L21_2 = L13_2
    L17_2(L18_2, L19_2, L20_2, L21_2)
  else
    L10_2.visible = false
  end
  L18_2 = L4_2
  L17_2 = L4_2.updateChilds
  L17_2(L18_2)
end

L17_1.fill_element_layout = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_season_rewards
  L4_2 = A0_2.season_id
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

L17_1.get_rewards = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["eq_arena.rating_title"]
  return L1_2
end

L17_1.get_rating_caption = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "self_selected_bg"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L5_1.setup_top_element_bg
  L5_2 = L3_2
  L6_2 = A2_2.uid
  L7_2 = L1_1.instance
  L7_2 = L7_2.user_id
  L6_2 = L6_2 == L7_2
  L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "user_name"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "guild_name"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "player_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.visible = true
  L5_2.visible = true
  L7_2 = L10_1.fill_player_cell
  L8_2 = L6_2
  L9_2 = {}
  L10_2 = A2_2.v
  L9_2.vip = L10_2
  L10_2 = A2_2.lvl
  L9_2.level = L10_2
  L10_2 = A2_2.a
  L9_2.avatar = L10_2
  L10_2 = A2_2.uid
  L9_2.uid = L10_2
  L7_2(L8_2, L9_2)
  L7_2 = L5_1.get_name_or_banned_name
  L8_2 = A2_2.n
  L9_2 = A2_2.uid
  L10_2 = L1_1.instance
  L10_2 = L10_2.user_id
  L9_2 = L9_2 == L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_1.name_shrinker
  L9_2 = L4_2
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  if not L8_2 then
    L8_2 = ""
  end
  L4_2.caption = L8_2
  L8_2 = nil
  L8_2 = A2_2.i
  L9_2 = L10_1.setup_guild_name
  L10_2 = L5_2
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
end

L17_1.update_cell = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.type
  if L1_2 == "delay_cup" then
    L1_2 = TRSTR
    L1_2 = L1_2["tournament.top.cup_popup"]
    return L1_2
  else
    L1_2 = L13_1.get_reward_info
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = L1_2.title
      if L2_2 then
        L2_2 = L1_2.description
        if L2_2 then
          L2_2 = L1_2.title
          L3_2 = "\n"
          L4_2 = L1_2.description
          L2_2 = L2_2 .. L3_2 .. L4_2
          return L2_2
        else
          L2_2 = L1_2.title
          return L2_2
        end
    end
    else
      L2_2 = TRSTR
      L3_2 = A0_2.type
      L2_2 = L2_2[L3_2]
      return L2_2
    end
  end
end

L19_1 = {}
L20_1 = L6_1.extra_reward_type
L20_1 = L20_1.pair_chest
L19_1[L20_1] = true

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "reward_container"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.destroyAllChilds
  L5_2(L6_2)
  L4_2.visible = true
  L5_2 = {}
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = A2_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.type
    L12_2 = L19_1[L12_2]
    if L12_2 then
      L12_2 = L11_2.type
      L13_2 = L6_1.extra_reward_type
      L13_2 = L13_2.pair_chest
      if L12_2 == L13_2 then
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L5_2
        L14_2 = {}
        L14_2.type = "quantums_chest"
        L14_2.string_type = "pair_chest"
        L15_2 = L11_2.id
        L14_2.chest_id = L15_2
        L15_2 = L11_2.id
        L14_2.id = L15_2
        L15_2 = L11_2.amount
        L14_2.count = L15_2
        L12_2(L13_2, L14_2)
      else
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L5_2
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
      end
    else
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L6_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = L6_2[1]
  if L7_2 then
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L5_2
    L9_2 = 1
    L10_2 = {}
    L10_2.type = "all_rewards"
    L10_2.rewards = L6_2
    L11_2 = A0_2.all_rewards_popup
    L10_2.popup = L11_2
    L7_2(L8_2, L9_2, L10_2)
  end
  if A3_2 and A3_2 <= 3 then
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L5_2
    L9_2 = {}
    L9_2.type = "delay_cup"
    L9_2.place = A3_2
    L9_2.league = nil
    L10_2 = {}
    L10_2.folder = "titans_arena/top"
    L9_2.event = L10_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = {}
  L8_2 = A0_2.timer_popup
  L7_2.popup = L8_2
  L8_2 = L18_1
  L7_2.get_popup_text = L8_2
  L8_2 = L12_1.fill_reawrds_with_cup
  L9_2 = L4_2
  L10_2 = L5_2
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
end

L17_1.fill_list_rewards = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  if L1_2 then
    L1_2 = A0_2.error_msg_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.all_rewards_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.timer_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L17_1.on_close = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.need_close
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
  end
  L2_2 = A0_2.time
  if 1 < L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_time
    L2_2(L3_2)
  end
end

L17_1.update = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.titans_arena
  L2_2 = L1_2
  L1_2 = L1_2.get_model
  return L1_2(L2_2)
end

L17_1.get_model = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.season_def
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "time_left"
  L2_2 = L2_2(L3_2, L4_2)
  if L1_2 then
    L3_2 = L1_2.to
    if L3_2 then
      goto lbl_13
    end
  end
  L2_2.caption = "---"
  do return end
  ::lbl_13::
  L3_2 = L1_1.instance
  L4_2 = L1_2.to
  L6_2 = L3_2
  L5_2 = L3_2.server_time
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 - L5_2
  if L4_2 < 0 then
    L4_2 = 0
    A0_2.need_close = true
  end
  L5_2 = L2_1.timediff_tostring
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L2_2.caption = L5_2
end

L17_1.update_time = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.error_msg_popup
  if not L2_2 then
    L2_2 = L4_1
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/common/notification_popup.layout"
    L6_2 = ""
    L7_2 = A0_2.root
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L2_2 = L2_2(L3_2)
    A0_2.error_msg_popup = L2_2
  end
  L2_2 = {}
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L3_2 = L3_2 / 2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L4_2 = L4_2 / 2
  L2_2.center = true
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = A0_2.error_msg_popup
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = L2_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
end

L17_1.show_error_msg = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.stateSelected
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["tournament.top_tab.first_season_popup"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_active_season
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 - 1
  if L3_2 <= 0 then
    L5_2 = A0_2
    L4_2 = A0_2.show_popup
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2["tournament.top_tab.first_season_popup"]
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = require
  L5_2 = "window.titans_arena.top_prev"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
end

L17_1.on_prev_season_MouseButtonClick = L20_1

function L20_1(A0_2, ...)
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
    L2_2 = A0_2
    L1_2 = A0_2.show_error_msg
    L3_2 = TRSTR
    L3_2 = L3_2["top.you_isnt_in_top"]
    L1_2(L2_2, L3_2)
  end
end

L17_1.on_find_MouseButtonClick = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.self_index
  if 0 < L1_2 then
    L1_2 = A0_2._bottom_players
    L1_2 = L1_2.scroll_wrapper
    if L1_2 then
      L1_2 = L15_1.animate_scroll_item
      L2_2 = A0_2
      L3_2 = A0_2._bottom_players
      L3_2 = L3_2.scroll_wrapper
      L4_2 = A0_2.self_index
      L1_2(L2_2, L3_2, L4_2)
    end
  end
end

L17_1.animate_self_find = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.timer_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L17_1.show_popup = L20_1
return L17_1

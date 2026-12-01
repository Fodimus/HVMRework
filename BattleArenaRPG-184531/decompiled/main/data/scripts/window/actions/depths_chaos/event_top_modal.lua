local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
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
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.guild_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_info_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.anim.highlighter"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.busy_indicator"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.challenge.all_rewards_popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.season_battle.reward_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.top.top_modal"
L14_1 = L14_1(L15_1)
L14_1 = L14_1.base_tab
L15_1 = L0_1.class
L16_1 = require
L17_1 = "ui.modal_base"
L16_1, L17_1 = L16_1(L17_1)
L15_1 = L15_1(L16_1, L17_1)
L15_1.name = "depths_chaos_event_top_modal"
L15_1.parent_visible = true
L16_1 = L14_1.setup_list
L15_1.setup_list = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/depths_chaos/event_top_window.layout"
  A0_2.element_layout = "ui/guild/festive_event/common_top_squad_cell.layout"
  L1_2 = L1_1.instance
  L1_2 = L1_2.guild
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_joined
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = L1_2.id
      if L2_2 then
        goto lbl_19
      end
    end
  end
  L2_2 = nil
  ::lbl_19::
  A0_2._guild_id = L2_2
  L2_2 = L1_1.instance
  L2_2 = L2_2.depths_chaos_event_controller
  A0_2._controller = L2_2
  A0_2.self_index = -1
  L2_2 = {}
  A0_2.elements = L2_2
  A0_2.time = 0
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.depths_chaos_event
  return L1_2
end

L15_1.get_model = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.instance
  L2_2 = A0_2._controller
  L3_2 = L2_2
  L2_2 = L2_2.load_info
  L2_2(L3_2)
  L2_2 = L1_2.model
  L2_2 = L2_2.depths_chaos_event
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.current_season
  end
  A0_2.season_def = L3_2
  L3_2 = A0_2.season_def
  if not L3_2 then
    return
  end
  L3_2 = A0_2.season_def
  L3_2 = L3_2.id
  A0_2.season_id = L3_2
  L3_2 = L1_2.model
  L3_2 = L3_2.depths_chaos_event
  L4_2 = L3_2
  L3_2 = L3_2.get_def
  L5_2 = A0_2.season_def
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._event_def = L3_2
  L3_2 = A0_2._event_def
  if not L3_2 then
    A0_2.season_def = nil
    return
  end
  L3_2 = A0_2.season_def
  L3_2 = L3_2.event_cup
  A0_2._event_cup = L3_2
end

L15_1.fill_season_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_season_data
  L1_2(L2_2)
  L1_2 = A0_2.season_def
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "title"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["depths_chaos_event.top_title"]
  L1_2.caption = L2_2
  L1_2 = L13_1
  L2_2 = A0_2.root
  L3_2 = "depths_chaos"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.sb_popup = L1_2
  L1_2 = L12_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.all_rewards_popup = L1_2
  L1_2 = L10_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/season_battle/simple_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.timer_popup = L1_2
  L1_2 = L11_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.busy = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_header
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_time
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L15_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._loading_thread
  if L1_2 then
    return
  end
  L1_2 = L1_1.instance
  L1_2 = L1_2.guild
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_joined
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = L1_2.id
      if L2_2 then
        goto lbl_17
      end
    end
  end
  L2_2 = nil
  ::lbl_17::
  A0_2._guild_id = L2_2
  L2_2 = A0_2._guild_id
  if not L2_2 then
    L2_2 = {}
    A0_2.elements = L2_2
    A0_2.self_index = -1
    A0_2.league = nil
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "scroll_w"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2
    L2_2 = L2_2.updateData
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.on_data_loaded
    L2_2(L3_2)
    return
  end
  L2_2 = Sandbox
  L2_2 = L2_2.LuaThread
  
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
    A0_2._loading_thread = nil
    if not L0_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_error_msg
      L3_3 = TRSTR
      L3_3 = L3_3["top.load_error.tournament_top_tab"]
      L1_3(L2_3, L3_3)
    else
      L1_3 = A0_2.root
      L2_3 = L1_3
      L1_3 = L1_3.findWidget
      L3_3 = "scroll_w"
      L1_3 = L1_3(L2_3, L3_3)
      L2_3 = L1_3
      L1_3 = L1_3.updateData
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_data_loaded
      L1_3(L2_3)
    end
  end
  
  L2_2 = L2_2(L3_2)
  A0_2._loading_thread = L2_2
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2._loading_thread
  L2_2(L3_2, L4_2)
end

L15_1.fill_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._controller
  L2_2 = L1_2
  L1_2 = L1_2.get_event_group
  L3_2 = A0_2.season_def
  L3_2 = L3_2.id
  return L1_2(L2_2, L3_2)
end

L15_1.get_top = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.get_top
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = {}
  A0_2.elements = L2_2
  A0_2.self_index = -1
  A0_2.league = nil
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.name
    if not L7_2 then
      L7_2 = ""
    end
    L6_2.name = L7_2
    L7_2 = tonumber
    L8_2 = L6_2.scores
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L7_2 = 0
    end
    L6_2.scores = L7_2
    L7_2 = tonumber
    L8_2 = L6_2.place
    L7_2 = L7_2(L8_2)
    L6_2.place = L7_2
    L7_2 = type
    L8_2 = L6_2.badge
    L7_2 = L7_2(L8_2)
    if L7_2 == "string" then
      L7_2 = json
      L7_2 = L7_2.decode
      L8_2 = L6_2.badge
      L7_2 = L7_2(L8_2)
      L6_2.badge = L7_2
    end
    L7_2 = L6_2.badge
    L8_2 = type
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    if L8_2 == "table" then
      L8_2 = L7_2.bg
      if L8_2 then
        goto lbl_56
      end
      L8_2 = L7_2.fg
      if L8_2 then
        goto lbl_56
      end
    end
    L8_2 = _G
    L8_2 = L8_2.default_guild_badge
    L6_2.badge = L8_2
    ::lbl_56::
    L8_2 = A0_2.elements
    L8_2[L5_2] = L6_2
    L8_2 = L6_2.id
    L9_2 = A0_2._guild_id
    if L8_2 == L9_2 then
      A0_2.self_index = L5_2
      L8_2 = L6_2.league
      if not L8_2 then
        L8_2 = A0_2.league
      end
      A0_2.league = L8_2
    end
    L8_2 = A0_2.league
    if not L8_2 then
      L8_2 = L6_2.league
    end
    A0_2.league = L8_2
  end
  L2_2 = A0_2._controller
  L3_2 = L2_2
  L2_2 = L2_2.set_league
  L4_2 = A0_2.league
  L2_2(L3_2, L4_2)
  L2_2 = true
  return L2_2
end

L15_1.load_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.guild
  L3_2 = A0_2.elements
  L4_2 = A0_2.self_index
  L3_2 = L3_2[L4_2]
  L4_2 = L2_2 or L4_2
  if L2_2 then
    L5_2 = L2_2
    L4_2 = L2_2.is_joined
    L4_2 = L4_2(L5_2)
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "user_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "user_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2 or L7_2
  if not L4_2 then
    L7_2 = false
  end
  L5_2.visible = L7_2
  L7_2 = L4_2 or L7_2
  if not L4_2 then
    L7_2 = false
  end
  L6_2.visible = L7_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "user_place"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2 or L8_2
  if not L4_2 then
    L8_2 = false
  end
  L7_2.visible = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "user_rating"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2 or L8_2
  if not L4_2 then
    L8_2 = false
  end
  L7_2.visible = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "find"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2 or L8_2
  if not L4_2 then
    L8_2 = false
  end
  L7_2.visible = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "alert"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = not L4_2
  L7_2.visible = L8_2
  if L4_2 then
    if L3_2 then
      L7_2 = L3_2.name
      if L7_2 then
        goto lbl_65
      end
    end
    L8_2 = L1_2
    L7_2 = L1_2.get_guild_name
    L7_2 = L7_2(L8_2)
    ::lbl_65::
    if not L7_2 or L7_2 == "" then
      L8_2 = TRSTR
      L7_2 = L8_2["guild.your_guild"]
    end
    L8_2 = L3_1.set_shrinked_name
    L9_2 = L5_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L8_2 = L4_1.setup_guild_icon
    L9_2 = L6_2
    L11_2 = L2_2
    L10_2 = L2_2.get_badge
    L10_2 = L10_2(L11_2)
    if not L10_2 then
      L10_2 = _G
      L10_2 = L10_2.default_guild_badge
    end
    L11_2 = false
    L12_2 = A0_2._guild_id
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
  L7_2 = A0_2.league
  if L7_2 then
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "league_icon"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = images
    L8_2 = L8_2.icons
    L8_2 = L8_2.challenge
    L9_2 = "league_"
    L10_2 = A0_2.league
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L7_2.image = L8_2
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "user_league"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = TRSTR
    L9_2 = "challenge.league."
    L10_2 = A0_2.league
    L11_2 = ".name"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L8_2 = L8_2[L9_2]
    L7_2.caption = L8_2
  end
end

L15_1.setup_header = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_header
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_header
  L1_2(L2_2)
end

L15_1.on_data_loaded = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = "-"
  L2_2 = "-"
  L3_2 = A0_2.self_index
  if L3_2 ~= -1 then
    L3_2 = A0_2.elements
    L4_2 = A0_2.self_index
    L3_2 = L3_2[L4_2]
    L4_2 = L3_2.place
    L1_2 = L4_2 or L1_2
    if not L4_2 then
      L1_2 = "-"
    end
    L4_2 = A0_2._controller
    L5_2 = L4_2
    L4_2 = L4_2.get_progress
    L6_2 = L3_2.scores
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = L4_2.level
      if L5_2 then
        goto lbl_23
        L2_2 = L5_2 or L2_2
      end
    end
    L2_2 = "-"
  end
  ::lbl_23::
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "user_place"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["tournament.user_place_lable"]
  L5_2 = " "
  L6_2 = L1_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "user_rating"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["depths_chaos_event.guild_level"]
  L5_2.level = L2_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
end

L15_1.update_header = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "cell"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.id
  L6_2 = A0_2._guild_id
  L5_2 = L5_2 == L6_2
  L6_2 = L3_1.setup_top_element_bg
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "self_selected_bg"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = L4_1.fill_layout
  L7_2 = L4_2
  L8_2 = {}
  L9_2 = A2_2.id
  L8_2.id = L9_2
  L9_2 = A2_2.name
  L8_2.name = L9_2
  L9_2 = A2_2.badge
  if not L9_2 then
    L9_2 = {}
  end
  L8_2.badge = L9_2
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = tonumber
  L7_2 = A2_2.place
  L6_2 = L6_2(L7_2)
  L7_2 = tonumber
  L8_2 = A2_2.scores
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2 ~= 0
  L9_2 = L4_2
  L8_2 = L4_2.findWidget
  L10_2 = "index"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.iif
  L10_2 = L6_2 or L10_2
  if L6_2 then
    L10_2 = L7_2
  end
  L11_2 = A2_2.place
  L12_2 = "-"
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L8_2.caption = L9_2
  L9_2 = L4_2
  L8_2 = L4_2.findWidget
  L10_2 = "points_caption"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = TRSTR
  L9_2 = L9_2.LEVEL
  L8_2.caption = L9_2
  L8_2 = A0_2._controller
  L9_2 = L8_2
  L8_2 = L8_2.get_progress
  L10_2 = A2_2.scores
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L4_2
  L9_2 = L4_2.findWidget
  L11_2 = "points"
  L9_2 = L9_2(L10_2, L11_2)
  if L8_2 then
    L10_2 = L8_1.int_to_string
    L11_2 = L8_2.level
    L10_2 = L10_2(L11_2)
    if L10_2 then
      goto lbl_72
    end
  end
  L10_2 = "-"
  ::lbl_72::
  L9_2.caption = L10_2
  L9_2 = A2_2.league
  if not L9_2 then
    L9_2 = A0_2.league
  end
  L11_2 = A0_2
  L10_2 = A0_2.get_rewards
  L12_2 = L6_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  if L10_2 and L7_2 then
    L12_2 = A0_2
    L11_2 = A0_2.fill_list_rewards
    L13_2 = L4_2
    L14_2 = L10_2
    L15_2 = L6_2
    L16_2 = L9_2
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  else
    L12_2 = L4_2
    L11_2 = L4_2.findWidget
    L13_2 = "reward_container"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = false
  end
  L12_2 = L4_2
  L11_2 = L4_2.updateChilds
  L11_2(L12_2)
end

L15_1.fill_element_layout = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if not A1_2 or not A2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = A0_2._event_def
  if L3_2 then
    L3_2 = A0_2._event_def
    L3_2 = L3_2.top_rewards
  end
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = L3_2.leagues
    L4_2 = L4_2.by_league
    L4_2 = L4_2[A2_2]
  end
  if not L4_2 then
    L5_2 = nil
    return L5_2
  end
  L5_2 = ipairs
  L6_2 = L4_2.places
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.place_from
    if A1_2 >= L10_2 then
      L10_2 = L9_2.place_to
      if L10_2 then
        L10_2 = L9_2.place_to
        if not (A1_2 <= L10_2) then
          goto lbl_36
        end
      end
      L10_2 = L9_2.rewards
      return L10_2
    end
    ::lbl_36::
  end
end

L15_1.get_rewards = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = "depths_chaos_event/"
  L2_2 = A0_2._event_cup
  L1_2 = L1_2 .. L2_2
  return L1_2
end

L15_1.get_cup_folder = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "reward_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.destroyAllChilds
  L6_2(L7_2)
  L6_2 = {}
  L7_2 = {}
  L8_2 = ipairs
  L9_2 = A2_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.type
    L14_2 = L7_1.reward_type
    L14_2 = L14_2.skin
    if L13_2 == L14_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L6_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    else
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L7_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L8_2 = #L7_2
  if 0 < L8_2 then
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L6_2
    L10_2 = 1
    L11_2 = {}
    L11_2.type = "all_rewards"
    L11_2.rewards = L7_2
    L12_2 = A0_2.all_rewards_popup
    L11_2.popup = L12_2
    L8_2(L9_2, L10_2, L11_2)
  end
  if A3_2 and A3_2 <= 3 then
    L8_2 = A0_2._event_cup
    if L8_2 then
      L8_2 = A0_2._event_cup
      if L8_2 ~= "" then
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = L6_2
        L10_2 = {}
        L10_2.type = "delay_cup"
        L10_2.place = A3_2
        L10_2.league = A4_2
        L11_2 = {}
        L13_2 = A0_2
        L12_2 = A0_2.get_cup_folder
        L12_2 = L12_2(L13_2)
        L11_2.folder = L12_2
        L10_2.event = L11_2
        L8_2(L9_2, L10_2)
      end
    end
  end
  L8_2 = #L6_2
  L8_2 = 0 < L8_2
  L5_2.visible = L8_2
  L8_2 = {}
  L9_2 = A0_2.timer_popup
  L8_2.popup = L9_2
  
  function L9_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.type
    if L1_3 == "delay_cup" then
      L1_3 = TRSTR
      L1_3 = L1_3["tournament.top.cup_popup"]
      return L1_3
    end
    L1_3 = L6_1.get_reward_info
    L2_3 = A0_3
    L1_3 = L1_3(L2_3)
    L2_3 = L1_3 or L2_3
    if L1_3 then
      L2_3 = L1_3.title
    end
    return L2_3
  end
  
  L8_2.get_popup_text = L9_2
  L9_2 = A0_2.sb_popup
  L8_2.skin_popup = L9_2
  L9_2 = L5_1.fill_reawrds_with_cup
  L10_2 = L5_2
  L11_2 = L6_2
  L12_2 = L8_2
  L9_2(L10_2, L11_2, L12_2)
end

L15_1.fill_list_rewards = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = require
  L3_2 = "window.guild.guild_info"
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.id
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L15_1.on_element_click = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.self_index
  if 0 < L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.animate_self_find
    L1_2(L2_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.show_error_msg
    L3_2 = TRSTR
    L3_2 = L3_2["top.your_guild_isnt_in_top"]
    L1_2(L2_2, L3_2)
  end
end

L15_1.on_find_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L9_1.animate_scroll_item_no_hilight
  L2_2 = A0_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "scroll_w"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.self_index
  L5_2 = nil
  L1_2(L2_2, L3_2, L4_2, L5_2)
end

L15_1.animate_self_find = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.error_msg_popup
  if not L2_2 then
    L2_2 = L10_1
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
  L2_2 = A0_2.error_msg_popup
  L3_2 = L2_2
  L2_2 = L2_2.show
  L4_2 = {}
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L5_2 = L5_2 / 2
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.height
  L6_2 = L6_2 / 2
  L4_2.center = true
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L15_1.show_error_msg = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  if L1_2 then
    L1_2 = A0_2.error_msg_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.all_rewards_popup
  if L1_2 then
    L1_2 = A0_2.all_rewards_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.timer_popup
  if L1_2 then
    L1_2 = A0_2.timer_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.sb_popup
  if L1_2 then
    L1_2 = A0_2.sb_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_close = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 < L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L2_2 = A0_2.season_def
    L2_2 = L2_2.to
    L3_2 = L1_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2 = L3_2(L4_2)
    if L2_2 <= L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
      return
    end
    L3_2 = A0_2
    L2_2 = A0_2.update_time
    L2_2(L3_2)
  end
end

L15_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "time_left"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.timediff_tostring
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = 0
  L5_2 = A0_2.season_def
  L5_2 = L5_2.to
  L6_2 = L1_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 - L6_2
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L1_2.caption = L2_2
end

L15_1.update_time = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.world_change
  if L2_2 then
    L2_2 = A0_2._loading_thread
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.fill_data
      L2_2(L3_2)
    end
  end
end

L15_1.process_events = L16_1
return L15_1

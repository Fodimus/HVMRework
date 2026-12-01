local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.guild_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.top.player_tab"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.guild.guild_info"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.anim.highlighter"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.defs"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L8_1
L12_1 = L12_1(L13_1)
L12_1.name = "festive_top_tab"
L13_1 = {}
L13_1.halloween = "ui/guild/festive_event/halloween_top_squad_cell.layout"
L13_1.cyberd = "ui/guild/festive_event/common_top_squad_cell.layout"
L14_1 = {}
L14_1.halloween = "halloween_bg_panel"
L14_1.cyberd = "nx_common_panel"

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.type
  if L1_2 == "delay_cup" then
    L1_2 = TRSTR
    L1_2 = L1_2["tournament.top.cup_popup"]
    return L1_2
  else
    L1_2 = TRSTR
    L2_2 = A0_2.type
    L1_2 = L1_2[L2_2]
    return L1_2
  end
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2._reskin
  A0_2._reskin = L2_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/guild/festive_event/top_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2._reskin
  L2_2 = L13_1[L2_2]
  if not L2_2 then
    L2_2 = L13_1.cyberd
  end
  A0_2.element_layout = L2_2
end

L12_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "bg_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.setProperty
  L4_2 = "Colour"
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.get_bg_colour
  L5_2, L6_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L12_1.configure_tabs = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.guild_info_controller
  return L1_2
end

L12_1.get_guild_controller = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2._controller
  return L1_2
end

L12_1.get_event_controller = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_content"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  A0_2.thread = L1_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.window
  L1_2 = L1_2.action_info
  L2_2 = L1_2.def
  A0_2.season_def = L2_2
  L2_2 = A0_2.window
  L2_2 = L2_2.all_rewards_popup
  A0_2.all_rewards_popup = L2_2
  L2_2 = A0_2.window
  L2_2 = L2_2.skin_popup
  A0_2.skin_popup = L2_2
  L2_2 = A0_2.popup
  if not L2_2 then
    L2_2 = L6_1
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
    L4_2 = {}
    L4_2.resizable = true
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.popup = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.setup_list
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
end

L12_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "top_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "top_bg_skin"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.changeWidgetSkin
  L5_2 = A0_2._reskin
  L5_2 = L14_1[L5_2]
  if not L5_2 then
    L5_2 = L14_1.cyberd
  end
  L3_2(L4_2, L5_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "guil_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "guild_name"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_guild_controller
  L5_2 = L5_2(L6_2)
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "members"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "find"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "alert"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = true
  if L5_2 then
    L9_2 = L5_2.guild
    if L9_2 then
      L4_2.visible = true
      L3_2.visible = true
      L6_2.visible = true
      L7_2.visible = true
      L9_2 = L5_2.guild
      L10_2 = L2_1.get_guild_name_or_banned_name
      L11_2 = L9_2.name
      L12_2 = true
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L2_1.set_shrinked_name
      L12_2 = L4_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
      L11_2 = L7_1.setup_guild_icon
      L12_2 = L3_2
      L13_2 = L9_2.badge
      L14_2 = false
      L15_2 = L9_2.id
      L11_2(L12_2, L13_2, L14_2, L15_2)
      L8_2.visible = false
  end
  else
    L4_2.visible = false
    L3_2.visible = false
    L6_2.visible = false
    L7_2.visible = false
  end
end

L12_1.setup_header = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = nil
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "top_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.self_index
  if L3_2 ~= -1 then
    L3_2 = A0_2.elements
    L4_2 = A0_2.self_index
    L1_2 = L3_2[L4_2]
    if not L1_2 then
      L3_2 = A0_2._bottom_players
      L3_2 = L3_2.elements
      if not L3_2 then
        L3_2 = {}
      end
      L4_2 = A0_2.self_index
      L5_2 = A0_2.elements
      L5_2 = #L5_2
      L4_2 = L4_2 - L5_2
      L1_2 = L3_2[L4_2]
    end
    if L1_2 then
      L3_2 = L1_2.place
      if not L3_2 then
        L3_2 = "-"
      end
      L5_2 = L2_2
      L4_2 = L2_2.findWidget
      L6_2 = "guild_place"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = TRSTR
      L5_2 = L5_2["tournament.user_place_lable"]
      L6_2 = " "
      L7_2 = L3_2
      L5_2 = L5_2 .. L6_2 .. L7_2
      L4_2.caption = L5_2
    end
  end
  if not L1_2 then
    L4_2 = L2_2
    L3_2 = L2_2.findWidget
    L5_2 = "guild_place"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = TRSTR
    L4_2 = L4_2["tournament.user_place_lable"]
    L5_2 = " -"
    L4_2 = L4_2 .. L5_2
    L3_2.caption = L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.setup_league_info
  L3_2(L4_2)
end

L12_1.update_header = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.season_def
  if not L1_2 then
    L1_2 = nil
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_event_controller
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_event_group
  L4_2 = A0_2.season_def
  L4_2 = L4_2.id
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end

L12_1.get_top = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L1_2 = A0_2.get_top
  L1_2 = L1_2(L2_2)
  A0_2.top_data = L1_2
  L1_2 = A0_2.top_data
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_event_controller
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.parse_group_result
  L4_2 = A0_2.top_data
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_guild_controller
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L2_2.guild
  end
  if L3_2 then
    L4_2 = L3_2.id
    if L4_2 then
      goto lbl_25
    end
  end
  L4_2 = nil
  ::lbl_25::
  L5_2 = {}
  A0_2.elements = L5_2
  L5_2 = ipairs
  L6_2 = A0_2.top_data
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    L10_2 = L10_2 == L4_2
    L11_2 = L9_2.badge
    if not L11_2 then
      L11_2 = ""
    end
    L12_2 = json
    L12_2 = L12_2.decode
    L13_2 = L11_2
    L12_2 = L12_2(L13_2)
    L9_2.badge = L12_2
    L12_2 = A0_2.elements
    L12_2[L8_2] = L9_2
    if L10_2 then
      A0_2.self_index = L8_2
    end
    L12_2 = A0_2.league
    if not L12_2 then
      L12_2 = L9_2.league
    end
    A0_2.league = L12_2
  end
  L6_2 = L1_2
  L5_2 = L1_2.set_league
  L7_2 = A0_2.league
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._bottom_players
  L5_2.elements = nil
  L5_2 = true
  return L5_2
end

L12_1.load_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_data_loaded
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_header
  L1_2(L2_2)
end

L12_1.on_data_loaded = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.season_def
  if not L1_2 then
    return
  end
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.setup_list
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.setup_list = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "cell"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "self_selected_bg"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "index"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "points"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L4_2
  L8_2 = L4_2.findWidget
  L10_2 = "points_caption"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = TRSTR
  L10_2 = "festive_event.rating_title."
  L11_2 = A0_2._reskin
  L10_2 = L10_2 .. L11_2
  L9_2 = L9_2[L10_2]
  L8_2.caption = L9_2
  L9_2 = A0_2.self_index
  L9_2 = L9_2 - 1
  L9_2 = A3_2 == L9_2
  L10_2 = L2_1.setup_top_element_bg
  L11_2 = L5_2
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
  L10_2 = L7_1.fill_layout
  L11_2 = L4_2
  L12_2 = {}
  L13_2 = A2_2.name
  L12_2.name = L13_2
  L13_2 = A2_2.badge
  if not L13_2 then
    L13_2 = {}
  end
  L12_2.badge = L13_2
  L13_2 = L9_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = tonumber
  L11_2 = A2_2.place
  L10_2 = L10_2(L11_2)
  L11_2 = tonumber
  L12_2 = A2_2.scores
  L11_2 = L11_2(L12_2)
  L11_2 = L11_2 ~= 0
  L12_2 = L0_1.iif
  L13_2 = L10_2 or L13_2
  if L10_2 then
    L13_2 = L11_2
  end
  L14_2 = A2_2.place
  L15_2 = "-"
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L6_2.caption = L12_2
  L13_2 = A0_2
  L12_2 = A0_2.get_event_controller
  L12_2 = L12_2(L13_2)
  L14_2 = L12_2
  L13_2 = L12_2.cacl_level
  L15_2 = A2_2.scores
  if not L15_2 then
    L15_2 = 0
  end
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L3_1.int_to_string
  L15_2 = L13_2 or L15_2
  if not L13_2 then
    L15_2 = "-"
  end
  L14_2 = L14_2(L15_2)
  L7_2.caption = L14_2
  L15_2 = A0_2
  L14_2 = A0_2.get_rewards
  L16_2 = L10_2
  L14_2 = L14_2(L15_2, L16_2)
  if L14_2 and L11_2 then
    L16_2 = A0_2
    L15_2 = A0_2.fill_list_rewards
    L17_2 = L4_2
    L18_2 = L14_2
    L19_2 = L9_2
    L15_2(L16_2, L17_2, L18_2, L19_2)
  else
    L16_2 = L4_2
    L15_2 = L4_2.findWidget
    L17_2 = "reward_container"
    L15_2 = L15_2(L16_2, L17_2)
    L15_2.visible = false
  end
  L16_2 = L4_2
  L15_2 = L4_2.updateChilds
  L15_2(L16_2)
end

L12_1.fill_element_layout = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.league
  if L2_2 and A1_2 then
    L2_2 = A0_2.season_def
    L2_2 = L2_2.top_rewards
    L2_2 = L2_2.leagues
    L3_2 = A0_2.league
    L2_2 = L2_2[L3_2]
    if L2_2 then
      L3_2 = L2_2.places
      if L3_2 then
        L3_2 = L2_2.places
        L3_2 = L3_2[A1_2]
        return L3_2
      end
    end
  end
end

L12_1.get_rewards = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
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
  L8_2 = A2_2.rewards
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.type
    L13_2 = L4_1.reward_type
    L13_2 = L13_2.skin
    if L12_2 == L13_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L5_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    else
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L6_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = {}
  L8_2 = A0_2.popup
  L7_2.popup = L8_2
  L8_2 = L15_1
  L7_2.get_popup_text = L8_2
  L8_2 = A0_2.skin_popup
  L7_2.skin_popup = L8_2
  L8_2 = nil
  if A3_2 then
    L9_2 = L1_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.actions
    L9_2 = L9_2.festive_event
    L10_2 = L11_1.festive_event_settings
    L10_2 = L10_2.top_min_points_user
    L11_2 = L9_2.collections
    L10_2 = L10_2 - L11_2
    if 0 < L10_2 then
      L11_2 = L0_1.format
      L12_2 = {}
      L13_2 = TRSTR
      L14_2 = "festive_event.info_min_points."
      L15_2 = A0_2._reskin
      L14_2 = L14_2 .. L15_2
      L13_2 = L13_2[L14_2]
      L12_2.count = L10_2
      L12_2[1] = L13_2
      L11_2 = L11_2(L12_2)
      L8_2 = L11_2
      L11_2 = "#ffffff"
      L12_2 = L8_2
      L11_2 = L11_2 .. L12_2
      L7_2.skin_info_text = L11_2
    end
  end
  L9_2 = #L6_2
  if 0 < L9_2 then
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L5_2
    L11_2 = 1
    L12_2 = {}
    L12_2.type = "all_rewards"
    L12_2.rewards = L6_2
    L13_2 = A0_2.all_rewards_popup
    L12_2.popup = L13_2
    L12_2.info_text = L8_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L9_2 = A2_2.place
  if L9_2 and L9_2 <= 3 then
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L5_2
    L12_2 = {}
    L12_2.type = "delay_cup"
    L12_2.place = L9_2
    L13_2 = A0_2.league
    if not L13_2 then
      L13_2 = 0
    end
    L12_2.league = L13_2
    L13_2 = {}
    L14_2 = "festive_event/"
    L15_2 = A0_2._reskin
    L14_2 = L14_2 .. L15_2
    L13_2.folder = L14_2
    L12_2.event = L13_2
    L10_2(L11_2, L12_2)
  end
  L10_2 = L5_1.fill_reawrds_with_cup
  L11_2 = L4_2
  L12_2 = L5_2
  L13_2 = L7_2
  L10_2(L11_2, L12_2, L13_2)
end

L12_1.fill_list_rewards = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L12_1.on_close = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.league
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "top_panel"
    L1_2 = L1_2(L2_2, L3_2)
    L3_2 = L1_2
    L2_2 = L1_2.findWidget
    L4_2 = "league_icon"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = images
    L3_2 = L3_2.icons
    L3_2 = L3_2.challenge
    L4_2 = "league_"
    L5_2 = A0_2.league
    L4_2 = L4_2 .. L5_2
    L3_2 = L3_2[L4_2]
    L2_2.image = L3_2
    L3_2 = L1_2
    L2_2 = L1_2.findWidget
    L4_2 = "league_name"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = TRSTR
    L4_2 = "challenge.league."
    L5_2 = A0_2.league
    L6_2 = ".name"
    L4_2 = L4_2 .. L5_2 .. L6_2
    L3_2 = L3_2[L4_2]
    L2_2.caption = L3_2
  end
end

L12_1.setup_league_info = L16_1

function L16_1(A0_2)
  local L1_2
end

L12_1.resize_tab = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1
  L3_2 = A1_2.id
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L12_1.on_element_click = L16_1

function L16_1(A0_2, ...)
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
    L1_2 = L1_1.instance
    L1_2 = L1_2.guild
    L2_2 = L1_2
    L1_2 = L1_2.is_joined
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = A0_2.window
      L2_2 = L1_2
      L1_2 = L1_2.show_error_msg
      L3_2 = TRSTR
      L3_2 = L3_2["top.your_guild_isnt_in_top"]
      L1_2(L2_2, L3_2)
    else
      L1_2 = A0_2.window
      L2_2 = L1_2
      L1_2 = L1_2.show_error_msg
      L3_2 = TRSTR
      L3_2 = L3_2["top.no_guild"]
      L1_2(L2_2, L3_2)
    end
  end
end

L12_1.on_find_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.self_index
  if 0 < L1_2 then
    L1_2 = A0_2._bottom_players
    L1_2 = L1_2.scroll_wrapper
    if L1_2 then
      L1_2 = L10_1.animate_scroll_item_no_hilight
      L2_2 = A0_2
      L3_2 = A0_2._bottom_players
      L3_2 = L3_2.scroll_wrapper
      L4_2 = A0_2.self_index
      L1_2(L2_2, L3_2, L4_2)
    end
  end
end

L12_1.animate_self_find = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_event_controller
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.check_data
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2.window
    L4_2 = L3_2
    L3_2 = L3_2.show_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["guild.load_error.challenge"]
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_guild_controller
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "window.guild.festive_event.members_modal"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
end

L12_1.on_members_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
end

L12_1.update = L16_1
return L12_1

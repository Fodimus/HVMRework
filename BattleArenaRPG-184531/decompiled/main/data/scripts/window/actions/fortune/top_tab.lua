local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.player_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_fill"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.top.player_tab"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L9_1
L10_1 = L10_1(L11_1)
L10_1.name = "top_tab"

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.type
  if L1_2 == "relic" then
    L1_2 = L8_1.get_relic_action_descr
    L2_2 = A0_2.id
    return L1_2(L2_2)
  else
    L1_2 = A0_2.type
    if L1_2 == "quantums_chest" then
      L1_2 = L8_1.get_pairs_chest_descr
      L2_2 = A0_2
      return L1_2(L2_2)
    end
  end
  L1_2 = ""
  return L1_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/actions/fortune/top_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.element_layout = "ui/tournament/top_player_cell.layout"
  A0_2.time = 0
end

L10_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "league"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonClick
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_league_MouseButtonClick
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "prev_top"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonClick
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_prev_top_MouseButtonClick
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L1_2(L2_2, L3_2)
end

L10_1.create_ui_elements = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.window
  L1_2 = L1_2.all_rewards_popup
  A0_2.all_rewards_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.check_window_gui
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.fortune_action
  L2_2 = L1_2.season_id
  A0_2.season_id = L2_2
  L3_2 = L1_2
  L2_2 = L1_2.get_my_league
  L2_2 = L2_2(L3_2)
  A0_2.league = L2_2
  L3_2 = L1_2
  L2_2 = L1_2.get_prev_league
  L2_2 = L2_2(L3_2)
  A0_2.prev_league = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "prev_top"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.prev_league
  if L3_2 then
    L3_2 = A0_2.prev_league
    L3_2 = L3_2 ~= 0
  end
  L2_2.stateSelected = L3_2
  L2_2 = L7_1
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
  L2_2 = A0_2.season_id
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.error
    L3_2 = "[fortune top] invalid season_id"
    L2_2(L3_2)
    return
  end
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.action_def = L3_2
  L3_2 = A0_2.action_def
  L3_2 = L3_2.def
  A0_2.season_def = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.setup_list
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_data
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup_league_info
  L3_2(L4_2)
end

L10_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.set_unic_rewards_panel_visible
  L3_2 = false
  L1_2(L2_2, L3_2)
end

L10_1.check_window_gui = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.get_fortune_top
  L4_2 = A0_2.season_id
  L5_2 = A0_2.league
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    return L3_2
  else
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "not res in get_fortune_top "
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

L10_1.get_top = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_data_loaded
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_header
  L1_2(L2_2)
end

L10_1.on_data_loaded = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L4_2 = L2_1.fill_player_cell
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
  L4_2 = L2_1.setup_guild_name
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "user_guild_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L1_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.get_guild_name
  L6_2, L7_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2)
end

L10_1.setup_header = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.is_my_league
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.self_index
    if L1_2 ~= -1 then
      L1_2 = A0_2.elements
      L2_2 = A0_2.self_index
      L1_2 = L1_2[L2_2]
      if not L1_2 then
        L2_2 = assert
        L3_2 = A0_2._bottom_players
        L3_2 = L3_2.elements
        L2_2 = L2_2(L3_2)
        L3_2 = A0_2.self_index
        L4_2 = A0_2.elements
        L4_2 = #L4_2
        L3_2 = L3_2 - L4_2
        L1_2 = L2_2[L3_2]
      end
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "user_place"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = L1_2.p
      L2_2.caption = L3_2
    else
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "user_place"
      L1_2 = L1_2(L2_2, L3_2)
      L1_2.caption = "-"
    end
  end
end

L10_1.update_header = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = nil
  L5_2 = A1_2.i
  if L5_2 then
    L5_2 = A1_2.i
    if 0 < L5_2 then
      if A3_2 then
        L5_2 = L1_1.instance
        L6_2 = L5_2
        L5_2 = L5_2.get_guild_name
        L5_2 = L5_2(L6_2)
        L4_2 = L5_2
      else
        L5_2 = A2_2.squads
        L6_2 = tostring
        L7_2 = A1_2.i
        L6_2 = L6_2(L7_2)
        L5_2 = L5_2[L6_2]
        L4_2 = L5_2.n
        L5_2 = L3_1.get_guild_name_or_banned_name
        L6_2 = L4_2
        L7_2 = L1_1.instance
        L7_2 = L7_2.guild
        L8_2 = L7_2
        L7_2 = L7_2.is_my_guild
        L9_2 = A1_2.i
        L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
        L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
        L4_2 = L5_2
      end
      A1_2.i = L4_2
    end
  end
  return A1_2
end

L10_1.parse_data = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L2_2 = A0_2.get_top
  L2_2 = L2_2(L3_2)
  A0_2.top_data = L2_2
  L2_2 = A0_2.top_data
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.top_data
  L2_2 = L2_2.top100
  L3_2 = A0_2.top_data
  L3_2 = L3_2.top_excerpt
  L4_2 = {}
  A0_2.elements = L4_2
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.uid
    L10_2 = L1_1.instance
    L10_2 = L10_2.user_id
    L9_2 = L9_2 == L10_2
    L10_2 = A0_2.elements
    L12_2 = A0_2
    L11_2 = A0_2.parse_data
    L13_2 = L8_2
    L14_2 = A0_2.top_data
    L15_2 = L9_2
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    L10_2[L7_2] = L11_2
    if L9_2 then
      A0_2.self_index = L7_2
    end
  end
  if L3_2 then
    L4_2 = L3_2[1]
    if L4_2 then
      L4_2 = #L2_2
      L5_2 = A0_2._bottom_players
      L6_2 = {}
      L5_2.elements = L6_2
      L5_2 = ipairs
      L6_2 = L3_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = L9_2.uid
        L11_2 = L1_1.instance
        L11_2 = L11_2.user_id
        L10_2 = L10_2 == L11_2
        L11_2 = A0_2._bottom_players
        L11_2 = L11_2.elements
        L13_2 = A0_2
        L12_2 = A0_2.parse_data
        L14_2 = L9_2
        L15_2 = A0_2.top_data
        L16_2 = L10_2
        L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
        L11_2[L8_2] = L12_2
        if L10_2 then
          L11_2 = L8_2 + L4_2
          A0_2.self_index = L11_2
        end
      end
  end
  else
    L4_2 = A0_2._bottom_players
    L4_2.elements = nil
  end
  L4_2 = true
  return L4_2
end

L10_1.load_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.season_def
  if not L1_2 then
    return
  end
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.setup_list
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.setup_list = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "self_selected_bg"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.setup_top_element_bg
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
  L6_2 = L2_1.fill_player_cell
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "player_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = A2_2.v
  L8_2.vip = L9_2
  L9_2 = A2_2.lvl
  L8_2.level = L9_2
  L9_2 = A2_2.a
  L8_2.avatar = L9_2
  L9_2 = A2_2.uid
  L8_2.uid = L9_2
  L6_2(L7_2, L8_2)
  L6_2 = L3_1.get_name_or_banned_name
  L7_2 = A2_2.n
  L8_2 = A2_2.uid
  L9_2 = L1_1.instance
  L9_2 = L9_2.user_id
  L8_2 = L8_2 == L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.name_shrinker
  L8_2 = L4_2
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L7_2 = ""
  end
  L4_2.caption = L7_2
  L7_2 = nil
  L7_2 = A2_2.i
  L8_2 = L2_1.setup_guild_name
  L9_2 = L5_2
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

L10_1.update_cell = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.season_def
  L2_2 = L2_2.top_rewards
  L2_2 = L2_2.leagues
  L2_2 = L2_2.by_league
  L3_2 = A0_2.league
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L2_2.places
  if L3_2 then
    L3_2 = L2_2.places
    L3_2 = L3_2[A1_2]
    if L3_2 then
      goto lbl_18
    end
  end
  L3_2 = nil
  ::lbl_18::
  return L3_2
end

L10_1.get_rewards = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "reward_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "reward_label"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.destroyAllChilds
  L5_2(L6_2)
  L3_2.visible = true
  L4_2.visible = false
  L5_2 = {}
  L6_2 = A2_2.rewards
  if L6_2 then
    L6_2 = A2_2.rewards
    L6_2 = #L6_2
    if 0 < L6_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L5_2
      L8_2 = {}
      L8_2.type = "all_rewards"
      L9_2 = A2_2.rewards
      L8_2.rewards = L9_2
      L9_2 = A0_2.all_rewards_popup
      L8_2.popup = L9_2
      L6_2(L7_2, L8_2)
    end
  end
  L6_2 = L1_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.fortune
  L7_2 = L6_2
  L6_2 = L6_2.get_relic
  L8_2 = L1_1.instance
  L9_2 = A0_2.season_def
  L10_2 = A0_2.league
  L11_2 = A2_2.place
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  if L6_2 then
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L5_2
    L9_2 = {}
    L9_2.type = "relic"
    L10_2 = L6_2.id
    L9_2.id = L10_2
    L10_2 = A0_2.all_rewards_popup
    L9_2.popup = L10_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = A2_2.chest_id
  if L7_2 then
    L7_2 = A2_2.chest_id
    if L7_2 ~= 0 then
      L7_2 = L1_1.instance
      L7_2 = L7_2.ds
      L7_2 = L7_2.pair_chests
      L8_2 = A2_2.chest_id
      L7_2 = L7_2[L8_2]
      L8_2 = L7_2
      L7_2 = L7_2.get_quantums_configuration
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L5_2
      L12_2 = {}
      L12_2.type = "quantums_chest"
      L13_2 = L7_2 * L8_2
      L12_2.count = L13_2
      L13_2 = A2_2.chest_id
      L12_2.id = L13_2
      L10_2(L11_2, L12_2)
    end
  end
  L7_2 = {}
  L8_2 = A0_2.popup
  L7_2.popup = L8_2
  L8_2 = L11_1
  L7_2.get_popup_text = L8_2
  L8_2 = L6_1.fill_reawrds_with_cup
  L9_2 = L3_2
  L10_2 = L5_2
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
end

L10_1.fill_list_rewards = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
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
  L10_2 = "points"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L4_2
  L9_2 = L4_2.findWidget
  L11_2 = "points_icon"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = images
  L10_2 = L10_2.icons
  L10_2 = L10_2.icon_chest_fortune
  L9_2.image = L10_2
  L11_2 = A0_2
  L10_2 = A0_2.update_cell
  L12_2 = L4_2
  L13_2 = A2_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = tonumber
  L11_2 = A2_2.p
  L10_2 = L10_2(L11_2)
  L11_2 = tonumber
  L12_2 = A2_2.s
  L11_2 = L11_2(L12_2)
  L11_2 = L11_2 ~= 0
  L13_2 = A0_2
  L12_2 = A0_2.is_my_league
  L12_2 = L12_2(L13_2)
  if L12_2 then
    L12_2 = A0_2.self_index
    L12_2 = L12_2 - 1
    L12_2 = A3_2 == L12_2
  end
  L5_2.selected = L12_2
  if not L12_2 then
    L6_2.visible = false
  end
  L13_2 = L0_1.iif
  L14_2 = L10_2 or L14_2
  if L10_2 then
    L14_2 = L11_2
  end
  L15_2 = A2_2.p
  L16_2 = "-"
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L7_2.caption = L13_2
  L13_2 = L4_1.int_to_string
  L14_2 = A2_2.s
  if not L14_2 then
    L14_2 = 0
  end
  L13_2 = L13_2(L14_2)
  L8_2.caption = L13_2
  L14_2 = A0_2
  L13_2 = A0_2.get_rewards
  L15_2 = L10_2
  L13_2 = L13_2(L14_2, L15_2)
  if L13_2 and L11_2 then
    L15_2 = A0_2
    L14_2 = A0_2.fill_list_rewards
    L16_2 = L4_2
    L17_2 = L13_2
    L14_2(L15_2, L16_2, L17_2)
  else
    L15_2 = L4_2
    L14_2 = L4_2.findWidget
    L16_2 = "reward_container"
    L14_2 = L14_2(L15_2, L16_2)
    L14_2.visible = false
    L15_2 = L4_2
    L14_2 = L4_2.findWidget
    L16_2 = "reward_label"
    L14_2 = L14_2(L15_2, L16_2)
    L14_2.visible = false
  end
  L15_2 = L4_2
  L14_2 = L4_2.updateChilds
  L14_2(L15_2)
end

L10_1.fill_element_layout = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L10_1.on_close = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.league
  if L2_2 == 1 then
    L2_2 = "_max"
    if L2_2 then
      goto lbl_8
    end
  end
  L2_2 = ""
  ::lbl_8::
  L3_2 = L5_1.fortune_leagues
  L3_2 = L3_2.by_id
  L4_2 = A0_2.league
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = A0_2.popup
    L5_2 = L4_2
    L4_2 = L4_2.show_on_widget
    L6_2 = A1_2
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L10_2 = "tournament.top_tab.league_info_popup"
    L11_2 = L2_2
    L10_2 = L10_2 .. L11_2
    L9_2 = L9_2[L10_2]
    L10_2 = TRSTR
    L11_2 = "challenge.league."
    L12_2 = A0_2.league
    L13_2 = ".name"
    L11_2 = L11_2 .. L12_2 .. L13_2
    L10_2 = L10_2[L11_2]
    L8_2.league_name = L10_2
    L10_2 = L3_2.level_from
    L8_2.min_lvl = L10_2
    L10_2 = L3_2.level_to
    L8_2.max_lvl = L10_2
    L8_2[1] = L9_2
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2(L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  end
end

L10_1.on_league_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "prev_top"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = L1_2.stateSelected
  if L1_2 then
    L1_2 = require
    L2_2 = "window.actions.fortune.top_tab_prev"
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L3_2 = A0_2.season_id
    L3_2 = L3_2 - 1
    L4_2 = {}
    L5_2 = A0_2.prev_league
    L4_2.league = L5_2
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
  else
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.show_on_widget
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "prev_top"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = TRSTR
    L4_2 = L4_2["tournament.top_tab.first_season_popup"]
    L1_2(L2_2, L3_2, L4_2)
  end
end

L10_1.on_prev_top_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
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
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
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

L10_1.setup_league_info = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2.season_id
  L1_2 = L1_2 ~= 0
  return L1_2
end

L10_1.has_leagues = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L10_1.is_my_league = L12_1

function L12_1(A0_2)
  local L1_2
end

L10_1.resize_tab = L12_1

function L12_1(A0_2)
  local L1_2
end

L10_1.update_timer = L12_1
return L10_1

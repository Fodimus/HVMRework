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
L9_1 = "window.top.player_tab"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L8_1
L10_1 = L10_1(L11_1)
L10_1.name = "bastion_top_tab"

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.type
  if L1_2 == "cup" then
    L1_2 = TRSTR
    L1_2 = L1_2["tournament.top.cup_popup"]
    return L1_2
  else
    L1_2 = A0_2.type
    if L1_2 == "relic" then
      L1_2 = L9_1.get_relic_action_descr
      L2_2 = A0_2.id
      return L1_2(L2_2)
    else
      L1_2 = TRSTR
      L2_2 = A0_2.type
      L1_2 = L1_2[L2_2]
      return L1_2
    end
  end
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/bastion/top_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.element_layout = "ui/bastion/top_player_cell.layout"
  A0_2.time = 0
end

L10_1._init = L12_1

function L12_1(A0_2)
  local L1_2
end

L10_1.configure_tabs = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.window
  L1_2 = L1_2.all_rewards_popup
  A0_2.all_rewards_popup = L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.bastion
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_current_season_id
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  A0_2.reskin = L4_2
  A0_2.season_id = L3_2
  L4_2 = L1_2
  L3_2 = L1_2.get_league
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.league = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "prev_top"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.season_id
  if L4_2 then
    L4_2 = A0_2.season_id
    L4_2 = L4_2 ~= 1
  end
  L3_2.stateSelected = L4_2
  L3_2 = L7_1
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
  L5_2 = {}
  L5_2.resizable = true
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.popup = L3_2
  L3_2 = A0_2.season_id
  if not L3_2 then
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = "[bastion top] invalid season_id"
    L3_2(L4_2)
    return
  end
  L3_2 = L5_1.bastion_seasons
  L3_2 = L3_2.by_id
  L4_2 = A0_2.season_id
  L3_2 = L3_2[L4_2]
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
  local L1_2
end

L10_1.update_timer = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.bastion
  L2_2 = L1_2
  L1_2 = L1_2.get_bastion_top
  L3_2 = A0_2.season_id
  L4_2 = A0_2.league
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2)
  if not L1_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "not res in get_bastion_top"
    L5_2 = L2_2.error
    L3_2(L4_2, L5_2)
    L3_2 = nil
    return L3_2
  end
  return L2_2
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

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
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
  if not L1_2 then
    L1_2 = {}
  end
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
    L13_2 = A0_2.top_data
    L14_2 = L8_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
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
        L14_2 = A0_2.top_data
        L15_2 = L9_2
        L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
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
  L3_2 = L2_2.places
  L3_2 = L3_2[A1_2]
  return L3_2
end

L10_1.get_rewards = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
  L6_2 = L6_2.bastion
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
  L7_2 = A2_2.place
  if L7_2 and L7_2 <= 3 then
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L5_2
    L10_2 = {}
    L10_2.type = "cup"
    L10_2.place = L7_2
    L12_2 = A0_2
    L11_2 = A0_2.has_leagues
    L11_2 = L11_2(L12_2)
    if L11_2 then
      L11_2 = A0_2.league
      if L11_2 then
        goto lbl_69
      end
    end
    L11_2 = 0
    ::lbl_69::
    L10_2.league = L11_2
    L11_2 = {}
    L11_2.type = "bastion"
    L12_2 = A0_2.reskin
    L11_2.reskin = L12_2
    L10_2.bastion = L11_2
    L8_2(L9_2, L10_2)
  end
  L8_2 = {}
  L9_2 = A0_2.popup
  L8_2.popup = L9_2
  L9_2 = L11_1
  L8_2.get_popup_text = L9_2
  L9_2 = L6_1.fill_reawrds_with_cup
  L10_2 = L3_2
  L11_2 = L5_2
  L12_2 = L8_2
  L9_2(L10_2, L11_2, L12_2)
end

L10_1.fill_list_rewards = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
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
  L10_2 = A0_2
  L9_2 = A0_2.update_cell
  L11_2 = L4_2
  L12_2 = A2_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = tonumber
  L10_2 = A2_2.p
  L9_2 = L9_2(L10_2)
  L10_2 = tonumber
  L11_2 = A2_2.s
  L10_2 = L10_2(L11_2)
  L10_2 = L10_2 ~= 0
  L12_2 = A0_2
  L11_2 = A0_2.is_my_league
  L11_2 = L11_2(L12_2)
  if L11_2 then
    L11_2 = A0_2.self_index
    L11_2 = L11_2 - 1
    L11_2 = A3_2 == L11_2
  end
  L5_2.selected = L11_2
  if not L11_2 then
    L6_2.visible = false
  end
  L12_2 = L0_1.iif
  L13_2 = L9_2 or L13_2
  if L9_2 then
    L13_2 = L10_2
  end
  L14_2 = A2_2.p
  L15_2 = "-"
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L7_2.caption = L12_2
  L12_2 = L4_1.int_to_string
  L13_2 = A2_2.s
  if not L13_2 then
    L13_2 = 0
  end
  L12_2 = L12_2(L13_2)
  L8_2.caption = L12_2
  L13_2 = A0_2
  L12_2 = A0_2.get_rewards
  L14_2 = L9_2
  L12_2 = L12_2(L13_2, L14_2)
  if L12_2 and L10_2 then
    L14_2 = A0_2
    L13_2 = A0_2.fill_list_rewards
    L15_2 = L4_2
    L16_2 = L12_2
    L13_2(L14_2, L15_2, L16_2)
  else
    L14_2 = L4_2
    L13_2 = L4_2.findWidget
    L15_2 = "reward_container"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
    L14_2 = L4_2
    L13_2 = L4_2.findWidget
    L15_2 = "reward_label"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
  end
  L14_2 = L4_2
  L13_2 = L4_2.updateChilds
  L13_2(L14_2)
end

L10_1.fill_element_layout = L12_1

function L12_1(A0_2)
  local L1_2
end

L10_1.on_show_modal = L12_1

function L12_1(A0_2, ...)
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.league
  if L2_2 == 1 then
    L2_2 = "_max"
    if L2_2 then
      goto lbl_8
    end
  end
  L2_2 = ""
  ::lbl_8::
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L9_2 = "tournament.top_tab.league_info_popup"
  L10_2 = L2_2
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L9_2 = TRSTR
  L10_2 = "challenge.league."
  L11_2 = A0_2.league
  L12_2 = ".name"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2 = L9_2[L10_2]
  L7_2.league_name = L9_2
  L9_2 = L5_1.bastion_leagues
  L9_2 = L9_2.by_id
  L10_2 = A0_2.league
  L9_2 = L9_2[L10_2]
  L9_2 = L9_2.level_from
  L7_2.min_lvl = L9_2
  L9_2 = L5_1.bastion_leagues
  L9_2 = L9_2.by_id
  L10_2 = A0_2.league
  L9_2 = L9_2[L10_2]
  L9_2 = L9_2.level_to
  L7_2.max_lvl = L9_2
  L7_2[1] = L8_2
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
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
    L1_2 = L1_1.instance
    L1_2 = L1_2.bastion
    L2_2 = L1_2
    L1_2 = L1_2.get_prev_league
    L3_2 = L1_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
    L2_2 = require
    L3_2 = "window.bastion.top_tab_prev"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L4_2 = A0_2.season_id
    L4_2 = L4_2 - 1
    L5_2 = {}
    L5_2.league = L1_2
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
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
  L1_2 = true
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
return L10_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_fill"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.top.player_tab"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L10_1
L11_1 = L11_1(L12_1)
L11_1.name = "cyber_top_tab"

function L12_1(A0_2)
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
      L1_2 = A0_2.type
      if L1_2 == "quantums_chest" then
        L1_2 = L9_1.get_pairs_chest_descr
        L2_2 = A0_2
        return L1_2(L2_2)
      end
    end
  end
  L1_2 = ""
  return L1_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/collection/top_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.element_layout = "ui/cyber/top_player_cell.layout"
  A0_2.time = 0
end

L11_1._init = L13_1

function L13_1(A0_2)
  local L1_2
end

L11_1.configure_tabs = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.cyber
  L3_2 = L6_1
  L4_2 = L3_2
  L3_2 = L3_2.get_cyber_season
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.season_id = L3_2
  L3_2 = L2_2.state
  L3_2 = L3_2.league
  A0_2.league = L3_2
  L3_2 = L8_1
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
    L4_2 = "[cyber top] invalid season_id"
    L3_2(L4_2)
    return
  end
  L3_2 = L6_1.collection_seasons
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

L11_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2
end

L11_1.update_timer = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.collection
  L2_2 = L1_2
  L1_2 = L1_2.get_top
  L3_2 = A0_2.season_id
  L4_2 = A0_2.league
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2)
  if not L1_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "not res in get_cyber_top "
    L5_2 = L2_2.error
    L3_2(L4_2, L5_2)
    L3_2 = nil
    return L3_2
  end
  return L2_2
end

L11_1.get_top = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_data_loaded
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_header
  L1_2(L2_2)
end

L11_1.on_data_loaded = L13_1

function L13_1(A0_2)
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

L11_1.setup_header = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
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
      L3_2 = TRSTR
      L3_2 = L3_2["tournament.user_place_lable"]
      L4_2 = " "
      L5_2 = L1_2.p
      L3_2 = L3_2 .. L4_2 .. L5_2
      L2_2.caption = L3_2
    else
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "user_place"
      L1_2 = L1_2(L2_2, L3_2)
      L2_2 = TRSTR
      L2_2 = L2_2["tournament.user_place_lable"]
      L3_2 = " -"
      L2_2 = L2_2 .. L3_2
      L1_2.caption = L2_2
    end
  end
end

L11_1.update_header = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = nil
  L4_2 = A1_2.i
  if L4_2 then
    L4_2 = A1_2.i
    if 0 < L4_2 then
      L4_2 = A1_2.uid
      L5_2 = L1_1.instance
      L5_2 = L5_2.user_id
      L4_2 = L4_2 == L5_2
      if L4_2 then
        L5_2 = L1_1.instance
        L6_2 = L5_2
        L5_2 = L5_2.get_guild_name
        L5_2 = L5_2(L6_2)
        L3_2 = L5_2
      else
        L5_2 = A2_2.squads
        L6_2 = tostring
        L7_2 = A1_2.i
        L6_2 = L6_2(L7_2)
        L5_2 = L5_2[L6_2]
        L3_2 = L5_2.n
        L5_2 = L3_1.get_guild_name_or_banned_name
        L6_2 = L3_2
        L7_2 = L1_1.instance
        L7_2 = L7_2.guild
        L8_2 = L7_2
        L7_2 = L7_2.is_my_guild
        L9_2 = A1_2.i
        L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
        L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
        L3_2 = L5_2
      end
      A1_2.i = L3_2
    end
  end
  return A1_2
end

L11_1.parse_data = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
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
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L10_2[L7_2] = L11_2
    if L9_2 then
      A0_2.self_index = L7_2
    end
  end
  if L3_2 then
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
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L11_2[L8_2] = L12_2
      if L10_2 then
        L11_2 = L8_2 + L4_2
        A0_2.self_index = L11_2
      end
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
  L1_2 = A0_2.season_def
  if not L1_2 then
    return
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.setup_list
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.setup_list = L13_1

function L13_1(A0_2, A1_2, A2_2)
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

L11_1.update_cell = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.season_def
  L2_2 = L2_2.top_rewards
  L2_2 = L2_2.leagues
  L3_2 = A0_2.league
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.rewards
  L2_2 = L2_2[A1_2]
  return L2_2
end

L11_1.get_rewards = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "reward_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.destroyAllChilds
  L4_2(L5_2)
  L3_2.visible = true
  L4_2 = {}
  L5_2 = A2_2.relic_id
  if L5_2 then
    L5_2 = A2_2.relic_id
    if L5_2 ~= 0 then
      L5_2 = L6_1.relics
      L5_2 = L5_2.by_id
      L6_2 = A2_2.relic_id
      L5_2 = L5_2[L6_2]
      if L5_2 then
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = L4_2
        L8_2 = {}
        L8_2.type = "relic"
        L8_2.count = 1
        L9_2 = L5_2.id
        L8_2.id = L9_2
        L6_2(L7_2, L8_2)
      else
        L6_2 = log
        L6_2 = L6_2.error
        L7_2 = "not found relic:"
        L8_2 = A2_2.relic_id
        L9_2 = "for cyber season:"
        L10_2 = A0_2.season_id
        L6_2(L7_2, L8_2, L9_2, L10_2)
      end
    end
  end
  L5_2 = A2_2.type
  if L5_2 then
    L5_2 = A2_2.amount
    if L5_2 then
      L5_2 = A2_2.amount
      if 0 < L5_2 then
        L5_2 = table
        L5_2 = L5_2.insert
        L6_2 = L4_2
        L7_2 = {}
        L8_2 = L5_1.reward_type
        L8_2 = L8_2._tostring
        L9_2 = A2_2.type
        L8_2 = L8_2[L9_2]
        L7_2.type = L8_2
        L8_2 = A2_2.amount
        L7_2.count = L8_2
        L5_2(L6_2, L7_2)
      end
    end
  end
  L5_2 = A2_2.chest_id
  if L5_2 then
    L5_2 = A2_2.chest_id
    if L5_2 ~= 0 then
      L5_2 = L1_1.instance
      L5_2 = L5_2.ds
      L5_2 = L5_2.pair_chests
      L6_2 = A2_2.chest_id
      L5_2 = L5_2[L6_2]
      L6_2 = L5_2
      L5_2 = L5_2.get_quantums_configuration
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L4_2
      L10_2 = {}
      L10_2.type = "quantums_chest"
      L11_2 = L5_2 * L6_2
      L10_2.count = L11_2
      L11_2 = A2_2.chest_id
      L10_2.id = L11_2
      L8_2(L9_2, L10_2)
    end
  end
  L5_2 = {}
  L6_2 = A0_2.popup
  L5_2.popup = L6_2
  L6_2 = L12_1
  L5_2.get_popup_text = L6_2
  L6_2 = L7_1.fill_reawrds_with_cup
  L7_2 = L3_2
  L8_2 = L4_2
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
end

L11_1.fill_list_rewards = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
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
  L10_2 = "user_rating"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L4_2
  L9_2 = L4_2.findWidget
  L11_2 = "user_rating_caption"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.season_def
  L10_2 = L10_2.reskin
  if L10_2 then
    L10_2 = "_"
    L11_2 = A0_2.season_def
    L11_2 = L11_2.reskin
    L10_2 = L10_2 .. L11_2
    if L10_2 then
      goto lbl_30
    end
  end
  L10_2 = ""
  ::lbl_30::
  L11_2 = TRSTR
  L12_2 = "cyber.rating_title"
  L13_2 = L10_2
  L12_2 = L12_2 .. L13_2
  L11_2 = L11_2[L12_2]
  L9_2.caption = L11_2
  L12_2 = A0_2
  L11_2 = A0_2.update_cell
  L13_2 = L4_2
  L14_2 = A2_2
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = tonumber
  L12_2 = A2_2.p
  L11_2 = L11_2(L12_2)
  L12_2 = tonumber
  L13_2 = A2_2.s
  L12_2 = L12_2(L13_2)
  L12_2 = L12_2 ~= 0
  L14_2 = A0_2
  L13_2 = A0_2.is_my_league
  L13_2 = L13_2(L14_2)
  if L13_2 then
    L13_2 = A0_2.self_index
    L13_2 = L13_2 - 1
    L13_2 = A3_2 == L13_2
  end
  L5_2.selected = L13_2
  if not L13_2 then
    L6_2.visible = false
  end
  L14_2 = L0_1.iif
  L15_2 = L11_2 or L15_2
  if L11_2 then
    L15_2 = L12_2
  end
  L16_2 = A2_2.p
  L17_2 = "-"
  L14_2 = L14_2(L15_2, L16_2, L17_2)
  L7_2.caption = L14_2
  L14_2 = L4_1.int_to_string
  L15_2 = A2_2.s
  if not L15_2 then
    L15_2 = 0
  end
  L14_2 = L14_2(L15_2)
  L8_2.caption = L14_2
  L15_2 = A0_2
  L14_2 = A0_2.get_rewards
  L16_2 = L11_2
  L14_2 = L14_2(L15_2, L16_2)
  if L14_2 and L12_2 then
    L16_2 = A0_2
    L15_2 = A0_2.fill_list_rewards
    L17_2 = L4_2
    L18_2 = L14_2
    L15_2(L16_2, L17_2, L18_2)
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

L11_1.fill_element_layout = L13_1

function L13_1(A0_2)
  local L1_2
end

L11_1.on_show_modal = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L11_1.on_close = L13_1

function L13_1(A0_2, A1_2)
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

L11_1.setup_league_info = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L11_1.is_my_league = L13_1

function L13_1(A0_2)
  local L1_2
end

L11_1.resize_tab = L13_1
return L11_1

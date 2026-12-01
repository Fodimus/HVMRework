local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.busy_indicator"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.player_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.message_box"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.rewards_fill"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.utils"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.top.player_tab"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L12_1
L13_1 = L13_1(L14_1)
L13_1.name = "tournament_top_tab"

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.type
  if L1_2 == "cup" then
    L1_2 = TRSTR
    L1_2 = L1_2["tournament.top.cup_popup"]
    return L1_2
  else
    L1_2 = A0_2.type
    if L1_2 == "relic" then
      L1_2 = L11_1.get_relic_action_descr
      L2_2 = A0_2.id
      return L1_2(L2_2)
    else
      L1_2 = A0_2.type
      if L1_2 == "quantums_chest" then
        L1_2 = L11_1.get_pairs_chest_descr
        L2_2 = A0_2
        return L1_2(L2_2)
      end
    end
  end
  L1_2 = ""
  return L1_2
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/tournament/top_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.element_layout = "ui/tournament/top_player_cell.layout"
  A0_2.time = 0
end

L13_1._init = L15_1

function L15_1(A0_2)
  local L1_2
end

L13_1.configure_tabs = L15_1

function L15_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L1_2 = L1_2.tournament
  L2_2 = L2_1.instance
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
  L3_2 = L10_1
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
    L4_2 = "[tournament top] invalid season_id"
    L3_2(L4_2)
    return
  end
  L3_2 = L7_1.tournament_seasons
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

L13_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2
end

L13_1.update_timer = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.tournament
  L2_2 = L1_2
  L1_2 = L1_2.get_tournament_top
  L3_2 = A0_2.season_id
  L4_2 = A0_2.league
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2)
  if not L1_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "not res in get_tournament_top "
    L5_2 = L2_2.error
    L3_2(L4_2, L5_2)
    L3_2 = nil
    return L3_2
  end
  return L2_2
end

L13_1.get_top = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_data_loaded
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_header
  L1_2(L2_2)
end

L13_1.on_data_loaded = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "user_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = L2_1.instance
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
  L7_2 = L2_1.instance
  L7_2 = L7_2.avatar
  L6_2.avatar = L7_2
  L7_2 = L2_1.instance
  L7_2 = L7_2.user_id
  L6_2.uid = L7_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "user_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.get_user_name
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = L3_1.setup_guild_name
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "user_guild_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.get_guild_name
  L6_2, L7_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2)
end

L13_1.setup_header = L15_1

function L15_1(A0_2)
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

L13_1.update_header = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = nil
  L4_2 = A1_2.i
  if L4_2 then
    L4_2 = A1_2.i
    if 0 < L4_2 then
      L4_2 = is_me
      if L4_2 then
        L4_2 = L2_1.instance
        L5_2 = L4_2
        L4_2 = L4_2.get_guild_name
        L4_2 = L4_2(L5_2)
        L3_2 = L4_2
      else
        L4_2 = A2_2.squads
        L5_2 = tostring
        L6_2 = A1_2.i
        L5_2 = L5_2(L6_2)
        L4_2 = L4_2[L5_2]
        L3_2 = L4_2.n
        L4_2 = L4_1.get_guild_name_or_banned_name
        L5_2 = L3_2
        L6_2 = L2_1.instance
        L6_2 = L6_2.guild
        L7_2 = L6_2
        L6_2 = L6_2.is_my_guild
        L8_2 = A1_2.i
        L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
        L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
        L3_2 = L4_2
      end
      A1_2.i = L3_2
    end
  end
  return A1_2
end

L13_1.parse_data = L15_1

function L15_1(A0_2, A1_2)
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
    L10_2 = L2_1.instance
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
      L11_2 = L2_1.instance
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

L13_1.load_data = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.season_def
  if not L1_2 then
    return
  end
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.setup_list
  L2_2 = A0_2
  L1_2(L2_2)
end

L13_1.setup_list = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "self_selected_bg"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L4_1.setup_top_element_bg
  L5_2 = L3_2
  L6_2 = A2_2.uid
  L7_2 = L2_1.instance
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
  L6_2 = L3_1.fill_player_cell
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
  L6_2 = L4_1.get_name_or_banned_name
  L7_2 = A2_2.n
  L8_2 = A2_2.uid
  L9_2 = L2_1.instance
  L9_2 = L9_2.user_id
  L8_2 = L8_2 == L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_1.name_shrinker
  L8_2 = L4_2
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L7_2 = ""
  end
  L4_2.caption = L7_2
  L7_2 = nil
  L7_2 = A2_2.i
  L8_2 = L3_1.setup_guild_name
  L9_2 = L5_2
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

L13_1.update_cell = L15_1

function L15_1(A0_2, A1_2)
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

L13_1.get_rewards = L15_1

function L15_1(A0_2, A1_2, A2_2)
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
  L6_2 = A2_2.relic_quality
  if L6_2 then
    L6_2 = A2_2.relic_quality
    if L6_2 ~= 0 then
      L6_2 = A2_2.relic_stars
      if L6_2 then
        L6_2 = A2_2.relic_stars
        if L6_2 ~= 0 then
          L6_2 = A0_2.season_def
          L6_2 = L6_2.relic_skill
          if L6_2 then
            L6_2 = L7_1
            L7_2 = L6_2
            L6_2 = L6_2.get_relic_def
            L8_2 = A0_2.season_def
            L8_2 = L8_2.relic_skill
            L9_2 = A2_2.relic_quality
            L10_2 = A2_2.relic_stars
            L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
            if L6_2 then
              L7_2 = table
              L7_2 = L7_2.insert
              L8_2 = L5_2
              L9_2 = {}
              L9_2.type = "relic"
              L9_2.count = 1
              L10_2 = L6_2.id
              L9_2.id = L10_2
              L7_2(L8_2, L9_2)
            else
              L7_2 = log
              L7_2 = L7_2.error
              L8_2 = "not found relic:"
              L9_2 = A2_2.relic_id
              L10_2 = "for tournament season:"
              L11_2 = A0_2.season_id
              L7_2(L8_2, L9_2, L10_2, L11_2)
            end
          end
        end
      end
    end
  end
  L6_2 = A2_2.type
  if L6_2 then
    L6_2 = A2_2.amount
    if L6_2 then
      L6_2 = A2_2.amount
      if 0 < L6_2 then
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = L5_2
        L8_2 = {}
        L9_2 = L6_1.reward_type
        L9_2 = L9_2._tostring
        L10_2 = A2_2.type
        L9_2 = L9_2[L10_2]
        L8_2.type = L9_2
        L9_2 = A2_2.amount
        L8_2.count = L9_2
        L6_2(L7_2, L8_2)
      end
    end
  end
  L6_2 = A2_2.chest_id
  if L6_2 then
    L6_2 = A2_2.chest_id
    if L6_2 ~= 0 then
      L6_2 = L2_1.instance
      L6_2 = L6_2.ds
      L6_2 = L6_2.pair_chests
      L7_2 = A2_2.chest_id
      L6_2 = L6_2[L7_2]
      L7_2 = L6_2
      L6_2 = L6_2.get_quantums_configuration
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L5_2
      L11_2 = {}
      L11_2.type = "quantums_chest"
      L12_2 = L6_2 * L7_2
      L11_2.count = L12_2
      L12_2 = A2_2.chest_id
      L11_2.id = L12_2
      L9_2(L10_2, L11_2)
    end
  end
  L6_2 = A2_2.place
  if L6_2 and L6_2 <= 3 then
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L5_2
    L9_2 = {}
    L9_2.type = "cup"
    L9_2.place = L6_2
    L11_2 = A0_2
    L10_2 = A0_2.has_leagues
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L10_2 = A0_2.league
      if L10_2 then
        goto lbl_117
      end
    end
    L10_2 = 0
    ::lbl_117::
    L9_2.league = L10_2
    L10_2 = {}
    L10_2.type = "tournament"
    L11_2 = A0_2.reskin
    L10_2.reskin = L11_2
    L9_2.tournament = L10_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = {}
  L8_2 = A0_2.popup
  L7_2.popup = L8_2
  L8_2 = L14_1
  L7_2.get_popup_text = L8_2
  L8_2 = L9_1.fill_reawrds_with_cup
  L9_2 = L3_2
  L10_2 = L5_2
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
end

L13_1.fill_list_rewards = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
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
  L12_2 = L5_1.int_to_string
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

L13_1.fill_element_layout = L15_1

function L15_1(A0_2)
  local L1_2
end

L13_1.on_show_modal = L15_1

function L15_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L13_1.on_close = L15_1

function L15_1(A0_2, A1_2)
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
  L9_2 = L7_1.tournament_leagues
  L9_2 = L9_2.by_id
  L10_2 = A0_2.league
  L9_2 = L9_2[L10_2]
  L9_2 = L9_2.level_from
  L7_2.min_lvl = L9_2
  L9_2 = L7_1.tournament_leagues
  L9_2 = L9_2.by_id
  L10_2 = A0_2.league
  L9_2 = L9_2[L10_2]
  L9_2 = L9_2.level_to
  L7_2.max_lvl = L9_2
  L7_2[1] = L8_2
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
end

L13_1.on_league_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "prev_top"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = L1_2.stateSelected
  if L1_2 then
    L1_2 = L2_1.instance
    L1_2 = L1_2.tournament
    L2_2 = L1_2
    L1_2 = L1_2.get_prev_league
    L3_2 = L2_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
    L2_2 = require
    L3_2 = "window.tournament.top_tab_prev"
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

L13_1.on_prev_top_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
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

L13_1.setup_league_info = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = A0_2.season_id
  L1_2 = L1_2 ~= 1
  return L1_2
end

L13_1.has_leagues = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L13_1.is_my_league = L15_1

function L15_1(A0_2)
  local L1_2
end

L13_1.resize_tab = L15_1
return L13_1

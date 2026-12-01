local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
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
L4_1 = "ui.guild_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.guild.guild_info"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.challenge.top_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.challenge.reward_popup"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L5_1
L7_1 = L7_1(L8_1)
L7_1.name = "challenge_guild_top_modal"

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/challenge/top_modal.layout"
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L6_1
  L2_2 = A0_2.root
  L1_2 = L1_2(L2_2)
  A0_2.frame_popup = L1_2
end

L7_1.on_show = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L1_2.cmd = "get_squad_challenge_group"
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.at = L2_2
  return L1_2
end

L7_1.get_challenge_group = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/challenge/guild_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2, L6_2)
end

L7_1.load_cell_layout = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.setup_gui
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "challenge_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "league_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.width
  L4_2 = L1_2.height
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.size = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "find"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "members"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "goal_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "description"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "league_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2.width
  L5_2 = L2_2.left
  L4_2 = L4_2 - L5_2
  L4_2 = L4_2 - 10
  L5_2 = L2_2.height
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.size = L3_2
end

L7_1.setup_gui = L8_1

function L8_1(A0_2)
  local L1_2
end

L7_1.setup_goal_panel = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.current_challenge
  L2_2 = L2_2.group
  L3_2 = A1_2.current_challenge_status
  A0_2.current_challenge_status = L3_2
  L3_2 = A1_2.current_challenge
  L3_2 = L3_2.league
  A0_2.league = L3_2
  L3_2 = L1_1.challenges
  L3_2 = L3_2.by_id
  L4_2 = A1_2.current_challenge
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  A0_2.challenge_def = L3_2
  L3_2 = {}
  A0_2.players = L3_2
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.challenge
    L2_3 = L2_3.place
    if not L2_3 then
      L2_3 = 100500
    end
    L3_3 = A1_3.challenge
    L3_3 = L3_3.place
    if not L3_3 then
      L3_3 = 100500
    end
    L4_3 = L2_3 < L3_3
    return L4_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = json
    L8_2 = L8_2.decode
    L9_2 = L7_2.badge
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L9_2 = type
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      if L9_2 == "table" then
        L9_2 = L8_2.bg
        if L9_2 then
          goto lbl_44
        end
        L9_2 = L8_2.fg
        if L9_2 then
          goto lbl_44
        end
      end
    end
    L9_2 = _G
    L8_2 = L9_2.default_guild_badge
    ::lbl_44::
    L9_2 = A0_2.players
    L10_2 = {}
    L11_2 = L7_2.id
    L10_2.id = L11_2
    L11_2 = L7_2.name
    L10_2.name = L11_2
    L10_2.badge = L8_2
    L11_2 = L7_2.challenge
    L11_2 = L11_2.place
    if not L11_2 then
      L11_2 = 0
    end
    L10_2.p = L11_2
    L11_2 = L7_2.challenge
    L11_2 = L11_2.scores
    L10_2.pnt = L11_2
    L11_2 = L7_2.challenge
    L11_2 = L11_2.league_change
    L10_2.change = L11_2
    L9_2[L6_2] = L10_2
    L9_2 = L2_1.instance
    L9_2 = L9_2.guild
    L10_2 = L9_2
    L9_2 = L9_2.is_my_guild
    L11_2 = L7_2.id
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      A0_2.self_index = L6_2
      L9_2 = L7_2.challenge
      L9_2 = L9_2.place
      if not L9_2 then
        L9_2 = 0
      end
      A0_2.self_place = L9_2
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.create_gathered_info
  L3_2(L4_2)
end

L7_1.fill_list = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L3_1.fill_layout
  L4_2 = A1_2
  L5_2 = A2_2
  L6_2 = A2_2.id
  L7_2 = L2_1.instance
  L7_2 = L7_2.guild
  L7_2 = L7_2.id
  L6_2 = L6_2 == L7_2
  L3_2(L4_2, L5_2, L6_2)
end

L7_1.update_cell = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  if A1_2 and 0 < A1_2 then
    L2_2 = A0_2.challenge_def
    L2_2 = L2_2.rewards
    L2_2 = L2_2.leagues
    L2_2 = L2_2.by_league
    L3_2 = A0_2.league
    L2_2 = L2_2[L3_2]
    L2_2 = L2_2.places
    L2_2 = L2_2[A1_2]
    return L2_2
  else
    L2_2 = nil
    return L2_2
  end
end

L7_1.get_rewards = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1
  L3_2 = A1_2.id
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L7_1.show_info = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A2_2.change
  if L3_2 then
    L3_2 = tonumber
    L4_2 = A2_2.change
    L3_2 = L3_2(L4_2)
    if L3_2 == -1 then
      L4_2 = A1_2
      L3_2 = A1_2.findWidget
      L5_2 = "down"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.visible = true
      L4_2 = A1_2
      L3_2 = A1_2.findWidget
      L5_2 = "up"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.visible = false
      L3_2 = A0_2.challenge_def
      L3_2 = L3_2.rewards
      L3_2 = L3_2.leagues
      L3_2 = L3_2.by_league_sorted
      L4_2 = A0_2.challenge_def
      L4_2 = L4_2.rewards
      L4_2 = L4_2.leagues
      L4_2 = L4_2.by_league_sorted
      L4_2 = #L4_2
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.league
      L5_2 = A1_2
      L4_2 = A1_2.findWidget
      L6_2 = "down_league"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = images
      L5_2 = L5_2.icons
      L5_2 = L5_2.challenge
      L6_2 = "league_"
      L7_2 = math
      L7_2 = L7_2.min
      L8_2 = A0_2.league
      L8_2 = L8_2 + 1
      L9_2 = L3_2
      L7_2 = L7_2(L8_2, L9_2)
      L6_2 = L6_2 .. L7_2
      L5_2 = L5_2[L6_2]
      L4_2.image = L5_2
  end
  else
    L3_2 = A2_2.change
    if L3_2 then
      L3_2 = tonumber
      L4_2 = A2_2.change
      L3_2 = L3_2(L4_2)
      if L3_2 == 1 then
        L4_2 = A1_2
        L3_2 = A1_2.findWidget
        L5_2 = "up"
        L3_2 = L3_2(L4_2, L5_2)
        L3_2.visible = true
        L4_2 = A1_2
        L3_2 = A1_2.findWidget
        L5_2 = "down"
        L3_2 = L3_2(L4_2, L5_2)
        L3_2.visible = false
        L4_2 = A1_2
        L3_2 = A1_2.findWidget
        L5_2 = "up_league"
        L3_2 = L3_2(L4_2, L5_2)
        L4_2 = images
        L4_2 = L4_2.icons
        L4_2 = L4_2.challenge
        L5_2 = "league_"
        L6_2 = math
        L6_2 = L6_2.max
        L7_2 = A0_2.league
        L7_2 = L7_2 - 1
        L8_2 = 1
        L6_2 = L6_2(L7_2, L8_2)
        L5_2 = L5_2 .. L6_2
        L4_2 = L4_2[L5_2]
        L3_2.image = L4_2
    end
    else
      L4_2 = A1_2
      L3_2 = A1_2.findWidget
      L5_2 = "down"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.visible = false
      L4_2 = A1_2
      L3_2 = A1_2.findWidget
      L5_2 = "up"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.visible = false
    end
  end
end

L7_1.top_delegate_arrow = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.guild
  L4_2 = L2_2
  L3_2 = L2_2.is_joined
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L2_1.instance
    L3_2 = L3_2.guild
    L3_2 = L3_2.id
    L5_2 = A0_2
    L4_2 = A0_2.get_challenge_task_icon
    L6_2 = A0_2.challenge_def
    L6_2 = L6_2.task_id
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.get_rewards
    L7_2 = A0_2.self_place
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = require
    L7_2 = "window.challenge.guild_challenge_members_modal"
    L6_2 = L6_2(L7_2)
    L7_2 = L3_2
    L8_2 = L4_2
    L9_2 = A0_2.challenge_def
    L10_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L8_2 = L6_2
    L7_2 = L6_2.show
    L7_2(L8_2)
  else
    L3_2 = A0_2.notification_popup
    if L3_2 then
      L3_2 = A0_2.notification_popup
      L4_2 = L3_2
      L3_2 = L3_2.show_on_widget
      L5_2 = A1_2
      L6_2 = TRSTR
      L6_2 = L6_2["guild_challenge.top.not_in_squad"]
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L7_1.on_members_MouseButtonClick = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = 4
  return L1_2
end

L7_1.get_gathered_limit = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.frame_popup
  if L1_2 then
    L1_2 = A0_2.frame_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.on_close = L8_1
return L7_1

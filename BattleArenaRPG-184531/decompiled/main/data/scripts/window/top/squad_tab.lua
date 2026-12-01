local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.top.top_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.guild.guild_info"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.guild_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.context"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rewards_fill"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.defs"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1.base_tab
L11_1 = L11_1(L12_1)
L11_1.name = "squad"
L12_1 = false

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.element_layout = "ui/top/squad_cell.layout"
  A0_2.self_index = -1
  A0_2.self_place = "-"
  L3_2 = {}
  A0_2.reward = L3_2
  L3_2 = A0_2.reward
  L4_2 = {}
  L4_2.id = 0
  L5_2 = L9_1.reward_type
  L5_2 = L5_2.money
  L4_2.type = L5_2
  L4_2.amount = 5000
  L3_2[1] = L4_2
  L3_2 = A0_2.reward
  L4_2 = {}
  L4_2.id = 0
  L5_2 = L9_1.reward_type
  L5_2 = L5_2.gems
  L4_2.type = L5_2
  L4_2.amount = 100
  L3_2[2] = L4_2
  L3_2 = A0_2.reward
  L4_2 = {}
  L4_2.id = 0
  L5_2 = L9_1.reward_type
  L5_2 = L5_2.money
  L4_2.type = L5_2
  L4_2.amount = 500
  L3_2[3] = L4_2
end

L11_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_my_guild
  L1_2(L2_2)
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_header
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_header
  L1_2(L2_2)
end

L11_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_my_guild
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_header
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L3_2 = L1_2
  L2_2 = L1_2.redrawAllItems
  L2_2(L3_2)
end

L11_1.on_show_modal = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_header
  L1_2(L2_2)
end

L11_1.on_data_loaded = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._setuped
  if L1_2 then
    return
  end
  A0_2._setuped = true
  L1_2 = L12_1
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "competition_no"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    L1_2 = 1
    L2_2 = 3
    L3_2 = 1
    for L4_2 = L1_2, L2_2, L3_2 do
      L5_2 = L8_1.create_one_reward
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "reward_container_"
      L9_2 = L4_2
      L8_2 = L8_2 .. L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = {}
      L7_2.x = 0
      L7_2.y = 0
      L8_2 = A0_2.reward
      L8_2 = L8_2[L4_2]
      L5_2(L6_2, L7_2, L8_2)
    end
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "competition_yes"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "find"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = {}
    L3_2 = L1_2.position
    L3_2 = L3_2.left
    L4_2 = 38
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    L1_2.position = L2_2
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "scroll_w"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = {}
    L4_2 = L2_2.position
    L4_2 = L4_2.left
    L5_2 = 73
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.position = L3_2
    L3_2 = {}
    L4_2 = L2_2.size
    L4_2 = L4_2.width
    L5_2 = 224
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.size = L3_2
  end
end

L11_1.setup_header = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L12_1
  if L1_2 then
    L1_2 = A0_2.time_to_finish
    if L1_2 then
      L1_2 = L7_1.instance
      L2_2 = L1_2
      L1_2 = L1_2.server_time
      L1_2 = L1_2(L2_2)
      L2_2 = math
      L2_2 = L2_2.max
      L3_2 = A0_2.time_to_finish
      L3_2 = L3_2 - L1_2
      L4_2 = 0
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "time"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = L4_1.timediff_tostring
      L5_2 = L2_2
      L4_2 = L4_2(L5_2)
      L3_2.caption = L4_2
    else
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "time"
      L1_2 = L1_2(L2_2, L3_2)
      L1_2.caption = ""
    end
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "in_guild_panel"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "find"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "not_in_guild_panel"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L7_1.instance
    L4_2 = L4_2.guild
    L5_2 = L4_2
    L4_2 = L4_2.is_joined
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L1_2.visible = false
      L2_2.visible = false
      L3_2.visible = true
      return
    end
    L1_2.visible = true
    L2_2.visible = true
    L3_2.visible = false
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "own_guild_name"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L7_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.get_guild_name
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
    L4_2 = L7_1.instance
    L4_2 = L4_2.guild
    L4_2 = L4_2.self_guild_info
    if L4_2 then
      L4_2 = L7_1.instance
      L4_2 = L4_2.guild
      L4_2 = L4_2.self_guild_info
      L4_2 = L4_2.total_fame
    end
    if L4_2 then
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "own_guild_rank"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = true
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "own_guild_rank"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["top.own_guild_rank"]
      L7_2.point = L4_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L5_2.caption = L6_2
    else
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "own_guild_rank"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = false
    end
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "own_guild_icon"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L6_1.setup_guild_icon
    L7_2 = L5_2
    L8_2 = L7_1.instance
    L8_2 = L8_2.guild
    L9_2 = L8_2
    L8_2 = L8_2.get_badge
    L8_2 = L8_2(L9_2)
    L9_2 = false
    L10_2 = L7_1.instance
    L10_2 = L10_2.guild
    L10_2 = L10_2.id
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = L5_2.left
    if L6_2 then
      L9_2 = 2
      if L9_2 then
        goto lbl_122
      end
    end
    L9_2 = 4
    ::lbl_122::
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.position = L7_2
    L7_2 = A0_2.self_index
    if L7_2 ~= -1 then
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "own_rating"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = A0_2.self_place
      L7_2.caption = L8_2
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "arrow"
      L7_2 = L7_2(L8_2, L9_2)
      L7_2.visible = true
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "rating_diff"
      L7_2 = L7_2(L8_2, L9_2)
      L7_2.visible = true
      L8_2 = A0_2
      L7_2 = A0_2.fill_rating
      L9_2 = A0_2.root
      L10_2 = A0_2.elements
      L11_2 = A0_2.self_index
      L10_2 = L10_2[L11_2]
      L7_2(L8_2, L9_2, L10_2)
    else
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "own_rating"
      L7_2 = L7_2(L8_2, L9_2)
      L7_2.caption = "-"
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "arrow"
      L7_2 = L7_2(L8_2, L9_2)
      L7_2.visible = false
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "rating_diff"
      L7_2 = L7_2(L8_2, L9_2)
      L7_2.visible = false
    end
  end
end

L11_1.fill_header = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.fill_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.self_index = -1
  A0_2.self_place = "-"
  L1_2 = L7_1.instance
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.is_joined
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L7_1.instance
    L1_2 = L1_2.guild
    L1_2 = L1_2.id
    L2_2 = ipairs
    L3_2 = A0_2.elements
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.id
      if L7_2 == L1_2 then
        A0_2.self_index = L5_2
        L7_2 = tostring
        L8_2 = L6_2.place
        L7_2 = L7_2(L8_2)
        if not L7_2 then
          L7_2 = A0_2.self_place
        end
        A0_2.self_place = L7_2
        break
      end
    end
  end
end

L11_1.setup_my_guild = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.top_data
  if not L1_2 then
    L1_2 = L7_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.get_squad_top
    L1_2 = L1_2(L2_2)
    A0_2.top_data = L1_2
  end
  L1_2 = A0_2.top_data
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = {}
  A0_2.elements = L1_2
  L1_2 = ipairs
  L2_2 = A0_2.top_data
  L2_2 = L2_2.top500
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.top_data
    L6_2 = L6_2.squads
    L7_2 = tostring
    L8_2 = L5_2.id
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2[L7_2]
    L7_2 = {}
    L8_2 = L5_2.id
    L7_2.id = L8_2
    L8_2 = L6_2.n
    L7_2.name = L8_2
    L8_2 = L5_2.t
    L7_2.type = L8_2
    L8_2 = L5_2.f
    L7_2.fame = L8_2
    L8_2 = L5_2.m
    L7_2.members_count = L8_2
    L8_2 = L5_2.p
    L7_2.place = L8_2
    L8_2 = L5_2.o
    L7_2.old_place = L8_2
    L8_2 = L5_2.challenges_cups
    L7_2.challenges_cups = L8_2
    L8_2 = L5_2.boss_cups
    L7_2.boss_cups = L8_2
    L8_2 = L5_2.clanwar_cups
    L7_2.clanwar_cups = L8_2
    L8_2 = L5_2.festive_cups
    L7_2.festive_cups = L8_2
    L8_2 = L5_2.demon_cups
    L7_2.depths_chaos_event_cups = L8_2
    L8_2 = L6_2.b
    if L8_2 then
      L9_2 = type
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      if L9_2 == "table" then
        L9_2 = L8_2.bg
        if L9_2 then
          goto lbl_67
        end
        L9_2 = L8_2.fg
        if L9_2 then
          goto lbl_67
        end
      end
    end
    L9_2 = _G
    L8_2 = L9_2.default_guild_badge
    ::lbl_67::
    L7_2.badge = L8_2
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.elements
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
  end
  L1_2 = A0_2.top_data
  L1_2 = L1_2.top_excerpt
  if L1_2 then
    L1_2 = ipairs
    L2_2 = A0_2.top_data
    L2_2 = L2_2.top_excerpt
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = A0_2.top_data
      L6_2 = L6_2.squads
      L7_2 = tostring
      L8_2 = L5_2.id
      L7_2 = L7_2(L8_2)
      L6_2 = L6_2[L7_2]
      L7_2 = {}
      L8_2 = L5_2.id
      L7_2.id = L8_2
      L8_2 = L6_2.n
      L7_2.name = L8_2
      L8_2 = L5_2.t
      L7_2.type = L8_2
      L8_2 = L5_2.f
      L7_2.fame = L8_2
      L8_2 = L5_2.m
      L7_2.members_count = L8_2
      L8_2 = L5_2.p
      L7_2.place = L8_2
      L8_2 = L5_2.o
      L7_2.old_place = L8_2
      L8_2 = L6_2.b
      if L8_2 then
        L9_2 = type
        L10_2 = L5_2.badge
        L9_2 = L9_2(L10_2)
        if L9_2 == "table" then
          L9_2 = L8_2.bg
          if L9_2 then
            goto lbl_121
          end
          L9_2 = L8_2.fg
          if L9_2 then
            goto lbl_121
          end
        end
      end
      L9_2 = _G
      L8_2 = L9_2.default_guild_badge
      ::lbl_121::
      L7_2.badge = L8_2
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.elements
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_my_guild
  L1_2(L2_2)
  L1_2 = L12_1
  if L1_2 then
    L1_2 = L4_1.parse_date_time
    L2_2 = A0_2.top_data
    L2_2 = L2_2.last_tournament_date
    L1_2 = L1_2(L2_2)
    L2_2 = L4_1.time_to_timestamp
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.top_data
    L3_2 = L3_2.tournament_length
    L3_2 = 86400 * L3_2
    L3_2 = L2_2 + L3_2
    A0_2.time_to_finish = L3_2
  end
  L1_2 = true
  return L1_2
end

L11_1.load_data = L13_1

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
  L5_2 = A2_2.old_place
  L6_2 = A2_2.place
  L5_2 = L5_2 - L6_2
  if 0 < L5_2 then
    L3_2.visible = true
    L4_2.visible = true
    L7_2 = L3_2
    L6_2 = L3_2.changeWidgetSkin
    L8_2 = "nx_top_arrow_up"
    L6_2(L7_2, L8_2)
    L6_2 = "#25de43+"
    L7_2 = L3_1.int_to_string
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
    L7_2 = L3_1.int_to_string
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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A1_2
  L3_2 = A1_2.findSkinWidget
  L5_2 = "challenge_cups"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.destroyAllChilds
  L4_2(L5_2)
  L3_2.visible = true
  L4_2 = A2_2.challenges_cups
  L4_2 = next
  L5_2 = A2_2.challenges_cups
  L4_2 = L4_2(L5_2)
  L4_2 = not L4_2 or L4_2
  L5_2 = A2_2.boss_cups
  L5_2 = next
  L6_2 = A2_2.boss_cups
  L5_2 = L5_2(L6_2)
  L5_2 = not L5_2 or L5_2
  L6_2 = A2_2.clanwar_cups
  L6_2 = next
  L7_2 = A2_2.clanwar_cups
  L6_2 = L6_2(L7_2)
  L6_2 = not L6_2 or L6_2
  L7_2 = A2_2.festive_cups
  L7_2 = A2_2.festive_cups
  L7_2 = L7_2[1]
  L7_2 = not L7_2 or L7_2
  L8_2 = A2_2.depths_chaos_event_cups
  L8_2 = next
  L9_2 = A2_2.depths_chaos_event_cups
  L8_2 = L8_2(L9_2)
  L8_2 = not L8_2 or L8_2
  if L4_2 and L5_2 and L6_2 and L7_2 and L8_2 then
    L3_2.visible = false
    return
  end
  L9_2 = {}
  L10_2 = pairs
  L11_2 = A2_2.challenges_cups
  if not L11_2 then
    L11_2 = {}
  end
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L9_2
    L17_2 = {}
    L18_2 = L14_2.league
    L17_2.league = L18_2
    L18_2 = L14_2.place
    L17_2.place = L18_2
    L17_2.cups = L14_2
    L18_2 = L14_2.challenge_id
    L17_2.challenge_id = L18_2
    L17_2.type = "challenge"
    L17_2.sort_type = 1
    L18_2 = L14_2.champion
    L17_2.champion = L18_2
    L15_2(L16_2, L17_2)
  end
  L10_2 = pairs
  L11_2 = A2_2.boss_cups
  if not L11_2 then
    L11_2 = {}
  end
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L9_2
    L17_2 = {}
    L18_2 = L14_2.league
    L17_2.league = L18_2
    L18_2 = L14_2.place
    L17_2.place = L18_2
    L17_2.cups = L14_2
    L18_2 = L14_2.challenge_id
    L17_2.challenge_id = L18_2
    L17_2.type = "boss"
    L17_2.sort_type = 1
    L17_2.champion = 0
    L15_2(L16_2, L17_2)
  end
  L10_2 = pairs
  L11_2 = A2_2.clanwar_cups
  if not L11_2 then
    L11_2 = {}
  end
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L9_2
    L17_2 = {}
    L18_2 = L14_2.league
    L17_2.league = L18_2
    L18_2 = L14_2.place
    L17_2.place = L18_2
    L17_2.cups = L14_2
    L18_2 = L14_2.challenge_id
    L17_2.challenge_id = L18_2
    L17_2.type = "clanwar"
    L17_2.sort_type = 2
    L17_2.champion = 0
    L15_2(L16_2, L17_2)
  end
  L10_2 = pairs
  L11_2 = A2_2.festive_cups
  if not L11_2 then
    L11_2 = {}
  end
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L10_1.festive_event
    L15_2 = L15_2.by_id
    L16_2 = L14_2.challenge_id
    if not L16_2 then
      L16_2 = 1
    end
    L15_2 = L15_2[L16_2]
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L9_2
    L18_2 = {}
    L19_2 = L14_2.league
    L18_2.league = L19_2
    L19_2 = L14_2.place
    L18_2.place = L19_2
    L18_2.cups = L14_2
    L19_2 = L14_2.challenge_id
    if not L19_2 then
      L19_2 = 1
    end
    L18_2.challenge_id = L19_2
    L18_2.type = "festive"
    L18_2.sort_type = 2
    L18_2.champion = 0
    L19_2 = L15_2.reskin
    L18_2.reskin = L19_2
    L16_2(L17_2, L18_2)
  end
  L10_2 = pairs
  L11_2 = A2_2.depths_chaos_event_cups
  if not L11_2 then
    L11_2 = {}
  end
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L9_2
    L17_2 = {}
    L18_2 = L14_2.league
    L17_2.league = L18_2
    L18_2 = L14_2.place
    L17_2.place = L18_2
    L18_2 = L14_2.challenge_id
    L17_2.challenge_id = L18_2
    L17_2.type = "depths_chaos_event"
    L17_2.sort_type = 2
    L17_2.champion = 0
    L18_2 = L14_2.reskin
    L17_2.reskin = L18_2
    L15_2(L16_2, L17_2)
  end
  L10_2 = L5_1.merge_same_cups_array
  L11_2 = L9_2
  L10_2 = L10_2(L11_2)
  L9_2 = L10_2
  L10_2 = L9_2[1]
  L11_2 = L5_1.create_guild_cup_widget
  L12_2 = L3_2
  L13_2 = {}
  L13_2.cup = L10_2
  L14_2 = {}
  L15_2 = 1
  L16_2 = 0
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L13_2.pos = L14_2
  L14_2 = {}
  L15_2 = 26
  L16_2 = 28
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L13_2.size = L14_2
  L11_2(L12_2, L13_2)
  L3_2.visible = true
end

L11_1.fill_cups = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "self_selected_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L5_1.setup_top_element_bg
  L6_2 = L4_2
  L7_2 = A2_2.id
  L8_2 = L7_1.instance
  L8_2 = L8_2.guild
  L8_2 = L8_2.id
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
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "index"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A2_2.place
  L10_2 = A3_2 + 1
  L11_2 = A0_2.self_index
  L10_2 = L10_2 == L11_2
  L6_2.selected = L10_2
  L10_2 = A3_2 + 1
  L11_2 = A0_2.self_index
  if L10_2 ~= L11_2 then
    L7_2.visible = false
  end
  L10_2 = L3_1.int_to_string
  L11_2 = L9_2
  L10_2 = L10_2(L11_2)
  L8_2.caption = L10_2
  L11_2 = A0_2
  L10_2 = A0_2.fill_rating
  L12_2 = A1_2
  L13_2 = A2_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = L6_1.fill_layout
  L11_2 = A1_2
  L12_2 = A2_2
  L13_2 = A2_2.id
  L14_2 = L7_1.instance
  L14_2 = L14_2.guild
  L14_2 = L14_2.id
  L13_2 = L13_2 == L14_2
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "info"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L10_2
  L10_2 = L10_2.eventMouseButtonClick
  
  function L12_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_element_click
    L2_3 = A2_2
    L0_3(L1_3, L2_3)
  end
  
  L10_2(L11_2, L12_2)
  L11_2 = A0_2
  L10_2 = A0_2.fill_cups
  L12_2 = A1_2
  L13_2 = A2_2
  L10_2(L11_2, L12_2, L13_2)
end

L11_1.fill_element_layout = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1
  L3_2 = A1_2.id
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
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
    L1_2 = L7_1.instance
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

L11_1.on_find_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time_to_finish
  if L2_2 then
    L2_2 = L7_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = math
    L3_2 = L3_2.max
    L4_2 = A0_2.time_to_finish
    L4_2 = L4_2 - L2_2
    L5_2 = 0
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "time"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_1.timediff_tostring
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  end
end

L11_1.update = L13_1
return L11_1

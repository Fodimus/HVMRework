local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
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
L5_1 = "ui.guild_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.guild.manage.guild_members_delegate"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L8_1 = L8_1()
L8_1.widgetType = 1
L8_1.size = 36

function L9_1(A0_2, A1_2, A2_2, A3_2)
  A0_2.index = A2_2
  A0_2.data = A1_2
  A0_2.window = A3_2
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "base_container"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "separator_container"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L2_2.visible = true
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "index"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.index
  if L5_2 then
    L5_2 = L5_1.int_to_string
    L6_2 = A0_2.index
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_21
    end
  end
  L5_2 = "-"
  ::lbl_21::
  L4_2.caption = L5_2
  L4_2 = L2_1.fill_player_cell
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "user_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.data
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.data
  L4_2 = L4_2.name
  L5_2 = A0_2.window
  L5_2 = L5_2.my_guild
  if not L5_2 then
    L5_2 = L3_1.get_name_or_banned_name
    L6_2 = L4_2
    L7_2 = A0_2.data
    L7_2 = L7_2.uid
    L8_2 = L1_1.instance
    L8_2 = L8_2.user_id
    L7_2 = L7_2 == L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
  end
  L5_2 = L3_1.set_shrinked_name
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "user_name"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.data
  L5_2 = L5_2.leave_event
  if L5_2 then
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "user_role"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L6_2 = L6_2["guild.user_left_guild"]
    L5_2.caption = L6_2
  else
    L5_2 = A0_2.data
    L5_2 = L5_2.role
    if L5_2 then
      L5_2 = A0_2.data
      L5_2 = L5_2.festive_active
      if L5_2 then
        L6_2 = A1_2
        L5_2 = A1_2.findWidget
        L7_2 = "user_role"
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = L4_1.get_hq_member_role
        L7_2 = A0_2.data
        L7_2 = L7_2.role
        L6_2 = L6_2(L7_2)
        L5_2.caption = L6_2
      else
        L6_2 = A1_2
        L5_2 = A1_2.findWidget
        L7_2 = "user_role"
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = TRSTR
        L6_2 = L6_2["challenge.league.0.name"]
        L5_2.caption = L6_2
      end
    end
  end
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "user_rating"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rating_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = TRSTR
  L8_2 = "festive_event.members_rating_title."
  L9_2 = A0_2.window
  L9_2 = L9_2.reskin
  L8_2 = L8_2 .. L9_2
  L7_2 = L7_2[L8_2]
  L6_2.caption = L7_2
  L6_2 = A0_2.data
  L6_2 = L6_2.festive_score
  if not L6_2 then
    L6_2 = 0
  end
  if 0 < L6_2 then
    L7_2 = A0_2.window
    L7_2 = L7_2.different_action
    if not L7_2 then
      L5_2.caption = L6_2
      L7_2 = MyGUI
      L7_2 = L7_2.Align
      L7_2 = L7_2.parse
      L8_2 = "Left VCenter"
      L7_2 = L7_2(L8_2)
      L5_2.textAlign = L7_2
  end
  else
    L5_2.caption = "-"
    L7_2 = MyGUI
    L7_2 = L7_2.Align
    L7_2 = L7_2.parse
    L8_2 = "Center"
    L7_2 = L7_2(L8_2)
    L5_2.textAlign = L7_2
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "bg"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.data
  L8_2 = L8_2.festive_active
  L7_2.enabled = L8_2
  L8_2 = L3_1.setup_top_element_bg
  L9_2 = L7_2
  L10_2 = A0_2.data
  L10_2 = L10_2.uid
  L11_2 = L1_1.instance
  L11_2 = L11_2.user_id
  L10_2 = L10_2 == L11_2
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.data
  L8_2 = L8_2.uid
  L9_2 = L1_1.instance
  L9_2 = L9_2.user_id
  if L8_2 == L9_2 then
    L7_2.enabled = true
  end
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "user_donate_label"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = false
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "user_online"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = A0_2.data
    L9_2 = L9_2.online
    L8_2.visible = L9_2
  end
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "info"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_2
  L9_2 = L9_2.eventMouseButtonClick
  
  function L11_2(...)
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.onItemClick
    L2_3 = A0_2.data
    L3_3 = -1
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L9_2(L10_2, L11_2)
end

L8_1.updateWidget = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = require
  L4_2 = "window.player_info_modal"
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.load_and_show
  L4_2 = A0_2.data
  L4_2 = L4_2.uid
  L5_2 = {}
  L5_2.edit_guild = true
  L5_2.skip_guild_info = true
  L3_2(L4_2, L5_2)
end

L8_1.onItemClick = L9_1
L9_1 = L0_1.class
L9_1 = L9_1()
L9_1.widgetType = 2
L9_1.size = 36

function L10_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "base_container"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "separator_container"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L2_2.visible = false
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "separator_text"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = TRSTR
    L5_2 = L5_2["challenge_guild.no_participate"]
    L4_2.caption = L5_2
  end
end

L9_1.updateWidget = L10_1

function L10_1(A0_2, A1_2, A2_2)
end

L9_1.onItemClick = L10_1
L10_1 = L0_1.class
L11_1 = L7_1
L10_1 = L10_1(L11_1)

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  A0_2.window = A1_2
  L4_2 = A1_2.reskin
  A0_2.reskin = L4_2
  L4_2 = L10_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.cell_layout = A3_2
  L4_2 = A1_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "member_list"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.list = L4_2
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.fill_members
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L10_1.fill_members = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L6_1.festive_event
  L1_2 = L1_2.by_id
  L2_2 = A0_2.window
  L2_2 = L2_2._controller
  L2_2 = L2_2._season_id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.start_at
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A0_2.window
  L5_2 = L5_2._controller
  L5_2 = L5_2.members_top
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.uid
    L3_2[L9_2] = L8_2
  end
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A0_2.members
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.guild_joined_at
    L11_2 = L10_2 or L11_2
    L11_2 = L10_2 and L2_2 > L10_2
    L9_2.festive_active = L11_2
    L11_2 = L9_2.uid
    L4_2[L11_2] = true
    L11_2 = L9_2.uid
    L11_2 = L3_2[L11_2]
    if L11_2 then
      L11_2 = L9_2.uid
      L11_2 = L3_2[L11_2]
      L11_2 = L11_2.scores
      if not L11_2 then
        L11_2 = 0
      end
      L9_2.festive_score = L11_2
    end
  end
  L5_2 = ipairs
  L6_2 = A0_2.window
  L6_2 = L6_2._controller
  L6_2 = L6_2.members_top
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.uid
    L10_2 = L4_2[L10_2]
    if not L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.members
      L12_2 = {}
      L12_2.festive_active = true
      L13_2 = L9_2.name
      L12_2.name = L13_2
      L13_2 = L9_2.uid
      L12_2.uid = L13_2
      L13_2 = L9_2.scores
      L12_2.festive_score = L13_2
      L12_2.leave_event = true
      L13_2 = L3_1.get_avatar_name
      L14_2 = nil
      L13_2 = L13_2(L14_2)
      L12_2.avatar = L13_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = A0_2.members
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A0_3.festive_score
    if not L2_3 then
      L2_3 = 0
    end
    L3_3 = A1_3.festive_score
    if not L3_3 then
      L3_3 = 0
    end
    L4_3 = A0_3.festive_active
    L5_3 = A1_3.festive_active
    if L4_3 == L5_3 then
      L4_3 = L2_3 > L3_3
      return L4_3
    else
      L4_3 = A0_3.festive_active
      return L4_3
    end
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = {}
  A0_2.items = L5_2
  L5_2 = true
  L6_2 = ipairs
  L7_2 = A0_2.members
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = nil
    L12_2 = L10_2.festive_active
    if L12_2 then
      L12_2 = L10_2.festive_score
      if L12_2 then
        L12_2 = L10_2.festive_score
        if 0 < L12_2 then
          L12_2 = L8_1
          L13_2 = L10_2
          L14_2 = L9_2
          L15_2 = A0_2
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          L11_2 = L12_2
      end
    end
    else
      if L5_2 then
        L5_2 = false
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = A0_2.items
        L14_2 = L9_1
        L15_2 = A0_2
        L14_2, L15_2 = L14_2(L15_2)
        L12_2(L13_2, L14_2, L15_2)
      end
      L12_2 = L8_1
      L13_2 = L10_2
      L14_2 = nil
      L15_2 = A0_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L11_2 = L12_2
    end
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A0_2.items
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
end

L10_1.fill_data = L11_1

function L11_1(A0_2, A1_2)
end

L10_1.update_online = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2.items
  L1_2 = #L1_2
  return L1_2
end

L10_1.getItemsCount = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.items
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L10_1.getItemData = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A3_2.update
  if L4_2 then
    L5_2 = A2_2
    L4_2 = A2_2.updateWidget
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L10_1.updateWidget = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.onItemClick
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.onItemClick = L11_1
return L10_1

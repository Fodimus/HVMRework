local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L7_1 = "window.guild.festive_event.members_delegate"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()
L7_1.widgetType = 1
L7_1.size = 36

function L8_1(A0_2, A1_2, A2_2, A3_2)
  A0_2.index = A2_2
  A0_2.data = A1_2
  A0_2.window = A3_2
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "separator_container"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "base_container"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "index"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.index
  if L3_2 then
    L3_2 = L5_1.int_to_string
    L4_2 = A0_2.index
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_21
    end
  end
  L3_2 = "-"
  ::lbl_21::
  L2_2.caption = L3_2
  L2_2 = L2_1.fill_player_cell
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "user_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.data
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.data
  L2_2 = L2_2.name
  L3_2 = A0_2.window
  L3_2 = L3_2.my_guild
  if not L3_2 then
    L3_2 = L3_1.get_name_or_banned_name
    L4_2 = L2_2
    L5_2 = A0_2.data
    L5_2 = L5_2.uid
    L6_2 = L1_1.instance
    L6_2 = L6_2.user_id
    L5_2 = L5_2 == L6_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  end
  L3_2 = L3_1.set_shrinked_name
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "user_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.data
  L3_2 = L3_2.scores
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = ""
  L5_2 = A0_2.data
  L5_2 = L5_2.leave_event
  if L5_2 then
    L5_2 = TRSTR
    L4_2 = L5_2["guild.user_left_guild"]
  else
    L5_2 = A0_2.data
    L5_2 = L5_2.role
    if L5_2 then
      L5_2 = A0_2.data
      L5_2 = L5_2.event_active
      if L5_2 then
        L5_2 = L4_1.get_hq_member_role
        L6_2 = A0_2.data
        L6_2 = L6_2.role
        L5_2 = L5_2(L6_2)
        if L5_2 then
          goto lbl_81
          L4_2 = L5_2 or L4_2
        end
      end
      L5_2 = TRSTR
      L4_2 = L5_2["challenge.league.0.name"]
    end
  end
  ::lbl_81::
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "user_role"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.caption = L4_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "rating_text"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L6_2 = L6_2["guild_expedition.zone_stat.damage"]
  L5_2.caption = L6_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "user_rating"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_2 or L6_2
  if not (0 < L3_2) or not L3_2 then
    L6_2 = "-"
  end
  L5_2.caption = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.Align
  L6_2 = L6_2.parse
  if 0 < L3_2 then
    L7_2 = "Left VCenter"
    if L7_2 then
      goto lbl_109
    end
  end
  L7_2 = "Center"
  ::lbl_109::
  L6_2 = L6_2(L7_2)
  L5_2.textAlign = L6_2
  L6_2 = A0_2.data
  L6_2 = L6_2.uid
  L7_2 = L1_1.instance
  L7_2 = L7_2.user_id
  L6_2 = L6_2 == L7_2
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "bg"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.data
  L8_2 = L8_2.event_active
  if not L8_2 then
    L8_2 = L6_2
  end
  L7_2.enabled = L8_2
  L8_2 = L3_1.setup_top_element_bg
  L9_2 = L7_2
  L10_2 = L6_2
  L8_2(L9_2, L10_2)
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
    if not L9_2 then
      L9_2 = false
    end
    L8_2.visible = L9_2
  end
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "info"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_2
  L9_2 = L9_2.eventMouseButtonClick
  
  function L11_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.onItemClick
    L0_3(L1_3)
  end
  
  L9_2(L10_2, L11_2)
end

L7_1.updateWidget = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.player_info_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.load_and_show
  L2_2 = A0_2.data
  L2_2 = L2_2.uid
  L3_2 = {}
  L3_2.edit_guild = true
  L3_2.skip_guild_info = true
  L1_2(L2_2, L3_2)
end

L7_1.onItemClick = L8_1
L8_1 = L0_1.class
L8_1 = L8_1()
L8_1.widgetType = 2
L8_1.size = 36

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "base_container"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "separator_container"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "separator_text"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = TRSTR
    L4_2 = L4_2["challenge_guild.no_participate"]
    L3_2.caption = L4_2
  end
end

L8_1.updateWidget = L9_1

function L9_1(A0_2)
  local L1_2
end

L8_1.onItemClick = L9_1
L9_1 = L0_1.class
L10_1 = L6_1
L9_1 = L9_1(L10_1)

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.window
  L1_2 = L1_2._season
  L1_2 = L1_2.from
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2.window
  L4_2 = L4_2._controller
  L4_2 = L4_2.members_top
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.uid
    L2_2[L8_2] = L7_2
  end
  L3_2 = {}
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A0_2.members
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2
    L11_2 = L9_2.uid
    L11_2 = L2_2[L11_2]
    L12_2 = L9_2.guild_joined_at
    L12_2 = L12_2 ~= nil
    L10_2.event_active = L12_2
    if L11_2 then
      L12_2 = L11_2.scores
      if L12_2 then
        goto lbl_42
      end
    end
    L12_2 = 0
    ::lbl_42::
    L10_2.scores = L12_2
    L12_2 = L9_2.uid
    L4_2[L12_2] = true
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L3_2
    L14_2 = L10_2
    L12_2(L13_2, L14_2)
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
      L11_2 = L3_2
      L12_2 = {}
      L13_2 = L9_2.name
      L12_2.name = L13_2
      L13_2 = L9_2.uid
      L12_2.uid = L13_2
      L13_2 = L9_2.scores
      if not L13_2 then
        L13_2 = 0
      end
      L12_2.scores = L13_2
      L12_2.event_active = true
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
  L6_2 = L3_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.event_active
    L3_3 = A1_3.event_active
    if L2_3 ~= L3_3 then
      L2_3 = A0_3.event_active
      return L2_3
    end
    L2_3 = A0_3.scores
    L3_3 = A1_3.scores
    if L2_3 == L3_3 then
      L2_3 = tostring
      L3_3 = A0_3.uid
      L2_3 = L2_3(L3_3)
      L3_3 = tostring
      L4_3 = A1_3.uid
      L3_3 = L3_3(L4_3)
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    L2_3 = A0_3.scores
    L3_3 = A1_3.scores
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  A0_2.members = L3_2
  L5_2 = {}
  A0_2.items = L5_2
  L5_2 = true
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = nil
    L12_2 = L10_2.event_active
    if L12_2 then
      L12_2 = L10_2.scores
      if 0 < L12_2 then
        L11_2 = L9_2
    end
    elseif L5_2 then
      L5_2 = false
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A0_2.items
      L14_2 = L8_1
      L14_2, L15_2, L16_2, L17_2 = L14_2()
      L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
    end
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A0_2.items
    L14_2 = L7_1
    L15_2 = L10_2
    L16_2 = L11_2
    L17_2 = A0_2
    L14_2, L15_2, L16_2, L17_2 = L14_2(L15_2, L16_2, L17_2)
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  end
end

L9_1.fill_data = L10_1
return L9_1

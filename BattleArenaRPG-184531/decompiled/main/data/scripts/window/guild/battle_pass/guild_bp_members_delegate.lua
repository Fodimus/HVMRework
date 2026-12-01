local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.player_cell"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.guild_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.guild.manage.guild_members_delegate"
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
    L5_2 = L4_1.int_to_string
    L6_2 = A0_2.index
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_21
    end
  end
  L5_2 = "-"
  ::lbl_21::
  L4_2.caption = L5_2
  L4_2 = L1_1.fill_player_cell
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "user_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.data
  L4_2(L5_2, L6_2)
  L4_2 = L2_1.set_shrinked_name
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "user_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.data
  L6_2 = L6_2.name
  L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "user_role"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.get_hq_member_role
  L6_2 = A0_2.data
  L6_2 = L6_2.role
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "user_attack"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.data
  L5_2 = L5_2.points
  if 0 < L5_2 then
    L5_2 = TRSTR
    L5_2 = L5_2.guild_progress
    L6_2 = ": "
    L7_2 = "#0fe7ff"
    L8_2 = L4_1.int_to_string
    L9_2 = A0_2.data
    L9_2 = L9_2.points
    L8_2 = L8_2(L9_2)
    L9_2 = "#ffffff"
    L10_2 = TRSTR
    L10_2 = L10_2.icon_guild_progress
    L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2
    L4_2.caption = L5_2
    L5_2 = MyGUI
    L5_2 = L5_2.Align
    L5_2 = L5_2.parse
    L6_2 = "Center"
    L5_2 = L5_2(L6_2)
    L4_2.textAlign = L5_2
  else
    L5_2 = TRSTR
    L5_2 = L5_2.guild_progress
    L6_2 = ": "
    L7_2 = "#0fe7ff"
    L8_2 = "-"
    L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
    L4_2.caption = L5_2
    L5_2 = MyGUI
    L5_2 = L5_2.Align
    L5_2 = L5_2.parse
    L6_2 = "Center"
    L5_2 = L5_2(L6_2)
    L4_2.textAlign = L5_2
  end
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "bg"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.data
  L6_2 = L6_2.left_member
  L6_2 = A0_2.data
  L6_2 = L6_2.can_participate
  L6_2 = not L6_2
  L6_2 = not L6_2 and L6_2
  L5_2.enabled = L6_2
  L6_2 = L2_1.setup_top_element_bg
  L7_2 = L5_2
  L8_2 = A0_2.data
  L8_2 = L8_2.uid
  L9_2 = L5_1.instance
  L9_2 = L9_2.user_id
  L8_2 = L8_2 == L9_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.data
  L6_2 = L6_2.uid
  L7_2 = L5_1.instance
  L7_2 = L7_2.user_id
  if L6_2 == L7_2 then
    L5_2.enabled = true
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "user_online"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = A0_2.data
    L7_2 = L7_2.online
    L6_2.visible = L7_2
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "info"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L7_2 = L7_2.eventMouseButtonClick
  
  function L9_2(...)
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.onItemClick
    L2_3 = A0_2.data
    L3_3 = -1
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L7_2(L8_2, L9_2)
end

L7_1.updateWidget = L8_1

function L8_1(A0_2, A1_2, A2_2)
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

L7_1.onItemClick = L8_1
L8_1 = L0_1.class
L8_1 = L8_1()
L8_1.widgetType = 2
L8_1.size = 36

function L9_1(A0_2, A1_2)
  A0_2.window = A1_2
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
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
    L5_2 = L5_2["guild_expedition.no_participate"]
    L4_2.caption = L5_2
  end
end

L8_1.updateWidget = L9_1

function L9_1(A0_2, A1_2, A2_2)
end

L8_1.onItemClick = L9_1
L9_1 = L0_1.class
L10_1 = L6_1
L9_1 = L9_1(L10_1)

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.window = A1_2
  L3_2 = L9_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A2_2.guild
  A0_2.guild = L3_2
  A0_2.cell_layout = "ui/guild/battle_pass/memeber_guild_bp_item.layout"
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.fill_members
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L9_1.fill_members = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = A0_2.controller
  L1_2 = L1_2.guild
  L2_2 = L5_1.instance
  L3_2 = {}
  L4_2 = {}
  L5_2 = L2_2.model
  L5_2 = L5_2.guild_battle_pass
  L6_2 = L5_2
  L5_2 = L5_2.get_active_season
  L8_2 = L2_2
  L7_2 = L2_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  if not L5_2 then
    return
  end
  L6_2 = L5_2.id
  L7_2 = L1_2.model
  L8_2 = "battle_pass_"
  L9_2 = L6_2
  L8_2 = L8_2 .. L9_2
  L7_2 = L7_2[L8_2]
  L8_2 = ipairs
  L9_2 = A0_2.members
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L0_1.copy_table
    L14_2 = L12_2
    L13_2 = L13_2(L14_2)
    if L7_2 then
      L14_2 = tonumber
      L15_2 = L7_2.stat
      L16_2 = L12_2.uid
      L15_2 = L15_2[L16_2]
      L14_2 = L14_2(L15_2)
      if L14_2 then
        goto lbl_40
      end
    end
    L14_2 = 0
    ::lbl_40::
    L13_2.points = L14_2
    L13_2.can_participate = true
    L13_2.left_member = false
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L3_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L14_2 = L13_2.uid
    L4_2[L14_2] = true
  end
  L8_2 = pairs
  L9_2 = L7_2 or L9_2
  if not L7_2 then
    L9_2 = {}
  end
  L9_2 = L9_2.stat
  if not L9_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L4_2[L11_2]
    if not L13_2 then
      L13_2 = {}
      L14_2 = tonumber
      L15_2 = L12_2
      L14_2 = L14_2(L15_2)
      L13_2.points = L14_2
      L13_2.can_participate = true
      L13_2.left_member = true
      L13_2.uid = L11_2
      L14_2 = TRSTR
      L14_2 = L14_2.default_user_name
      L13_2.name = L14_2
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L3_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
      L4_2[L11_2] = true
    end
  end
  L8_2 = table
  L8_2 = L8_2.sort
  L9_2 = L3_2
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.can_participate
    if L2_3 then
      L2_3 = A0_3.points
      if L2_3 then
        goto lbl_8
      end
    end
    L2_3 = 0
    ::lbl_8::
    L3_3 = A1_3.can_participate
    if L3_3 then
      L3_3 = A1_3.points
      if L3_3 then
        goto lbl_15
      end
    end
    L3_3 = 0
    ::lbl_15::
    L4_3 = L2_3 > L3_3
    return L4_3
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = true
  L9_2 = ipairs
  L10_2 = L3_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = nil
    L15_2 = L13_2.can_participate
    if L15_2 then
      L15_2 = L13_2.points
      L15_2 = 0 < L15_2
    end
    if L15_2 then
      L16_2 = L7_1
      L17_2 = L13_2
      L18_2 = L12_2
      L19_2 = A0_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L14_2 = L16_2
    else
      if L8_2 then
        L8_2 = false
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = A0_2.items
        L18_2 = L8_1
        L19_2 = A0_2
        L18_2, L19_2 = L18_2(L19_2)
        L16_2(L17_2, L18_2, L19_2)
      end
      L16_2 = L7_1
      L17_2 = L13_2
      L18_2 = nil
      L19_2 = A0_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L14_2 = L16_2
    end
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = A0_2.items
    L18_2 = L14_2
    L16_2(L17_2, L18_2)
  end
end

L9_1.fill_data = L10_1

function L10_1(A0_2, A1_2)
end

L9_1.update_online = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.items
  L1_2 = #L1_2
  return L1_2
end

L9_1.getItemsCount = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.items
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L9_1.getItemData = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A3_2.update
  if L4_2 then
    L5_2 = A2_2
    L4_2 = A2_2.updateWidget
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L9_1.updateWidget = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.onItemClick
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.onItemClick = L10_1
return L9_1

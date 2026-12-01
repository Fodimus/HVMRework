local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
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
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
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
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "user_victory"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.data
  L6_2 = L6_2.attack
  if 0 < L6_2 then
    L6_2 = TRSTR
    L6_2 = L6_2["guild_expedition.attack"]
    L7_2 = " "
    L8_2 = "#0fe7ff"
    L9_2 = tostring
    L10_2 = A0_2.data
    L10_2 = L10_2.attack
    L9_2 = L9_2(L10_2)
    L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
    L4_2.caption = L6_2
    L6_2 = MyGUI
    L6_2 = L6_2.Align
    L6_2 = L6_2.parse
    L7_2 = "Center"
    L6_2 = L6_2(L7_2)
    L4_2.textAlign = L6_2
  else
    L6_2 = TRSTR
    L6_2 = L6_2["guild_expedition.attack"]
    L7_2 = " "
    L8_2 = "#0fe7ff"
    L9_2 = "-"
    L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
    L4_2.caption = L6_2
    L6_2 = MyGUI
    L6_2 = L6_2.Align
    L6_2 = L6_2.parse
    L7_2 = "Center"
    L6_2 = L6_2(L7_2)
    L4_2.textAlign = L6_2
  end
  L6_2 = A0_2.data
  L6_2 = L6_2.victory
  if 0 < L6_2 then
    L6_2 = TRSTR
    L6_2 = L6_2["guild_expedition.victory"]
    L7_2 = " "
    L8_2 = "#0fe7ff"
    L9_2 = tostring
    L10_2 = A0_2.data
    L10_2 = L10_2.victory
    L9_2 = L9_2(L10_2)
    L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
    L5_2.caption = L6_2
    L6_2 = MyGUI
    L6_2 = L6_2.Align
    L6_2 = L6_2.parse
    L7_2 = "Center"
    L6_2 = L6_2(L7_2)
    L5_2.textAlign = L6_2
  else
    L6_2 = TRSTR
    L6_2 = L6_2["guild_expedition.victory"]
    L7_2 = " "
    L8_2 = "#0fe7ff"
    L9_2 = "-"
    L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
    L5_2.caption = L6_2
    L6_2 = MyGUI
    L6_2 = L6_2.Align
    L6_2 = L6_2.parse
    L7_2 = "Center"
    L6_2 = L6_2(L7_2)
    L5_2.textAlign = L6_2
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "bg"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.data
  L7_2 = L7_2.left_member
  L7_2 = A0_2.data
  L7_2 = L7_2.can_attack
  L7_2 = not L7_2
  L7_2 = not L7_2 and L7_2
  L6_2.enabled = L7_2
  L7_2 = L2_1.setup_top_element_bg
  L8_2 = L6_2
  L9_2 = A0_2.data
  L9_2 = L9_2.uid
  L10_2 = L6_1.instance
  L10_2 = L10_2.user_id
  L9_2 = L9_2 == L10_2
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.data
  L7_2 = L7_2.uid
  L8_2 = L6_1.instance
  L8_2 = L8_2.user_id
  if L7_2 == L8_2 then
    L6_2.enabled = true
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "user_online"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = A0_2.data
    L8_2 = L8_2.online
    L7_2.visible = L8_2
  end
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "info"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L8_2
  L8_2 = L8_2.eventMouseButtonClick
  
  function L10_2(...)
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.onItemClick
    L2_3 = A0_2.data
    L3_3 = -1
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L8_2(L9_2, L10_2)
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
    L5_2 = L5_2["guild_expedition.no_participate"]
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

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.window = A1_2
  L3_2 = L10_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A2_2.guild
  A0_2.guild = L3_2
  A0_2.cell_layout = "ui/guild/memeber_expedition_item.layout"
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

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2[A1_2]
  if not L2_2 then
    L2_2 = 0
    L3_2 = 0
    return L2_2, L3_2
  else
    L2_2 = math
    L2_2 = L2_2.max
    L3_2 = A0_2[A1_2]
    L3_2 = L3_2.attack
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = A0_2[A1_2]
    L4_2 = L4_2.victory
    if not L4_2 then
      L4_2 = 0
    end
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2
    L4_2 = A0_2[A1_2]
    L4_2 = L4_2.victory
    if not L4_2 then
      L4_2 = 0
    end
    return L3_2, L4_2
  end
end

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = A0_2.controller
  L1_2 = L1_2.guild
  L2_2 = L1_2.model
  L2_2 = L2_2.expedition
  L4_2 = L2_2
  L3_2 = L2_2.get_active
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = {}
  L6_2 = {}
  L7_2 = L2_2.info
  L7_2 = L7_2.started_at
  L8_2 = {}
  L9_2 = pairs
  L10_2 = L1_2.model
  L10_2 = L10_2.expedition_stat
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = string
    L14_2 = L14_2.match
    L15_2 = L12_2
    L16_2 = "^([%w]*)_(.*)"
    L14_2, L15_2 = L14_2(L15_2, L16_2)
    L16_2 = L1_2.model
    L16_2 = L16_2.expedition_stat
    L17_2 = L14_2
    L18_2 = "_"
    L19_2 = L15_2
    L17_2 = L17_2 .. L18_2 .. L19_2
    L16_2 = L16_2[L17_2]
    L16_2 = L16_2.info
    L17_2 = L16_2.level
    if 0 < L17_2 then
      L17_2 = L8_2[L15_2]
      if not L17_2 then
        L17_2 = {}
        L18_2 = L16_2.attacks
        L17_2.attack = L18_2
        L8_2[L15_2] = L17_2
      else
        L17_2 = L8_2[L15_2]
        L18_2 = L8_2[L15_2]
        L18_2 = L18_2.attack
        L19_2 = L16_2.attacks
        L18_2 = L18_2 + L19_2
        L17_2.attack = L18_2
      end
    end
  end
  L9_2 = L5_1.expedition_levels
  L9_2 = L9_2.by_id
  L9_2 = L9_2[L4_2]
  L10_2 = ipairs
  L11_2 = L9_2.opponents
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L1_2.model
    L15_2 = L15_2.expedition_opponent
    L16_2 = L14_2.opponent_id
    L15_2 = L15_2[L16_2]
    L16_2 = L15_2.info
    L16_2 = L16_2.defender
    if L16_2 and L16_2 ~= 0 then
      L17_2 = L8_2[L16_2]
      L18_2 = L8_2[L16_2]
      L18_2 = L18_2.victory
      if not L18_2 then
        L18_2 = 0
      end
      L18_2 = L18_2 + 1
      L17_2.victory = L18_2
    end
  end
  L10_2 = ipairs
  L11_2 = A0_2.members
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2
    L16_2 = L11_1
    L17_2 = L8_2
    L18_2 = L14_2.uid
    L16_2, L17_2 = L16_2(L17_2, L18_2)
    L15_2.victory = L17_2
    L15_2.attack = L16_2
    L16_2 = L14_2.guild_joined_at
    if L16_2 then
      L16_2 = L14_2.guild_joined_at
      L16_2 = L7_2 >= L16_2
    end
    L15_2.can_attack = L16_2
    L15_2.left_member = false
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L5_2
    L18_2 = L15_2
    L16_2(L17_2, L18_2)
    L16_2 = L15_2.uid
    L6_2[L16_2] = true
  end
  L10_2 = pairs
  L11_2 = L8_2 or L11_2
  if not L8_2 then
    L11_2 = {}
  end
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L6_2[L13_2]
    if not L15_2 then
      L15_2 = {}
      L16_2 = L8_2[L13_2]
      L16_2 = L16_2.victory
      if not L16_2 then
        L16_2 = 0
      end
      L15_2.victory = L16_2
      L16_2 = math
      L16_2 = L16_2.max
      L17_2 = L8_2[L13_2]
      L17_2 = L17_2.attack
      if not L17_2 then
        L17_2 = 0
      end
      L18_2 = L15_2.victory
      L16_2 = L16_2(L17_2, L18_2)
      L15_2.attack = L16_2
      L15_2.can_attack = true
      L15_2.left_member = true
      L15_2.uid = L13_2
      L16_2 = TRSTR
      L16_2 = L16_2.default_user_name
      L15_2.name = L16_2
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L5_2
      L18_2 = L15_2
      L16_2(L17_2, L18_2)
      L6_2[L13_2] = true
    end
  end
  L10_2 = table
  L10_2 = L10_2.sort
  L11_2 = L5_2
  
  function L12_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.can_attack
    if L2_3 then
      L2_3 = A0_3.attack
      if L2_3 then
        goto lbl_8
      end
    end
    L2_3 = 0
    ::lbl_8::
    L3_3 = A1_3.can_attack
    if L3_3 then
      L3_3 = A1_3.attack
      if L3_3 then
        goto lbl_15
      end
    end
    L3_3 = 0
    ::lbl_15::
    L4_3 = L2_3 > L3_3
    return L4_3
  end
  
  L10_2(L11_2, L12_2)
  L10_2 = {}
  A0_2.items = L10_2
  L10_2 = true
  L11_2 = ipairs
  L12_2 = L5_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = nil
    L17_2 = L15_2.can_attack
    if L17_2 then
      L17_2 = L15_2.attack
      L17_2 = 0 < L17_2
    end
    if L17_2 then
      L18_2 = L8_1
      L19_2 = L15_2
      L20_2 = L14_2
      L21_2 = A0_2
      L18_2 = L18_2(L19_2, L20_2, L21_2)
      L16_2 = L18_2
    else
      if L10_2 then
        L10_2 = false
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = A0_2.items
        L20_2 = L9_1
        L21_2 = A0_2
        L20_2, L21_2 = L20_2(L21_2)
        L18_2(L19_2, L20_2, L21_2)
      end
      L18_2 = L8_1
      L19_2 = L15_2
      L20_2 = nil
      L21_2 = A0_2
      L18_2 = L18_2(L19_2, L20_2, L21_2)
      L16_2 = L18_2
    end
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = A0_2.items
    L20_2 = L16_2
    L18_2(L19_2, L20_2)
  end
end

L10_1.fill_data = L12_1

function L12_1(A0_2, A1_2)
end

L10_1.update_online = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2.items
  L1_2 = #L1_2
  return L1_2
end

L10_1.getItemsCount = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.items
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L10_1.getItemData = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A3_2.update
  if L4_2 then
    L5_2 = A2_2
    L4_2 = A2_2.updateWidget
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L10_1.updateWidget = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.onItemClick
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.onItemClick = L12_1
return L10_1

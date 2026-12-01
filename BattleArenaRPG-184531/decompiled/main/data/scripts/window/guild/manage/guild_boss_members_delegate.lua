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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "user_role"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_1.get_hq_member_role
  L7_2 = A0_2.data
  L7_2 = L7_2.role
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "rating_blog"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "rating_text"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L6_2 = L6_2["guild_boss.souls"]
  L5_2.caption = L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "user_rating"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.data
  L7_2 = L7_2.guild_boss_souls
  if not L7_2 then
    L7_2 = 0
  end
  L8_2 = A0_2.data
  L8_2 = L8_2.uid
  L9_2 = L1_1.instance
  L9_2 = L9_2.user_id
  if L8_2 == L9_2 then
    L8_2 = A0_2.data
    L8_2 = L8_2.guild_boss_action_active
    if L8_2 then
      L8_2 = L1_1.instance
      L8_2 = L8_2.model
      L8_2 = L8_2.actions
      L8_2 = L8_2.guild_boss
      L7_2 = L8_2.souls
    end
  else
    L8_2 = L1_1.instance
    L8_2 = L8_2.smartfox
    L9_2 = L8_2
    L8_2 = L8_2.get_user
    L10_2 = A0_2.data
    L10_2 = L10_2.uid
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = L8_2.guild_boss_souls
      if L9_2 then
        L9_2 = L8_2.guild_boss_souls
        if L7_2 < L9_2 then
          L7_2 = L8_2.guild_boss_souls
        end
      end
    end
  end
  if 0 < L7_2 then
    L8_2 = A0_2.data
    L8_2 = L8_2.guild_boss_action_active
    if L8_2 then
      L8_2 = A0_2.window
      L8_2 = L8_2.different_action
      if not L8_2 then
        L8_2 = L0_1.format
        L9_2 = {}
        L10_2 = TRSTR
        L10_2 = L10_2["guild_boss.rating_format"]
        L9_2.souls = L7_2
        L9_2[1] = L10_2
        L8_2 = L8_2(L9_2)
        L6_2.caption = L8_2
        L8_2 = MyGUI
        L8_2 = L8_2.Align
        L8_2 = L8_2.parse
        L9_2 = "Left VCenter"
        L8_2 = L8_2(L9_2)
        L6_2.textAlign = L8_2
    end
  end
  else
    L6_2.caption = "-"
    L8_2 = MyGUI
    L8_2 = L8_2.Align
    L8_2 = L8_2.parse
    L9_2 = "Center"
    L8_2 = L8_2(L9_2)
    L6_2.textAlign = L8_2
  end
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "bg"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.data
  L9_2 = L9_2.guild_boss_action_active
  L8_2.enabled = L9_2
  L9_2 = L3_1.setup_top_element_bg
  L10_2 = L8_2
  L11_2 = A0_2.data
  L11_2 = L11_2.uid
  L12_2 = L1_1.instance
  L12_2 = L12_2.user_id
  L11_2 = L11_2 == L12_2
  L9_2(L10_2, L11_2)
  L9_2 = A0_2.data
  L9_2 = L9_2.uid
  L10_2 = L1_1.instance
  L10_2 = L10_2.user_id
  if L9_2 == L10_2 then
    L8_2.enabled = true
  end
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "user_donate_label"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = false
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "user_online"
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L10_2 = A0_2.data
    L10_2 = L10_2.online
    L9_2.visible = L10_2
  end
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "info"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L10_2
  L10_2 = L10_2.eventMouseButtonClick
  
  function L12_2(...)
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.onItemClick
    L2_3 = A0_2.data
    L3_3 = -1
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L10_2(L11_2, L12_2)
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
    L5_2 = L5_2["guild_boss.no_participate"]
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
  L3_2 = L9_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.cell_layout = "ui/guild/chest_memeber_item.layout"
  L3_2 = A1_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "member_list"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.window = A1_2
  A0_2.list = L3_2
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.guild_boss
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.controller
  L3_2 = L3_2.guild
  L5_2 = L1_2
  L4_2 = L1_2.get_active_action_id
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.get_chest_info
  L7_2 = L2_2
  L8_2 = L3_2.guild_boss_souls
  L9_2 = A0_2.controller
  L10_2 = L9_2
  L9_2 = L9_2.is_my_guild
  L9_2 = L9_2(L10_2)
  L10_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L6_2 = L5_2.ignore_last_info
  A0_2.different_action = L6_2
  L6_2 = ipairs
  L7_2 = A0_2.members
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = A0_2.different_action
    if L11_2 then
      L10_2.guild_boss_action_active = true
      L10_2.guild_boss_souls = 0
    end
  end
  L6_2 = A0_2.different_action
  if L6_2 then
    L6_2 = table
    L6_2 = L6_2.sort
    L7_2 = A0_2.members
    
    function L8_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.fame
      L3_3 = A1_3.fame
      L2_3 = L2_3 > L3_3
      return L2_3
    end
    
    L6_2(L7_2, L8_2)
  else
    L6_2 = table
    L6_2 = L6_2.sort
    L7_2 = A0_2.members
    
    function L8_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.guild_boss_action_active
      L3_3 = A1_3.guild_boss_action_active
      if L2_3 == L3_3 then
        L2_3 = A0_3.guild_boss_action_active
        if L2_3 then
          L2_3 = A0_3.guild_boss_souls
          L3_3 = A1_3.guild_boss_souls
          L2_3 = L2_3 > L3_3
          return L2_3
        else
          L2_3 = A0_3.fame
          L3_3 = A1_3.fame
          L2_3 = L2_3 > L3_3
          return L2_3
        end
      end
      L2_3 = A0_3.guild_boss_action_active
      return L2_3
    end
    
    L6_2(L7_2, L8_2)
  end
  L6_2 = {}
  A0_2.items = L6_2
  L6_2 = A0_2.different_action
  L6_2 = not L6_2
  L7_2 = ipairs
  L8_2 = A0_2.members
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = nil
    L13_2 = L11_2.guild_boss_action_active
    if L13_2 then
      L13_2 = L11_2.guild_boss_souls
      if 0 < L13_2 then
        L13_2 = L7_1
        L14_2 = L11_2
        L15_2 = L10_2
        L16_2 = A0_2
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L12_2 = L13_2
    end
    else
      if L6_2 then
        L6_2 = false
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A0_2.items
        L15_2 = L8_1
        L16_2 = A0_2
        L15_2, L16_2 = L15_2(L16_2)
        L13_2(L14_2, L15_2, L16_2)
      end
      L13_2 = L7_1
      L14_2 = L11_2
      L15_2 = nil
      L16_2 = A0_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L12_2 = L13_2
    end
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A0_2.items
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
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

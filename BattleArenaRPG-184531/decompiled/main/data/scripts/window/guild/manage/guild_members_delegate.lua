local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.message_box"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.guild_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.player_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.time"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L9_1 = L9_1()

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = assert
  L4_2 = A2_2
  L5_2 = "need contoller"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.controller = L3_2
  A0_2.cell_layout = "ui/guild/memeber_item.layout"
  L4_2 = A0_2
  L3_2 = A0_2.fill_members
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.smartfox
  L3_2 = {}
  A0_2.members = L3_2
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = A0_2.controller
  end
  L4_2 = L3_2
  L3_2 = L3_2.is_my_guild
  L3_2 = L3_2(L4_2)
  A0_2.my_guild = L3_2
  L3_2 = ipairs
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = A0_2.controller
  end
  L4_2 = L4_2.guild
  L4_2 = L4_2.members
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.role
    L9_2 = L7_1.guild_member_role
    L9_2 = L9_2.apprentice
    if L8_2 ~= L9_2 then
      L9_2 = L2_2
      L8_2 = L2_2.is_user_online
      L10_2 = L7_2.uid
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.online = L8_2
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.members
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      L8_2 = L7_2.uid
      L9_2 = L2_1.instance
      L9_2 = L9_2.user_id
      if L8_2 == L9_2 then
        A0_2.self_index = L6_2
      end
    end
  end
end

L9_1.fill_members = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.smartfox
  L3_2 = ipairs
  L4_2 = A0_2.members
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L2_2
    L8_2 = L2_2.is_user_online
    L10_2 = L7_2.uid
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L7_2.online
    if L9_2 ~= L8_2 then
      L7_2.online = L8_2
      if A1_2 then
        L10_2 = A1_2
        L9_2 = A1_2.redrawItemAt
        L11_2 = L6_2 - 1
        L9_2(L10_2, L11_2)
      end
    end
  end
end

L9_1.update_online = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.members
  L1_2 = #L1_2
  return L1_2
end

L9_1.getItemsCount = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.members
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L9_1.getItemData = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.cell_layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[1]
  return L3_2
end

L9_1.createWidget = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L8_1.day_of_time
  L5_2 = A2_2.last_activity
  L5_2 = L3_2 - L5_2
  L4_2 = L4_2(L5_2)
  L5_2 = L7_1.days_for_show_offline
  L5_2 = L4_2 >= L5_2
  if L5_2 then
    L6_2 = nil
    if 120 < L4_2 then
      L7_2 = TRSTR
      L6_2 = L7_2["guild.last_activity_long"]
    elseif L4_2 <= 30 then
      L7_2 = L0_1.format
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["guild.last_activity"]
      L8_2.days = L4_2
      L8_2[1] = L9_2
      L7_2 = L7_2(L8_2)
      L6_2 = L7_2
    else
      L7_2 = math
      L7_2 = L7_2.ceil
      L8_2 = L4_2 - 30
      L8_2 = L8_2 / 30
      L7_2 = L7_2(L8_2)
      L8_2 = L0_1.format
      L9_2 = {}
      L10_2 = TRSTR
      L10_2 = L10_2["guild.last_activity_month"]
      L9_2.month = L7_2
      L9_2[1] = L10_2
      L8_2 = L8_2(L9_2)
      L6_2 = L8_2
    end
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "user_last_activity_label"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.caption = L6_2
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "user_last_activity_label"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = L5_2
  return L5_2
end

L9_1.fill_offline_time = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "user_rating"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.int_to_string
  L5_2 = A2_2.fame
  L4_2 = L4_2(L5_2)
  L5_2 = "#ffffff"
  L6_2 = TRSTR
  L6_2 = L6_2.icon_sword
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.caption = L4_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "user_donate"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.guild_donate_rating
  if not L4_2 then
    L4_2 = ""
  end
  L3_2.caption = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.fill_offline_time
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = {}
    L6_2 = L3_2.position
    L6_2 = L6_2.left
    L7_2 = 5
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L3_2.position = L5_2
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "user_donate_label"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = {}
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "user_donate_label"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2 = L7_2.position
    L7_2 = L7_2.left
    L8_2 = 5
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.position = L6_2
  else
    L5_2 = {}
    L6_2 = L3_2.position
    L6_2 = L6_2.left
    L7_2 = 12
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L3_2.position = L5_2
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "user_donate_label"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = {}
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "user_donate_label"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2 = L7_2.position
    L7_2 = L7_2.left
    L8_2 = 12
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.position = L6_2
  end
end

L9_1.fill_rating = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A3_2.update
  if L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "bg"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_1.setup_top_element_bg
    L6_2 = L4_2
    L7_2 = A2_2.uid
    L8_2 = L2_1.instance
    L8_2 = L8_2.user_id
    L7_2 = L7_2 == L8_2
    L5_2(L6_2, L7_2)
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "index"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L3_1.int_to_string
    L7_2 = A3_2.index
    L7_2 = L7_2 + 1
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
    L5_2 = L6_1.fill_player_cell
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "user_icon"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A2_2
    L5_2(L6_2, L7_2)
    L5_2 = A2_2.name
    L6_2 = A0_2.my_guild
    if not L6_2 then
      L6_2 = L4_1.get_name_or_banned_name
      L7_2 = L5_2
      L8_2 = A2_2.uid
      L9_2 = L2_1.instance
      L9_2 = L9_2.user_id
      L8_2 = L8_2 == L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L5_2 = L6_2
    end
    L6_2 = L4_1.set_shrinked_name
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "user_name"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "user_role"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L5_1.get_hq_member_role
    L8_2 = A2_2.role
    L7_2 = L7_2(L8_2)
    L6_2.caption = L7_2
    L7_2 = A0_2
    L6_2 = A0_2.fill_rating
    L8_2 = A1_2
    L9_2 = A2_2
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "user_online"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = A2_2.online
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
      L2_3 = A2_2
      L3_3 = -1
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L7_2(L8_2, L9_2)
  end
end

L9_1.updateWidget = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = require
  L4_2 = "window.player_info_modal"
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.load_and_show
  L4_2 = A1_2.uid
  L5_2 = {}
  L5_2.edit_guild = true
  L5_2.skip_guild_info = true
  L5_2.user = A1_2
  L6_2 = A0_2.controller
  L6_2 = L6_2.guild
  L5_2.guild = L6_2
  L3_2(L4_2, L5_2)
end

L9_1.onItemClick = L10_1
return L9_1

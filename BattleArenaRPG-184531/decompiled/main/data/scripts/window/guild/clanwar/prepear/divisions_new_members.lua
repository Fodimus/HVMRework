local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.player_cell"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "clanwar_divisions_add_members"
L9_1.parent_visible = true
L10_1 = L0_1.class
L10_1 = L10_1()

function L11_1(A0_2, A1_2, A2_2, A3_2)
  A0_2.window = A1_2
  A0_2.container = A2_2
  A0_2.cell_layout = "ui/guild/clanwar/division_add_memeber_item.layout"
  A0_2.members = A3_2
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2.members
  L1_2 = #L1_2
  return L1_2
end

L10_1.getItemsCount = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.members
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L10_1.getItemData = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "send_1"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.eventMouseButtonPressed
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.try_send
    L3_3 = A1_2
    L4_3 = A0_3
    L5_3 = 1
    L1_3(L2_3, L3_3, L4_3, L5_3)
  end
  
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "send_2"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.eventMouseButtonPressed
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.try_send
    L3_3 = A1_2
    L4_3 = A0_3
    L5_3 = 2
    L1_3(L2_3, L3_3, L4_3, L5_3)
  end
  
  L6_2(L7_2, L8_2)
  return L3_2
end

L10_1.createWidget = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A3_2.update
  if L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "bg"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L7_1.setup_top_element_bg
    L6_2 = L4_2
    L7_2 = A2_2.uid
    L8_2 = L2_1.instance
    L8_2 = L8_2.user_id
    L7_2 = L7_2 == L8_2
    L5_2(L6_2, L7_2)
    L5_2 = L8_1.fill_player_cell
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "user_icon"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A2_2
    L5_2(L6_2, L7_2)
    L5_2 = L7_1.set_shrinked_name
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "user_name"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A2_2.name
    L5_2(L6_2, L7_2)
    L5_2 = 1
    L6_2 = 2
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L10_2 = A1_2
      L9_2 = A1_2.findWidget
      L11_2 = "send_"
      L12_2 = L8_2
      L11_2 = L11_2 .. L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = A0_2.window
      L10_2 = L10_2.divisions
      L10_2 = L10_2[L8_2]
      L11_2 = L10_2.m
      L12_2 = L10_2.def
      L12_2 = L12_2.max_users
      L11_2 = L11_2 < L12_2
      L9_2.stateSelected = L11_2
    end
  end
end

L10_1.updateWidget = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2.container
  L5_2 = L4_2
  L4_2 = L4_2.getIndexByWidget
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.getItemData
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.window
  L7_2 = L6_2
  L6_2 = L6_2.try_send_user
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = L5_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
end

L10_1.try_send = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = L9_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2._time = 0
  A0_2.layout = "ui/guild/clanwar/divisions_add_members.layout"
  A0_2.members = A1_2
  A0_2._guild_model = A2_2
  A0_2._guild_id = A3_2
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.is_my_guild
  L3_2 = A0_2._guild_id
  return L1_2(L2_2, L3_2)
end

L9_1.is_my_guild = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L9_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 <= 0 then
    L2_2 = A0_2._time
    L2_2 = L2_2 + 1
    A0_2._time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
  end
end

L9_1.update = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.clanwar
  L2_2 = L1_2
  L1_2 = L1_2.action_update
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.state
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
    return
  end
  if L1_2 then
    L2_2 = L1_2.next_state
    if L2_2 then
      goto lbl_17
    end
  end
  L2_2 = 0
  ::lbl_17::
  L3_2 = L2_2 or L3_2
  if not L2_2 then
    L3_2 = 0
  end
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 - L4_2
  if L3_2 < 0 then
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
  end
end

L9_1.update_timer = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L5_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_popup = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2._guild_model
  L2_2 = L1_2.clanwar_divisions
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L6_1.clanwar_divisions
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L2_2
    L9_2 = L2_2.get_division_members
    L11_2 = L8_2.id
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L8_2.id
    L11_2 = {}
    L11_2.def = L8_2
    L11_2.users = L9_2
    L12_2 = #L9_2
    L11_2.m = L12_2
    L3_2[L10_2] = L11_2
  end
  A0_2.divisions = L3_2
  L5_2 = A0_2
  L4_2 = A0_2.update_counters
  L4_2(L5_2)
end

L9_1.update_divisions = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = A0_2._guild_model
  L3_2 = L2_2.clanwar_divisions
  L4_2 = ipairs
  L5_2 = A0_2.members
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L3_2
    L9_2 = L3_2.get_division
    L11_2 = L8_2.uid
    L9_2 = L9_2(L10_2, L11_2)
    if not L9_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L1_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    else
      A0_2.approved = true
    end
  end
  A0_2.members = L1_2
  L5_2 = A0_2
  L4_2 = A0_2.update_divisions
  L4_2(L5_2)
end

L9_1.update_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.divisions
  if not L1_2 then
    return
  end
  L1_2 = A0_2.delegate
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "list"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L10_1
    L3_2 = A0_2
    L4_2 = L1_2
    L5_2 = A0_2.members
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L1_2.delegate = L2_2
    A0_2.delegate = L2_2
  else
    L1_2 = A0_2.delegate
    L2_2 = A0_2.members
    L1_2.members = L2_2
    L1_2 = A0_2.delegate
    L1_2 = L1_2.container
    L2_2 = L1_2
    L1_2 = L1_2.updateData
    L1_2(L2_2)
  end
end

L9_1.setup_window = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.divisions
  if not L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = A0_2.divisions
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.m
    L7_2 = ""
    L8_2 = L5_2.def
    L8_2 = L8_2.max_users
    if not (L6_2 > L8_2) then
      L8_2 = L5_2.def
      L8_2 = L8_2.min_users
      if not (L6_2 < L8_2) then
        goto lbl_20
      end
    end
    L7_2 = "#ff4c4c"
    ::lbl_20::
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "division_"
    L11_2 = L4_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["clanwar.divisions.name"]
    L10_2.idx = L4_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L10_2 = ": "
    L11_2 = L7_2
    L12_2 = L6_2
    L13_2 = "#ffffff/"
    L14_2 = L5_2.def
    L14_2 = L14_2.max_users
    L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2
    L8_2.caption = L9_2
  end
end

L9_1.update_counters = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L2_1.instance
  L4_2 = L3_2.clanwar
  L5_2 = L4_2
  L4_2 = L4_2.have_access_to_edit
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    if A1_2 then
      L5_2 = A0_2
      L4_2 = A0_2.show_popup
      L6_2 = A1_2
      L7_2 = TRSTR
      L7_2 = L7_2["clanwar.wnd.divisions.only_commander_alert"]
      L4_2(L5_2, L6_2, L7_2)
    end
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_2.clanwar
  L5_2 = L4_2
  L4_2 = L4_2.action_update
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.state
  L5_2 = not L5_2
  if L5_2 then
    if A1_2 then
      L7_2 = A0_2
      L6_2 = A0_2.show_popup
      L8_2 = A1_2
      L9_2 = TRSTR
      L9_2 = L9_2["clanwar.wnd.divisions.phase_alert"]
      L6_2(L7_2, L8_2, L9_2)
    end
    L6_2 = false
    return L6_2
  end
  L6_2 = A0_2._guild_model
  L7_2 = L6_2.clanwar
  L8_2 = L7_2
  L7_2 = L7_2.clanwar_approved
  L10_2 = L3_2
  L9_2 = L3_2.server_time
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  if L7_2 then
    if A1_2 then
      if L8_2 then
        L10_2 = A0_2
        L9_2 = A0_2.show_popup
        L11_2 = A1_2
        L12_2 = TRSTR
        L12_2 = L12_2["clanwar.alert.wait_approved"]
        L9_2(L10_2, L11_2, L12_2)
      else
        L10_2 = A0_2
        L9_2 = A0_2.show_popup
        L11_2 = A1_2
        L12_2 = TRSTR
        L12_2 = L12_2["clanwar.wnd.approved_alert"]
        L9_2(L10_2, L11_2, L12_2)
      end
    end
    L9_2 = false
    return L9_2
  end
  L9_2 = true
  return L9_2
end

L9_1.can_edit = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A0_2
  L4_2 = A0_2.can_edit
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_divisions
  L4_2(L5_2)
  L4_2 = A0_2.divisions
  L4_2 = L4_2[A2_2]
  L5_2 = L4_2.m
  L6_2 = L4_2.def
  L6_2 = L6_2.max_users
  if L5_2 >= L6_2 then
    L6_2 = A0_2
    L5_2 = A0_2.show_popup
    L7_2 = A1_2
    L8_2 = TRSTR
    L8_2 = L8_2["clanwar.full_division.alert"]
    L5_2(L6_2, L7_2, L8_2)
    return
  end
  L5_2 = A0_2._guild_model
  L6_2 = L5_2.clanwar_divisions
  L8_2 = L6_2
  L7_2 = L6_2.get_division
  L9_2 = A3_2.uid
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.show_popup
    L10_2 = A1_2
    L11_2 = TRSTR
    L11_2 = L11_2["clanwar.have_division.alert"]
    L8_2(L9_2, L10_2, L11_2)
    return
  end
  L8_2 = L2_1.instance
  L9_2 = L4_1.clanwar_add_user_to_division
  L10_2 = {}
  L11_2 = A3_2.uid
  L10_2.user = L11_2
  L10_2.division_id = A2_2
  L11_2 = L8_2.clanwar
  L12_2 = L11_2
  L11_2 = L11_2.my_role
  L11_2 = L11_2(L12_2)
  L10_2.guild_role = L11_2
  L9_2 = L9_2(L10_2)
  L11_2 = L8_2
  L10_2 = L8_2.execute
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L11_2 = L8_2
    L10_2 = L8_2.force_commit
    L12_2 = false
    L10_2(L11_2, L12_2)
    A0_2.approved = true
    L11_2 = A0_2
    L10_2 = A0_2.update_data
    L10_2(L11_2)
    L10_2 = A0_2.members
    L10_2 = L10_2[1]
    if not L10_2 then
      L11_2 = A0_2
      L10_2 = A0_2.close
      L10_2(L11_2)
    else
      L11_2 = A0_2
      L10_2 = A0_2.setup_window
      L10_2(L11_2)
    end
  end
end

L9_1.try_send_user = L11_1
return L9_1

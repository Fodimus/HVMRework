local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L8_1 = "ui.busy_indicator"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.guild.clanwar.prepear.choose_my_teams_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.rules_modal"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "clanwar_divisions_separation"
L11_1 = require
L12_1 = "window.guild.clanwar.prepear.division_members_delegate"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.guild.clanwar.battle.division_members_delegate"
L12_1 = L12_1(L13_1)

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L10_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/guild/clanwar/divisions_separation.layout"
  A0_2._time = 0
  A0_2._guild = A1_2
  L3_2 = A1_2.id
  A0_2._guild_id = L3_2
  A0_2._guild_model = A2_2
  L3_2 = L2_1.instance
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.my_role
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.is_my_guild
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L5_2 = L3_1.guild_member_role
    L5_2 = L5_2.commander
    L5_2 = L3_2 == L5_2
  end
  A0_2._can_edit = L5_2
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L5_2 = L3_1.guild_member_role
    L5_2 = L5_2.commander
    L5_2 = L3_2 == L5_2
  end
  A0_2._can_transfer = L5_2
  L5_2 = {}
  A0_2.new_members = L5_2
end

L10_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.is_my_guild
  L3_2 = A0_2._guild_id
  return L1_2(L2_2, L3_2)
end

L10_1.is_my_guild = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2._guild_model
  return L1_2
end

L10_1.get_guild_model = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L7_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy_1"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  A0_2._busy_1 = L1_2
  L1_2 = L7_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy_2"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  A0_2._busy_2 = L1_2
  L1_2 = ipairs
  L2_2 = L6_1.clanwar_divisions
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "division_"
    L9_2 = L5_2.id
    L10_2 = "_name"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["clanwar.divisions.name"]
    L10_2 = L5_2.id
    L8_2.idx = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2.caption = L7_2
  end
  L1_2 = L2_1.instance
  L1_2 = L1_2.clanwar
  L2_2 = L1_2
  L1_2 = L1_2.action_update
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.current_season
  if L2_2 then
    L2_2 = L1_2.current_season
    L2_2 = L2_2.id
    if L2_2 then
      goto lbl_54
    end
  end
  L2_2 = 0
  ::lbl_54::
  A0_2.season_id = L2_2
  L2_2 = L1_2.state
  A0_2._action_state = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L2_2 = A0_2._action_state
  if L2_2 then
    L2_2 = A0_2._action_state
    L3_2 = L3_1.clanwar_state
    L3_2 = L3_2.battle
    if L2_2 == L3_2 then
      L2_2 = L12_1
      A0_2._delegate_class = L2_2
      L3_2 = A0_2
      L2_2 = A0_2.load_top
      L2_2(L3_2)
  end
  else
    L2_2 = L11_1
    A0_2._delegate_class = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.setup_window
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_btn
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_btn
  L2_2(L3_2)
end

L10_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_my_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_btn
  L1_2(L2_2)
end

L10_1.on_show_modal = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.divisions
  if L1_2 then
    L1_2 = A0_2.delegate
    if L1_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L1_2 = L2_1.instance
  L2_2 = L1_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.clanwar_divisions
  L3_2 = ipairs
  L4_2 = A0_2.divisions
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = ipairs
    L9_2 = L7_2.users
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.uid
      L14_2 = L1_2.user_id
      if L13_2 == L14_2 then
        L14_2 = L2_2
        L13_2 = L2_2.squad_is_ready
        L15_2 = L12_2.uid
        L16_2 = A0_2.season_id
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L12_2.is_ready = L13_2
        L13_2 = A0_2.delegate
        L13_2 = L13_2.container
        L14_2 = L13_2
        L13_2 = L13_2.updateData
        L13_2(L14_2)
        return
      end
    end
  end
end

L10_1.update_my_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2._busy_1
  if L1_2 then
    L1_2 = A0_2._busy_1
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
  end
  L1_2 = A0_2._busy_2
  if L1_2 then
    L1_2 = A0_2._busy_2
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
  end
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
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

L10_1.update = L13_1

function L13_1(A0_2)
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

L10_1.update_timer = L13_1

function L13_1(A0_2, A1_2, A2_2)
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

L10_1.show_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "setup_divisions"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "setup_team"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "add_users"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._can_edit
  L1_2.visible = L4_2
  L4_2 = A0_2._can_edit
  L3_2.visible = L4_2
  L4_2 = A0_2._can_edit
  if L4_2 then
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = 86
    L6_2 = L2_2.top
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.position = L4_2
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = 190
    L6_2 = L1_2.top
    L4_2 = L4_2(L5_2, L6_2)
    L1_2.position = L4_2
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = 294
    L6_2 = L2_2.top
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.position = L4_2
  else
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = 190
    L6_2 = L2_2.top
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.position = L4_2
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = 0
    L6_2 = L1_2.top
    L4_2 = L4_2(L5_2, L6_2)
    L1_2.position = L4_2
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = 0
    L6_2 = L2_2.top
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.position = L4_2
  end
  L4_2 = A0_2._action_state
  L5_2 = L3_1.clanwar_state
  L5_2 = L5_2.battle
  if L4_2 == L5_2 then
    L1_2.visible = false
    L2_2.visible = false
    L3_2.visible = false
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "division_list_1"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "division_list_2"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = L4_2.width
    L8_2 = 266
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.size = L6_2
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = L5_2.width
    L8_2 = 266
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.size = L6_2
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "panel_1"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "panel_2"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = MyGUI
    L8_2 = L8_2.IntSize
    L9_2 = L6_2.width
    L10_2 = 284
    L8_2 = L8_2(L9_2, L10_2)
    L6_2.size = L8_2
    L8_2 = MyGUI
    L8_2 = L8_2.IntSize
    L9_2 = L7_2.width
    L10_2 = 284
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.size = L8_2
  end
end

L10_1.setup_btn = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "setup_divisions"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "setup_team"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "add_users"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.clanwar
  L5_2 = L4_2
  L4_2 = L4_2.can_join
  L4_2 = L4_2(L5_2)
  L2_2.stateSelected = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.can_edit
  L6_2 = nil
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L1_2.stateSelected = false
    L3_2.stateSelected = false
    return
  end
  L4_2 = L2_1.instance
  L4_2 = L4_2.clanwar
  L5_2 = L4_2
  L4_2 = L4_2.check_divisions_for_aprove
  L6_2 = A0_2.divisions
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L1_2.stateSelected = L4_2
  L6_2 = A0_2.new_members
  L6_2 = #L6_2
  L6_2 = 0 < L6_2
  L3_2.stateSelected = L6_2
end

L10_1.update_btn = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  L2_2 = {}
  A0_2.new_members = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_guild_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L4_2 = L2_2.clanwar_divisions
  L6_2 = L4_2
  L5_2 = L4_2.divisions_is_ready
  L8_2 = L3_2
  L7_2 = L3_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L6_2 = ipairs
  L7_2 = A0_2._guild
  L7_2 = L7_2.members
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = {}
    L12_2 = L10_2.uid
    L11_2.uid = L12_2
    L12_2 = L10_2.name
    L11_2.name = L12_2
    L12_2 = L10_2.fame
    L11_2.fame = L12_2
    L12_2 = L10_2.role
    L11_2.role = L12_2
    L12_2 = L10_2.guild_joined_at
    L11_2.guild_joined_at = L12_2
    L12_2 = L10_2.icon
    L11_2.icon = L12_2
    L12_2 = L10_2.level
    L11_2.level = L12_2
    L12_2 = L10_2.vip_level
    L11_2.vip_level = L12_2
    L12_2 = L3_2.clanwar
    L13_2 = L12_2
    L12_2 = L12_2.is_joined_to_guild
    L14_2 = A0_2._guild
    L15_2 = L11_2.guild_joined_at
    L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2)
    L11_2.join_after_start = L13_2
    L11_2.war_join = L12_2
    L13_2 = L4_2
    L12_2 = L4_2.squad_is_ready
    L14_2 = L10_2.uid
    L15_2 = A0_2.season_id
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L11_2.is_ready = L12_2
    L12_2 = L11_2.war_join
    if L12_2 then
      L12_2 = L11_2.role
      L13_2 = L3_1.guild_member_role
      L13_2 = L13_2.apprentice
      if L12_2 ~= L13_2 then
        L13_2 = L4_2
        L12_2 = L4_2.get_division
        L14_2 = L11_2.uid
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = L11_2.join_after_start
        if L13_2 and L5_2 and not L12_2 then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = A0_2.new_members
          L15_2 = L11_2
          L13_2(L14_2, L15_2)
        else
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L1_2
          L15_2 = L11_2
          L13_2(L14_2, L15_2)
        end
      end
    end
  end
  return L1_2
end

L10_1.get_members = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A0_2
  L1_2 = A0_2.get_members
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L6_1.clanwar_divisions
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L9_2 = {}
    L9_2.def = L7_2
    L10_2 = {}
    L9_2.users = L10_2
    L2_2[L8_2] = L9_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_guild_model
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L0_1.copy
    L11_2 = L9_2
    L10_2 = L10_2(L11_2)
    L11_2 = L3_2.clanwar_divisions
    L12_2 = L11_2
    L11_2 = L11_2.get_division
    L13_2 = L10_2.uid
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L2_1.instance
    L12_2 = L12_2.clanwar
    L13_2 = L12_2
    L12_2 = L12_2.is_defender
    L14_2 = L10_2.uid
    L15_2 = L3_2
    L16_2 = nil
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    if not L12_2 then
      L13_2 = L10_2.role
      L14_2 = L3_1.guild_member_role
      L14_2 = L14_2.commander
      if L13_2 == L14_2 then
        L11_2 = 1
      end
    end
    if L11_2 then
      L13_2 = L2_2[L11_2]
      if L13_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L2_2[L11_2]
        L14_2 = L14_2.users
        L15_2 = L10_2
        L13_2(L14_2, L15_2)
    end
    else
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L4_2
      L15_2 = L10_2
      L13_2(L14_2, L15_2)
    end
    L10_2.is_defender = L12_2
  end
  L5_2 = 1
  while true do
    L6_2 = #L4_2
    if not (L5_2 <= L6_2) then
      break
    end
    L6_2 = L4_2[L5_2]
    L7_2 = nil
    L8_2 = ipairs
    L9_2 = L2_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.users
      L13_2 = #L13_2
      L14_2 = L12_2.def
      L14_2 = L14_2.max_users
      if L13_2 < L14_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L12_2.users
        L15_2 = L6_2
        L13_2(L14_2, L15_2)
        L7_2 = true
        break
      end
    end
    if not L7_2 and L6_2 then
      L8_2 = log
      L8_2 = L8_2.error
      L9_2 = "[clanwar] wrong divisions member "
      L10_2 = L6_2.uid
      L8_2(L9_2, L10_2)
    end
    L5_2 = L5_2 + 1
  end
  L6_2 = L3_2.clanwar
  L7_2 = L6_2
  L6_2 = L6_2.get_clanwar_season
  L6_2 = L6_2(L7_2)
  L7_2 = tonumber
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L6_2 = L7_2
  if L6_2 == 0 then
    L7_2 = {}
    L8_2 = {}
    L9_2 = ipairs
    L10_2 = L2_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.users
      L14_2 = #L14_2
      L7_2[L12_2] = L14_2
      L14_2 = L13_2.users
      L14_2 = #L14_2
      L15_2 = L13_2.def
      L15_2 = L15_2.min_users
      L14_2 = L14_2 >= L15_2
      L8_2[L12_2] = L14_2
      L14_2 = L8_2[L12_2]
      if not L14_2 then
        L14_2 = L12_2 - 1
        L14_2 = L8_2[L14_2]
        if L14_2 then
          L14_2 = L7_2[L12_2]
          L14_2 = L14_2 + 1
          L15_2 = L13_2.def
          L15_2 = L15_2.min_users
          L16_2 = 1
          for L17_2 = L14_2, L15_2, L16_2 do
            L18_2 = L12_2 - 1
            L18_2 = L7_2[L18_2]
            L18_2 = L18_2 - L17_2
            L19_2 = L12_2 - 1
            L19_2 = L2_2[L19_2]
            L19_2 = L19_2.def
            L19_2 = L19_2.min_users
            if L18_2 >= L19_2 then
              L18_2 = table
              L18_2 = L18_2.remove
              L19_2 = L12_2 - 1
              L19_2 = L2_2[L19_2]
              L19_2 = L19_2.users
              L20_2 = L12_2 - 1
              L20_2 = L7_2[L20_2]
              L18_2 = L18_2(L19_2, L20_2)
              L19_2 = L12_2 - 1
              L20_2 = L12_2 - 1
              L20_2 = L7_2[L20_2]
              L20_2 = L20_2 - 1
              L7_2[L19_2] = L20_2
              L19_2 = table
              L19_2 = L19_2.insert
              L20_2 = L13_2.users
              L21_2 = L18_2
              L19_2(L20_2, L21_2)
            end
          end
          L14_2 = L13_2.users
          L14_2 = #L14_2
          L7_2[L12_2] = L14_2
          L14_2 = L13_2.users
          L14_2 = #L14_2
          L15_2 = L13_2.def
          L15_2 = L15_2.min_users
          L14_2 = L14_2 >= L15_2
          L8_2[L12_2] = L14_2
        end
      end
    end
  end
  L7_2 = ipairs
  L8_2 = L2_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A0_2
    L12_2 = A0_2.sort_divisions_members
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  A0_2.divisions = L2_2
end

L10_1.fill_data = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = A1_2.users
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_2._can_edit
    if L2_3 then
      L2_3 = A0_3.role
      L3_3 = L3_1.guild_member_role
      L3_3 = L3_3.commander
      if L2_3 == L3_3 then
        L2_3 = true
        return L2_3
      else
        L2_3 = A1_3.role
        L3_3 = L3_1.guild_member_role
        L3_3 = L3_3.commander
        if L2_3 == L3_3 then
          L2_3 = false
          return L2_3
        end
      end
      L2_3 = A0_3.level
      L3_3 = A1_3.level
      L2_3 = L2_3 > L3_3
      return L2_3
    else
      L2_3 = A0_3.is_defender
      L3_3 = A1_3.is_defender
      if L2_3 == L3_3 then
        L2_3 = A0_3.level
        L3_3 = A1_3.level
        L2_3 = L2_3 > L3_3
        return L2_3
      else
        L2_3 = A0_3.is_defender
        L2_3 = not L2_3
        L2_3 = not L2_3
        return L2_3
      end
    end
  end
  
  L2_2(L3_2, L4_2)
end

L10_1.sort_divisions_members = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.divisions
  if not L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = A0_2.divisions
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "division_list_"
    L9_2 = L4_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2._delegate_class
    L8_2 = A0_2
    L9_2 = L5_2
    L10_2 = L6_2
    L11_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L6_2.delegate = L7_2
    A0_2.delegate = L7_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_counters
  L1_2(L2_2)
end

L10_1.setup_window = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.divisions
  if not L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = A0_2.divisions
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.users
    L6_2 = #L6_2
    L7_2 = ""
    L8_2 = L5_2.def
    L8_2 = L8_2.max_users
    if not (L6_2 > L8_2) then
      L8_2 = L5_2.def
      L8_2 = L8_2.min_users
      if not (L6_2 < L8_2) then
        goto lbl_21
      end
    end
    L7_2 = "#ff4c4c"
    ::lbl_21::
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "division_"
    L11_2 = L4_2
    L12_2 = "_name"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["clanwar.divisions.name"]
    L10_2.idx = L4_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L10_2 = " ("
    L11_2 = L7_2
    L12_2 = L6_2
    L13_2 = "#ffffff/"
    L14_2 = L5_2.def
    L14_2 = L14_2.max_users
    L15_2 = ")"
    L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2
    L8_2.caption = L9_2
  end
end

L10_1.update_counters = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A0_2
  L4_2 = A0_2.can_edit
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L4_2 = A2_2.role
  L5_2 = L3_1.guild_member_role
  L5_2 = L5_2.commander
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.show_popup
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2["clanwar.wnd.divisions.commander_alert"]
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = A2_2.is_defender
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.show_popup
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2["clanwar.wnd.divisions.defender_alert"]
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = true
  return L4_2
end

L10_1.on_delegate_click = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2._can_transfer
  if not L3_2 then
    return
  end
  L3_2 = A2_2
  if L3_2 == 1 then
    L4_2 = 2
    if L4_2 then
      goto lbl_12
    end
  end
  L4_2 = 1
  ::lbl_12::
  L5_2 = L0_1.remove
  L6_2 = A0_2.divisions
  L6_2 = L6_2[L3_2]
  L6_2 = L6_2.users
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A0_2.divisions
  L6_2 = L6_2[L4_2]
  L6_2 = L6_2.users
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.sort_divisions_members
  L7_2 = A0_2.divisions
  L7_2 = L7_2[L4_2]
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "division_list_1"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.updateData
  L5_2(L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "division_list_2"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.updateData
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_counters
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_btn
  L5_2(L6_2)
end

L10_1.transfer_item = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.can_edit
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L2_1.instance
  L3_2 = L2_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.check_divisions_for_aprove
  L5_2 = A0_2.divisions
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L6_2 = A0_2
    L5_2 = A0_2.show_popup
    L7_2 = A1_2
    L8_2 = TRSTR
    L9_2 = "clanwar.wnd.divisions_set_alert."
    L10_2 = L4_2
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = A0_2
    L5_2 = A0_2.update_btn
    L5_2(L6_2)
    return
  end
  L5_2 = L2_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.parse_divisions_for_aprove
  L7_2 = A0_2.divisions
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_1.clanwar_set_divisions
  L7_2 = {}
  L7_2.users = L5_2
  L8_2 = L2_2.clanwar
  L9_2 = L8_2
  L8_2 = L8_2.my_role
  L8_2 = L8_2(L9_2)
  L7_2.guild_role = L8_2
  L6_2 = L6_2(L7_2)
  L8_2 = L2_2
  L7_2 = L2_2.execute
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = L2_2
    L7_2 = L2_2.force_commit
    L9_2 = false
    L7_2(L8_2, L9_2)
    L8_2 = A0_2
    L7_2 = A0_2.close
    L7_2(L8_2)
  end
end

L10_1.on_setup_divisions_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.my_role
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.is_my_guild
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = L2_1.instance
    L4_2 = L4_2.clanwar
    L5_2 = L4_2
    L4_2 = L4_2.have_access_to_edit
    L4_2 = L4_2(L5_2)
  end
  A0_2._can_edit = L4_2
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = L3_1.guild_member_role
    L4_2 = L4_2.commander
    L4_2 = L2_2 == L4_2
  end
  A0_2._can_transfer = L4_2
  L4_2 = L2_1.instance
  L4_2 = L4_2.clanwar
  L5_2 = L4_2
  L4_2 = L4_2.action_update
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_guild_model
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.state
  L6_2 = not L6_2
  L7_2 = L5_2.clanwar
  L8_2 = L7_2
  L7_2 = L7_2.clanwar_approved
  L9_2 = L2_1.instance
  L10_2 = L9_2
  L9_2 = L9_2.server_time
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L9_2 = A0_2._can_edit
  if not L9_2 then
    if A1_2 then
      L10_2 = A0_2
      L9_2 = A0_2.show_popup
      L11_2 = A1_2
      L12_2 = TRSTR
      L12_2 = L12_2["clanwar.wnd.divisions.only_commander_alert"]
      L9_2(L10_2, L11_2, L12_2)
    end
    L9_2 = false
    return L9_2
  elseif L6_2 then
    if A1_2 then
      L10_2 = A0_2
      L9_2 = A0_2.show_popup
      L11_2 = A1_2
      L12_2 = TRSTR
      L12_2 = L12_2["clanwar.wnd.divisions.phase_alert"]
      L9_2(L10_2, L11_2, L12_2)
    end
    L9_2 = false
    return L9_2
  elseif L3_2 and L7_2 then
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

L10_1.can_edit = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = L2_1.instance
  L3_2 = L2_2.clanwar
  L5_2 = L3_2
  L4_2 = L3_2.can_join
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.show_popup
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2["clanwar.setup_squad.no_join"]
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = L8_1
  L4_2 = L4_2()
  L6_2 = L4_2
  L5_2 = L4_2.show
  L5_2(L6_2)
end

L10_1.on_setup_team_MouseButtonClick = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2._busy_1
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = A0_2._busy_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.load_data
    L0_3, L1_3 = L0_3(L1_3)
    L2_3 = A0_2._busy_1
    L3_3 = L2_3
    L2_3 = L2_3.hide
    L2_3(L3_3)
    L2_3 = A0_2._busy_2
    L3_3 = L2_3
    L2_3 = L2_3.hide
    L2_3(L3_3)
  end
  
  L1_2(L2_2, L3_2)
end

L10_1.load_top = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.clanwar
  L2_2 = L1_2
  L1_2 = L1_2.get_guild_top
  L3_2 = A0_2._guild_id
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "not res in get_clanwar_guild_top"
    L3_2(L4_2)
    L3_2 = nil
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.merge_top_data
  L5_2 = L2_2.clanwar_guild_top
  L3_2(L4_2, L5_2)
end

L10_1.load_data = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.uid
    if L8_2 == A2_2 then
      L8_2 = L7_2.scores
      L9_2 = L7_2.place
      return L8_2, L9_2
    end
  end
end

L10_1.find_user_points = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.divisions
  if not L2_2 then
    return
  end
  L2_2 = ipairs
  L3_2 = A0_2.divisions
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2.users
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L13_2 = A0_2
      L12_2 = A0_2.find_user_points
      L14_2 = A1_2
      L15_2 = L11_2.uid
      L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2)
      L11_2.place = L13_2
      L11_2.scores = L12_2
    end
    L7_2 = table
    L7_2 = L7_2.sort
    L8_2 = L6_2.users
    
    function L9_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3
      L2_3 = A0_3.place
      if not L2_3 then
        L2_3 = 100500
      end
      L3_3 = A1_3.place
      if not L3_3 then
        L3_3 = 100500
      end
      L4_3 = L2_3 < L3_3
      return L4_3
    end
    
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "division_list_1"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.updateData
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "division_list_2"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.updateData
  L2_2(L3_2)
end

L10_1.merge_top_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = require
  L2_2 = "loader.localization"
  L1_2 = L1_2(L2_2)
  L2_2 = 0
  L3_2 = "clanwar.rules.title_"
  L4_2 = true
  while L4_2 do
    L2_2 = L2_2 + 1
    L6_2 = L1_2
    L5_2 = L1_2.has_key
    L7_2 = L3_2
    L8_2 = L2_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
  end
  L5_2 = {}
  L6_2 = {}
  L7_2 = L2_2 - 1
  L6_2.c = L7_2
  L6_2.key = "clanwar.rules."
  L5_2.paragraph = L6_2
  L6_2 = L9_1
  L7_2 = TRSTR
  L7_2 = L7_2["clanwar.rules.title"]
  L8_2 = ""
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.show
  L7_2(L8_2)
end

L10_1.on_rules_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.can_edit
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = A0_2.new_members
  L2_2 = L2_2[1]
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["clanwar.no_new_users_alert"]
    L2_2(L3_2, L4_2, L5_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_btn
    L2_2(L3_2)
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = require
    L1_3 = "window.guild.clanwar.prepear.divisions_new_members"
    L0_3 = L0_3(L1_3)
    L1_3 = A0_2.new_members
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.get_guild_model
    L2_3 = L2_3(L3_3)
    L3_3 = A0_2._guild_id
    L0_3 = L0_3(L1_3, L2_3, L3_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.approved
    if L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.fill_data
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.setup_window
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.setup_btn
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.update_btn
      L1_3(L2_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L10_1.on_add_users_MouseButtonClick = L13_1
return L10_1

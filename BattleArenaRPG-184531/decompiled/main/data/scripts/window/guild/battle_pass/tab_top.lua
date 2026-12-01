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
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = require
L9_1 = "window.guild.battle_pass.guild_bp_members_delegate"
L8_1, L9_1, L10_1 = L8_1(L9_1)
L7_1 = L7_1(L8_1, L9_1, L10_1)
L8_1 = L0_1.class
L9_1 = require
L10_1 = "ui.tab_page_base"
L9_1, L10_1 = L9_1(L10_1)
L8_1 = L8_1(L9_1, L10_1)
L8_1.name = "guild_bp_top_tab"

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/guild/battle_pass/tab_top.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.tab_name = "top"
  A0_2.time = 0
  L2_2 = A1_2.guild_info_controller
  A0_2.guild_controller = L2_2
end

L8_1._init = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "member_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = L1_2.position
  L3_2 = L3_2.top
  L2_2.top = L3_2
  L3_2 = L1_2.height
  L2_2.height = L3_2
  A0_2.init_list_size = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L2_2(L3_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = A0_2.guild_controller
    if L1_2 then
      L1_2 = A0_2.guild_controller
      L1_2 = L1_2.guild
      if L1_2 then
        goto lbl_12
      end
    end
  end
  do return end
  ::lbl_12::
  L1_2 = L7_1
  L2_2 = A0_2
  L3_2 = A0_2.guild_controller
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.members_delegate = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "member_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.members_delegate
  L1_2.delegate = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_user_panel
  L1_2(L2_2)
end

L8_1.update_data = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "user_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2.multistate = 3
  L3_2 = A0_2
  L2_2 = A0_2.setup_user
  L2_2(L3_2)
end

L8_1.setup_user_panel = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "user_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "user_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = L1_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_vip_level
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.fill_player_cell
  L6_2 = L2_2
  L7_2 = {}
  L7_2.vip = L4_2
  L7_2.level = L3_2
  L8_2 = L1_1.instance
  L8_2 = L8_2.avatar
  L7_2.avatar = L8_2
  L8_2 = L1_1.instance
  L8_2 = L8_2.user_id
  L7_2.uid = L8_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_user_data
  L5_2, L6_2 = L5_2(L6_2)
  A0_2.user_idx = L6_2
  A0_2.user_data = L5_2
  L5_2 = A0_2.user_data
  if not L5_2 then
    return
  end
  L5_2 = L4_1.get_hq_member_role
  L6_2 = A0_2.user_data
  L6_2 = L6_2.role
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = ""
  end
  L6_2 = L3_1.set_shrinked_name
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "user_name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L1_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.get_user_name
  L8_2, L9_2 = L8_2(L9_2)
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "user_role"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.caption = L5_2
  L7_2 = A0_2
  L6_2 = A0_2.setup_sp_params
  L8_2 = L1_2
  L6_2(L7_2, L8_2)
end

L8_1.setup_user = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "user_attack"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.user_data
  L3_2 = L3_2.points
  if 0 < L3_2 then
    L3_2 = TRSTR
    L3_2 = L3_2.guild_progress
    L4_2 = ": "
    L5_2 = "#0fe7ff"
    L6_2 = L6_1.int_to_string
    L7_2 = A0_2.user_data
    L7_2 = L7_2.points
    L6_2 = L6_2(L7_2)
    L7_2 = "#ffffff"
    L8_2 = TRSTR
    L8_2 = L8_2.icon_guild_progress
    L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
    L2_2.caption = L3_2
    L3_2 = MyGUI
    L3_2 = L3_2.Align
    L3_2 = L3_2.parse
    L4_2 = "Center"
    L3_2 = L3_2(L4_2)
    L2_2.textAlign = L3_2
  else
    L3_2 = TRSTR
    L3_2 = L3_2.guild_progress
    L4_2 = ": "
    L5_2 = "#0fe7ff"
    L6_2 = "-"
    L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
    L2_2.caption = L3_2
    L3_2 = MyGUI
    L3_2 = L3_2.Align
    L3_2 = L3_2.parse
    L4_2 = "Center"
    L3_2 = L3_2(L4_2)
    L2_2.textAlign = L3_2
  end
end

L8_1.setup_sp_params = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.members_delegate
  L1_2 = L1_2.items
  L2_2 = pairs
  L3_2 = L1_2 or L3_2
  if not L1_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.data
    if L7_2 then
      L7_2 = L6_2.data
      L7_2 = L7_2.uid
      L8_2 = L1_1.instance
      L8_2 = L8_2.user_id
      if L7_2 == L8_2 then
        L7_2 = L6_2.data
        L8_2 = L5_2
        return L7_2, L8_2
      end
    end
  end
end

L8_1.get_user_data = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  if L1_2 then
    L1_2 = A0_2.error_msg_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L8_1.on_close = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.members_delegate
  if not L1_2 then
    return
  end
  L1_2 = A0_2.user_idx
  if L1_2 and 0 < L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.animate_self_find
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.show_error_msg
    L4_2 = TRSTR
    L4_2 = L4_2["top.you_isnt_in_top"]
    L2_2(L3_2, L4_2)
  end
end

L8_1.on_find_MouseButtonClick = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "member_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = require
  L4_2 = "ui.anim.highlighter"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.animate_scroll_item
  L5_2 = A0_2.window
  L6_2 = L2_2
  L7_2 = A1_2
  L8_2 = true
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L8_1.animate_self_find = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.error_msg_popup
  if not L2_2 then
    L2_2 = L5_1
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/common/notification_popup.layout"
    L6_2 = ""
    L7_2 = A0_2.root
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    L2_2 = L2_2(L3_2)
    A0_2.error_msg_popup = L2_2
  end
  L2_2 = {}
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L3_2 = L3_2 / 2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L4_2 = L4_2 / 2
  L2_2.center = true
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = A0_2.error_msg_popup
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = L2_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
end

L8_1.show_error_msg = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
end

L8_1.process_events = L9_1
return L8_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.busy_indicator"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.player_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.guild_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.guild_controller = A1_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.busy = L1_2
  L1_2 = A0_2.guild_controller
  L2_2 = L1_2
  L1_2 = L1_2.is_my_guild
  L1_2 = L1_2(L2_2)
  A0_2.my_guild = L1_2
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
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "user_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.height
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "member_list"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.my_guild
  if L4_2 then
    L1_2.visible = true
    L1_2.multistate = 3
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = L3_2.position
    L5_2 = L5_2.left
    L6_2 = A0_2.init_list_size
    L6_2 = L6_2.top
    L6_2 = L6_2 + L2_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.position = L4_2
    L4_2 = MyGUI
    L4_2 = L4_2.IntSize
    L5_2 = L3_2.width
    L6_2 = A0_2.init_list_size
    L6_2 = L6_2.height
    L6_2 = L6_2 - L2_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.size = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.setup_user
    L4_2(L5_2)
  else
    L1_2.visible = false
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = L3_2.position
    L5_2 = L5_2.left
    L6_2 = A0_2.init_list_size
    L6_2 = L6_2.top
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.position = L4_2
    L4_2 = MyGUI
    L4_2 = L4_2.IntSize
    L5_2 = L3_2.width
    L6_2 = A0_2.init_list_size
    L6_2 = L6_2.height
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.size = L4_2
  end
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
  L3_2 = L5_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = L5_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_vip_level
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.fill_player_cell
  L6_2 = L2_2
  L7_2 = {}
  L7_2.vip = L4_2
  L7_2.level = L3_2
  L8_2 = L5_1.instance
  L8_2 = L8_2.avatar
  L7_2.avatar = L8_2
  L8_2 = L5_1.instance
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
  L6_2 = L6_1.set_shrinked_name
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "user_name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_1.instance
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
      L8_2 = L5_1.instance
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
  L2_2 = A0_2
  L1_2 = A0_2.setup_user_panel
  L1_2(L2_2)
end

L8_1.update_data = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  if L1_2 then
    L1_2 = A0_2.error_msg_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.on_close = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.members_delegate
  if L1_2 then
    L1_2 = A0_2.my_guild
    if L1_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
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
  L5_2 = A0_2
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
    L2_2 = L7_1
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
return L8_1

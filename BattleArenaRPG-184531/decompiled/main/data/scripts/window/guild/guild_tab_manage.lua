local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.guild.guild_base_tab"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.guild.guild_edit_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.tab_page_base"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "loader.localization"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "utils.time"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.busy_indicator"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.guild.guild_tab_info"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.anim.highlighter"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "client.utils"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "client.social"
L17_1 = L17_1(L18_1)
L18_1 = {}
L19_1 = require
L20_1 = "window.guild.manage.guild_members_delegate"
L19_1 = L19_1(L20_1)
L18_1.rating = L19_1
L19_1 = require
L20_1 = "window.guild.manage.top_activity_members_delegate"
L19_1 = L19_1(L20_1)
L18_1.activity = L19_1
L19_1 = {}
L20_1 = {}
L20_1.button_name = "by_rating"
L19_1.rating = L20_1
L20_1 = {}
L20_1.button_name = "by_activity"
L19_1.activity = L20_1
L20_1 = {}
L20_1.rating = "main"
L20_1.activity = "activity"
L21_1 = L0_1.class
L22_1 = L8_1
L21_1 = L21_1(L22_1)

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L21_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/guild/guild_tab_manage.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2._time = 0
  A0_2.tab_name = "guild"
  L2_2 = {}
  A0_2.containers = L2_2
  L2_2 = {}
  A0_2.delegates = L2_2
end

L21_1._init = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L21_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L1_2.visible = false
  L1_2 = L10_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.popup = L1_2
  A0_2._time = 0
  L2_2 = A0_2
  L1_2 = A0_2.set_show_mode
  L3_2 = "rating"
  L1_2(L2_2, L3_2)
end

L21_1.on_show = L22_1

function L22_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L21_1.baseclass
  L1_2 = L1_2.on_show_modal
  if L1_2 then
    L1_2 = L21_1.baseclass
    L1_2 = L1_2.on_show_modal
    L2_2 = A0_2
    L3_2 = ...
    L1_2(L2_2, L3_2)
  end
  L1_2 = A0_2.show_mode
  if L1_2 then
    L1_2 = A0_2.window
    L2_2 = L1_2
    L1_2 = L1_2.get_guild_info_controller
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.load_info_mode
    L3_2 = A0_2.show_mode
    L3_2 = L20_1[L3_2]
    L1_2(L2_2, L3_2)
  end
end

L21_1.on_show_modal = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = L19_1
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2.button_name
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A1_2 == L5_2
    L7_2.stateSelected = L8_2
  end
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.get_guild_info_controller
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.load_info_mode
  L5_2 = L20_1[A1_2]
  L3_2(L4_2, L5_2)
  A0_2.show_mode = A1_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "shop"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.is_my_guild
  L4_2 = L4_2(L5_2)
  L3_2.enabled = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "shop"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.shop_guild_expedition
  L5_2 = L4_2
  L4_2 = L4_2.is_exist
  L4_2 = L4_2(L5_2)
  L3_2.stateSelected = L4_2
end

L21_1.set_show_mode = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.set_show_mode
  L3_2 = "rating"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_active_member_list
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.get_guild_info_controller
  L3_2, L4_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2)
end

L21_1.on_by_rating_MouseButtonClick = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.set_show_mode
  L3_2 = "activity"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_active_member_list
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.get_guild_info_controller
  L3_2, L4_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2)
end

L21_1.on_by_activity_MouseButtonClick = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L21_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 < 0 then
    A0_2._time = 1
    L2_2 = A0_2.delegates
    L2_2 = L2_2.rating
    if L2_2 then
      L2_2 = A0_2.delegates
      L2_2 = L2_2.rating
      L3_2 = L2_2
      L2_2 = L2_2.update_online
      L4_2 = A0_2.containers
      L4_2 = L4_2.rating
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.get_guild_info_controller
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.shop_guild_expedition
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "shop"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "notification"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.is_my_guild
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L3_2
    L5_2 = L3_2.need_refresh
    L5_2 = L5_2(L6_2)
  end
  L4_2.visible = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "shop"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.shop_guild_expedition
  L6_2 = L5_2
  L5_2 = L5_2.is_exist
  L5_2 = L5_2(L6_2)
  L4_2.stateSelected = L5_2
end

L21_1.update = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L6_1.can_join
  L1_2 = L1_2()
  if L1_2 then
    L2_2 = true
    L3_2 = nil
    return L2_2, L3_2
  end
  L2_2 = L6_1.get_lost_cd_time
  L2_2 = L2_2()
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L6_2 = "guild."
  L7_2 = A0_2
  L8_2 = "_confirm_message.join_timer"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L6_2 = L11_1.timediff_to_hms_string
  L7_2 = L1_1.settings
  L7_2 = L7_2.guild_join_interval
  L8_2 = true
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.setting_time = L6_2
  L6_2 = "#5cc6ff"
  L7_2 = L11_1.timediff_tostring
  L8_2 = L2_2
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 .. L7_2
  L4_2.timer = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = false
  L5_2 = L3_2
  return L4_2, L5_2
end

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.root
  L2_2.visible = true
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "enter"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "message"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.guild
  L6_2 = A1_2
  L5_2 = A1_2.is_my_guild
  L5_2 = L5_2(L6_2)
  A0_2.my_guild = L5_2
  L5_2 = A0_2.my_guild
  if L5_2 then
    L5_2 = L3_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2 = L5_2(L6_2)
    L6_2 = L3_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.user
    L7_2 = L6_2
    L6_2 = L6_2.commander_message_cooldown
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = not L6_2
    L3_2.stateSelected = L7_2
    L2_2.visible = false
    L7_2 = A0_2.popup
    if L7_2 then
      L7_2 = A0_2.popup
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "descr"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L0_1.format
      L9_2 = {}
      L10_2 = TRSTR
      L10_2 = L10_2["guild.message.cooldown"]
      L11_2 = L11_1.timediff_tostring
      L12_2 = L6_2
      L13_2 = true
      L11_2 = L11_2(L12_2, L13_2)
      L9_2.time = L11_2
      L9_2[1] = L10_2
      L8_2 = L8_2(L9_2)
      L7_2.caption = L8_2
    end
    if not L6_2 then
      L7_2 = A0_2.popup
      L8_2 = L7_2
      L7_2 = L7_2.hide
      L7_2(L8_2)
    end
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "activity"
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.findWidget
    L10_2 = "activity_dot"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L3_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.user
    L10_2 = L9_2
    L9_2 = L9_2.get_guild_activity_points
    L11_2 = L5_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L1_1.settings
    L10_2 = L10_2.guild_dayly_max_activity
    L10_2 = L9_2 >= L10_2
    L8_2.visible = L10_2
  else
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "edit"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "leave"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L3_2.visible = false
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "properties"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2.position
    L8_2 = L5_2
    L7_2 = L5_2.getUserString
    L9_2 = "LeftPosition"
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.left = L7_2
    L5_2.position = L6_2
    L2_2.visible = true
    L7_2 = L3_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L8_2 = L7_2
    L7_2 = L7_2.check_area_unlock
    L9_2 = "guild"
    L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L10_2 = L4_2.type
      L11_2 = L4_1.guild_type
      L11_2 = L11_2.close
      if L10_2 ~= L11_2 then
        goto lbl_112
      end
    end
    L2_2.stateSelected = false
    goto lbl_153
    ::lbl_112::
    L10_2 = L4_2.type
    L11_2 = L4_1.guild_type
    L11_2 = L11_2.invite
    if L10_2 ~= L11_2 then
      L10_2 = L4_2.type
      L11_2 = L4_1.guild_type
      L11_2 = L11_2.open
      if L10_2 ~= L11_2 then
        goto lbl_153
      end
    end
    L10_2 = L22_1
    L11_2 = "join"
    L10_2, L11_2 = L10_2(L11_2)
    L2_2.stateSelected = L10_2
    L12_2 = L4_2.type
    L13_2 = L4_1.guild_type
    L13_2 = L13_2.invite
    if L12_2 == L13_2 then
      L12_2 = TRSTR
      L12_2 = L12_2["guild.req_join_button"]
      L2_2.caption = L12_2
    end
    L12_2 = L3_1.instance
    L12_2 = L12_2.model
    L12_2 = L12_2.user
    L12_2 = L12_2.pvp_arena
    L12_2 = L12_2.rating
    L13_2 = L4_2.min_fame
    L12_2 = not (L12_2 < L13_2)
    if L10_2 then
      L2_2.enabled = L12_2
    else
      L2_2.enabled = true
    end
    ::lbl_153::
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "raid"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L4_2.model
    if L11_2 then
      L11_2 = L4_2.model
      L11_2 = L11_2.expedition
      L12_2 = L11_2
      L11_2 = L11_2.is_unlocked
      L11_2 = L11_2(L12_2)
    end
    L10_2.enabled = L11_2
  end
  L5_2 = L14_1.update_guild_info
  L6_2 = A0_2
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = L14_1.update_buttons_panel
  L6_2 = A0_2
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.guild
  L6_2 = L5_2.model
  if L6_2 then
    L6_2 = L5_2.model
    L6_2 = L6_2.main
    L7_2 = L6_2
    L6_2 = L6_2.get_resource_value
    L8_2 = "activity_points"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      goto lbl_185
    end
  end
  L6_2 = 0
  ::lbl_185::
  L7_2 = L5_2.model
  if L7_2 then
    L7_2 = L5_2.model
    L7_2 = L7_2.expedition
    L8_2 = L7_2
    L7_2 = L7_2.is_unlocked
    L7_2 = L7_2(L8_2)
    if L7_2 then
      goto lbl_195
    end
  end
  L7_2 = false
  ::lbl_195::
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "expedition_opened"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = L7_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "expedition_closed"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = not L7_2
  L8_2.visible = L9_2
  if L7_2 then
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "activity_points_label"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L5_1.int_to_string
    L10_2 = L6_2
    L9_2 = L9_2(L10_2)
    L8_2.caption = L9_2
  else
    L8_2 = L1_1.expedition_settings
    L8_2 = L8_2.open_activity_points
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "activity_progress_label"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L5_1.int_to_string
    L11_2 = L6_2
    L10_2 = L10_2(L11_2)
    L11_2 = " / "
    L12_2 = L5_1.int_to_string
    L13_2 = L8_2
    L12_2 = L12_2(L13_2)
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2.caption = L10_2
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "activity_progress"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.progressRange = L8_2
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "activity_progress"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.progressPosition = L6_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.update_active_member_list
  L10_2 = A1_2
  L8_2(L9_2, L10_2)
end

L21_1.fill_guild_info = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.show_mode
  if not L2_2 then
    return
  end
  L2_2 = A0_2.show_mode
  L3_2 = A0_2.containers
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2.delegates
  L4_2 = L4_2[L2_2]
  if not L3_2 then
    L5_2 = A0_2.window
    L5_2 = L5_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "member_list_"
    L8_2 = L2_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2 = L5_2
    L5_2 = A0_2.my_guild
    if L5_2 then
      L5_2 = L17_1.has_invite_ui
      L5_2 = L5_2()
      if L5_2 then
        L6_2 = A0_2
        L5_2 = A0_2.inject_invite_cell
        L7_2 = L3_2
        L5_2(L6_2, L7_2)
      end
    end
    L5_2 = L18_1[L2_2]
    L6_2 = A0_2
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
    L3_2.delegate = L4_2
    if L2_2 == "rating" then
      L6_2 = L4_2
      L5_2 = L4_2.update_online
      L7_2 = L3_2
      L5_2(L6_2, L7_2)
    end
    L5_2 = A0_2.containers
    L5_2[L2_2] = L3_2
    L5_2 = A0_2.delegates
    L5_2[L2_2] = L4_2
  else
    L6_2 = L4_2
    L5_2 = L4_2.fill_members
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
    L6_2 = L3_2
    L5_2 = L3_2.updateData
    L5_2(L6_2)
  end
  L6_2 = A1_2
  L5_2 = A1_2.has_memebers_data
  L7_2 = L20_1[L2_2]
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = pairs
  L7_2 = A0_2.containers
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L9_2 == L2_2 and L11_2
    L10_2.visible = L11_2
  end
  if not L5_2 then
    L6_2 = A0_2._busy
    if not L6_2 then
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "members_busy"
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L7_2 = L13_1
        L8_2 = L6_2
        L7_2 = L7_2(L8_2)
        A0_2._busy = L7_2
        L7_2 = A0_2._busy
        L8_2 = L7_2
        L7_2 = L7_2.show
        L7_2(L8_2)
      end
    end
  else
    L6_2 = A0_2._busy
    if L6_2 then
      L6_2 = A0_2._busy
      L7_2 = L6_2
      L6_2 = L6_2.hide
      L6_2(L7_2)
    end
  end
end

L21_1.update_active_member_list = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/guild/invite_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "user_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.findSkinWidget
  L5_2 = "_level"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = "?"
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "user_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.findSkinWidget
  L5_2 = "_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = images
  L4_2 = L4_2.icons
  L4_2 = L4_2.invite_avatar
  L3_2.image = L4_2
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "invite"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_invite_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "find"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_find_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.contentMargins
  L4_2 = {}
  L5_2 = L2_2.position
  L5_2 = L5_2.left
  L6_2 = L2_2.position
  L6_2 = L6_2.top
  L7_2 = L3_2.top
  L6_2 = L6_2 + L7_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2.position = L4_2
  L4_2 = L3_2.top
  L5_2 = L2_2.height
  L4_2 = L4_2 + L5_2
  L3_2.top = L4_2
  A1_2.contentMargins = L3_2
end

L21_1.inject_invite_cell = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.get_guild_info_controller
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.guild
  L2_2 = L2_2.type
  L3_2 = L4_1.guild_type
  L3_2 = L3_2.open
  if L2_2 == L3_2 then
    L2_2 = application
    L2_2 = L2_2.thread
    L3_2 = L2_2
    L2_2 = L2_2.AddThread
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = L12_1.show
      L1_3 = {}
      L2_3 = TRSTR
      L2_3 = L2_3["guild.joining"]
      L1_3.text = L2_3
      L0_3 = L0_3(L1_3)
      L1_3 = L3_1.instance
      L1_3 = L1_3.guild
      L2_3 = L1_3
      L1_3 = L1_3.join_open_squad
      L3_3 = {}
      L4_3 = L1_2.guild
      L4_3 = L4_3.id
      L3_3.squad_id = L4_3
      
      function L4_3()
        local L0_4, L1_4
        L0_4 = L0_3
        L1_4 = L0_4
        L0_4 = L0_4.close
        L0_4(L1_4)
        L0_4 = A0_2.window
        L0_4 = L0_4.join_action
        if L0_4 then
          L0_4 = A0_2.window
          L0_4 = L0_4.join_action
          L0_4()
          L0_4 = A0_2.window
          L0_4.join_action = nil
        end
        L0_4 = A0_2.window
        L1_4 = L0_4
        L0_4 = L0_4.close
        L0_4(L1_4)
      end
      
      L3_3.on_success = L4_3
      
      function L4_3()
        local L0_4, L1_4
        L0_4 = A0_2
        L1_4 = L0_4
        L0_4 = L0_4.reload_current_data
        L0_4(L1_4)
        L0_4 = L0_3
        L1_4 = L0_4
        L0_4 = L0_4.close
        L0_4(L1_4)
      end
      
      L3_3.on_failed = L4_3
      L1_3(L2_3, L3_3)
    end
    
    L2_2(L3_2, L4_2)
  else
    L2_2 = L1_2.guild
    L2_2 = L2_2.type
    L3_2 = L4_1.guild_type
    L3_2 = L3_2.invite
    if L2_2 == L3_2 then
      L2_2 = L6_1.send_join_request
      L3_2 = L1_2.guild
      L3_2 = L3_2.id
      
      function L4_2(A0_3)
        local L1_3, L2_3
        if A0_3 then
          L1_3 = A0_2.window
          L2_3 = L1_3
          L1_3 = L1_3.close
          L1_3(L2_3)
        end
      end
      
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = application
  L2_2 = L2_2.stat
  L3_2 = L2_2
  L2_2 = L2_2.send_event
  L4_2 = "alliance"
  L5_2 = {}
  L5_2.k1 = "alliance_request"
  L6_2 = L1_2.guild
  L6_2 = L6_2.name
  L5_2.type = L6_2
  L6_2 = L1_2.guild
  L6_2 = L6_2.min_fame
  L5_2.value = L6_2
  L6_2 = L1_2.guild
  L6_2 = L6_2.members_count
  L5_2.count = L6_2
  L2_2(L3_2, L4_2, L5_2)
end

L21_1.enter_guild = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.get_guild_info_controller
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.can_edit_settings
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L2_1.show
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["guild.alert_only_commander_can"]
    L3_2.text = L4_2
    L2_2(L3_2)
    return
  end
  L2_2 = L7_1
  L3_2 = L1_2.guild
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
  L3_2 = A0_2.window
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L2_2.accepted
    if not L0_3 then
      return
    end
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_save
    L0_3(L1_3)
    L0_3 = L2_2.save_fail
    if L0_3 then
      return
    end
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.update_guild_info
    L2_3 = L1_2.guild
    L0_3(L1_3, L2_3)
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.notify_squad_updated
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
end

L21_1.on_edit_MouseButtonClick = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L22_1
  L2_2 = "leave"
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = TRSTR
  L3_2 = L3_2["guild.leave_confirm_message.descr"]
  if not L1_2 then
    L4_2 = L3_2
    L5_2 = "\n"
    L6_2 = L2_2
    L3_2 = L4_2 .. L5_2 .. L6_2
  end
  L4_2 = require
  L5_2 = "window.guild.manage.guild_info_controller"
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.show
  L6_2 = {}
  L6_2.text = L3_2
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["guild.leave"]
  L7_2.text = L8_2
  L7_2.red = true
  
  function L8_2()
    local L0_3, L1_3
    L0_3 = L4_2.leave_guild
    L0_3()
    L0_3 = A0_2.window
    L1_3 = L0_3
    L0_3 = L0_3.close
    L0_3(L1_3)
  end
  
  L7_2.on = L8_2
  L6_2.ok = L7_2
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2.NO
  L7_2.text = L8_2
  L6_2.cancel = L7_2
  L5_2(L6_2)
end

L21_1.on_leave_MouseButtonClick = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.show_mode
  L3_2 = A0_2.containers
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2.delegates
  L4_2 = L4_2[L2_2]
  L4_2 = L4_2.self_index
  if 0 < L4_2 then
    L5_2 = L15_1.animate_scroll_item
    L6_2 = A0_2.window
    L7_2 = L3_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L21_1.on_find_click = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = platform
  L2_2 = L2_2.os
  if L2_2 == "emscripten" then
    L2_2 = L17_1.show_invite_friends_ui
    L2_2()
    return
  end
  L2_2 = require
  L3_2 = "client.invite"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "invite"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.enabled = false
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.get_guild_info_controller
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.guild
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = L2_2.share
    L1_3 = {}
    L1_3.landing = "/invite/alliance"
    L2_3 = {}
    L2_3.cmd = "guild_invite"
    L3_3 = L9_1.language
    L2_3.language = L3_3
    L3_3 = {}
    L4_3 = L3_1.instance
    L4_3 = L4_3.user_id
    L3_3.uid = L4_3
    L4_3 = L3_1.instance
    L5_3 = L4_3
    L4_3 = L4_3.get_user_name
    L4_3 = L4_3(L5_3)
    L3_3.name = L4_3
    L4_3 = L3_1.instance
    L4_3 = L4_3.model
    L4_3 = L4_3.user
    L4_3 = L4_3.level
    L3_3.level = L4_3
    L2_3.sender = L3_3
    L3_3 = {}
    L4_3 = L4_2.id
    L3_3.id = L4_3
    L4_3 = L4_2.name
    L3_3.name = L4_3
    L4_3 = L4_2.badge
    L3_3.badge = L4_3
    L2_3.guild = L3_3
    L1_3.data = L2_3
    L2_3 = L0_1.format
    L3_3 = {}
    L4_3 = TRSTR
    L4_3 = L4_3["guild.share_invite_message"]
    L5_3 = L4_2.name
    L3_3.gild_name = L5_3
    L5_3 = L3_1.instance
    L6_3 = L5_3
    L5_3 = L5_3.get_user_name
    L5_3 = L5_3(L6_3)
    L3_3.sender_name = L5_3
    L3_3[1] = L4_3
    L2_3 = L2_3(L3_3)
    L1_3.text = L2_3
    L2_3 = A1_2.absoluteRect
    L1_3.src_rect = L2_3
    L0_3(L1_3)
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "invite"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.enabled = true
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = application
  L5_2 = L5_2.stat
  L6_2 = L5_2
  L5_2 = L5_2.send_event
  L7_2 = "window"
  L8_2 = {}
  L9_2 = "button_click"
  L8_2.k1 = "invite_friends"
  L8_2.k2 = "alliance"
  L8_2[1] = L9_2
  L5_2(L6_2, L7_2, L8_2)
end

L21_1.on_invite_click = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.guild
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.commander_message_cooldown
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2.popup
    L6_2 = L5_2
    L5_2 = L5_2.show_on_widget
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
    return
  end
  L5_2 = require
  L6_2 = "window.guild.commander_message_window"
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2
  L7_2 = L2_2.badge
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.show
  L7_2(L8_2)
end

L21_1.on_message_MouseButtonClick = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.get_guild_info_controller
  L2_2 = L2_2(L3_2)
  L3_2 = L22_1
  L4_2 = "join"
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.check_area_unlock
  L7_2 = "guild"
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L8_2 = L2_1.show
    L9_2 = {}
    L9_2.caption = ""
    L10_2 = L0_1.format
    L11_2 = {}
    L12_2 = TRSTR
    L12_2 = L12_2["stageselect.available_on_level"]
    L11_2.level = L7_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L9_2.text = L10_2
    return L8_2(L9_2)
  elseif not L3_2 then
    L8_2 = A0_2.popup
    L9_2 = L8_2
    L8_2 = L8_2.show_on_widget
    L10_2 = A1_2
    L11_2 = L4_2
    L8_2(L9_2, L10_2, L11_2)
  else
    L8_2 = L2_2.guild
    L8_2 = L8_2.type
    L9_2 = L4_1.guild_type
    L9_2 = L9_2.close
    if L8_2 == L9_2 then
      L8_2 = L2_1.show
      L9_2 = {}
      L10_2 = TRSTR
      L10_2 = L10_2["guild.guild_closed"]
      L9_2.text = L10_2
      L8_2(L9_2)
    else
      L8_2 = L3_1.instance
      L8_2 = L8_2.model
      L8_2 = L8_2.user
      L8_2 = L8_2.pvp_arena
      L8_2 = L8_2.rating
      L9_2 = L2_2.guild
      L9_2 = L9_2.min_fame
      if L8_2 < L9_2 then
        L8_2 = L2_1.show
        L9_2 = {}
        L10_2 = TRSTR
        L10_2 = L10_2["guild.not_enough_fame"]
        L9_2.text = L10_2
        L8_2(L9_2)
      else
        L8_2 = L2_2.guild
        L8_2 = L8_2.members_count
        L9_2 = L4_1.max_guild_members
        if L8_2 >= L9_2 then
          L8_2 = L2_1.show
          L9_2 = {}
          L10_2 = TRSTR
          L10_2 = L10_2["guild.already_max_players"]
          L9_2.text = L10_2
          L8_2(L9_2)
        else
          L8_2 = L3_1.instance
          L8_2 = L8_2.guild
          L9_2 = L8_2
          L8_2 = L8_2.pending_join_request
          L8_2 = L8_2(L9_2)
          if L8_2 then
            L8_2 = L2_1.show
            L9_2 = {}
            L9_2.caption = ""
            L10_2 = TRSTR
            L10_2 = L10_2["guild.you_already_send_join_request"]
            L9_2.text = L10_2
            L10_2 = {}
            L11_2 = TRSTR
            L11_2 = L11_2.YES
            L10_2.text = L11_2
            L10_2.red = true
            
            function L11_2()
              local L0_3, L1_3
              L0_3 = L2_2.cancel_join_request
              
              function L1_3()
                local L0_4, L1_4
                L0_4 = A0_2
                L1_4 = L0_4
                L0_4 = L0_4.enter_guild
                L0_4(L1_4)
              end
              
              L0_3(L1_3)
            end
            
            L10_2.on = L11_2
            L9_2.ok = L10_2
            L10_2 = {}
            L11_2 = TRSTR
            L11_2 = L11_2.NO
            L10_2.text = L11_2
            L9_2.cancel = L10_2
            L8_2(L9_2)
          else
            L8_2 = L3_1.instance
            L8_2 = L8_2.guild
            L9_2 = L8_2
            L8_2 = L8_2.is_joined
            L8_2 = L8_2(L9_2)
            if L8_2 then
              L8_2 = L2_1.show
              L9_2 = {}
              L9_2.caption = ""
              L10_2 = TRSTR
              L10_2 = L10_2["guild.you_are_already_in_guild"]
              L9_2.text = L10_2
              L10_2 = {}
              L11_2 = TRSTR
              L11_2 = L11_2.YES
              L10_2.text = L11_2
              L10_2.red = true
              
              function L11_2()
                local L0_3, L1_3
                L0_3 = L2_2.leave_guild
                
                function L1_3()
                  local L0_4, L1_4
                  L0_4 = A0_2
                  L1_4 = L0_4
                  L0_4 = L0_4.enter_guild
                  L0_4(L1_4)
                end
                
                L0_3(L1_3)
              end
              
              L10_2.on = L11_2
              L9_2.ok = L10_2
              L10_2 = {}
              L11_2 = TRSTR
              L11_2 = L11_2.NO
              L10_2.text = L11_2
              L9_2.cancel = L10_2
              L8_2(L9_2)
            else
              L9_2 = A0_2
              L8_2 = A0_2.enter_guild
              L8_2(L9_2)
            end
          end
        end
      end
    end
  end
end

L21_1.on_enter_MouseButtonClick = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["guild.activity_points_caption"]
  L5_2 = [[


]]
  L6_2 = TRSTR
  L6_2 = L6_2["guild.activity_points_descr"]
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.my_guild
  if L3_2 then
    L3_2 = L3_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2 = L3_2(L4_2)
    L4_2 = L3_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.user
    L5_2 = L4_2
    L4_2 = L4_2.get_guild_activity_points
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L2_2
    L6_2 = [[


]]
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["guild.my_activity_points"]
    L8_2.points = L4_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L2_2 = L5_2 .. L6_2 .. L7_2
    L5_2 = L1_1.settings
    L5_2 = L5_2.guild_dayly_max_activity
    if L4_2 >= L5_2 then
      L5_2 = L2_2
      L6_2 = "\n"
      L7_2 = L16_1.colors
      L7_2 = L7_2.insufficient
      L8_2 = TRSTR
      L8_2 = L8_2["guild.my_activity_points_max"]
      L2_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
    end
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L21_1.on_activity_MouseButtonClick = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.get_guild_info_controller
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.guild
  L4_2 = L3_2.model
  L4_2 = L4_2.expedition
  L5_2 = L4_2
  L4_2 = L4_2.is_unlocked
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L6_2 = L2_2
    L5_2 = L2_2.is_my_guild
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      return
    end
    L5_2 = L1_1.expedition_settings
    L5_2 = L5_2.open_activity_points
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["guild_expedition.need_more_activity_points.text"]
    L7_2.need_points = L5_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L7_2 = L2_1.show
    L8_2 = {}
    L8_2.text = L6_2
    L9_2 = TRSTR
    L9_2 = L9_2["guild_expedition.need_more_activity_points.caption"]
    L8_2.caption = L9_2
    L7_2(L8_2)
    return
  end
  L5_2 = require
  L6_2 = "window.guild.expedition_select_level_modal"
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2
  L7_2 = L2_2.guild
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.show
  L7_2(L8_2)
end

L21_1.on_raid_MouseButtonClick = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "shop"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.stateSelected
  if L2_2 then
    L2_2 = require
    L3_2 = "window.shop.shop_guild_expedition_modal"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L4_2 = "guild_expedition"
    L3_2 = L3_2(L4_2)
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
  else
    L2_2 = A0_2.popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["guild.shop_guild_expedition.not_available"]
    L2_2(L3_2, L4_2, L5_2)
  end
end

L21_1.on_shop_MouseButtonClick = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
    A0_2.popup = nil
  end
end

L21_1.on_close = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.get_guild_info_controller
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.update_guild_info
  L4_2 = true
  L2_2(L3_2, L4_2)
end

L21_1.reload_current_data = L23_1

function L23_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.shop_guild_expedition
  L2_2 = L1_2
  L1_2 = L1_2.need_refresh
  return L1_2(L2_2)
end

L21_1.get_need_notification = L23_1
return L21_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_with_transition"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "map.clanwar_map"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.actions"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.time"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.quests.quests_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.heroes_info.heroes_info_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.inventory.modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.guild.guild_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.guild.clanwar.prepear.zone_defenders_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.guild.clanwar.select_division_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "model.defs"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.message_box"
L16_1 = L16_1(L17_1)
L17_1 = L0_1.class
L18_1 = L1_1
L17_1 = L17_1(L18_1)
L17_1.name = "ClanwarScene"
L17_1.is_static_scene = true
L17_1.one_on_stack = true

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerShader
  L2_2 = L2_2()
  A0_2.root_container = L2_2
  L2_2 = {}
  L2_2.name = "ui/clanwar/scene_gui.layout"
  L2_2.fullscreen = true
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/common/scene_back_close.layout"
  L5_2 = {}
  L5_2.container = "buttons"
  L5_2.layout = "ui/common/scene_chat_heroes.layout"
  L6_2 = {}
  L6_2.container = "_Main"
  L6_2.name = "select_popup_layout"
  L6_2.layout = "ui/guild/clanwar/set_defenders_modal.layout"
  L7_2 = {}
  L7_2.container = "_Main"
  L7_2.layout = "ui/common/scene_hidden_collection_icon.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L2_2.subitems = L3_2
  A0_2.layout = L2_2
  A0_2.time = 0
  L3_2 = A0_2
  L2_2 = A0_2.setup_scene_popup
  L2_2(L3_2)
  L2_2 = {}
  A0_2.scene_state = L2_2
end

L17_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "scenes.scene_popup"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.extend
  L2_2 = A0_2
  L3_2 = L17_1
  L1_2(L2_2, L3_2)
end

L17_1.setup_scene_popup = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1
  L2_2 = nil
  return L1_2(L2_2)
end

L17_1.create_map = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2._in_present = true
  L2_2 = A0_2.division_id
  if not L2_2 then
    L2_2 = A1_2.division_id
  end
  A0_2.division_id = L2_2
  L2_2 = A0_2.guild
  if not L2_2 then
    L2_2 = A1_2.guild
  end
  A0_2.guild = L2_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  if A1_2 then
    L2_2 = A1_2.map
    if L2_2 then
      goto lbl_24
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.create_map
  L2_2 = L2_2(L3_2)
  ::lbl_24::
  A0_2.map = L2_2
  L2_2 = A0_2.map
  L2_2.delegate = A0_2
  L2_2 = A0_2.map
  L3_2 = A0_2.root_container
  L2_2.root_container = L3_2
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2.map
  L4_2 = L4_2.thread
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.present
  L2_2(L3_2)
  L2_2 = L2_1.setup_mouse_handling
  L3_2 = A0_2.gui
  L4_2 = A0_2.map
  L2_2(L3_2, L4_2)
  A0_2.time = 0
  L2_2 = L7_1.create_notification_helper
  L3_2 = A0_2.gui
  L4_2 = {}
  L5_2 = "heroes"
  L6_2 = "items"
  L7_2 = "chat"
  L8_2 = "quests"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._btns_notification = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.initialize_mouse_handlers
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.create_select_popup
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_resources
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_resources
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_scene_gui
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_gui
  L2_2(L3_2)
  L2_2 = ui_event_sound
  L3_2 = "tap_arena"
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_division_btn
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_guild_widget
  L2_2(L3_2)
  A0_2._in_present = nil
end

L17_1.present = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "divisions"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "icon"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/clanwars/icon_division.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
end

L17_1.setup_scene_gui = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.guild
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = L4_1.instance
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.is_my_guild
  L3_2 = A0_2.guild
  L3_2 = L3_2.id
  return L1_2(L2_2, L3_2)
end

L17_1.is_my_guild = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = A0_2.guild
  if L1_2 then
    L1_2 = A0_2.guild
    L1_2 = L1_2.model
    if L1_2 then
      L1_2 = true
      return L1_2
    end
  end
  L1_2 = false
  return L1_2
end

L17_1.guild_is_available = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "choose_division"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["clanwar.divisions.name"]
  L5_2 = A0_2.division_id
  L3_2.idx = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
end

L17_1.update_division_btn = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "outside"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = assert
  L3_2 = A0_2.gui_subitems
  L3_2 = L3_2.select_popup_layout
  L2_2 = L2_2(L3_2)
  L3_2 = L13_1
  L4_2 = L2_2
  L5_2 = L1_2
  L6_2 = A0_2.division_id
  L7_2 = A0_2.guild
  L7_2 = L7_2.id
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  A0_2.select_popup_gui = L3_2
  L3_2 = A0_2.select_popup_gui
  L3_2.scene = A0_2
  L3_2 = A0_2.root_thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = A0_2.select_popup_gui
  L5_2 = L5_2.thread
  L3_2(L4_2, L5_2)
end

L17_1.create_select_popup = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "attacks_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
end

L17_1.setup_resources = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.clanwar
  L2_2 = L1_2
  L1_2 = L1_2.get_attacks
  L3_2 = A0_2.phase
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.have_bonuse_attack
  L4_2 = A0_2.phase
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = "#67EF54"
    if L3_2 then
      goto lbl_19
    end
  end
  L3_2 = "#ffffff"
  ::lbl_19::
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "attacks_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "lable"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L6_2 = L1_2
  L5_2 = L5_2 .. L6_2
  L4_2.caption = L5_2
end

L17_1.update_resources = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.tutorial
  L2_2 = L1_2
  L1_2 = L1_2.is_line_complete
  L3_2 = "intro"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.setup
    L1_2(L2_2)
  else
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.hide_all
    L1_2(L2_2)
  end
end

L17_1.update_new = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.gui
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_approve_btn
  L1_2(L2_2)
  L1_2 = A0_2._btns_notification
  L2_2 = L1_2
  L1_2 = L1_2.on_update
  L1_2(L2_2)
end

L17_1.update_gui = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "approve"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.guild_is_available
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L1_2.visible = false
    return
  end
  L2_2 = L4_1.instance
  L3_2 = L2_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.action_update
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.state
  L5_2 = L5_1.clanwar_state
  L5_2 = L5_2.prepare
  if L4_2 == L5_2 then
    L4_2 = L2_2.clanwar
    L5_2 = L4_2
    L4_2 = L4_2.have_access_to_edit
    L4_2 = L4_2(L5_2)
    L1_2.visible = L4_2
    L4_2 = L1_2.visible
    if L4_2 then
      L4_2 = "nx_common_animated_gold_button"
      L5_2 = A0_2.guild
      L5_2 = L5_2.model
      L5_2 = L5_2.clanwar
      L6_2 = L5_2
      L5_2 = L5_2.clanwar_approved
      L8_2 = L2_2
      L7_2 = L2_2.server_time
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
      L6_2 = A0_2.guild
      L6_2 = L6_2.model
      L6_2 = L6_2.clanwar
      L7_2 = L6_2
      L6_2 = L6_2.wait_approved
      L9_2 = L2_2
      L8_2 = L2_2.server_time
      L8_2, L9_2 = L8_2(L9_2)
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      if not L6_2 and L5_2 then
        L4_2 = "nx_common_gray_button"
      end
      L7_2 = A0_2.approve_btn_skin
      if L4_2 ~= L7_2 then
        L7_2 = L2_1.change_button_skin
        L8_2 = L1_2
        L9_2 = L4_2
        L7_2(L8_2, L9_2)
        A0_2.approve_btn_skin = L4_2
      end
    end
  else
    L1_2.visible = false
  end
end

L17_1.update_approve_btn = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.map
  if L2_2 then
    L2_2 = A0_2.map
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 < 0 then
    L2_2 = A0_2.time
    L2_2 = L2_2 + 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_gui
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
  end
end

L17_1.update = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "timer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "timer"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.instance
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.action_update
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.state
  if not L4_2 then
    L4_2 = TRSTR
    L4_2 = L4_2["clanwar.wnd.timer_complete"]
    L2_2.caption = L4_2
    return
  end
  if L3_2 then
    L4_2 = L3_2.next_state
    if L4_2 then
      goto lbl_25
    end
  end
  L4_2 = 0
  ::lbl_25::
  L5_2 = L4_2 or L5_2
  if not L4_2 then
    L5_2 = 0
  end
  L6_2 = L4_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 - L6_2
  if L5_2 < 0 then
    L5_2 = 0
  end
  L6_2 = L8_1.timediff_tostring
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L2_2.caption = L6_2
end

L17_1.update_timer = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.select_popup_gui
  if L2_2 then
    L2_2 = A0_2.select_popup_gui
    L2_2 = L2_2.closed
    if not L2_2 then
      L2_2 = A0_2.select_popup_gui
      L3_2 = L2_2
      L2_2 = L2_2.process_events
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_gui
  L2_2(L3_2)
  L2_2 = A1_2.world_change
  if L2_2 then
    L2_2 = A0_2.map
    L3_2 = L2_2
    L2_2 = L2_2.update_map
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_resources
  L2_2(L3_2)
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.process_events
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_approve_btn
  L2_2(L3_2)
end

L17_1.process_events = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._renderer
  if L1_2 then
    L1_2 = A0_2._renderer
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L17_1.discard = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L17_1.on_close_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L17_1.on_back_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.is_visible
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = A0_2.notification_popup
      L2_2 = L1_2
      L1_2 = L1_2.hide
      L1_2(L2_2)
      L1_2 = true
      return L1_2
    end
  end
  L1_2 = L4_1.instance
  L1_2 = L1_2.tutorial
  L2_2 = L1_2
  L1_2 = L1_2.is_back_allowed
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_back_pressed
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = A0_2.select_popup_gui
  if L2_2 then
    L2_2 = A0_2.select_popup_gui
    L2_2 = L2_2.closed
    if not L2_2 then
      L2_2 = A0_2.select_popup_gui
      L3_2 = L2_2
      L2_2 = L2_2.close
      L2_2(L3_2)
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = false
  return L2_2
end

L17_1.on_back_pressed = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L1_2(L2_2)
  end
end

L17_1.on_screen_resize = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L3_1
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
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L17_1.show_popup = L18_1

function L18_1(A0_2)
  local L1_2
  A0_2.locked = true
end

L17_1.lock = L18_1

function L18_1(A0_2)
  local L1_2
  A0_2.locked = nil
end

L17_1.unlock = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.show_zone_popup_modal
  L4_2 = A1_2._def
  L4_2 = L4_2.id
  L2_2(L3_2, L4_2)
end

L17_1.on_building_clicked = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2.select_popup_gui
    L1_3 = L0_3
    L0_3 = L0_3.show_zone
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
    L0_3 = A0_2.select_popup_gui
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = A0_2.map
    L1_3 = L0_3
    L0_3 = L0_3.update_map
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
end

L17_1.show_zone_popup_modal = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L1_2 = L12_1.check_and_show_window
  L1_2()
end

L17_1.on_chat_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L1_2 = L11_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L17_1.on_items_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L1_2 = L9_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L17_1.on_quests_MouseButtonClick = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L10_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L17_1.open_heroes_window = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.open_heroes_window
  L1_2(L2_2)
end

L17_1.on_heroes_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "outside"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.eventMouseButtonPressed
  
  function L4_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3
    L4_3 = A0_2.map
    L4_3._need_start_scroll = true
    L4_3 = A0_2.map
    L4_3 = L4_3.start_mouse_pos
    L4_3 = L4_3.x
    A0_2.start_mouse_pos_x = L4_3
  end
  
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.eventMouseButtonReleased
  
  function L4_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3
    L4_3 = A0_2.map
    L4_3._need_start_scroll = false
  end
  
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.eventMouseButtonClick
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2.map
    L1_3 = L1_3.start_mouse_pos
    L1_3 = L1_3.x
    L2_3 = A0_2.start_mouse_pos_x
    L1_3 = L1_3 - L2_3
    if L1_3 < 0 then
      L1_3 = -1 * L1_3
    end
    if L1_3 < 5 then
      L2_3 = A0_2.select_popup_gui
      if L2_3 then
        L2_3 = A0_2.select_popup_gui
        L2_3 = L2_3.closed
        if not L2_3 then
          L2_3 = A0_2.select_popup_gui
          L3_3 = L2_3
          L2_3 = L2_3.close
          L2_3(L3_3)
        end
      end
    end
  end
  
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.eventMouseDrag
  
  function L4_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A0_2.map
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_move
    L6_3 = Sandbox
    L6_3 = L6_3.Vector2f
    L7_3 = A1_3
    L8_3 = A2_3
    L6_3, L7_3, L8_3 = L6_3(L7_3, L8_3)
    L4_3(L5_3, L6_3, L7_3, L8_3)
  end
  
  L2_2(L3_2, L4_2)
end

L17_1.initialize_mouse_handlers = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.select_popup_gui
  if L1_2 then
    L1_2 = A0_2.select_popup_gui
    L1_2 = L1_2.closed
    if not L1_2 then
      L1_2 = A0_2.select_popup_gui
      L2_2 = L1_2
      L1_2 = L1_2.on_show_modal
      L1_2(L2_2)
    end
  end
end

L17_1.on_app_activated = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.action_update
  L2_2 = L2_2(L3_2)
  L3_2 = nil
  L4_2 = L2_2.state
  L5_2 = L5_1.clanwar_state
  L5_2 = L5_2.prepare
  if L4_2 == L5_2 then
    L4_2 = TRSTR
    L3_2 = L4_2["clanwar.wnd.defenders.alert_timer"]
  else
    L4_2 = L2_2.state
    L5_2 = L5_1.clanwar_state
    L5_2 = L5_2.group_search
    if L4_2 == L5_2 then
      L4_2 = TRSTR
      L3_2 = L4_2["guild_boss.gathered.wait"]
    else
      L4_2 = L2_2.state
      L5_2 = L5_1.clanwar_state
      L5_2 = L5_2.battle
      if L4_2 == L5_2 then
        L4_2 = L2_2.phase
        if L4_2 then
          L4_2 = L0_1.format
          L5_2 = {}
          L6_2 = TRSTR
          L6_2 = L6_2["clanwar.timer_hint.state_battle"]
          L7_2 = L2_2.phase
          L5_2.phase = L7_2
          L7_2 = L15_1.clanwar_settings
          L7_2 = L7_2.battles_count
          L5_2.all_phase = L7_2
          L5_2[1] = L6_2
          L4_2 = L4_2(L5_2)
          L3_2 = L4_2
        end
      end
    end
  end
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.show_popup
    L6_2 = A1_2
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L17_1.on_timer_panel_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.lock
    L0_3(L1_3)
    L0_3 = A0_2.select_popup_gui
    if L0_3 then
      L0_3 = A0_2.select_popup_gui
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
      L0_3 = A0_2.select_popup_gui
      L1_3 = A1_2
      L0_3._division_id = L1_3
    end
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_transition
    L2_3 = application
    L2_3 = L2_3.app
    L3_3 = L2_3
    L2_3 = L2_3.RenderScreen
    L2_3 = L2_3(L3_3)
    L3_3 = {}
    L4_3 = application
    L4_3 = L4_3.size
    L4_3 = L4_3.width
    L4_3 = L4_3 / 2
    L5_3 = application
    L5_3 = L5_3.size
    L5_3 = L5_3.height
    L5_3 = L5_3 / 2
    L3_3[1] = L4_3
    L3_3[2] = L5_3
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = L0_1.pause
    L1_3 = 0.3
    L0_3(L1_3)
    L0_3 = A1_2
    A0_2.division_id = L0_3
    L0_3 = A0_2.map
    L1_3 = L0_3
    L0_3 = L0_3.update_map
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_division_btn
    L0_3(L1_3)
    L0_3 = L0_1.pause
    L1_3 = 0.3
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.unlock
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
end

L17_1.change_division = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L14_1
    L1_3 = A0_2.division_id
    L2_3 = A1_2
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.division_id
    L2_3 = A0_2.division_id
    if L1_3 ~= L2_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.change_division
      L3_3 = L0_3.division_id
      L1_3(L2_3, L3_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L17_1.on_choose_division_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.guild_is_available
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.is_my_guild
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L2_2 = require
  L3_2 = "window.guild.clanwar.prepear.divisions_separation"
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_guild_info
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2
  L5_2 = L3_2
  L6_2 = A0_2.guild
  L6_2 = L6_2.model
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.show
  L5_2(L6_2)
end

L17_1.on_divisions_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._wait_approve
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["clanwar.wait_approve"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L2_2 = L4_1.instance
  L3_2 = L2_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.is_ready_for_approve
  L3_2, L4_2 = L3_2(L4_2)
  if not L3_2 then
    L6_2 = A0_2
    L5_2 = A0_2.check_withdraw
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.show_popup
      L7_2 = A1_2
      L8_2 = TRSTR
      L9_2 = "clanwar.approve_alert."
      L10_2 = L4_2
      L9_2 = L9_2 .. L10_2
      L8_2 = L8_2[L9_2]
      L5_2(L6_2, L7_2, L8_2)
    end
    return
  end
  L5_2 = L4_2 or L5_2
  L5_2 = L4_2 and L4_2 == "is_wait"
  L7_2 = A0_2
  L6_2 = A0_2.start_thread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L5_2
    if L0_3 then
      L0_3 = L16_1.show_and_wait
      L1_3 = {}
      L2_3 = TRSTR
      L2_3 = L2_3["clanwar.approve.mb.title"]
      L1_3.caption = L2_3
      L2_3 = TRSTR
      L2_3 = L2_3["clanwar.wait_approve.mb.text"]
      L1_3.text = L2_3
      L2_3 = {}
      L3_3 = TRSTR
      L3_3 = L3_3["guild.req_join_button"]
      L2_3.text = L3_3
      L1_3.ok = L2_3
      L2_3 = {}
      L2_3.red = true
      L3_3 = TRSTR
      L3_3 = L3_3.CANCEL
      L2_3.text = L3_3
      L1_3.cancel = L2_3
      L0_3 = L0_3(L1_3)
      if L0_3 ~= "ok" then
        return
      end
    end
    L0_3 = L16_1.show_and_wait
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["clanwar.approve.mb.title"]
    L1_3.caption = L2_3
    L2_3 = TRSTR
    L2_3 = L2_3["clanwar.approve.mb.text"]
    L1_3.text = L2_3
    L2_3 = {}
    L3_3 = TRSTR
    L3_3 = L3_3["clanwar.approve"]
    L2_3.text = L3_3
    L1_3.ok = L2_3
    L2_3 = {}
    L2_3.red = true
    L3_3 = TRSTR
    L3_3 = L3_3.CANCEL
    L2_3.text = L3_3
    L1_3.cancel = L2_3
    L0_3 = L0_3(L1_3)
    if L0_3 ~= "ok" then
      return
    end
    A0_2._wait_approve = true
    L1_3 = L2_2.clanwar
    L2_3 = L1_3
    L1_3 = L1_3.try_clanwar_approve
    L1_3(L2_3)
    A0_2._wait_approve = nil
  end
  
  L6_2(L7_2, L8_2)
end

L17_1.on_approve_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L4_1.instance
  L3_2 = L2_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.can_be_withdraw
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  if not L3_2 then
    L7_2 = nil
    if L6_2 and L6_2 == "withdraw_end" then
      L8_2 = TRSTR
      L7_2 = L8_2["clanwar.withdraw_end"]
    elseif L6_2 and L6_2 == "withdraw_timeout" then
      L8_2 = L8_1.timediff_tostring
      L9_2 = L5_2
      L8_2 = L8_2(L9_2)
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L11_2 = L11_2["clanwar.withdraw_timeout"]
      L10_2.timer = L8_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L7_2 = L9_2
    elseif L6_2 and L6_2 == "withdraw_phase_timeout" then
      L8_2 = L8_1.timediff_tostring
      L9_2 = L15_1.clanwar_settings
      L9_2 = L9_2.withdraw_end_timeout
      L8_2 = L8_2(L9_2)
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L11_2 = L11_2["clanwar.withdraw_phase_timeout"]
      L10_2.timer = L8_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L7_2 = L9_2
    end
    if L7_2 then
      L9_2 = A0_2
      L8_2 = A0_2.show_popup
      L10_2 = A1_2
      L11_2 = L7_2
      L8_2(L9_2, L10_2, L11_2)
    end
    L8_2 = not L7_2
    L8_2 = not L8_2
    return L8_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.start_thread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L16_1.show_and_wait
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["clanwar.approve.mb.title"]
    L1_3.caption = L2_3
    L2_3 = L0_1.format
    L3_3 = {}
    L4_3 = TRSTR
    L4_3 = L4_3["clanwar.withdraw.descr"]
    L5_3 = L4_2
    L3_3.count = L5_3
    L3_3[1] = L4_3
    L2_3 = L2_3(L3_3)
    L1_3.text = L2_3
    L2_3 = {}
    L3_3 = TRSTR
    L3_3 = L3_3["tournament_canceled.alert.ok"]
    L2_3.text = L3_3
    L1_3.ok = L2_3
    L2_3 = {}
    L3_3 = TRSTR
    L3_3 = L3_3["islands.revenge.return"]
    L2_3.text = L3_3
    L2_3.red = true
    L1_3.cancel = L2_3
    L0_3 = L0_3(L1_3)
    if L0_3 ~= "ok" then
      return
    end
    A0_2._wait_approve = true
    L1_3 = L2_2.clanwar
    L2_3 = L1_3
    L1_3 = L1_3.try_clanwar_withdraw
    L1_3(L2_3)
    A0_2._wait_approve = nil
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = true
  return L7_2
end

L17_1.check_withdraw = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.guild_is_available
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = A0_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.clanwar_map_divisions
  L3_2 = A0_2.division_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_zone
  L5_2 = A1_2
  return L3_2(L4_2, L5_2)
end

L17_1.get_zone_model = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.action_update
  L2_2 = L2_2(L3_2)
  L3_2 = nil
  L4_2 = L2_2.state
  L5_2 = L5_1.clanwar_state
  L5_2 = L5_2.prepare
  if L4_2 == L5_2 then
    L4_2 = TRSTR
    L3_2 = L4_2["clanwar.attaks.info_hint_prepear"]
  else
    L4_2 = L2_2.state
    L5_2 = L5_1.clanwar_state
    L5_2 = L5_2.group_search
    if L4_2 == L5_2 then
      L4_2 = TRSTR
      L3_2 = L4_2["clanwar.attaks.info_hint_prepear"]
    else
      L4_2 = L2_2.state
      L5_2 = L5_1.clanwar_state
      L5_2 = L5_2.battle
      if L4_2 == L5_2 then
        L4_2 = TRSTR
        L3_2 = L4_2["clanwar.attaks.info_hint_battle"]
      end
    end
  end
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.show_popup
    L6_2 = A1_2
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L17_1.on_attacks_panel_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L2_2 = A0_2.guild_is_available
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L4_1.instance
  L3_2 = A0_2.guild
  L3_2 = L3_2.model
  L3_2 = L3_2.clanwar_map_divisions
  L4_2 = A0_2.division_id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_zone
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.def
  L5_2 = L5_2.is_titan
  if L5_2 then
    L5_2 = L5_1.clanwar_titans_squads_count
    if L5_2 then
      goto lbl_24
    end
  end
  L5_2 = L5_1.clanwar_heroes_squads_count
  ::lbl_24::
  L6_2 = L4_2.def
  L6_2 = L6_2.defense
  L6_2 = L6_2 * L5_2
  L8_2 = L4_2
  L7_2 = L4_2.get_defenders
  L10_2 = L2_2
  L9_2 = L2_2.server_time
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L9_2(L10_2)
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L9_2 = 0
  L10_2 = ipairs
  L11_2 = L7_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.teams
    L15_2 = #L15_2
    L9_2 = L9_2 + L15_2
  end
  L10_2 = L9_2
  L11_2 = "/"
  L12_2 = L6_2
  L10_2 = L10_2 .. L11_2 .. L12_2
  return L10_2
end

L17_1.get_zone_info_text = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = A0_2.guild
  L1_2 = L1_2.self_guild_info
  if L1_2 then
    L1_2 = A0_2.guild
    L1_2 = L1_2.self_guild_info
    return L1_2
  else
    L1_2 = A0_2.guild
    return L1_2
  end
end

L17_1.get_guild_info = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  L3_2 = A0_2
  L2_2 = A0_2.get_guild_info
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.badge
  L4_2 = type
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 == "string" then
    L4_2 = json
    L4_2 = L4_2.decode
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
  end
  if L3_2 then
    L4_2 = require
    L5_2 = "ui.guild_icon_renderer"
    L4_2 = L4_2(L5_2)
    L5_2 = {}
    L5_2.badge = L3_2
    L6_2 = {}
    L7_2 = 28
    L8_2 = 34
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.size = L6_2
    L5_2.scale = 2
    L5_2.layout = "ui/guild/clanwar/map_guild_icon.layout"
    L6_2 = L4_2
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    L8_2 = L6_2
    L7_2 = L6_2.create_sprite
    L7_2 = L7_2(L8_2)
    L9_2 = L6_2
    L8_2 = L6_2.start
    L10_2 = A0_2.root_thread
    L8_2(L9_2, L10_2)
    A0_2._renderer = L6_2
    L1_2._guild_image_sprite = L7_2
    L8_2 = fonts
    L8_2 = L8_2.main_10_ol
    L9_2 = L8_2.Height
    L10_2 = Sandbox
    L10_2 = L10_2.Container
    L10_2 = L10_2()
    L11_2 = {}
    L12_2 = 0
    L13_2 = 50
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L10_2.Translate = L11_2
    L10_2.Scale = 2.5
    L1_2.lbl = L10_2
    L11_2 = L0_1.new
    L12_2 = {}
    L13_2 = Sandbox
    L13_2 = L13_2.TextBox
    L13_2 = L13_2()
    L12_2.Font = L8_2
    L14_2 = Sandbox
    L14_2 = L14_2.FontAlign
    L14_2 = L14_2.ALIGN_CENTER
    L12_2.Align = L14_2
    L14_2 = {}
    L15_2 = 0
    L16_2 = -L9_2
    L16_2 = L16_2 / 2
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L12_2.Pos = L14_2
    L14_2 = L2_2.name
    L12_2.Text = L14_2
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L13_2 = L10_2
    L12_2 = L10_2.AddObject
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L12_2 = A0_2.map
    L13_2 = L12_2
    L12_2 = L12_2.add_guild_badge
    L14_2 = L1_2
    L12_2(L13_2, L14_2)
  end
end

L17_1.fill_guild_widget = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.top_modal
  if not L1_2 then
    L1_2 = A0_2._in_present
    if not L1_2 then
      L1_2 = A0_2._in_update
      if not L1_2 then
        L1_2 = L16_1.is_active
        L1_2 = L1_2()
        if not L1_2 then
          L2_2 = A0_2
          L1_2 = A0_2.drop_modals
          L1_2(L2_2)
          L2_2 = A0_2
          L1_2 = A0_2.pop
          L1_2(L2_2)
          L1_2 = true
          return L1_2
        end
      end
    end
  end
end

L17_1.on_leave_guild = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L17_1.show_final_boss = L18_1

function L18_1(A0_2, A1_2)
end

L17_1.on_final_boss_clicked = L18_1
return L17_1

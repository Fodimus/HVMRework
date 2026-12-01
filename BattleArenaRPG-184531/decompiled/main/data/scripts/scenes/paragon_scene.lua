local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1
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
L4_1 = "ui.resource_drop_label"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.quests.quests_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.heroes_info.heroes_info_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.inventory.modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.guild.guild_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "map.paragon_map"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.actions"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.modifiers"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.paragon.reset_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.paragon.difficulty_choice_modal"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.paragon.start_battle_modal"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "ui.popup"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "client.paragon"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "utils.time"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "window.paragon.hero_choose_modal"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "ui.scene_manager"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "scenes.paragon_battle_scene"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "model.defs"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "ui.item_cell"
L25_1 = L25_1(L26_1)
L26_1 = require
L27_1 = "platform.social"
L26_1 = L26_1(L27_1)
L27_1 = L0_1.class
L28_1 = L1_1
L27_1 = L27_1(L28_1)
L27_1.name = "ParagonScene"
L27_1.is_static_scene = true
L27_1.one_on_stack = true

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L27_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerShader
  L2_2 = L2_2()
  A0_2.root_container = L2_2
  L2_2 = {}
  L2_2.name = "ui/paragon/scene_gui.layout"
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
  L6_2.layout = "ui/common/scene_hidden_collection_icon.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L2_2.subitems = L3_2
  A0_2.layout = L2_2
  A0_2.time = 0
  L3_2 = A0_2
  L2_2 = A0_2.setup_scene_popup
  L2_2(L3_2)
  L2_2 = {}
  L2_2.is_empty = true
  A0_2.scene_state = L2_2
end

L27_1._init = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "scenes.scene_popup"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.extend
  L2_2 = A0_2
  L3_2 = L27_1
  L1_2(L2_2, L3_2)
end

L27_1.setup_scene_popup = L28_1

function L28_1(A0_2)
  local L1_2
  L1_2 = L12_1
  return L1_2()
end

L27_1.create_map = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L27_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  if A1_2 then
    L2_2 = A1_2.map
    if L2_2 then
      goto lbl_13
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.create_map
  L2_2 = L2_2(L3_2)
  ::lbl_13::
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
  L3_2 = A0_2
  L2_2 = A0_2.setup_resources
  L2_2(L3_2)
  L2_2 = L13_1.create_notification_helper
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
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_gui
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_notification
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_road_panel
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_complete
  L2_2(L3_2)
  L2_2 = ui_event_sound
  L3_2 = "tap_arena"
  L2_2(L3_2)
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.set_user_profile_data
  L4_2 = "last_paragon_scene_view_time"
  L5_2 = L5_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
end

L27_1.present = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "coins_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.paragon_mana_label = L1_2
  L1_2 = L3_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "coins_panel2"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.paragon_mana2_label = L1_2
end

L27_1.setup_resources = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._btns_notification
  L2_2 = L1_2
  L1_2 = L1_2.setup
  L1_2(L2_2)
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "offers_shop_btn"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L5_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.paragon
  L4_2 = L3_2
  L3_2 = L3_2.can_attack_rare_opponent
  L5_2 = L2_2
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2, L7_2 = L6_2(L7_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 then
    L4_2 = TRSTR
    L4_2 = L4_2["hero_skin.upgrade_skin"]
    L1_2.caption = L4_2
  end
end

L27_1.update_new = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L5_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.paragon
  L4_2 = L2_2
  L3_2 = L2_2.get_reload_timeout
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["spaceport.free_in_time"]
  L7_2 = L20_1.timediff_tostring
  L8_2 = L3_2
  L7_2 = L7_2(L8_2)
  L5_2.time = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  A0_2.caption = L4_2
end

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.gui
  if not L1_2 then
    return
  end
  L1_2 = L5_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.paragon
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "reload"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_bought_resets
  L5_2 = L5_2(L6_2)
  L7_2 = L2_2
  L6_2 = L2_2.get_lost_resets
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L6_2 = L6_2 + L5_2
  L8_2 = L2_2
  L7_2 = L2_2.is_completed
  L7_2 = L7_2(L8_2)
  if 0 < L6_2 then
    if L7_2 then
      L9_2 = L3_2
      L8_2 = L3_2.changeWidgetSkin
      L10_2 = "nx_common_gold_button"
      L8_2(L9_2, L10_2)
    else
      L9_2 = L3_2
      L8_2 = L3_2.changeWidgetSkin
      L10_2 = "nx_common_green_button"
      L8_2(L9_2, L10_2)
    end
    L9_2 = L2_2
    L8_2 = L2_2.get_bonus_resets
    L8_2 = L8_2(L9_2)
    L10_2 = L2_2
    L9_2 = L2_2.get_bought_resets
    L9_2 = L9_2(L10_2)
    L10_2 = L6_2 - L8_2
    L10_2 = L10_2 + L9_2
    L11_2 = L14_1.has_modifier
    L12_2 = L1_2
    L13_2 = "paragon_attempts"
    L14_2 = L4_2
    L11_2 = 0 < L8_2 or L11_2
    L12_2 = A0_2.gui
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "tries_label"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L0_1.format
    L14_2 = {}
    if L11_2 then
      L15_2 = "#67EF54"
      L16_2 = TRSTR
      L16_2 = L16_2["paragon.tries_left"]
      L15_2 = L15_2 .. L16_2
      if L15_2 then
        goto lbl_65
      end
    end
    L15_2 = TRSTR
    L15_2 = L15_2["paragon.tries_left"]
    ::lbl_65::
    if 0 < L8_2 then
      L16_2 = L10_2
      L17_2 = "+"
      L18_2 = L8_2
      L16_2 = L16_2 .. L17_2 .. L18_2
      if L16_2 then
        goto lbl_74
      end
    end
    L16_2 = L6_2
    ::lbl_74::
    L14_2.count = L16_2
    L14_2[1] = L15_2
    L13_2 = L13_2(L14_2)
    L12_2.caption = L13_2
  else
    L9_2 = L3_2
    L8_2 = L3_2.changeWidgetSkin
    L10_2 = "nx_common_green_button"
    L8_2(L9_2, L10_2)
    L8_2 = L28_1
    L9_2 = A0_2.gui
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "tries_label"
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L9_2(L10_2, L11_2)
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  end
  L8_2 = TRSTR
  L8_2 = L8_2["spaceport.restart"]
  L3_2.caption = L8_2
end

L27_1.update_gui = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L27_1.baseclass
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
    L2_2 = A0_2.update_notification
    L2_2(L3_2)
    L2_2 = A0_2._btns_notification
    L3_2 = L2_2
    L2_2 = L2_2.on_update
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_gui
    L2_2(L3_2)
  end
end

L27_1.update = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L27_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_gui
  L2_2(L3_2)
  L2_2 = A1_2.world_change
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_resourses
    L2_2(L3_2)
    L2_2 = A0_2.map
    L3_2 = L2_2
    L2_2 = L2_2.update_map
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.process_events
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_road_panel
  L2_2(L3_2)
end

L27_1.process_events = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.paragon_mana_label
  if L1_2 then
    L1_2 = A0_2.paragon_mana_label
    L2_2 = L1_2
    L1_2 = L1_2.update_value
    L1_2(L2_2)
  end
  L1_2 = A0_2.paragon_mana2_label
  if L1_2 then
    L1_2 = A0_2.paragon_mana2_label
    L2_2 = L1_2
    L1_2 = L1_2.update_value
    L1_2(L2_2)
  end
end

L27_1.update_resourses = L29_1

function L29_1(A0_2)
  local L1_2
end

L27_1.update_notification = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.paragon_mana_label
  if L1_2 then
    L1_2 = A0_2.paragon_mana_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.paragon_mana2_label
  if L1_2 then
    L1_2 = A0_2.paragon_mana2_label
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
  L1_2 = A0_2.scene_state
  L1_2.is_empty = false
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L5_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.set_user_profile_data
  L3_2 = "last_paragon_scene_view_time"
  L4_2 = L5_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L27_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L27_1.discard = L29_1

function L29_1(A0_2)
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

L27_1.on_close_MouseButtonClick = L29_1

function L29_1(A0_2)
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

L27_1.on_back_MouseButtonClick = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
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
  L1_2 = L5_1.instance
  L1_2 = L1_2.tutorial
  L2_2 = L1_2
  L1_2 = L1_2.is_back_allowed
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = L27_1.baseclass
  L1_2 = L1_2.on_back_pressed
  L2_2 = A0_2
  return L1_2(L2_2)
end

L27_1.on_back_pressed = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = L27_1.baseclass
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

L27_1.on_screen_resize = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L1_2 = L10_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L27_1.on_items_MouseButtonClick = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L1_2 = L8_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L27_1.on_quests_MouseButtonClick = L29_1

function L29_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L9_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L27_1.open_heroes_window = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.open_heroes_window
  L1_2(L2_2)
end

L27_1.on_heroes_MouseButtonClick = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["paragon.popup.paragon_mana"]
  L2_2(L3_2, L4_2, L5_2)
end

L27_1.on_coins_panel_MouseButtonClick = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["paragon.popup.paragon_mana2"]
  L2_2(L3_2, L4_2, L5_2)
end

L27_1.on_coins_panel2_MouseButtonClick = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = require
  L2_2 = "window.offers_shop.offers_shop_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = "cards_pack"
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L1_2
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

L27_1.on_offers_shop_btn_MouseButtonClick = L29_1

function L29_1(A0_2)
  local L1_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L1_2 = L11_1.check_and_show_window
  L1_2()
end

L27_1.on_chat_MouseButtonClick = L29_1

function L29_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L4_1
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

L27_1.show_popup = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L2_2 = L5_1.instance
  L3_2 = L17_1
  L4_2 = A1_2.opponent_model
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L3_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L3_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L3_2.accepted
    if L0_3 then
      L0_3 = L21_1
      L1_3 = A1_2.opponent_model
      L0_3 = L0_3(L1_3)
      L2_3 = L0_3
      L1_3 = L0_3.show
      L1_3(L2_3)
      L2_3 = L0_3
      L1_3 = L0_3.wait_close
      L1_3(L2_3)
      L1_3 = L0_3.accepted
      if L1_3 then
        L2_3 = L0_3
        L1_3 = L0_3.get_selected_list
        L1_3 = L1_3(L2_3)
        L2_3 = L7_1.start_paragon_battle
        L3_3 = {}
        L3_3.heroes = L1_3
        L4_3 = A1_2.opponent_model
        L4_3 = L4_3.opponent_uid
        L3_3.opponent_uid = L4_3
        L2_3 = L2_3(L3_3)
        L3_3 = L5_1.instance
        L4_3 = L3_3
        L3_3 = L3_3.execute
        L5_3 = L2_3
        L3_3 = L3_3(L4_3, L5_3)
        if L3_3 then
          L3_3 = L23_1.send_start_stat
          L4_3 = L2_3
          L3_3(L4_3)
          L3_3 = L26_1.send_gameplay_event
          if L3_3 then
            L3_3 = L26_1.send_gameplay_event
            L4_3 = "start"
            L3_3(L4_3)
          end
          L3_3 = L22_1
          L4_3 = L3_3
          L3_3 = L3_3.present
          L5_3 = L23_1.name
          L6_3 = {}
          L7_3 = A1_2.opponent_model
          L7_3 = L7_3.opponent_uid
          L6_3.opponent_uid = L7_3
          L6_3.heroes = L1_3
          L3_3(L4_3, L5_3, L6_3)
        else
          L3_3 = log
          L3_3 = L3_3.info
          L4_3 = "failed start paragon battle"
          L3_3(L4_3)
        end
      end
    end
  end
  
  L4_2(L5_2, L6_2)
end

L27_1.on_opponent_clicked = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L7_1.paragon_get_reward
    L1_3 = {}
    L1_3.type = "free"
    L0_3 = L0_3(L1_3)
    L1_3 = L5_1.instance
    L2_3 = L1_3
    L1_3 = L1_3.execute_drop
    L3_3 = L0_3
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 then
      L3_3 = L1_3
      L2_3 = L1_3.get_locker
      L4_3 = "paragon_mana"
      L2_3 = L2_3(L3_3, L4_3)
      if L2_3 then
        L3_3 = {}
        L4_3 = "paragon"
        L3_3.k1 = "bonus"
        L3_3.type = "paragon_mana"
        L6_3 = L2_3
        L5_3 = L2_3.get_diff
        L5_3 = L5_3(L6_3)
        L3_3.count = L5_3
        L5_3 = L5_1.instance
        L5_3 = L5_3.model
        L5_3 = L5_3.user
        L5_3 = L5_3.resources
        L5_3 = L5_3.paragon_mana
        L3_3.value = L5_3
        L3_3[1] = L4_3
        L4_3 = application
        L4_3 = L4_3.stat
        L5_3 = L4_3
        L4_3 = L4_3.send_event
        L6_3 = "gain"
        L7_3 = L3_3
        L4_3(L5_3, L6_3, L7_3)
        L4_3 = A1_2
        L5_3 = L4_3
        L4_3 = L4_3.get_drop_pos
        L4_3 = L4_3(L5_3)
        L5_3 = {}
        L5_3.locker = L2_3
        L7_3 = L2_3
        L6_3 = L2_3.get_diff
        L6_3 = L6_3(L7_3)
        L5_3.count = L6_3
        L6_3 = {}
        L7_3 = L4_3.x
        L8_3 = L4_3.y
        L6_3[1] = L7_3
        L6_3[2] = L8_3
        L5_3.start_pos = L6_3
        L6_3 = A0_2
        L7_3 = L6_3
        L6_3 = L6_3.drop_resource
        L8_3 = L5_3
        L6_3(L7_3, L8_3)
      end
    end
    L2_3 = A1_2
    L3_3 = L2_3
    L2_3 = L2_3.update_popup
    L2_3(L3_3)
  end
  
  L2_2(L3_2, L4_2)
end

L27_1.on_free_reward_clicked = L29_1

function L29_1(A0_2)
  local L1_2
  A0_2.locked = true
end

L27_1.lock = L29_1

function L29_1(A0_2)
  local L1_2
  A0_2.locked = nil
end

L27_1.unlock = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L5_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.paragon
  L5_2 = L3_2
  L4_2 = L3_2.get_lost_resets
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_bought_resets
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 + L5_2
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L0_3 = L15_1
    L0_3 = L0_3()
    L1_3 = L16_1
    L1_3 = L1_3()
    L2_3 = L4_2
    if L2_3 == 0 then
      L3_3 = L0_3
      L2_3 = L0_3.show
      L2_3(L3_3)
      L3_3 = L0_3
      L2_3 = L0_3.wait_close
      L2_3(L3_3)
    end
    L2_3 = L4_2
    if not (0 < L2_3) then
      L2_3 = L0_3.restart_paragon
      if not L2_3 then
        goto lbl_22
      end
    end
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    ::lbl_22::
    L2_3 = L1_3.diff
    if L2_3 then
      L2_3 = L19_1.check_rewards_taken
      L3_3 = L5_1.instance
      L2_3 = L2_3(L3_3)
      if not L2_3 then
        return
      end
      L3_3 = L18_1.show
      L4_3 = {}
      L5_3 = TRSTR
      L5_3 = L5_3["spaceport.scan"]
      L4_3.text = L5_3
      L3_3 = L3_3(L4_3)
      L4_3 = L19_1.prepear_for_load
      L5_3 = L5_1.instance
      L4_3 = L4_3(L5_3)
      if not L4_3 then
        L6_3 = L3_3
        L5_3 = L3_3.close
        L5_3(L6_3)
        return
      end
      L5_3 = L19_1.preload_opponents
      L6_3 = L5_1.instance
      L5_3, L6_3 = L5_3(L6_3)
      L8_3 = L3_3
      L7_3 = L3_3.close
      L7_3(L8_3)
      if not L5_3 then
        return
      end
      L7_3 = L19_1.parse_oppponent_data
      L8_3 = L6_3
      L7_3 = L7_3(L8_3)
      L8_3 = L7_1.paragon_restart
      L9_3 = {}
      L9_3.data = L7_3
      L10_3 = L1_3.diff
      L9_3.difficulty = L10_3
      L8_3 = L8_3(L9_3)
      L9_3 = L5_1.instance
      L10_3 = L9_3
      L9_3 = L9_3.execute
      L11_3 = L8_3
      L9_3 = L9_3(L10_3, L11_3)
      if L9_3 then
        L9_3 = {}
        L10_3 = "paragon"
        L9_3.k1 = "restart"
        L9_3[1] = L10_3
        L10_3 = application
        L10_3 = L10_3.stat
        L11_3 = L10_3
        L10_3 = L10_3.send_event
        L12_3 = "paragon_restart"
        L13_3 = L9_3
        L10_3(L11_3, L12_3, L13_3)
        L10_3 = A0_2
        L11_3 = L10_3
        L10_3 = L10_3.check_complete
        L10_3(L11_3)
        L10_3 = A0_2.map
        L11_3 = L10_3
        L10_3 = L10_3.update_map
        L10_3(L11_3)
      end
    end
  end
  
  L5_2(L6_2, L7_2)
end

L27_1.on_reload_MouseButtonClick = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "road_button"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.paragon
  L4_2 = L2_2
  L3_2 = L2_2.is_started
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.road_is_taken
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      goto lbl_19
    end
  end
  L1_2.visible = false
  do return end
  goto lbl_20
  ::lbl_19::
  L1_2.visible = true
  ::lbl_20::
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "wait_st"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "ready_st"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.have_road_reward
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L1_2
    L5_2 = L1_2.changeWidgetSkin
    L7_2 = "nx_common_gold_button"
    L5_2(L6_2, L7_2)
    L3_2.visible = false
    L4_2.visible = true
    L6_2 = A0_2
    L5_2 = A0_2.fill_ready_st
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  else
    L6_2 = L1_2
    L5_2 = L1_2.changeWidgetSkin
    L7_2 = "PanelEmpty"
    L5_2(L6_2, L7_2)
    L3_2.visible = true
    L4_2.visible = false
    L6_2 = A0_2
    L5_2 = A0_2.fill_wait_st
    L7_2 = L3_2
    L5_2(L6_2, L7_2)
  end
end

L27_1.fill_road_panel = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.paragon
  L4_2 = L2_2
  L3_2 = L2_2.get_difficulty
  L3_2 = L3_2(L4_2)
  L4_2 = L24_1.paragon_road
  L4_2 = L4_2.by_n
  L4_2 = L4_2[L3_2]
  L5_2 = L4_2.progress_target
  L6_2 = L2_2.info
  L6_2 = L6_2.road
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "progress"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "label"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L6_2
  L10_2 = " / "
  L11_2 = L5_2
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2.caption = L9_2
  L7_2.progressRange = L5_2
  L7_2.progressPosition = L6_2
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "reward_icon"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.findWidget
  L12_2 = "item_container"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = A0_2
  L11_2 = A0_2.fill_icon
  L13_2 = L10_2
  L14_2 = L4_2
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "descr"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["paragon.road.text"]
  L13_2.total_stages = L5_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L11_2.caption = L12_2
end

L27_1.fill_wait_st = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.paragon
  L4_2 = L2_2
  L3_2 = L2_2.get_difficulty
  L3_2 = L3_2(L4_2)
  L4_2 = L24_1.paragon_road
  L4_2 = L4_2.by_n
  L4_2 = L4_2[L3_2]
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "reward_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "item_container"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.fill_icon
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = L6_2
  L7_2 = L6_2.setUserString
  L9_2 = "create_fireworks"
  L10_2 = L6_1.reward_type
  L10_2 = L10_2._tostring
  L11_2 = L4_2.type
  L10_2 = L10_2[L11_2]
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = L6_2
  L7_2 = L6_2.setUserString
  L9_2 = "item_amount"
  L10_2 = L4_2.amount
  L7_2(L8_2, L9_2, L10_2)
end

L27_1.fill_ready_st = L29_1

function L29_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L25_1.resource_cell
  L4_2 = A1_2
  L5_2 = {}
  L6_2 = L6_1.reward_type
  L6_2 = L6_2._tostring
  L7_2 = A2_2.type
  L6_2 = L6_2[L7_2]
  L5_2.resource_name = L6_2
  L6_2 = A2_2.amount
  L5_2.amount = L6_2
  L3_2(L4_2, L5_2)
  L3_2 = L5_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L14_1.has_modifier
  L6_2 = L3_2
  L7_2 = "paragon_mana_drop"
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L7_2 = A1_2
    L6_2 = A1_2.findSkinWidget
    L8_2 = "x_value"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = "#00ff00"
    L8_2 = "x"
    L9_2 = L14_1.apply
    L10_2 = L3_2
    L11_2 = "paragon_mana_drop"
    L12_2 = A2_2.amount
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L7_2 = L7_2 .. L8_2 .. L9_2
    L6_2.caption = L7_2
  end
end

L27_1.fill_icon = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.paragon
  L4_2 = L2_2
  L3_2 = L2_2.is_started
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  else
    L4_2 = L2_2
    L3_2 = L2_2.road_is_taken
    L3_2 = L3_2(L4_2)
    if L3_2 then
      return
    end
  end
  L4_2 = L2_2
  L3_2 = L2_2.have_road_reward
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L7_1.paragon_get_reward
    L4_2 = {}
    L4_2.type = "road"
    L3_2 = L3_2(L4_2)
    L4_2 = L5_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.execute_drop
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L6_2 = L4_2
      L5_2 = L4_2.get_locker
      L7_2 = "paragon_mana2"
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L6_2 = {}
        L7_2 = "paragon"
        L6_2.k1 = "road"
        L6_2.type = "paragon_mana2"
        L9_2 = L5_2
        L8_2 = L5_2.get_diff
        L8_2 = L8_2(L9_2)
        L6_2.count = L8_2
        L8_2 = L5_1.instance
        L8_2 = L8_2.model
        L8_2 = L8_2.user
        L8_2 = L8_2.resources
        L8_2 = L8_2.paragon_mana2
        L6_2.value = L8_2
        L6_2[1] = L7_2
        L7_2 = application
        L7_2 = L7_2.stat
        L8_2 = L7_2
        L7_2 = L7_2.send_event
        L9_2 = "gain"
        L10_2 = L6_2
        L7_2(L8_2, L9_2, L10_2)
        L8_2 = A1_2
        L7_2 = A1_2.findWidget
        L9_2 = "ready_st"
        L7_2 = L7_2(L8_2, L9_2)
        L9_2 = L7_2
        L8_2 = L7_2.findWidget
        L10_2 = "reward_icon"
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = {}
        L9_2.locker = L5_2
        L11_2 = L5_2
        L10_2 = L5_2.get_diff
        L10_2 = L10_2(L11_2)
        L9_2.count = L10_2
        L10_2 = L2_1.absolute_center
        L11_2 = L8_2
        L10_2 = L10_2(L11_2)
        L9_2.start_pos = L10_2
        L11_2 = A0_2
        L10_2 = A0_2.drop_resource
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
    L6_2 = A0_2
    L5_2 = A0_2.fill_road_panel
    L5_2(L6_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.show_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["paragon.road.descr"]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L27_1.on_road_button_MouseButtonClick = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.paragon
  L3_2 = L1_2
  L2_2 = L1_2.is_started
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_completed
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      goto lbl_20
    end
  end
  L2_2 = A0_2.root_container
  L3_2 = shaders
  L3_2 = L3_2.grayscaled_s
  L2_2.Shader = L3_2
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.set_disabled
  L2_2(L3_2)
  goto lbl_22
  ::lbl_20::
  L2_2 = A0_2.root_container
  L2_2.Shader = nil
  ::lbl_22::
end

L27_1.check_complete = L29_1
return L27_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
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
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.heroes_info.heroes_info_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.inventory.modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "map.titans.home_map"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.actions"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.actions.special_actions"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.vip.vip_shop_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.titans.season_info.quest_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.titans.season_info.top_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "scenes.main_scene"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L1_1
L16_1 = L16_1(L17_1)
L16_1.name = "TitansHomeScene"
L16_1.is_static_scene = true
L16_1.one_on_stack = true

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerShader
  L2_2 = L2_2()
  A0_2.root_container = L2_2
  L2_2 = {}
  L2_2.name = "ui/titans/home_scene.layout"
  L2_2.fullscreen = true
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/common/scene_back_close.layout"
  L5_2 = {}
  L5_2.container = "buttons"
  L5_2.layout = "ui/titans/scene_buttons.layout"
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
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "scenes.scene_popup"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.extend
  L2_2 = A0_2
  L3_2 = L16_1
  L1_2(L2_2, L3_2)
end

L16_1.setup_scene_popup = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = L9_1
  return L1_2()
end

L16_1.create_map = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L16_1.baseclass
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
  L2_2 = {}
  A0_2._special_actions = L2_2
  L2_2 = L10_1.create_notification_helper
  L3_2 = A0_2.gui
  L4_2 = {}
  L5_2 = "heroes"
  L6_2 = "items"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._btns_notification = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_actions
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_start_action
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_resources
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.is_developer
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "btn_editor"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
  end
  L3_2 = A0_2
  L2_2 = A0_2.preload_pve_map
  L2_2(L3_2)
  L2_2 = ui_event_sound
  L3_2 = "tap_arena"
  L2_2(L3_2)
end

L16_1.present = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_titan_attack_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.titan_attack_label = L1_2
  L1_2 = L10_1.configure_titans_attack_label
  L2_2 = A0_2.titan_attack_label
  L1_2(L2_2)
  L1_2 = L3_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_gold_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.gold_label = L1_2
  L1_2 = L10_1.configure_gold_label
  L2_2 = A0_2.gold_label
  L1_2(L2_2)
  L1_2 = L3_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_gems_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.gems_label = L1_2
  L1_2 = L10_1.configure_gems_label
  L2_2 = A0_2.gems_label
  L1_2(L2_2)
  L1_2 = L3_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_coins_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.titans_coins_label = L1_2
end

L16_1.setup_resources = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.gui
  if not L1_2 then
    return
  end
  L1_2 = A0_2._btns_notification
  if L1_2 then
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.setup
    L1_2(L2_2)
  end
  L1_2 = A0_2.gems_label
  if L1_2 then
    L1_2 = A0_2.gems_label
    L2_2 = L1_2
    L1_2 = L1_2.setup_notification
    L1_2(L2_2)
  end
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "quests"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "notification"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L13_1.get_notifications
  L2_2 = L2_2()
  L1_2.visible = L2_2
end

L16_1.update_new = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.gui
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_actions
  L1_2(L2_2)
end

L16_1.update_gui = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L16_1.baseclass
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
    L2_2 = A0_2.rotate_last_action
    L4_2 = 1
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_gui
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_resourses
    L2_2(L3_2)
  end
end

L16_1.update = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_gui
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L2_2 = A1_2.world_change
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_resourses
    L2_2(L3_2)
  end
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.process_events
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L16_1.process_events = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.titan_attack_label
  if L1_2 then
    L1_2 = A0_2.titan_attack_label
    L2_2 = L1_2
    L1_2 = L1_2.update_value
    L1_2(L2_2)
  end
end

L16_1.update_resourses = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.titan_attack_label
  if L1_2 then
    L1_2 = A0_2.titan_attack_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.gold_label
  if L1_2 then
    L1_2 = A0_2.gold_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.gems_label
  if L1_2 then
    L1_2 = A0_2.gems_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.titans_coins_label
  if L1_2 then
    L1_2 = A0_2.titans_coins_label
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
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L16_1.discard = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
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

L16_1.on_close_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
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

L16_1.on_back_MouseButtonClick = L17_1

function L17_1(A0_2)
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
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_back_pressed
  L2_2 = A0_2
  return L1_2(L2_2)
end

L16_1.on_back_pressed = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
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

L16_1.on_screen_resize = L17_1

function L17_1(A0_2, A1_2, A2_2)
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

L16_1.show_popup = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = {}
  L2_2 = "titans_pve"
  L3_2 = "titan_packs"
  L4_2 = "start_titans"
  L5_2 = "titans_arena"
  L6_2 = "titans_rune_pack"
  L7_2 = "titans_spark_pack"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L11_1[L9_2]
    L12_2 = L10_2
    L11_2 = L10_2.need_show_btn
    L11_2 = L11_2(L12_2)
    L12_2 = A0_2._special_actions
    L12_2 = L12_2[L9_2]
    if L11_2 and not L12_2 then
      L13_2 = L10_2.create_gui_btn
      if L13_2 then
        L13_2 = L10_2.place_area
        if not L13_2 then
          L13_2 = "actions_place"
        end
        L15_2 = L10_2
        L14_2 = L10_2.create_gui_btn
        L16_2 = A0_2.gui
        L17_2 = L16_2
        L16_2 = L16_2.findWidget
        L18_2 = L13_2
        L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L16_2(L17_2, L18_2)
        L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
        L12_2 = L14_2
        L12_2.place_area = L13_2
        L15_2 = L12_2
        L14_2 = L12_2.update
        L17_2 = L10_2
        L16_2 = L10_2.get
        L16_2 = L16_2(L17_2)
        L17_2 = L2_2
        L14_2(L15_2, L16_2, L17_2)
        L14_2 = A0_2._special_actions
        L14_2[L9_2] = L12_2
        L14_2 = L3_2[L13_2]
        if not L14_2 then
          L14_2 = 0
        end
        L14_2 = L14_2 + 1
        L3_2[L13_2] = L14_2
        L4_2[L13_2] = true
        L14_2 = L10_2.push_to_scene
        if L14_2 then
          L15_2 = L10_2
          L14_2 = L10_2.push_to_scene
          L16_2 = A0_2
          L14_2(L15_2, L16_2)
        end
    end
    elseif not L11_2 and L12_2 then
      L14_2 = L12_2
      L13_2 = L12_2.destroy
      L13_2(L14_2)
      L13_2 = L12_2.place_area
      L4_2[L13_2] = true
      L13_2 = A0_2._special_actions
      L13_2[L9_2] = nil
    elseif L11_2 and L12_2 then
      L14_2 = L12_2
      L13_2 = L12_2.update
      L16_2 = L10_2
      L15_2 = L10_2.get
      L15_2 = L15_2(L16_2)
      L16_2 = L2_2
      L13_2(L14_2, L15_2, L16_2)
      L13_2 = L12_2.place_area
      L14_2 = L3_2[L13_2]
      if not L14_2 then
        L14_2 = 0
      end
      L14_2 = L14_2 + 1
      L3_2[L13_2] = L14_2
    end
  end
  L5_2 = nil
  L6_2 = nil
  L7_2 = nil
  L8_2 = pairs
  L9_2 = L4_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    if L11_2 == "low_actions_place" then
      L13_2 = L7_2 or L13_2
      if not L7_2 then
        L13_2 = 0
      end
      L7_2 = L13_2 + 1
    else
      L13_2 = L6_2 or L13_2
      if not L6_2 then
        L13_2 = 0
      end
      L6_2 = L13_2 + 1
    end
    L13_2 = {}
    L14_2 = pairs
    L15_2 = A0_2._special_actions
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = L18_2.place_area
      if L19_2 == L11_2 then
        L19_2 = table
        L19_2 = L19_2.insert
        L20_2 = L13_2
        L21_2 = L18_2
        L19_2(L20_2, L21_2)
      end
    end
    L14_2 = table
    L14_2 = L14_2.sort
    L15_2 = L13_2
    
    function L16_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3._info
      L2_3 = L2_3.priority
      L3_3 = A1_3._info
      L3_3 = L3_3.priority
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L14_2(L15_2, L16_2)
    L14_2 = ipairs
    L15_2 = L13_2
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      if L11_2 == "low_actions_place" then
        L19_2 = MyGUI
        L19_2 = L19_2.IntPoint
        L20_2 = 0
        L21_2 = L17_2 - 1
        L21_2 = L21_2 * 54
        L19_2 = L19_2(L20_2, L21_2)
        if L19_2 then
          goto lbl_148
        end
      end
      L19_2 = MyGUI
      L19_2 = L19_2.IntPoint
      L20_2 = L17_2 - 1
      L20_2 = L20_2 * 54
      L21_2 = 0
      L19_2 = L19_2(L20_2, L21_2)
      ::lbl_148::
      L21_2 = L18_2
      L20_2 = L18_2.set_pos
      L22_2 = L19_2
      L20_2(L21_2, L22_2)
      L20_2 = L18_2._layout
      if L20_2 then
        L20_2 = L18_2._layout
        L21_2 = L17_2 <= 3
        L20_2.visible = L21_2
      end
    end
  end
  if L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.align_actions_place
    L10_2 = L6_2
    L8_2(L9_2, L10_2)
  end
end

L16_1.update_actions = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  if not A2_2 then
    L3_2 = A1_2._layout
    A2_2 = L3_2.position
  end
  L4_2 = A1_2
  L3_2 = A1_2.set_pos
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2._layout
  L3_2.visible = false
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A0_2._rotating_actions
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._rotating_actions
  L3_2 = L3_2[1]
  L3_2 = L3_2._layout
  L3_2.visible = true
end

L16_1.create_rotate_actions = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._rotating_actions
  if L2_2 then
    L2_2 = A0_2._rotating_actions
    L2_2 = L2_2[1]
    if L2_2 then
      L2_2 = L15_1
      L3_2 = L2_2
      L2_2 = L2_2.rotate_action
      L4_2 = A0_2._rotating_actions
      L5_2 = A0_2._rotating_action_index
      L6_2 = A0_2._rotation_time
      L7_2 = A1_2
      L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
      A0_2._rotation_time = L3_2
      A0_2._rotating_action_index = L2_2
    end
  end
end

L16_1.rotate_last_action = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 or A1_2 < 1 then
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "low_actions_place"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = MyGUI
    L3_2 = L3_2.IntPoint
    L4_2 = 6
    L5_2 = 26
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.position = L3_2
  else
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "low_actions_place"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = MyGUI
    L3_2 = L3_2.IntPoint
    L4_2 = 6
    L5_2 = 80
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.position = L3_2
  end
end

L16_1.align_actions_place = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L5_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.start_titans
  L4_2 = L3_2
  L3_2 = L3_2.need_start
  L5_2 = L1_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = L6_1.accept_action
    L4_2 = {}
    L4_2.action = "start_titans"
    L3_2 = L3_2(L4_2)
    L5_2 = L1_2
    L4_2 = L1_2.execute
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "[start_titans]"
      L6_2 = "action started"
      L4_2(L5_2, L6_2)
    else
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "[start_titans]"
      L6_2 = "failed start action"
      L4_2(L5_2, L6_2)
    end
  end
end

L16_1.process_start_action = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = require
  L3_2 = "titans_editor.editor_wnd"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L16_1.on_btn_editor_MouseButtonPressed = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = require
  L2_2 = "map.titans.pve_map"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.get_background_name
  L2_2 = L2_2()
  L3_2 = application
  L3_2 = L3_2.background_file
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
end

L16_1.preload_pve_map = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L16_1.on_heroes_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L16_1.on_items_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L5_1.instance
  L3_2 = L2_2.titans_pve
  L4_2 = L3_2
  L3_2 = L3_2.pve_is_active
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  if A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["guild_chest.finished"]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L16_1.check_event_active = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2.titan_attack
  L6_2 = "\n"
  L7_2 = TRSTR
  L7_2 = L7_2["titan_attack.descr"]
  L5_2 = L5_2 .. L6_2 .. L7_2
  L2_2(L3_2, L4_2, L5_2)
end

L16_1.on_add_titan_attack_panel_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_event_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L10_1.add_titan_attack
  L2_2()
end

L16_1.on_add_titan_attack_button_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L10_1.add_gold
  L3_2 = A0_2.gold_label
  L2_2(L3_2)
end

L16_1.on_add_gold_panel_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L10_1.add_gold
  L3_2 = A0_2.gold_label
  L2_2(L3_2)
end

L16_1.on_add_gold_button_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L16_1.on_add_gems_panel_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L16_1.on_add_gems_button_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2.titans_coins
  L6_2 = "\n"
  L7_2 = TRSTR
  L7_2 = L7_2["titans_coins.descr"]
  L5_2 = L5_2 .. L6_2 .. L7_2
  L2_2(L3_2, L4_2, L5_2)
end

L16_1.on_add_coins_panel_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.titans_pve
  L3_2 = L2_2
  L2_2 = L2_2.get_active_season
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L13_1
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.show
    L3_2(L4_2)
  end
end

L16_1.on_quests_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.titans_pve
  L3_2 = L2_2
  L2_2 = L2_2.get_active_season
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L14_1
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.show
    L3_2(L4_2)
  else
    L3_2 = L1_2.model
    L3_2 = L3_2.titans_pve
    L4_2 = L3_2
    L3_2 = L3_2.get_prev_league
    L3_2 = L3_2(L4_2)
    L4_2 = L1_2.model
    L4_2 = L4_2.titans_pve
    L5_2 = L4_2
    L4_2 = L4_2.get_prev_season
    L4_2 = L4_2(L5_2)
    if L3_2 == 0 or L4_2 == 0 then
      return
    else
      L5_2 = require
      L6_2 = "window.titans.season_info.top_prev"
      L5_2 = L5_2(L6_2)
      L6_2 = L5_2
      L7_2 = L4_2
      L8_2 = {}
      L8_2.league = L3_2
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = L6_2
      L7_2 = L6_2.show
      L7_2(L8_2)
    end
  end
end

L16_1.on_rating_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = require
  L3_2 = "window.titans.season_info.rules"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L16_1.on_rules_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2 or nil
  if A1_2 then
    L2_2 = A1_2.name
    L2_2 = L2_2 == "MainScene"
  end
  return L2_2
end

L16_1.transition_effect = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.titans_pve
  L2_2 = L1_2
  L1_2 = L1_2.on_click
  L1_2(L2_2)
end

L16_1.show_pass_modal = L17_1
return L16_1

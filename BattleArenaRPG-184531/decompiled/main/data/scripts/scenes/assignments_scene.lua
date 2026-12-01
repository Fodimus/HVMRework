local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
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
L4_1 = "ui.actions"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.resource_drop_label"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "map.assignments_map"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.context"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.quests.quests_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.heroes_info.heroes_info_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.inventory.modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.guild.guild_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.utils"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = L1_1
L15_1 = L15_1(L16_1)
L15_1.name = "AssignmentsScene"
L15_1.is_static_scene = true

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L2_2.name = "ui/pets/assignments_scene.layout"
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
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "scenes.scene_popup"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.extend
  L2_2 = A0_2
  L3_2 = L15_1
  L1_2(L2_2, L3_2)
end

L15_1.setup_scene_popup = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = L6_1
  return L1_2()
end

L15_1.create_map = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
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
  A0_2.update_time = nil
  A0_2._lock_task_update = 0.5
  L3_2 = A0_2
  L2_2 = A0_2.setup_resources
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_ui
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_gui
  L2_2(L3_2)
  L2_2 = ui_event_sound
  L3_2 = "tap_arena"
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_notification
  L2_2(L3_2)
  L2_2 = L7_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.tutorial
  L2_2 = L2_2.unlock_assignments
  if L2_2 < 100 then
    L3_2 = A0_2
    L2_2 = A0_2.lock
    L2_2(L3_2)
  end
end

L15_1.present = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L7_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.assignments
  L4_2 = L2_2
  L3_2 = L2_2.get_next_update
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.update_time = L3_2
end

L15_1.get_task_update_time = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_pet_coins_label_button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.pet_coins_label = L1_2
  L1_2 = L4_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_pet_fragments_label_button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.pet_fragments_label = L1_2
  L1_2 = L4_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_assignments_keys_label_button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.assignments_keys_label = L1_2
end

L15_1.setup_resources = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 < 0 then
    L3_2 = A0_2
    L2_2 = A0_2.update_ui
    L2_2(L3_2)
    L2_2 = A0_2.time
    L2_2 = L2_2 + 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.update_notification
    L2_2(L3_2)
    L2_2 = A0_2.update_time
    if L2_2 then
      L2_2 = L7_1.instance
      L3_2 = L2_2
      L2_2 = L2_2.server_time
      L2_2 = L2_2(L3_2)
      L3_2 = A0_2.update_time
      if L2_2 > L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.update_tasks
        L3_2(L4_2)
        L3_2 = A0_2.map
        L4_2 = L3_2
        L3_2 = L3_2.update_notification
        L3_2(L4_2)
      end
    end
  end
  L2_2 = A0_2._lock_task_update
  if L2_2 then
    L2_2 = A0_2._lock_task_update
    L2_2 = L2_2 - A1_2
    A0_2._lock_task_update = L2_2
    L2_2 = A0_2._lock_task_update
    if L2_2 < 0 then
      L3_2 = A0_2
      L2_2 = A0_2.update_tasks
      L2_2(L3_2)
    end
  end
end

L15_1.update = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_gui
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_task_update_time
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

L15_1.process_events = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.pet_coins_label
  if L1_2 then
    L1_2 = A0_2.pet_coins_label
    L2_2 = L1_2
    L1_2 = L1_2.update_value
    L1_2(L2_2)
  end
  L1_2 = A0_2.pet_fragments_label
  if L1_2 then
    L1_2 = A0_2.pet_fragments_label
    L2_2 = L1_2
    L1_2 = L1_2.update_value
    L1_2(L2_2)
  end
  L1_2 = A0_2.assignments_keys_label
  if L1_2 then
    L1_2 = A0_2.assignments_keys_label
    L2_2 = L1_2
    L1_2 = L1_2.update_value
    L1_2(L2_2)
  end
end

L15_1.update_resourses = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.assignments_keys_label
  if L1_2 then
    L1_2 = A0_2.assignments_keys_label
    L2_2 = L1_2
    L1_2 = L1_2.update_value
    L1_2(L2_2)
  end
end

L15_1.update_ui = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.update_map
  L1_2(L2_2)
end

L15_1.update_map = L16_1

function L16_1(A0_2)
  local L1_2
end

L15_1.update_notification = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.pet_coins_label
  if L1_2 then
    L1_2 = A0_2.pet_coins_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.pet_fragments_label
  if L1_2 then
    L1_2 = A0_2.pet_fragments_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.assignments_keys_label
  if L1_2 then
    L1_2 = A0_2.assignments_keys_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.locked
  if L1_2 then
    L1_2 = L7_1.instance
    L2_2 = L1_2.tutorial
    L3_2 = L2_2
    L2_2 = L2_2.get_active_stage
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = L2_2._scene
      L4_2 = A0_2.name
      if L3_2 == L4_2 then
        L4_2 = L2_2
        L3_2 = L2_2.interrupt
        L5_2 = L1_2
        L3_2(L4_2, L5_2)
      end
    end
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.discard = L16_1

function L16_1(A0_2)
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

L15_1.on_close_MouseButtonClick = L16_1

function L16_1(A0_2)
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

L15_1.on_back_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1.baseclass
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

L15_1.on_screen_resize = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L1_2 = L12_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L15_1.on_items_MouseButtonClick = L16_1

function L16_1(A0_2)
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

L15_1.on_quests_MouseButtonClick = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L11_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L15_1.open_heroes_window = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.open_heroes_window
  L1_2(L2_2)
end

L15_1.on_heroes_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.open_pets_window
  L1_2(L2_2)
end

L15_1.on_pets_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L1_2 = L3_1.add_assignments_keys
  L1_2()
end

L15_1.on_add_assignments_keys_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L1_2 = L3_1.add_assignments_keys
  L1_2()
end

L15_1.on_add_assignments_keys_label_button_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["assignment.popup.pet_fragments"]
  L2_2(L3_2, L4_2, L5_2)
end

L15_1.on_add_pet_fragments_label_button_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["assignment.popup.pet_coins"]
  L2_2(L3_2, L4_2, L5_2)
end

L15_1.on_add_pet_coins_label_button_MouseButtonClick = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2.locked
  if L1_2 then
    return
  end
  L1_2 = L13_1.check_and_show_window
  L1_2()
end

L15_1.on_chat_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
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
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L15_1.show_popup = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = require
  L6_2 = "ui.scene_manager"
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.current_scene
  L7_2 = pairs
  L8_2 = A1_2._lockers
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A1_2
    L12_2 = A1_2.get_locker
    L14_2 = L10_2
    L12_2 = L12_2(L13_2, L14_2)
    L14_2 = L6_2
    L13_2 = L6_2.drop_resource
    L15_2 = {}
    L15_2.locker = L12_2
    L16_2 = {}
    L17_2 = A2_2.x
    L18_2 = A2_2.y
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L15_2.start_pos = L16_2
    L16_2 = L12_2._diff
    L15_2.count = L16_2
    L13_2(L14_2, L15_2)
    L14_2 = A1_2
    L13_2 = A1_2.remove_locker
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  L7_2 = {}
  L7_2.mechanics = "pet"
  L7_2.k1 = "assignments"
  L7_2.k2 = A4_2
  L8_2 = L14_1.stat_rewards
  L9_2 = A3_2
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

L15_1.show_task_drop = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2.locked
  if L3_2 then
    return
  end
  L3_2 = L7_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.get_state
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A1_2.complexity
  L7_2 = L8_1.assignments_state
  L7_2 = L7_2.none
  if L5_2 ~= L7_2 then
    L7_2 = L8_1.assignments_state
    L7_2 = L7_2.rotten
    if L5_2 == L7_2 then
    else
      L7_2 = L8_1.assignments_state
      L7_2 = L7_2.completed
      if L5_2 == L7_2 then
        L8_2 = A0_2
        L7_2 = A0_2.start_thread
        
        function L9_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
          L0_3 = A0_2.map
          L1_3 = L0_3
          L0_3 = L0_3.lock_update
          L2_3 = A2_2
          L0_3(L1_3, L2_3)
          L0_3 = L9_1.assignments_take_task_reward
          L1_3 = {}
          L2_3 = A1_2.key
          L1_3.task_id = L2_3
          L0_3 = L0_3(L1_3)
          L1_3 = L7_1.instance
          L2_3 = L1_3
          L1_3 = L1_3.execute_drop
          L3_3 = L0_3
          L1_3 = L1_3(L2_3, L3_3)
          if L1_3 then
            L2_3 = A2_2
            L3_3 = L2_3
            L2_3 = L2_3.get_drop_pos
            L2_3 = L2_3(L3_3)
            L3_3 = A0_2
            L4_3 = L3_3
            L3_3 = L3_3.show_task_drop
            L5_3 = L1_3
            L6_3 = L2_3
            L7_3 = L0_3.rewards
            L8_3 = L6_2
            L3_3(L4_3, L5_3, L6_3, L7_3, L8_3)
            L3_3 = A0_2.map
            L4_3 = L3_3
            L3_3 = L3_3.update_tasks_map
            L3_3(L4_3)
          end
          L2_3 = A0_2.map
          L3_3 = L2_3
          L2_3 = L2_3.unlock_update
          L4_3 = A2_2
          L2_3(L3_3, L4_3)
        end
        
        L7_2(L8_2, L9_2)
      else
        L8_2 = A0_2
        L7_2 = A0_2.start_thread
        
        function L9_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
          L0_3 = A0_2.map
          L1_3 = L0_3
          L0_3 = L0_3.lock_update
          L2_3 = A2_2
          L0_3(L1_3, L2_3)
          L0_3 = require
          L1_3 = "window.pets.task_modal"
          L0_3 = L0_3(L1_3)
          L1_3 = A1_2
          L0_3 = L0_3(L1_3)
          L2_3 = L0_3
          L1_3 = L0_3.show
          L1_3(L2_3)
          L2_3 = L0_3
          L1_3 = L0_3.wait_close
          L1_3(L2_3)
          L1_3 = A0_2.map
          L2_3 = L1_3
          L1_3 = L1_3.unlock_update
          L3_3 = A2_2
          L1_3(L2_3, L3_3)
          L1_3 = L0_3._rewarded
          if L1_3 then
            L1_3 = A2_2
            L2_3 = L1_3
            L1_3 = L1_3.get_drop_pos
            L1_3 = L1_3(L2_3)
            L2_3 = A0_2
            L3_3 = L2_3
            L2_3 = L2_3.show_task_drop
            L4_3 = L0_3._rewarded
            L4_3 = L4_3.drop
            L5_3 = L1_3
            L6_3 = L0_3._rewarded
            L6_3 = L6_3.rewards
            L7_3 = L6_2
            L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
            L2_3 = A0_2.map
            L3_3 = L2_3
            L2_3 = L2_3.update_tasks_map
            L2_3(L3_3)
            L2_3 = A0_2
            L3_3 = L2_3
            L2_3 = L2_3.get_task_update_time
            L2_3(L3_3)
          end
        end
        
        L7_2(L8_2, L9_2)
      end
    end
  end
end

L15_1.on_task_clicked = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.map
    L1_3 = L0_3
    L0_3 = L0_3.lock_update
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
    L0_3 = require
    L1_3 = "window.pets.pass_modal"
    L0_3 = L0_3(L1_3)
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = A0_2.map
    L2_3 = L1_3
    L1_3 = L1_3.unlock_update
    L3_3 = A1_2
    L1_3(L2_3, L3_3)
    L1_3 = L0_3._rewarded
    if L1_3 then
      L1_3 = A0_2.map
      L2_3 = L1_3
      L1_3 = L1_3.update_tasks_map
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.get_task_update_time
      L1_3(L2_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L15_1.on_pass_clicked = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.pets.pets_info_modal"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L15_1.on_pets_building_clicked = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.pets.pets_summon_modal"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L15_1.on_pets_summon_clicked = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = A0_2.gui
  if not L1_2 then
    return
  end
end

L15_1.update_gui = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.update_is_lock
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  A0_2._lock_task_update = nil
  L1_2 = L7_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.assignments
  L4_2 = L2_2
  L3_2 = L2_2.need_reset
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = L9_1.reset_cooldown
    L4_2 = {}
    L4_2.type = "update"
    L4_2.category = "assignments"
    L3_2 = L3_2(L4_2)
    L4_2 = L7_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.execute_drop
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.map
    L5_2 = L4_2
    L4_2 = L4_2.update_tasks_map
    L4_2(L5_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_task_update_time
  L3_2(L4_2)
end

L15_1.update_tasks = L16_1

function L16_1(A0_2)
  local L1_2
  A0_2.locked = true
end

L15_1.lock = L16_1

function L16_1(A0_2)
  local L1_2
  A0_2.locked = nil
end

L15_1.unlock = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.find_active_task
  return L1_2(L2_2)
end

L15_1.find_active_task = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.find_building
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L15_1.find_building_by_id = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.map
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = L2_2._buildings_list
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.is_active
    if L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.is_active
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L9_2 = L8_2.task
        L9_2 = L9_2.complexity
        if L9_2 == A1_2 then
          L3_2 = L8_2
          break
        end
      end
    end
  end
  if not L3_2 then
    L4_2 = nil
    return L4_2
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_screen_rect
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = L4_2.x
  L5_2.left = L6_2
  L6_2 = L4_2.y
  L6_2 = L6_2 + 15
  L5_2.top = L6_2
  L6_2 = L4_2.width
  L5_2.width = L6_2
  L6_2 = L4_2.height
  L6_2 = L6_2 + 50
  L5_2.height = L6_2
  return L5_2
end

L15_1.get_fight_rect = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.instance
  L1_2 = L1_2.tutorial
  L2_2 = L1_2
  L1_2 = L1_2.is_back_allowed
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_back_pressed
  L2_2 = A0_2
  return L1_2(L2_2)
end

L15_1.on_back_pressed = L16_1
return L15_1

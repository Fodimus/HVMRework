local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.actions"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.scene_with_transition"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.actions"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.resource_drop_label"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.unit_utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.message_box"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.anim.chest"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "map.islands_map"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.islands.mine_attack_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.rules_btn_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "client.utils"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "client.context"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "model.defs"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "model.constants"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "model.commands"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "alerts.relic_coins_find_modal"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "window.islands.islands_keys_drop"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "window.shop.shop_islands_modal"
L22_1 = L22_1(L23_1)
L23_1 = L0_1.class
L24_1 = L3_1
L23_1 = L23_1(L24_1)
L23_1.name = "IslandsScene"
L23_1.is_static_scene = true
L24_1 = L0_1.class
L24_1 = L24_1()

function L25_1(A0_2, A1_2)
  A0_2.value = A1_2
  A0_2.total = A1_2
end

L24_1._init = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = A0_2.value
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A0_2.total
  L5_2 = A1_2 * L5_2
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 - L4_2
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.value = L2_2
end

L24_1.accept = L25_1

function L25_1(A0_2)
  local L1_2
  L1_2 = "keys"
  return L1_2
end

L24_1.get_resource_name = L25_1
L25_1 = L13_1.find_enemy
L23_1.find_enemy = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L23_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L2_2.name = "ui/islands/islands_scene.layout"
  L2_2.fullscreen = true
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/common/scene_back_close.layout"
  L5_2 = {}
  L5_2.container = "_Main"
  L5_2.layout = "ui/islands/scene_island_keys_panel.layout"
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

L23_1._init = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "scenes.scene_popup"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.extend
  L2_2 = A0_2
  L3_2 = L23_1
  L1_2(L2_2, L3_2)
end

L23_1.setup_scene_popup = L25_1

function L25_1(A0_2)
  local L1_2
  L1_2 = L12_1
  return L1_2()
end

L23_1.create_map = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L23_1.baseclass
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
  L2_2 = L4_1.setup_mouse_handling
  L3_2 = A0_2.gui
  L4_2 = A0_2.map
  L2_2(L3_2, L4_2)
  A0_2.time = 0
  A0_2.time_to_finish = nil
  L3_2 = A0_2
  L2_2 = A0_2.get_mine_finish_time
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_resources
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_ui
  L2_2(L3_2)
  L2_2 = ui_event_sound
  L3_2 = "tap_arena"
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_present_data
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.configure_history_notification
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_shop_button
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_notification
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_chests_block
  L2_2(L3_2)
  L2_2 = L11_1
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/common/notification_popup.layout"
  L6_2 = ""
  L7_2 = A0_2.gui
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L4_2 = {}
  L4_2.resizable = true
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.chests_popup = L2_2
end

L23_1.present = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L16_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.islands
  L2_2 = L16_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_collect_time
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2 - L2_2
    A0_2.time_to_finish = L4_2
  end
end

L23_1.get_mine_finish_time = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if A1_2 then
    L2_2 = A1_2.looted_mine
    if L2_2 then
      L2_2 = require
      L3_2 = "window.islands.reward_modal"
      L2_2 = L2_2(L3_2)
      L3_2 = L2_2
      L4_2 = A1_2.looted_mine
      L5_2 = A1_2.drop
      L6_2 = A1_2.chest
      L7_2 = A1_2.chest_drop
      L8_2 = A1_2.loot
      L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
      L5_2 = L3_2
      L4_2 = L3_2.show
      L4_2(L5_2)
  end
  else
    L3_2 = A0_2
    L2_2 = A0_2.restore_state
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L23_1.process_present_data = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L16_1.instance
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "find_enemy"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.islands
  L4_2 = L3_2
  L3_2 = L3_2.has_active_mine
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = L16_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.check_server_update
  L5_2 = L5_2(L6_2)
  if L5_2 and not L3_2 then
    L2_2.stateSelected = false
  else
    L2_2.stateSelected = true
  end
  if L3_2 then
    A0_2._has_old_enemy = true
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["islands.attack.timer"]
    L8_2 = L1_1.timediff_tostring
    L9_2 = L4_2
    L8_2 = L8_2(L9_2)
    L6_2.time = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L2_2.caption = L5_2
  else
    A0_2._has_old_enemy = false
    L5_2 = L1_2.model
    L5_2 = L5_2.islands
    L6_2 = L5_2
    L5_2 = L5_2.get_level_def
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2.select_mine_cost
    L6_2 = L15_1.configure_purchase_button
    L7_2 = L2_2
    L8_2 = L5_2
    L9_2 = L18_1.currency
    L9_2 = L9_2.gold
    L10_2 = TRSTR
    L10_2 = L10_2["islands.find"]
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
end

L23_1.configure_find_btn = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L16_1.instance
  L3_2 = L2_2.islands
  L4_2 = L3_2
  L3_2 = L3_2.is_revenge_started
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.root_thread
    L4_2 = L3_2
    L3_2 = L3_2.AddThread
    
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = L0_1.pause
      L1_3 = 0.1
      L0_3(L1_3)
      L0_3 = require
      L1_3 = "ui.scene_manager"
      L0_3 = L0_3(L1_3)
      L2_3 = L0_3
      L1_3 = L0_3.present
      L3_3 = "IslandsRevengeScene"
      L1_3(L2_3, L3_3)
    end
    
    L3_2(L4_2, L5_2)
  end
end

L23_1.restore_state = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L6_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_gold_label_button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.gold_label = L1_2
  L1_2 = L5_1.configure_gold_label
  L2_2 = A0_2.gold_label
  L1_2(L2_2)
  L1_2 = L6_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_relic_label_button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.relic_coins_label = L1_2
  L1_2 = L6_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_elixir_label_button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.elixir_label = L1_2
  L1_2 = L6_1
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "add_attackpoints_label_button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.attackpoints_label = L1_2
  L1_2 = L5_1.configure_attackpoints_label
  L2_2 = A0_2.attackpoints_label
  L1_2(L2_2)
end

L23_1.setup_resources = L25_1

function L25_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L0_2 = L16_1.instance
  L1_2 = L0_2
  L0_2 = L0_2.get_user_profile_data
  L2_2 = "view_islands_history"
  L0_2 = L0_2(L1_2, L2_2)
  L1_2 = ipairs
  L2_2 = L16_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.islands_history
  L3_2 = L2_2
  L2_2 = L2_2.get_defend_events
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    if L0_2 then
      if not L0_2 then
        goto lbl_25
      end
      L6_2 = L5_2.at
      if not (L0_2 < L6_2) then
        goto lbl_25
      end
    end
    L6_2 = true
    do return L6_2 end
    ::lbl_25::
  end
  L1_2 = false
  return L1_2
end

L23_1.get_need_history_notification = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L23_1.get_need_history_notification
  L1_2 = L1_2()
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "red_dot"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = L1_2
end

L23_1.configure_history_notification = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L23_1.baseclass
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
    L2_2 = A0_2._has_old_enemy
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.configure_find_btn
      L2_2(L3_2)
    end
    L3_2 = A0_2
    L2_2 = A0_2.update_notification
    L2_2(L3_2)
  end
  L2_2 = A0_2.time_to_finish
  if L2_2 then
    L2_2 = A0_2.time_to_finish
    L2_2 = L2_2 - A1_2
    A0_2.time_to_finish = L2_2
    L2_2 = A0_2.time_to_finish
    if L2_2 < 0 then
      L2_2 = A0_2.map
      L3_2 = L2_2
      L2_2 = L2_2.update_notification
      L2_2(L3_2)
      L3_2 = A0_2
      L2_2 = A0_2.get_mine_finish_time
      L2_2(L3_2)
    end
  end
end

L23_1.update = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L23_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.configure_find_btn
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.configure_history_notification
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_shop_button
  L2_2(L3_2)
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.process_events
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L23_1.process_events = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_chests_block
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.configure_find_btn
  L1_2(L2_2)
  L1_2 = A0_2.attackpoints_label
  if L1_2 then
    L1_2 = A0_2.attackpoints_label
    L2_2 = L1_2
    L1_2 = L1_2.update_value
    L1_2(L2_2)
  end
end

L23_1.update_ui = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.update_map
  L1_2(L2_2)
end

L23_1.update_map = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "shop"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "notification"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.is_shop_updated
  L2_2 = L2_2(L3_2)
  L1_2.visible = L2_2
end

L23_1.update_notification = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.gold_label
  if L1_2 then
    L1_2 = A0_2.gold_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.relic_coins_label
  if L1_2 then
    L1_2 = A0_2.relic_coins_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.elixir_label
  if L1_2 then
    L1_2 = A0_2.elixir_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.attackpoints_label
  if L1_2 then
    L1_2 = A0_2.attackpoints_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.keys_label
  if L1_2 then
    L1_2 = A0_2.keys_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = L23_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L23_1.discard = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = require
    L1_3 = "window.islands.history_modal"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L1_3 = L1_3()
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.configure_history_notification
    L2_3(L3_3)
  end
  
  L1_2(L2_2, L3_2)
end

L23_1.on_history_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_add_gold_MouseButtonClick
  L1_2(L2_2)
end

L23_1.on_add_gold_label_button_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.add_gold
  L2_2 = A0_2.gold_label
  L1_2(L2_2)
end

L23_1.on_add_gold_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_add_relic_MouseButtonClick
  L1_2(L2_2)
end

L23_1.on_add_relic_label_button_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L20_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L23_1.on_add_relic_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_add_elixir_MouseButtonClick
  L1_2(L2_2)
end

L23_1.on_add_elixir_label_button_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2
  L1_2 = L5_1.add_elixir
  L1_2()
end

L23_1.on_add_elixir_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L23_1.on_close_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L23_1.on_back_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2
  L1_2 = L5_1.add_attackpoints
  L1_2()
end

L23_1.on_add_attackpoints_button_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = TRSTR
  L2_2 = L2_2["islands.rules"]
  L1_2.title = L2_2
  L2_2 = TRSTR
  L2_2 = L2_2["info.islands_rules_descr_mining"]
  L1_2.text = L2_2
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["info.islands_rules_descr_mining"]
  L4_2 = TRSTR
  L4_2 = L4_2["info.islands_rules_descr_attack"]
  L5_2 = TRSTR
  L5_2 = L5_2["info.islands_rules_descr_revenge"]
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L1_2.rules_info_text = L2_2
  L2_2 = L14_1
  L3_2 = "ui/rules/islands_window.layout"
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L23_1.on_rules_MouseButtonClick = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L23_1.baseclass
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

L23_1.on_screen_resize = L25_1

function L25_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1
  L1_2 = L1_2()
  A0_2.mine_attack_modal = L1_2
  L1_2 = A0_2.mine_attack_modal
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L23_1.on_enemy_found = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = require
    L1_3 = "window.islands.build_mine_modal"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L1_3 = L1_3()
    L3_3 = L1_3
    L2_3 = L1_3.show
    L4_3 = A1_2
    L2_3(L3_3, L4_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.update_map
    L2_3(L3_3)
  end
  
  L2_2(L3_2, L4_2)
end

L23_1.on_build_mine_clicked = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L16_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.islands
  L4_2 = L3_2[A1_2]
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2 = L5_2(L6_2)
  L7_2 = L4_2
  L6_2 = L4_2.can_be_collected
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.collect_mine
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
    return
  end
  L6_2 = require
  L7_2 = "window.islands.mines_modal"
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L9_2 = L7_2
  L8_2 = L7_2.show
  L8_2(L9_2)
end

L23_1.on_mine_clicked = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = require
    L1_3 = "window.islands.islands_tower_modal"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L1_3 = L1_3()
    L3_3 = L1_3
    L2_3 = L1_3.show
    L4_3 = place_id
    L2_3(L3_3, L4_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = L1_3.island_unlocked
    if L2_3 then
      L2_3 = A0_2.map
      L3_3 = L2_3
      L2_3 = L2_3.animate_island_unlock
      L4_3 = L1_3.island_unlocked
      L4_3 = L4_3.id
      L2_3(L3_3, L4_3)
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.update_map
    L2_3(L3_3)
  end
  
  L1_2(L2_2, L3_2)
end

L23_1.on_tower_clicked = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L16_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.check_server_update
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2._has_old_enemy
    if not L2_2 then
      L2_2 = A0_2.chests_popup
      L3_2 = L2_2
      L2_2 = L2_2.show_on_widget
      L4_2 = A1_2
      L5_2 = TRSTR
      L5_2 = L5_2["server_is_update.popup"]
      L2_2(L3_2, L4_2, L5_2)
      return
    end
  end
  L2_2 = A0_2._has_old_enemy
  if L2_2 then
    L2_2 = A0_2.mine_attack_modal
    if L2_2 then
      L2_2 = A0_2.mine_attack_modal
      L3_2 = L2_2
      L2_2 = L2_2.show
      L2_2(L3_2)
    else
      L2_2 = L13_1
      L2_2 = L2_2()
      L3_2 = L2_2
      L2_2 = L2_2.show
      L2_2(L3_2)
    end
    return
  end
  L2_2 = L13_1.on_find_enemy_MouseButtonClick
  L3_2 = A0_2
  L2_2(L3_2)
end

L23_1.on_find_enemy_MouseButtonClick = L25_1

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = require
  L3_2 = "battle.islands_headless_battle"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.start
  L4_2(L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.process
  L4_2(L5_2)
  L4_2 = L16_1.instance
  L5_2 = L8_1.show
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["guild_expedition.finishing"]
  L6_2.text = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.islands
  L7_2 = L6_2
  L6_2 = L6_2.process_battle_result
  L8_2 = L3_2.model
  L9_2 = A1_2.battle_at
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = nil
  L8_2 = L3_2.revenge
  if L8_2 then
    L8_2 = L19_1.set_islands_revenge_battle_result
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L7_2 = L8_2
  else
    L8_2 = L19_1.set_islands_battle_result
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L7_2 = L8_2
  end
  L9_2 = L4_2
  L8_2 = L4_2.execute_drop
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L5_2
  L9_2 = L5_2.close
  L9_2(L10_2)
  L10_2 = L3_2
  L9_2 = L3_2.stat_result
  L11_2 = L7_2
  L9_2(L10_2, L11_2)
  L10_2 = A0_2
  L9_2 = A0_2.on_complete_battle
  L11_2 = L3_2
  L12_2 = L6_2
  L13_2 = L8_2
  L14_2 = L7_2
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L10_2 = A0_2.top_modal
  L11_2 = L10_2
  L10_2 = L10_2.on_show_modal
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
  L11_2 = A0_2
  L10_2 = A0_2.process_present_data
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
end

L23_1.play_auto_battle = L25_1

function L25_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = L16_1.instance
  L6_2 = A2_2.log
  if not A3_2 then
    L7_2 = L9_1.show
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2.ERROR
    L8_2.title = L9_2
    L9_2 = L5_2.guild
    L9_2 = L9_2.format_error_message
    L10_2 = state
    L11_2 = "guild_expedition.failed_finish"
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.text = L9_2
    L7_2(L8_2)
    L8_2 = A0_2
    L7_2 = A0_2.pop_delayed
    L7_2(L8_2)
    return
  else
    L8_2 = A1_2
    L7_2 = A1_2.stat_rewards
    L9_2 = A4_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = {}
  L7_2.log = L6_2
  L8_2 = {}
  L7_2.result = L8_2
  L8_2 = L7_2.result
  L9_2 = L6_2.result
  L8_2.code = L9_2
  L8_2 = L7_2.result
  L9_2 = A1_2.model
  L10_2 = L9_2
  L9_2 = L9_2.get_stars
  L9_2 = L9_2(L10_2)
  L8_2.stars = L9_2
  L9_2 = L5_2
  L8_2 = L5_2.get_me
  L8_2 = L8_2(L9_2)
  L9_2 = L5_2.islands
  L10_2 = L9_2
  L9_2 = L9_2.get_current_user
  L9_2 = L9_2(L10_2)
  L10_2 = L0_1.copy
  L11_2 = L8_2
  L10_2 = L10_2(L11_2)
  L11_2 = L0_1.copy
  L12_2 = L9_2
  L11_2 = L11_2(L12_2)
  L7_2.player_data = L10_2
  L12_2 = L7_2.player_data
  L13_2 = L6_2.heroes
  L12_2.units = L13_2
  L7_2.opponent_data = L11_2
  L12_2 = L7_2.opponent_data
  L13_2 = L6_2.enemies
  L12_2.units = L13_2
  L12_2 = A2_2.looted_mine
  L7_2.looted_mine = L12_2
  L12_2 = A4_2.loot
  L7_2.loot = L12_2
  L7_2.drop = A3_2
  L12_2 = A4_2.chest_drop
  L7_2.chest_drop = L12_2
  L12_2 = A4_2.chest
  L7_2.chest = L12_2
  L12_2 = require
  L13_2 = "window.islands.battle_end_modal"
  L12_2 = L12_2(L13_2)
  L13_2 = L12_2
  L14_2 = L7_2
  L13_2 = L13_2(L14_2)
  L15_2 = L13_2
  L14_2 = L13_2.show
  L14_2(L15_2)
  L15_2 = L13_2
  L14_2 = L13_2.wait_close
  L14_2(L15_2)
  return L7_2
end

L23_1.on_complete_battle = L25_1

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = L19_1.collect_mine
  L4_2 = {}
  L4_2.place_id = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.map
  L5_2 = L4_2
  L4_2 = L4_2.get_mine_drop_pos
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L16_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L16_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.islands
  L7_2 = L6_2
  L6_2 = L6_2.get_keys
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L16_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.execute_drop
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = {}
    L9_2 = "mine_production"
    L10_2 = L3_2.mine_level
    L8_2.k1 = L10_2
    L10_2 = L16_1.instance
    L10_2 = L10_2.model
    L10_2 = L10_2.islands
    L11_2 = L10_2
    L10_2 = L10_2.get_level
    L10_2 = L10_2(L11_2)
    L8_2.k3 = L10_2
    L8_2[1] = L9_2
    L9_2 = L15_1.stat_rewards
    L10_2 = L3_2.rewards
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = require
    L10_2 = "ui.scene_manager"
    L9_2 = L9_2(L10_2)
    L10_2 = L9_2.current_scene
    L11_2 = pairs
    L12_2 = L7_2._lockers
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L17_2 = L7_2
      L16_2 = L7_2.get_locker
      L18_2 = L14_2
      L16_2 = L16_2(L17_2, L18_2)
      L18_2 = L10_2
      L17_2 = L10_2.drop_resource
      L19_2 = {}
      L19_2.locker = L16_2
      L20_2 = {}
      L21_2 = L4_2.x
      L22_2 = L4_2.y
      L20_2[1] = L21_2
      L20_2[2] = L22_2
      L19_2.start_pos = L20_2
      L20_2 = L16_2._diff
      L19_2.count = L20_2
      L17_2(L18_2, L19_2)
      L18_2 = L7_2
      L17_2 = L7_2.remove_locker
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
    end
    L11_2 = L16_1.instance
    L11_2 = L11_2.model
    L11_2 = L11_2.islands
    L12_2 = L11_2
    L11_2 = L11_2.get_keys
    L13_2 = L5_2
    L11_2 = L11_2(L12_2, L13_2)
    L11_2 = L11_2 - L6_2
    L13_2 = A0_2
    L12_2 = A0_2.drop_keys
    L14_2 = {}
    L15_2 = L4_2.x
    L16_2 = L4_2.y
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L15_2 = L11_2
    L16_2 = L3_2.mine_level
    L12_2(L13_2, L14_2, L15_2, L16_2)
  else
    L8_2 = log
    L8_2 = L8_2.error
    L9_2 = "failed collect_mine"
    L8_2(L9_2)
  end
end

L23_1.collect_mine = L25_1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L16_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.islands
  L2_2 = L16_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L16_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.get_begin_of_local_day
  L6_2 = L1_2
  L5_2 = L1_2.get_chest_reset_time
  L5_2 = L5_2(L6_2)
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L3_2 = L3_2 + 86400
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "timer_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.timediff_tostring
  L6_2 = L3_2 - L2_2
  L5_2 = L5_2(L6_2)
  L6_2 = TRSTR
  L6_2 = L6_2["islands.chest.available_soon"]
  L7_2 = " #5cc6ff"
  L8_2 = L5_2
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2.caption = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2.textSize
  L7_2 = L7_2.width
  L8_2 = L6_2.textSize
  L8_2 = L8_2.width
  L7_2 = L7_2 + L8_2
  L7_2 = L7_2 + 10
  L8_2 = 1
  L9_2 = A0_2.size
  L9_2 = L9_2.width
  if L7_2 > L9_2 then
    L9_2 = A0_2.size
    L9_2 = L9_2.width
    L8_2 = L9_2 / L7_2
  end
  L9_2 = MyGUI
  L9_2 = L9_2.IntSize
  L10_2 = L6_2.textSize
  L10_2 = L10_2.width
  L10_2 = L10_2 * L8_2
  L11_2 = L6_2.size
  L11_2 = L11_2.height
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.size = L9_2
  L9_2 = L6_2.textSize
  L9_2 = L9_2.width
  L9_2 = L9_2 * L8_2
  L9_2 = L9_2 + 4
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = L9_2
  L12_2 = L4_2.position
  L12_2 = L12_2.top
  L10_2 = L10_2(L11_2, L12_2)
  L4_2.position = L10_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntSize
  L11_2 = A0_2.size
  L11_2 = L11_2.width
  L11_2 = L11_2 - L9_2
  L12_2 = 10 * L8_2
  L11_2 = L11_2 - L12_2
  L12_2 = L4_2.size
  L12_2 = L12_2.height
  L10_2 = L10_2(L11_2, L12_2)
  L4_2.size = L10_2
end

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2
  L1_2 = A0_2.keys_label
  if not L1_2 then
    L1_2 = L21_1
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    A0_2.keys_label = L1_2
  end
  L1_2 = A0_2.keys_label
  L2_2 = L1_2
  L1_2 = L1_2.update_value
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = {}
  A0_2.chests = L2_2
  L2_2 = {}
  L3_2 = L16_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.islands
  L4_2 = L16_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_level
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.get_chest_taken
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = pairs
  L8_2 = L17_1.islands_mine_chest
  L8_2 = L8_2.by_id_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = {}
    L13_2 = L11_2.chest_type_name
    L12_2.chest_type_name = L13_2
    L13_2 = L11_2.level
    L12_2.level = L13_2
    L13_2 = L11_2.key_cost
    L12_2.key_cost = L13_2
    L13_2 = L12_2.level
    if L5_2 >= L13_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L2_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    else
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L2_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
      break
    end
  end
  L7_2 = #L2_2
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "chest_progress_panel"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.findWidget
  L11_2 = "red_dot"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = false
  if L7_2 == 0 then
    L8_2.visible = false
  else
    L8_2.visible = true
    L11_2 = L8_2
    L10_2 = L8_2.findWidget
    L12_2 = "progress"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = 50
    L13_2 = L3_2
    L12_2 = L3_2.get_keys
    L14_2 = L4_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L11_2 * L7_2
    L14_2 = MyGUI
    L14_2 = L14_2.IntSize
    L15_2 = L13_2 + 36
    L16_2 = L8_2.size
    L16_2 = L16_2.height
    L14_2 = L14_2(L15_2, L16_2)
    L8_2.size = L14_2
    L14_2 = MyGUI
    L14_2 = L14_2.IntPoint
    L15_2 = L13_2 + 36
    L15_2 = L15_2 - 16
    L16_2 = 0
    L14_2 = L14_2(L15_2, L16_2)
    L9_2.position = L14_2
    L14_2 = MyGUI
    L14_2 = L14_2.IntSize
    L15_2 = L13_2
    L16_2 = 14
    L14_2 = L14_2(L15_2, L16_2)
    L10_2.size = L14_2
    L10_2.visible = true
    L15_2 = L8_2
    L14_2 = L8_2.findWidget
    L16_2 = "chests_container"
    L14_2 = L14_2(L15_2, L16_2)
    L16_2 = L14_2
    L15_2 = L14_2.destroyAllChilds
    L15_2(L16_2)
    L15_2 = ipairs
    L16_2 = L2_2
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = MyGUI
      L20_2 = L20_2.LayoutManager
      L20_2 = L20_2.getInstancePtr
      L20_2 = L20_2()
      L21_2 = L20_2
      L20_2 = L20_2.loadLayout
      L22_2 = "ui/islands/keys_chest.layout"
      L23_2 = ""
      L24_2 = L14_2
      L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
      L20_2 = L20_2[1]
      L21_2 = L11_2 * L18_2
      L21_2 = L21_2 - 5
      L22_2 = MyGUI
      L22_2 = L22_2.IntPoint
      L23_2 = L21_2
      L24_2 = 4
      L22_2 = L22_2(L23_2, L24_2)
      L20_2.position = L22_2
      L23_2 = L20_2
      L22_2 = L20_2.findWidget
      L24_2 = "chest"
      L22_2 = L22_2(L23_2, L24_2)
      L19_2.obj_w = L22_2
      L23_2 = L10_1
      L23_2 = L23_2()
      L25_2 = A0_2
      L24_2 = A0_2.get_chests_scale
      L24_2 = L24_2(L25_2)
      L26_2 = L23_2
      L25_2 = L23_2.load
      L27_2 = {}
      L28_2 = L19_2.chest_type_name
      L27_2.type = L28_2
      L27_2.widget = L22_2
      L27_2.shadow = true
      L28_2 = {}
      L29_2 = 11
      L30_2 = L22_2.height
      L30_2 = L30_2 / 2
      L30_2 = L30_2 + 1
      L28_2[1] = L29_2
      L28_2[2] = L30_2
      L27_2.pos = L28_2
      L27_2.scale = L24_2
      L25_2(L26_2, L27_2)
      L25_2 = A0_2.chests
      L26_2 = {}
      L26_2.layout = L20_2
      L26_2.anim = L23_2
      L26_2.idx = L18_2
      L27_2 = L19_2.key_cost
      L26_2.target_wins = L27_2
      L25_2[L18_2] = L26_2
      L26_2 = L20_2
      L25_2 = L20_2.findWidget
      L27_2 = "chest_progress_lbl"
      L25_2 = L25_2(L26_2, L27_2)
      L27_2 = L20_2
      L26_2 = L20_2.findWidget
      L28_2 = "tick"
      L26_2 = L26_2(L27_2, L28_2)
      L28_2 = L20_2
      L27_2 = L20_2.findWidget
      L29_2 = "delimiter"
      L27_2 = L27_2(L28_2, L29_2)
      L27_2.visible = true
      L25_2.visible = true
      L28_2 = L0_1.format
      L29_2 = {}
      L30_2 = TRSTR
      L30_2 = L30_2.icon_island_keys
      L29_2[1] = L30_2
      L28_2 = L28_2(L29_2)
      L29_2 = L19_2.key_cost
      L28_2 = L28_2 .. L29_2
      L25_2.caption = L28_2
      if L18_2 <= L6_2 then
        L29_2 = L23_2
        L28_2 = L23_2.play
        L30_2 = "disable"
        L28_2(L29_2, L30_2)
        L22_2.colour = "#969696"
        L26_2.visible = true
      else
        L28_2 = L19_2.level
        if L5_2 < L28_2 then
          L25_2.visible = false
          L27_2.visible = false
          L22_2.colour = "#969696"
          L29_2 = L23_2
          L28_2 = L23_2.play
          L30_2 = "disable"
          L28_2(L29_2, L30_2)
          L26_2.visible = false
          L29_2 = L20_2
          L28_2 = L20_2.createWidgetS
          L30_2 = MyGUI
          L30_2 = L30_2.WidgetStyle
          L30_2 = L30_2.Overlapped
          L31_2 = "TextBox"
          L32_2 = "nx_label_h3"
          L33_2 = MyGUI
          L33_2 = L33_2.IntCoord
          L34_2 = -12
          L35_2 = 14
          L36_2 = 44
          L37_2 = 20
          L33_2 = L33_2(L34_2, L35_2, L36_2, L37_2)
          L34_2 = MyGUI
          L34_2 = L34_2.Align
          L34_2 = L34_2()
          L35_2 = ""
          L28_2 = L28_2(L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2)
          L30_2 = L28_2
          L29_2 = L28_2.setProperty
          L31_2 = "InheritsPick"
          L32_2 = "true"
          L29_2(L30_2, L31_2, L32_2)
          L30_2 = L28_2
          L29_2 = L28_2.setProperty
          L31_2 = "FontName"
          L32_2 = "ng_main_10_ol"
          L29_2(L30_2, L31_2, L32_2)
          L30_2 = L28_2
          L29_2 = L28_2.setProperty
          L31_2 = "TextOutlineColour"
          L32_2 = "#000000"
          L29_2(L30_2, L31_2, L32_2)
          L29_2 = L0_1.format
          L30_2 = {}
          L31_2 = TRSTR
          L31_2 = L31_2["islands.chest.tower_require"]
          L32_2 = L19_2.level
          L30_2.level = L32_2
          L30_2[1] = L31_2
          L29_2 = L29_2(L30_2)
          L28_2.caption = L29_2
        else
          L28_2 = L19_2.key_cost
          if L12_2 >= L28_2 then
            L28_2 = L6_2 + 1
            if L18_2 == L28_2 then
              L29_2 = L23_2
              L28_2 = L23_2.play
              L30_2 = "chest_ready"
              L31_2 = true
              L28_2(L29_2, L30_2, L31_2)
            else
              L29_2 = L23_2
              L28_2 = L23_2.play
              L30_2 = "static"
              L28_2(L29_2, L30_2)
            end
            L26_2.visible = false
            L9_2.visible = true
          else
            L29_2 = L23_2
            L28_2 = L23_2.play
            L30_2 = "static"
            L28_2(L29_2, L30_2)
            L26_2.visible = false
          end
        end
      end
      L29_2 = L22_2
      L28_2 = L22_2.eventMouseButtonClick
      
      function L30_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3
        L1_3 = {}
        L2_3 = L2_2
        L1_3.rewards = L2_3
        L2_3 = L23_2
        L1_3.anim = L2_3
        L2_3 = L19_2
        L1_3.chest = L2_3
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.on_chest_click
        L4_3 = A0_3
        L5_3 = L1_3
        L2_3(L3_3, L4_3, L5_3)
      end
      
      L28_2(L29_2, L30_2)
    end
    L15_2 = L25_1
    L16_2 = L8_2
    L15_2(L16_2)
  end
end

L23_1.setup_chests_block = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = L16_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.islands
  L5_2 = L3_2
  L4_2 = L3_2.get_level
  L4_2 = L4_2(L5_2)
  L5_2 = L16_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.get_keys
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.get_chest_taken
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A2_2.rewards
  L9_2 = L7_2 + 1
  L8_2 = L8_2[L9_2]
  if L8_2 then
    L9_2 = L8_2.key_cost
    if L6_2 >= L9_2 then
      L9_2 = L8_2.level
      if L4_2 >= L9_2 then
        L9_2 = L19_1.open_mining_island_chest
        L10_2 = {}
        L9_2 = L9_2(L10_2)
        L10_2 = {}
        L11_2 = "mine_production"
        L12_2 = L8_2.chest_type_name
        L10_2.k1 = L12_2
        L12_2 = L16_1.instance
        L12_2 = L12_2.model
        L12_2 = L12_2.user
        L12_2 = L12_2.pvp_arena
        L12_2 = L12_2.league
        L10_2.k2 = L12_2
        L12_2 = L16_1.instance
        L12_2 = L12_2.model
        L12_2 = L12_2.islands
        L13_2 = L12_2
        L12_2 = L12_2.get_level
        L12_2 = L12_2(L13_2)
        L10_2.k3 = L12_2
        L12_2 = L8_2.key_cost
        L10_2.count = L12_2
        L10_2[1] = L11_2
        L11_2 = application
        L11_2 = L11_2.stat
        L12_2 = L11_2
        L11_2 = L11_2.send_event
        L13_2 = "chest_open"
        L14_2 = L10_2
        L11_2(L12_2, L13_2, L14_2)
        L11_2 = L16_1.instance
        L12_2 = L11_2
        L11_2 = L11_2.execute_drop
        L13_2 = L9_2
        L11_2 = L11_2(L12_2, L13_2)
        if L11_2 then
          L12_2 = nil
          L13_2 = L8_2.obj_w
          if L13_2 then
            L13_2 = {}
            L14_2 = L8_2.obj_w
            L14_2 = L14_2.absolutePosition
            L14_2 = L14_2.left
            L15_2 = L8_2.obj_w
            L15_2 = L15_2.object
            L15_2 = L15_2.Translate
            L15_2 = L15_2.x
            L14_2 = L14_2 + L15_2
            L15_2 = L8_2.obj_w
            L15_2 = L15_2.absolutePosition
            L15_2 = L15_2.top
            L16_2 = L8_2.obj_w
            L16_2 = L16_2.object
            L16_2 = L16_2.Translate
            L16_2 = L16_2.y
            L15_2 = L15_2 + L16_2
            L13_2[1] = L14_2
            L13_2[2] = L15_2
            L12_2 = L13_2
          else
            L13_2 = A2_2.anim
            L14_2 = L13_2
            L13_2 = L13_2.get_absolute_position
            L13_2 = L13_2(L14_2)
            L12_2 = L13_2
          end
          L13_2 = {}
          L14_2 = A2_2.anim
          L15_2 = L14_2
          L14_2 = L14_2.get_scale
          L14_2 = L14_2(L15_2)
          L13_2.scale = L14_2
          L13_2.chest_pos = L12_2
          L14_2 = L8_2.chest_type_name
          L13_2.type = L14_2
          L14_2 = L16_1.instance
          L14_2 = L14_2.model
          L14_2 = L14_2.user
          L14_2 = L14_2.pvp_arena
          L14_2 = L14_2.league
          L13_2.league = L14_2
          L15_2 = A0_2
          L14_2 = A0_2.start_thread
          
          function L16_2()
            local L0_3, L1_3, L2_3, L3_3, L4_3
            L0_3 = A0_2
            L1_3 = L0_3
            L0_3 = L0_3.animate_open
            L2_3 = L9_2.rewards
            L3_3 = L11_2
            L4_3 = L13_2
            L0_3(L1_3, L2_3, L3_3, L4_3)
          end
          
          L14_2(L15_2, L16_2)
          L14_2 = {}
          L15_2 = "mine_production"
          L14_2.k1 = "keys_collect"
          L16_2 = L8_2.chest_type_name
          L14_2.k2 = L16_2
          L16_2 = L16_1.instance
          L16_2 = L16_2.model
          L16_2 = L16_2.islands
          L17_2 = L16_2
          L16_2 = L16_2.get_level
          L16_2 = L16_2(L17_2)
          L14_2.k3 = L16_2
          L14_2[1] = L15_2
          L10_2 = L14_2
          L14_2 = L15_1.stat_rewards
          L15_2 = L9_2.rewards
          L16_2 = L10_2
          L14_2(L15_2, L16_2)
        end
    end
  end
  else
    L9_2 = nil
    L10_2 = A2_2.chest
    L10_2 = L10_2.level
    if L4_2 >= L10_2 then
      L10_2 = A2_2.chest
      L10_2 = L10_2.key_cost
      if L6_2 < L10_2 then
        L10_2 = "#efd955"
        L11_2 = TRSTR
        L12_2 = "chest."
        L13_2 = A2_2.chest
        L13_2 = L13_2.chest_type_name
        L14_2 = ".name"
        L12_2 = L12_2 .. L13_2 .. L14_2
        L11_2 = L11_2[L12_2]
        L12_2 = "#ffffff"
        L13_2 = "\n"
        L14_2 = L0_1.format
        L15_2 = {}
        L16_2 = TRSTR
        L16_2 = L16_2["islands.chest.popup_require"]
        L17_2 = A2_2.chest
        L17_2 = L17_2.key_cost
        L17_2 = L17_2 - L6_2
        L15_2.count = L17_2
        L15_2[1] = L16_2
        L14_2 = L14_2(L15_2)
        L15_2 = [[


]]
        L16_2 = TRSTR
        L16_2 = L16_2["islands.chest.popup_info"]
        L9_2 = L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
      else
        L10_2 = "#efd955"
        L11_2 = TRSTR
        L12_2 = "chest."
        L13_2 = A2_2.chest
        L13_2 = L13_2.chest_type_name
        L14_2 = ".name"
        L12_2 = L12_2 .. L13_2 .. L14_2
        L11_2 = L11_2[L12_2]
        L9_2 = L10_2 .. L11_2
      end
    else
      L10_2 = "#efd955"
      L11_2 = TRSTR
      L12_2 = "chest."
      L13_2 = A2_2.chest
      L13_2 = L13_2.chest_type_name
      L14_2 = ".name"
      L12_2 = L12_2 .. L13_2 .. L14_2
      L11_2 = L11_2[L12_2]
      L12_2 = "#ffffff"
      L13_2 = "\n"
      L14_2 = TRSTR
      L14_2 = L14_2["islands.chest.tower_popup_require"]
      L15_2 = " "
      L16_2 = L0_1.format
      L17_2 = {}
      L18_2 = TRSTR
      L18_2 = L18_2["islands.tower.header"]
      L19_2 = A2_2.chest
      L19_2 = L19_2.level
      L17_2.level = L19_2
      L17_2[1] = L18_2
      L16_2 = L16_2(L17_2)
      L9_2 = L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
    end
    L10_2 = A0_2.chests_popup
    L11_2 = L10_2
    L10_2 = L10_2.show_on_widget
    L12_2 = A1_2
    L13_2 = L9_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

L23_1.on_chest_click = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.chests_popup
  if L2_2 then
    L2_2 = TRSTR
    L2_2 = L2_2["islands.chest.available_popup"]
    L3_2 = A0_2.chests_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L23_1.on_chest_progress_panel_MouseButtonClick = L26_1

function L26_1(A0_2)
  local L1_2
  L1_2 = 0.17
  return L1_2
end

L23_1.get_chests_scale = L26_1

function L26_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = require
  L5_2 = "window.trophy_road.trophy_road_chest_opening_modal"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = A3_2
  L7_2 = {}
  L8_2 = A1_2
  L7_2[1] = L8_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.wait_close
  L6_2(L7_2)
end

L23_1.animate_open = L26_1

function L26_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = L16_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L16_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.islands
  L6_2 = L5_2
  L5_2 = L5_2.is_chest_available
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  if A2_2 <= 0 then
    return
  end
  L5_2 = {}
  L6_2 = "mine_production"
  L5_2.type = "keys"
  L5_2.count = A2_2
  L7_2 = L16_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.islands
  L8_2 = L7_2
  L7_2 = L7_2.get_keys
  L9_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.value = L7_2
  L5_2.k1 = A3_2
  L7_2 = L16_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.islands
  L8_2 = L7_2
  L7_2 = L7_2.get_level
  L7_2 = L7_2(L8_2)
  L5_2.k3 = L7_2
  L5_2[1] = L6_2
  L6_2 = application
  L6_2 = L6_2.stat
  L7_2 = L6_2
  L6_2 = L6_2.send_event
  L8_2 = "gain"
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L24_1
  L7_2 = A2_2
  L6_2 = L6_2(L7_2)
  L7_2 = require
  L8_2 = "ui.scene_manager"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2.current_scene
  L10_2 = L8_2
  L9_2 = L8_2.drop_resource
  L11_2 = {}
  L11_2.locker = L6_2
  L11_2.start_pos = A1_2
  L11_2.count = A2_2
  L9_2(L10_2, L11_2)
end

L23_1.drop_keys = L26_1

function L26_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L6_2 = A0_2
  L5_2 = A0_2.is_shop_available
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = A0_2.chests_popup
    L6_2 = L5_2
    L5_2 = L5_2.show_on_widget
    L7_2 = A1_2
    L8_2 = TRSTR
    L8_2 = L8_2["islands.mine_building.shop_tower_require"]
    L5_2(L6_2, L7_2, L8_2)
    return
  end
end

L23_1.on_shop_MouseButtonPressed = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_shop_available
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L22_1
    L2_2 = "islands"
    L1_2 = L1_2(L2_2)
    L3_2 = L1_2
    L2_2 = L1_2.show
    L2_2(L3_2)
  end
end

L23_1.on_shop_MouseButtonClick = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L16_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L16_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.shop_islands
  L4_2 = L2_2
  L3_2 = L2_2.need_refresh
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.is_shop_available
    L3_2 = L3_2(L4_2)
  end
  return L3_2
end

L23_1.is_shop_updated = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.islands
  L2_2 = L1_2
  L1_2 = L1_2.is_shop_available
  return L1_2(L2_2)
end

L23_1.is_shop_available = L26_1

function L26_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.is_shop_available
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "shop"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.caption
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "shop"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.changeWidgetSkin
  if L1_2 then
    L5_2 = "nx_common_green_button"
    if L5_2 then
      goto lbl_19
    end
  end
  L5_2 = "nx_common_gray_button"
  ::lbl_19::
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "shop"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = L2_2
end

L23_1.update_shop_button = L26_1
return L23_1

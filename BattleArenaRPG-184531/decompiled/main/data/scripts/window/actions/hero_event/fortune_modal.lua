local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.actions"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.animation"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.actions.hero_event.fortune_rewards_render"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.actions.hero_event.fortune_config"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.actions.hero_event.fortune_result_modal"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2._point_id = A1_2
  A0_2._battle_buff_type = "fortune"
  A0_2.layout = "ui/actions/hero_event/fortune_window.layout"
  L2_2 = {}
  A0_2._renders = L2_2
  L2_2 = {}
  A0_2._rewards = L2_2
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_animation
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L14_1.on_show_modal = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hero_event_enemy_map
  L3_2 = A0_2._point_id
  L3_2 = L2_2[L3_2]
  A0_2._point = L3_2
  L3_2 = A0_2._point
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  A0_2.point_data = L3_2
  L3_2 = A0_2.point_data
  L3_2 = L3_2.fortune
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.get_modifier
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if not L3_2 then
    L3_2 = 1
  end
  A0_2.modifier = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.update_button
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.load_fortune
  L3_2(L4_2)
end

L14_1.setup_window = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.hero_event_enemy_map
  L3_2 = A0_2._point_id
  L3_2 = L2_2[L3_2]
  A0_2._point = L3_2
  L3_2 = A0_2._point
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  A0_2.point_data = L3_2
end

L14_1.update_fortune_data = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "do_roll"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.instance
  L3_2 = L8_1.hero_event_settings
  L3_2 = L3_2.fortune_price
  L4_2 = L2_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_he_attack
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  if L3_2 > L4_2 then
    L5_2 = L7_1.colors
    L5_2 = L5_2.insufficient
    if L5_2 then
      goto lbl_21
    end
  end
  L5_2 = ""
  ::lbl_21::
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["hero_event.fortune_roll_price"]
  L9_2 = L5_2
  L10_2 = L3_2
  L11_2 = "#ffffff"
  L12_2 = TRSTR
  L12_2 = L12_2.icon_he_attack
  L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
  L7_2.price = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L1_2.caption = L6_2
  L6_2 = A0_2.point_data
  L6_2 = L6_2.is_available
  L1_2.stateSelected = L6_2
  L6_2 = A0_2.point_data
  L6_2 = L6_2.is_available
  L1_2.visible = L6_2
end

L14_1.update_button = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.hero_event
  L3_2 = L2_2
  L2_2 = L2_2.action_is_active
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L14_1.check_active = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A0_2.command_in_progress
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_fortune_data
  L2_2(L3_2)
  L2_2 = A0_2.point_data
  L2_2 = L2_2.is_available
  if L2_2 then
    L2_2 = A0_2.point_data
    L2_2 = L2_2.fortune
    if L2_2 then
      goto lbl_21
    end
  end
  do return end
  ::lbl_21::
  L2_2 = L3_1.instance
  L3_2 = L8_1.hero_event_settings
  L3_2 = L3_2.fortune_price
  L4_2 = L2_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_he_attack
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2, L7_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L3_2 > L4_2 then
    L5_2 = L6_1.add_he_attack
    L5_2()
    return
  end
  A0_2.command_in_progress = true
  L5_2 = A0_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "tap_zone"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.visible = false
    L0_3 = L2_1.hero_event_fortune_roll
    L1_3 = {}
    L2_3 = A0_2._point_id
    L1_3.point_id = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = os
    L1_3 = L1_3.timems
    L1_3 = L1_3()
    L2_3 = A0_2._fortune_object
    L2_3 = L2_3.controller
    L3_3 = L2_3
    L2_3 = L2_3.StartAnimation
    L4_3 = "start"
    L5_3 = 1
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = A0_2._fortune_object
    L2_3 = L2_3.controller
    L3_3 = L2_3
    L2_3 = L2_3.AddAnimation
    L4_3 = "run"
    L5_3 = 0
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = L9_1.show
    L3_3 = {}
    L4_3 = TRSTR
    L4_3 = L4_3["guild.applying_command"]
    L3_3.text = L4_3
    L2_3 = L2_3(L3_3)
    L3_3 = L2_3.root
    L3_3.visible = false
    L3_3 = L2_2
    L4_3 = L3_3
    L3_3 = L3_3.exec_drop_sync_command
    L5_3 = L0_3
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = L2_3
    L4_3 = L2_3.close
    L4_3(L5_3)
    L4_3 = nil
    if L3_3 then
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.send_stat_mechanics
      L7_3 = L0_3
      L5_3(L6_3, L7_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.update_fortune_data
      L5_3(L6_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.update_button
      L5_3(L6_3)
      A0_2._block_close = true
      A0_2.accepted = true
      A0_2.drop = L3_3
      L5_3 = os
      L5_3 = L5_3.timems
      L5_3 = L5_3()
      L5_3 = L5_3 - L1_3
      L5_3 = L5_3 * 0.001
      L6_3 = 2.333
      L7_3 = A0_2
      L8_3 = L7_3
      L7_3 = L7_3.update_fortune
      L7_3(L8_3)
      if L5_3 < L6_3 then
        L7_3 = L0_1.pause
        L8_3 = L6_3 - L5_3
        L7_3(L8_3)
      end
      L7_3 = A0_2._fortune_object
      L7_3 = L7_3.controller
      L8_3 = L7_3
      L7_3 = L7_3.StartAnimation
      L9_3 = "stop_"
      L10_3 = A0_2.fortune_win_idx
      L9_3 = L9_3 .. L10_3
      L10_3 = 1
      L7_3(L8_3, L9_3, L10_3)
      L7_3 = L0_1.pause
      L8_3 = 2.9
      L7_3(L8_3)
      L7_3 = L13_1
      L8_3 = A0_2._point_id
      L9_3 = L3_3
      L7_3 = L7_3(L8_3, L9_3)
      L4_3 = L7_3
      L8_3 = L4_3
      L7_3 = L4_3.show
      L7_3(L8_3)
      L7_3 = L0_1.pause
      L8_3 = 0.3
      L7_3(L8_3)
      L7_3 = A0_2
      L8_3 = L7_3
      L7_3 = L7_3.update_mimic
      L7_3(L8_3)
    else
      L5_3 = A0_2._fortune_object
      L5_3 = L5_3.controller
      L6_3 = L5_3
      L5_3 = L5_3.StartAnimation
      L7_3 = "idle_0"
      L8_3 = 0
      L5_3(L6_3, L7_3, L8_3)
    end
    A0_2._block_close = nil
    L5_3 = A0_2.root
    L6_3 = L5_3
    L5_3 = L5_3.findWidget
    L7_3 = "tap_zone"
    L5_3 = L5_3(L6_3, L7_3)
    L5_3.visible = true
    A0_2.command_in_progress = nil
    if L4_3 then
      L6_3 = L4_3
      L5_3 = L4_3.wait_close
      L5_3(L6_3)
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.close
      L5_3(L6_3)
    end
  end
  
  L5_2(L6_2, L7_2)
end

L14_1.on_do_roll_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  if A1_2 then
    L2_2 = A1_2.world_change
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.setup_window
      L2_2(L3_2)
    end
  end
end

L14_1.process_events = L15_1

function L15_1(A0_2, A1_2, A2_2)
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
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "target"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.show_popup = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.scene
  L1_2 = L1_2.map
  if L1_2 then
    L1_2 = A0_2.scene
    L1_2 = L1_2.map
    L2_2 = L1_2
    L1_2 = L1_2.reset_selected
    L1_2(L2_2)
  end
  L1_2 = ipairs
  L2_2 = A0_2._renders
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.render
    L7_2 = L6_2
    L6_2 = L6_2.discard
    L6_2(L7_2)
  end
  L1_2 = A0_2.drop
  if L1_2 then
    L1_2 = A0_2.drop
    L2_2 = L1_2
    L1_2 = L1_2.free
    L1_2(L2_2)
  end
  A0_2.command_in_progress = nil
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_close = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "mimic_scene"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L4_1.create_delayed_container
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.pos = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L5_2 = L1_2.width
  L5_2 = L5_2 * 0.5
  L6_2 = L1_2.height
  L6_2 = L6_2 * 0.5
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.Translate = L4_2
  L4_2 = L10_1.load_skeleton_animation
  L5_2 = {}
  L5_2.scale = 0.35
  L5_2.skelet = "/images/animations/hero_event/mimic.nxa"
  L5_2.shared = true
  L4_2 = L4_2(L5_2)
  L1_2.object = L2_2
  L6_2 = L2_2
  L5_2 = L2_2.AddObject
  L7_2 = L4_2.container
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = L4_2.controller
  L5_2(L6_2, L7_2)
  L5_2 = L4_2.controller
  L6_2 = L5_2
  L5_2 = L5_2.StartAnimation
  L7_2 = "idle"
  L8_2 = 0
  L5_2(L6_2, L7_2, L8_2)
  A0_2._mimic_object = L4_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "fortune_scene"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_1.create_delayed_container
  L7_2 = {}
  L8_2 = {}
  L9_2 = 0
  L10_2 = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.pos = L8_2
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L8_2 = Sandbox
  L8_2 = L8_2.Vector2f
  L9_2 = L5_2.width
  L9_2 = L9_2 * 0.5
  L10_2 = L5_2.height
  L10_2 = L10_2 * 0.5
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.Translate = L8_2
  L8_2 = L10_1.load_skeleton_animation
  L9_2 = {}
  L9_2.scale = 0.4
  L9_2.skelet = "/images/animations/hero_event/fortune_wheel.nxa"
  L9_2.shared = true
  L8_2 = L8_2(L9_2)
  L5_2.object = L6_2
  L10_2 = L6_2
  L9_2 = L6_2.AddObject
  L11_2 = L8_2.container
  L9_2(L10_2, L11_2)
  L9_2 = A0_2.thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  L11_2 = L8_2.controller
  L9_2(L10_2, L11_2)
  A0_2._fortune_object = L8_2
  A0_2._fortune_cont = L6_2
end

L14_1.load_animation = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._fortune_created
  if L1_2 then
    return
  end
  A0_2._fortune_created = true
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3
    L0_3 = nx
    L0_3 = L0_3.DelayedContainer
    if L0_3 then
      L0_3 = log
      L0_3 = L0_3.info
      L1_3 = "fortune_wheel load anim"
      L0_3(L1_3)
      L0_3 = L0_1.pause
      L1_3 = 0.1
      L0_3(L1_3)
      L0_3 = A0_2._fortune_cont
      L1_3 = L0_3
      L0_3 = L0_3.IsBusy
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L0_3 = log
        L0_3 = L0_3.info
        L1_3 = "fortune_wheel wait anim"
        L0_3(L1_3)
        L0_3 = coroutine
        L0_3 = L0_3.yield
        L0_3()
      end
    end
    L0_3 = 0
    L1_3 = ipairs
    L2_3 = A0_2.point_data
    L2_3 = L2_3.fortune
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = ""
      L7_3 = L11_1
      L8_3 = L5_3
      L9_3 = A0_2.modifier
      L7_3 = L7_3(L8_3, L9_3)
      L8_3 = ""
      L9_3 = ""
      L10_3 = L5_3.slot_type
      if L10_3 == "negative" then
        L8_3 = "icon6"
        L9_3 = "text6"
        L10_3 = A0_2._rewards
        L10_3[6] = L5_3
        L10_3 = L5_3.is_win
        if L10_3 then
          L10_3 = A0_2.point_data
          L10_3 = L10_3.is_completed
          if L10_3 then
            A0_2.fortune_win_slot = "idle_6"
            A0_2.fortune_win_idx = 6
          end
        end
      else
        L0_3 = L0_3 + 1
        if L0_3 == 1 then
          L8_3 = "icon"
          L9_3 = "text"
        else
          L10_3 = "icon"
          L11_3 = L0_3
          L8_3 = L10_3 .. L11_3
          L10_3 = "text"
          L11_3 = L0_3
          L9_3 = L10_3 .. L11_3
        end
        L10_3 = A0_2._rewards
        L10_3[L0_3] = L5_3
        L10_3 = L5_3.is_win
        if L10_3 then
          L10_3 = A0_2.point_data
          L10_3 = L10_3.is_completed
          if L10_3 then
            L10_3 = "idle_"
            L11_3 = L0_3
            L10_3 = L10_3 .. L11_3
            A0_2.fortune_win_slot = L10_3
            A0_2.fortune_win_idx = L0_3
          end
        end
      end
      L10_3 = table
      L10_3 = L10_3.insert
      L11_3 = A0_2._renders
      L12_3 = {}
      L12_3.render = L7_3
      L12_3.slot = L8_3
      L12_3.color = L6_3
      L10_3(L11_3, L12_3)
      L10_3 = L7_3._text
      if L10_3 then
        L10_3 = Sandbox
        L10_3 = L10_3.Container
        L10_3 = L10_3()
        L11_3 = L0_1.new
        L12_3 = {}
        L13_3 = Sandbox
        L13_3 = L13_3.Sprite
        L13_3 = L13_3()
        L14_3 = L7_3._text
        L14_3 = L14_3.image
        L12_3.Image = L14_3
        L12_3[1] = L13_3
        L11_3 = L11_3(L12_3)
        L13_3 = L10_3
        L12_3 = L10_3.AddObject
        L14_3 = L11_3
        L12_3(L13_3, L14_3)
        L13_3 = L10_3
        L12_3 = L10_3.GetTransformModificator
        L12_3 = L12_3(L13_3)
        L13_3 = L7_3._tetx_real_size
        L14_3 = Sandbox
        L14_3 = L14_3.Vector2f
        L15_3 = L13_3[1]
        L15_3 = L15_3 * 0.5
        L16_3 = 100
        L14_3 = L14_3(L15_3, L16_3)
        L12_3.Translate = L14_3
        L14_3 = A0_2._fortune_object
        L14_3 = L14_3.object
        L15_3 = L14_3
        L14_3 = L14_3.RemoveAttachement
        L16_3 = L9_3
        L14_3(L15_3, L16_3)
        L14_3 = A0_2._fortune_object
        L14_3 = L14_3.object
        L15_3 = L14_3
        L14_3 = L14_3.SetAttachement
        L16_3 = L9_3
        L17_3 = L10_3
        L14_3(L15_3, L16_3, L17_3)
      end
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.set_win_animation
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.setup_taps
    L1_3(L2_3)
    L1_3 = L0_1.pause
    L2_3 = 0.1
    L1_3(L2_3)
    L1_3 = ipairs
    L2_3 = A0_2._renders
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L5_3.render
      L7_3 = A0_2
      L8_3 = L7_3
      L7_3 = L7_3.attach_render
      L9_3 = L6_3
      L10_3 = L5_3.slot
      L7_3(L8_3, L9_3, L10_3)
      L8_3 = L6_3
      L7_3 = L6_3.start
      L9_3 = A0_2.thread
      L7_3(L8_3, L9_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L14_1.load_fortune = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.Sprite
  L6_2 = L6_2()
  L7_2 = A1_2._icon
  L7_2 = L7_2.image
  L5_2.Image = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.AddObject
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2._real_size
  L7_2 = Sandbox
  L7_2 = L7_2.Vector2f
  L8_2 = L6_2[1]
  L8_2 = L8_2 * 0.25
  L9_2 = L6_2[2]
  L9_2 = L9_2 * 0.25
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.Translate = L7_2
  L7_2 = A0_2._fortune_object
  L7_2 = L7_2.object
  L8_2 = L7_2
  L7_2 = L7_2.RemoveAttachement
  L9_2 = A2_2
  L7_2(L8_2, L9_2)
  L7_2 = A0_2._fortune_object
  L7_2 = L7_2.object
  L8_2 = L7_2
  L7_2 = L7_2.SetAttachement
  L9_2 = A2_2
  L10_2 = L3_2
  L7_2(L8_2, L9_2, L10_2)
end

L14_1.attach_render = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = TRSTR
  L4_2 = "hero_event.fortune_effect_"
  L5_2 = A2_2.slot_type
  L6_2 = ".text"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2
  L5_2 = "\n"
  L6_2 = A1_2
  A1_2 = L4_2 .. L5_2 .. L6_2
  L4_2 = A2_2.type
  if L4_2 == "relic" then
    L4_2 = A2_2.buff_id
    if L4_2 then
      L4_2 = L3_1.instance
      L5_2 = L4_2.model
      L5_2 = L5_2.hero_event_squad
      L7_2 = L5_2
      L6_2 = L5_2.get_squad_level
      L6_2 = L6_2(L7_2)
      L7_2 = L7_1.get_relic_name
      L8_2 = A2_2.relic_def
      L8_2 = L8_2.id
      L7_2 = L7_2(L8_2)
      L8_2 = L7_1.get_relic_descr
      L9_2 = A2_2.relic_def
      L9_2 = L9_2.id
      L10_2 = {}
      L10_2.level = L6_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = A1_2
      L10_2 = "\n"
      L11_2 = L7_2
      L12_2 = "\n"
      L13_2 = L8_2
      A1_2 = L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
  end
  else
    L4_2 = A2_2.type
    if L4_2 == "tag" then
      L4_2 = A2_2.buff_id
      if L4_2 then
        L4_2 = L8_1.hero_event_battle_tags
        L4_2 = L4_2.by_id
        L5_2 = A2_2.buff_def
        L5_2 = L5_2.id
        L4_2 = L4_2[L5_2]
        L5_2 = L0_1.format
        L6_2 = {}
        L7_2 = TRSTR
        L7_2 = L7_2["hero_event.tags_buff.descr"]
        L8_2 = L7_1.colors
        L8_2 = L8_2.attrib
        L9_2 = L7_1.get_tag_name
        L10_2 = A2_2.tag
        L9_2 = L9_2(L10_2)
        L10_2 = "#ffffff"
        L8_2 = L8_2 .. L9_2 .. L10_2
        L6_2.tag = L8_2
        L8_2 = L7_1.colors
        L8_2 = L8_2.attrib
        L9_2 = L4_2.add_hp
        L10_2 = "#ffffff"
        L8_2 = L8_2 .. L9_2 .. L10_2
        L6_2.hp_proc = L8_2
        L8_2 = L7_1.colors
        L8_2 = L8_2.attrib
        L9_2 = L4_2.add_dmg
        L10_2 = "#ffffff"
        L8_2 = L8_2 .. L9_2 .. L10_2
        L6_2.mp_proc = L8_2
        L6_2[1] = L7_2
        L5_2 = L5_2(L6_2)
        L6_2 = A1_2
        L7_2 = "\n"
        L8_2 = L5_2
        A1_2 = L6_2 .. L7_2 .. L8_2
    end
    else
      L4_2 = A2_2.type
      if L4_2 == "hire" then
        L4_2 = A2_2.mercenary
        if L4_2 then
          L4_2 = L7_1.get_hero_name
          L5_2 = A2_2.mercenary
          L4_2 = L4_2(L5_2)
          L5_2 = A1_2
          L6_2 = "\n"
          L7_2 = L4_2
          A1_2 = L5_2 .. L6_2 .. L7_2
        end
      end
    end
  end
  return A1_2
end

L14_1.add_type_description = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2._rewards
  L3_2 = L3_2[A2_2]
  if L3_2 then
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L7_2 = "hero_event.fortune_effect_"
    L8_2 = L3_2.slot_type
    L9_2 = "_"
    L10_2 = L3_2.type
    L11_2 = ".descr"
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
    L6_2 = L6_2[L7_2]
    L7_2 = L3_2.buff_def
    L7_2 = L7_2.arg
    L5_2.arg = L7_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L6_2 = A0_2
    L5_2 = A0_2.add_type_description
    L7_2 = L4_2
    L8_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.show_popup
    L7_2 = A1_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L14_1.on_reward_widget_click = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.on_reward_widget_click
  L4_2 = A1_2
  L5_2 = 1
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_slot_1_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.on_reward_widget_click
  L4_2 = A1_2
  L5_2 = 2
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_slot_2_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.on_reward_widget_click
  L4_2 = A1_2
  L5_2 = 3
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_slot_3_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.on_reward_widget_click
  L4_2 = A1_2
  L5_2 = 4
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_slot_4_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.on_reward_widget_click
  L4_2 = A1_2
  L5_2 = 5
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_slot_5_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.on_reward_widget_click
  L4_2 = A1_2
  L5_2 = 6
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_slot_6_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._fortune_object
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.StartAnimation
  L3_2 = A0_2.fortune_win_slot
  if not L3_2 then
    L3_2 = "idle_0"
  end
  L4_2 = 0
  L1_2(L2_2, L3_2, L4_2)
end

L14_1.set_win_animation = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "tap_zone"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L12_1.get_tap_zone_positions
  L3_2 = A0_2.fortune_win_idx
  if not L3_2 then
    L3_2 = 0
  end
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = 1
  L4_2 = 6
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = L1_2
    L7_2 = L1_2.findWidget
    L9_2 = "slot_"
    L10_2 = L6_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L2_2[L6_2]
    if L7_2 and L8_2 then
      L9_2 = MyGUI
      L9_2 = L9_2.IntPoint
      L10_2 = L8_2[1]
      L11_2 = L8_2[2]
      L9_2 = L9_2(L10_2, L11_2)
      L7_2.position = L9_2
    end
  end
end

L14_1.setup_taps = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._point
  L2_2 = L1_2
  L1_2 = L1_2.dump
  L1_2 = L1_2(L2_2)
  A0_2.point_data = L1_2
  L1_2 = A0_2.point_data
  L1_2 = L1_2.is_completed
  if not L1_2 then
    return
  end
  L1_2 = 0
  L2_2 = ipairs
  L3_2 = A0_2.point_data
  L3_2 = L3_2.fortune
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.slot_type
    if L7_2 == "negative" then
      L7_2 = L6_2.is_win
      if L7_2 then
        A0_2.fortune_win_slot = "idle_6"
        A0_2.fortune_win_idx = 6
      end
    else
      L1_2 = L1_2 + 1
      L7_2 = L6_2.is_win
      if L7_2 then
        L7_2 = "idle_"
        L8_2 = L1_2
        L7_2 = L7_2 .. L8_2
        A0_2.fortune_win_slot = L7_2
        A0_2.fortune_win_idx = L1_2
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.setup_taps
  L2_2(L3_2)
end

L14_1.update_fortune = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.fortune_win_slot
  if L1_2 then
    L1_2 = A0_2.fortune_win_idx
    if L1_2 == 6 then
      L1_2 = A0_2._mimic_object
      L1_2 = L1_2.controller
      L2_2 = L1_2
      L1_2 = L1_2.StartAnimation
      L3_2 = "joy"
      L4_2 = 1
      L1_2(L2_2, L3_2, L4_2)
      L1_2 = A0_2._mimic_object
      L1_2 = L1_2.controller
      L2_2 = L1_2
      L1_2 = L1_2.AddAnimation
      L3_2 = "idle"
      L4_2 = 0
      L1_2(L2_2, L3_2, L4_2)
    else
      L1_2 = A0_2._mimic_object
      L1_2 = L1_2.controller
      L2_2 = L1_2
      L1_2 = L1_2.StartAnimation
      L3_2 = "blue"
      L4_2 = 1
      L1_2(L2_2, L3_2, L4_2)
      L1_2 = A0_2._mimic_object
      L1_2 = L1_2.controller
      L2_2 = L1_2
      L1_2 = L1_2.AddAnimation
      L3_2 = "idle"
      L4_2 = 0
      L1_2(L2_2, L3_2, L4_2)
    end
  end
end

L14_1.update_mimic = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L3_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.hero_event_enemy_map
  L4_2 = L2_2.hero_event
  L5_2 = L4_2
  L4_2 = L4_2.get_league_info
  L4_2, L5_2 = L4_2(L5_2)
  L6_2 = {}
  L8_2 = L3_2
  L7_2 = L3_2.get_current_level
  L7_2 = L7_2(L8_2)
  L6_2.k1 = L7_2
  L6_2.mechanics = "hero_event"
  L7_2 = A0_2.point_data
  L7_2 = L7_2.type
  L6_2.k2 = L7_2
  L7_2 = A0_2.point_data
  L7_2 = L7_2.def
  L7_2 = L7_2.line
  L6_2.k3 = L7_2
  L6_2.k4 = L4_2
  L6_2.k5 = L5_2
  L7_2 = application
  L7_2 = L7_2.stat
  L8_2 = L7_2
  L7_2 = L7_2.spent
  L9_2 = {}
  L9_2.mechanics = L6_2
  L9_2.currency = "he_attack"
  L10_2 = L8_1.hero_event_settings
  L10_2 = L10_2.fortune_price
  L9_2.amount = L10_2
  L10_2 = L7_1.value_by_currency
  L11_2 = "he_attack"
  L10_2 = L10_2(L11_2)
  L9_2.value = L10_2
  L7_2(L8_2, L9_2)
  L7_2 = ipairs
  L8_2 = A0_2.point_data
  L8_2 = L8_2.fortune
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.is_win
    if L12_2 then
      A0_2._reward = L11_2
    end
  end
  L7_2 = A0_2._reward
  if L7_2 then
    L6_2.k4 = nil
    L6_2.k5 = nil
    L6_2.mechanics = "hero_event_fortune"
    L7_2 = A0_2._reward
    L7_2 = L7_2.slot_type
    if L7_2 == "positive" then
      L7_2 = 1
      if L7_2 then
        goto lbl_60
      end
    end
    L7_2 = -1
    ::lbl_60::
    L6_2.count = L7_2
    L7_2 = A0_2._reward
    L7_2 = L7_2.type
    L6_2.type = L7_2
    L7_2 = A0_2._reward
    L7_2 = L7_2.slot_type
    if L7_2 == "positive" then
      L7_2 = "win"
      if L7_2 then
        goto lbl_72
      end
    end
    L7_2 = "lose"
    ::lbl_72::
    L6_2.sub_type = L7_2
    L7_2 = A0_2._reward
    L7_2 = L7_2.buff_id
    if not L7_2 then
      L7_2 = A0_2._reward
      L7_2 = L7_2.tag
    end
    L6_2.item = L7_2
    L7_2 = application
    L7_2 = L7_2.stat
    L8_2 = L7_2
    L7_2 = L7_2.send_event
    L9_2 = "result"
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L7_2 = A1_2.add_he_coins
  if L7_2 then
    L7_2 = L7_1.stat_rewards
    L8_2 = {}
    L9_2 = A1_2.add_he_coins
    L8_2[1] = L9_2
    L9_2 = {}
    L9_2.mechanics = "hero_event"
    L7_2(L8_2, L9_2)
  end
end

L14_1.send_stat_mechanics = L15_1
return L14_1

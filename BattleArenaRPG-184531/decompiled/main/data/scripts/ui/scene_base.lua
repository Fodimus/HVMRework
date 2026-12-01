local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.actions.special_actions"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim_tap"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L9_1 = L9_1()
L9_1.name = nil

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = Sandbox
  L2_2 = L2_2.Container
  L2_2 = L2_2()
  A0_2.root_container = L2_2
  L2_2 = Sandbox
  L2_2 = L2_2.ThreadsMgr
  L2_2 = L2_2()
  A0_2.root_thread = L2_2
  L2_2 = A0_2.root_thread
  L2_2.DropEmpty = false
  L2_2 = {}
  A0_2._reset_on_discard = L2_2
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.top_modal
  if L2_2 then
    L2_2 = A0_2.top_modal
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.update_thread
  if L2_2 then
    L2_2 = L5_1.instance
    L2_2 = L2_2.advisor
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L9_1.update = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.advisor_on_modal_changed
  L1_2(L2_2)
end

L9_1.on_modals_changed = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.top_modal
  if L1_2 then
    L1_2 = L5_1.instance
    L1_2 = L1_2.advisor
    L2_2 = L1_2
    L1_2 = L1_2.on_modals_changed
    L3_2 = "modal"
    L4_2 = A0_2.top_modal
    L4_2 = L4_2.name
    L5_2 = A0_2.top_modal
    L1_2(L2_2, L3_2, L4_2, L5_2)
  else
    L1_2 = A0_2.lock_adviser
    if not L1_2 then
      L1_2 = L5_1.instance
      L1_2 = L1_2.advisor
      L2_2 = L1_2
      L1_2 = L1_2.on_modals_changed
      L3_2 = "scene"
      L4_2 = A0_2.name
      L5_2 = A0_2
      L1_2(L2_2, L3_2, L4_2, L5_2)
    end
  end
end

L9_1.advisor_on_modal_changed = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.top_modal
  if L2_2 then
    L2_2 = A0_2.top_modal
    while L2_2 do
      L4_2 = A0_2
      L3_2 = A0_2.move_modal_to_scene
      L5_2 = L2_2
      L6_2 = A1_2
      L3_2(L4_2, L5_2, L6_2)
      L2_2 = L2_2._prev_modal
    end
    L3_2 = L2_1
    L4_2 = L3_2
    L3_2 = L3_2.show_fade
    L3_2(L4_2)
    L3_2 = A0_2.top_modal
    A1_2.top_modal = L3_2
    A0_2.top_modal = nil
    L3_2 = A1_2.top_modal
    L4_2 = L3_2
    L3_2 = L3_2.show_modal
    L3_2(L4_2)
  end
end

L9_1.move_modals_to = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "[scene]"
  L5_2 = A0_2.name
  L6_2 = "move modal"
  L7_2 = A1_2.name
  L8_2 = "to scene"
  L9_2 = A2_2.name
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2 = A1_2.thread
  if L3_2 then
    L3_2 = log
    L3_2 = L3_2.debug
    L4_2 = "[scene]"
    L5_2 = A0_2.name
    L6_2 = "remove modal thread"
    L7_2 = A1_2.name
    L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = A0_2.root_thread
    L4_2 = L3_2
    L3_2 = L3_2.RemoveThread
    L5_2 = A1_2.thread
    L3_2(L4_2, L5_2)
    A1_2.scene = A2_2
    L3_2 = log
    L3_2 = L3_2.debug
    L4_2 = "[scene]"
    L5_2 = A2_2.name
    L6_2 = "add modal thread"
    L7_2 = A1_2.name
    L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = A2_2.root_thread
    L4_2 = L3_2
    L3_2 = L3_2.AddThread
    L5_2 = A1_2.thread
    L3_2(L4_2, L5_2)
  end
end

L9_1.move_modal_to_scene = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.top_modal
  L1_2 = not L1_2
  L1_2 = not L1_2
  L2_2 = A0_2.top_modal
  while L2_2 do
    L4_2 = A0_2
    L3_2 = A0_2.drop_modal
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L2_2 = L2_2._prev_modal
  end
  A0_2.top_modal = nil
  if L1_2 then
    L3_2 = L2_1
    L4_2 = L3_2
    L3_2 = L3_2.hide_fade
    L3_2(L4_2)
  end
end

L9_1.drop_modals = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[scene]"
  L4_2 = A0_2.name
  L5_2 = "drop modal"
  L6_2 = A1_2.name
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = A1_2
  L2_2 = A1_2.drop_modal
  L2_2(L3_2)
  L2_2 = A1_2.thread
  if L2_2 then
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = "[scene]"
    L4_2 = A0_2.name
    L5_2 = "remove modal thread"
    L6_2 = A1_2.name
    L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = A0_2.root_thread
    L3_2 = L2_2
    L2_2 = L2_2.RemoveThread
    L4_2 = A1_2.thread
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2._prev_modal
  if L2_2 then
    L2_2 = A1_2._prev_modal
    L3_2 = A1_2._next_modal
    L2_2._next_modal = L3_2
  end
  L2_2 = A1_2._next_modal
  if L2_2 then
    L2_2 = A1_2._next_modal
    L3_2 = A1_2._prev_modal
    L2_2._prev_modal = L3_2
  end
end

L9_1.drop_modal = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[scene]"
  L4_2 = A0_2.name
  L5_2 = "present"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.layout
  if L2_2 then
    L2_2 = assert
    L3_2 = L1_1.loadLayout
    L4_2 = A0_2.layout
    L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2)
    L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    A0_2.gui_subitems = L3_2
    A0_2.gui = L2_2
    L2_2 = L1_1.bindEvents
    L3_2 = A0_2.gui
    L4_2 = A0_2.__index
    L5_2 = A0_2
    L6_2 = nil
    L7_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  end
  L2_2 = application
  L2_2 = L2_2.scene
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2.root_container
  L2_2(L3_2, L4_2)
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2.root_thread
  L2_2(L3_2, L4_2)
  L2_2 = L0_1.create_update_thread
  L3_2 = A0_2._update_impl
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.update_thread = L2_2
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2.update_thread
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.top_modal
  if L2_2 then
    L2_2 = L2_1
    L3_2 = L2_2
    L2_2 = L2_2.show_fade
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.present_modal
    L4_2 = A0_2.top_modal
    L5_2 = A1_2
    L2_2(L3_2, L4_2, L5_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.on_modals_changed
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.create_hidden_icons
  L2_2(L3_2)
  L2_2 = L8_1
  L3_2 = L2_2
  L2_2 = L2_2.init
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
end

L9_1.present = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._in_update = true
  L3_2 = A0_2
  L2_2 = A0_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2._in_update = false
  L2_2 = false
  return L2_2
end

L9_1._update_impl = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "[scene]"
  L3_2 = A0_2.name
  L4_2 = "discard"
  L5_2 = A0_2._in_update
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2._in_update
  if L1_2 then
    L1_2 = application
    L1_2 = L1_2.stat
    L2_2 = L1_2
    L1_2 = L1_2.report_error
    L3_2 = "logic_error"
    L4_2 = "discard scene at update"
    L5_2 = application
    L5_2 = L5_2.parse_backtrace
    L6_2 = debug
    L6_2 = L6_2.traceback
    L7_2 = nil
    L8_2 = 2
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2)
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  end
  L1_2 = application
  L1_2 = L1_2.scene
  L2_2 = L1_2
  L1_2 = L1_2.RemoveObject
  L3_2 = A0_2.root_container
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root_container
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = A0_2.update_thread
  if L1_2 then
    L1_2 = A0_2.update_thread
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    L1_2 = A0_2.root_thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2.update_thread
    L1_2(L2_2, L3_2)
    A0_2.update_thread = nil
  end
  L1_2 = A0_2.npc_battle_dialog
  if L1_2 then
    L1_2 = A0_2.npc_battle_dialog
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.npc_battle_dialog = nil
  end
  L1_2 = pairs
  L2_2 = A0_2._reset_on_discard
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    A0_2[L4_2] = nil
  end
  L1_2 = A0_2._resources_popup
  if L1_2 then
    L1_2 = A0_2._resources_popup
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2._resources_popup = nil
  end
  L1_2 = A0_2._scene_widget
  if L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2._scene_widget
    L1_2(L2_2, L3_2)
    A0_2._scene_widget = nil
  end
  A0_2._scene_container = nil
  L1_2 = A0_2.gui
  if L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2.gui
    L1_2(L2_2, L3_2)
    A0_2.gui = nil
  end
  L1_2 = A0_2.top_modal
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.discard_modal
    L3_2 = A0_2.top_modal
    L1_2(L2_2, L3_2)
    L1_2 = L2_1
    L2_2 = L1_2
    L1_2 = L1_2.hide_fade
    L1_2(L2_2)
  end
  A0_2.need_pop_data = nil
  L1_2 = L8_1
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "[scene]"
  L3_2 = A0_2.name
  L4_2 = "clear root thread"
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.root_thread
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.RemoveThread
  L3_2 = A0_2.root_thread
  L1_2(L2_2, L3_2)
end

L9_1.discard = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "[scene]"
  L3_2 = A0_2.name
  L4_2 = "destroy"
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.root_thread
  if L1_2 then
    L1_2 = A0_2.root_thread
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2.root_thread = nil
    A0_2.update_thread = nil
  end
end

L9_1.destroy = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[scene]"
  L4_2 = A0_2.name
  L5_2 = "show modal"
  L6_2 = A1_2.name
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2.top_modal
  A1_2._prev_modal = L2_2
  L2_2 = A0_2.top_modal
  if not L2_2 then
    L2_2 = L2_1
    L3_2 = L2_2
    L2_2 = L2_2.show_fade
    L2_2(L3_2)
  else
    L2_2 = A0_2.top_modal
    L2_2._next_modal = A1_2
    L2_2 = A1_2.parent_visible
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.discard_modal
      L4_2 = A0_2.top_modal
      L2_2(L3_2, L4_2)
    end
  end
  A0_2.top_modal = A1_2
  A1_2.scene = A0_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "[scene]"
  L4_2 = A0_2.name
  L5_2 = "add modal thread"
  L6_2 = A1_2.name
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A1_2.thread
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.on_modals_changed
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.close_similar_modals
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = L2_1.scenes_stack
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.close_similar_modals
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L9_1.show_modal = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.top_modal
  L3_2 = getmetatable
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = nil
  while L2_2 do
    if L2_2 ~= A1_2 then
      L5_2 = L2_2.is_a
      L5_2 = L5_2[L3_2]
      if L5_2 then
        L6_2 = A0_2
        L5_2 = A0_2.drop_modal
        L7_2 = L2_2
        L5_2(L6_2, L7_2)
    end
    elseif not L4_2 then
      L4_2 = L2_2
    end
    L2_2 = L2_2._prev_modal
  end
  A0_2.top_modal = L4_2
end

L9_1.close_similar_modals = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.top_modal
  if L2_2 then
    L2_2 = A0_2.top_modal
    L3_2 = L2_2
    L2_2 = L2_2.on_visible_rect_changed
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L9_1.on_visible_rect_changed = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.top_modal
  if L2_2 then
    L2_2 = A0_2.top_modal
    L3_2 = L2_2
    L2_2 = L2_2.on_keyboard_focus_changed
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L9_1.on_keyboard_focus_changed = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.top_modal
  while L2_2 do
    L3_2 = L2_2._showed
    if L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.process_events
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    end
    L2_2 = L2_2._prev_modal
  end
end

L9_1.process_events = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2._showed
  if not L2_2 then
    return
  end
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[scene]"
  L4_2 = A0_2.name
  L5_2 = "discard modal"
  L6_2 = A1_2.name
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "[scene]"
  L4_2 = A0_2.name
  L5_2 = "remove modal thread"
  L6_2 = A1_2.name
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.RemoveThread
  L4_2 = A1_2.thread
  L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L2_2 = A1_2.hide_modal
  L2_2(L3_2)
  L2_2 = A1_2.parent_visible
  if L2_2 then
    L2_2 = A1_2._prev_modal
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.discard_modal
      L4_2 = A1_2._prev_modal
      L2_2(L3_2, L4_2)
    end
  end
end

L9_1.discard_modal = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2._showed
  if not L3_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "[scene]"
    L5_2 = A0_2.name
    L6_2 = "present modal"
    L7_2 = A1_2.name
    L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = A1_2.parent_visible
    if L3_2 then
      L3_2 = A1_2._prev_modal
      if L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.present_modal
        L5_2 = A1_2._prev_modal
        L6_2 = A2_2
        L3_2(L4_2, L5_2, L6_2)
      end
    end
    L3_2 = log
    L3_2 = L3_2.debug
    L4_2 = "[scene]"
    L5_2 = A0_2.name
    L6_2 = "add modal thread"
    L7_2 = A1_2.name
    L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = A0_2.root_thread
    L4_2 = L3_2
    L3_2 = L3_2.AddThread
    L5_2 = A1_2.thread
    L3_2(L4_2, L5_2)
  end
  L4_2 = A1_2
  L3_2 = A1_2.show_modal
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L9_1.present_modal = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[scene]"
  L4_2 = A0_2.name
  L5_2 = "pop modal"
  L6_2 = A1_2.name
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A1_2._prev_modal
  if L2_2 then
    L2_2 = A1_2._prev_modal
    L3_2 = A1_2._next_modal
    L2_2._next_modal = L3_2
  end
  L2_2 = A1_2._next_modal
  if L2_2 then
    L2_2 = A1_2._next_modal
    L3_2 = A1_2._prev_modal
    L2_2._prev_modal = L3_2
  end
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "[scene]"
  L4_2 = A0_2.name
  L5_2 = "remove modal thread"
  L6_2 = A1_2.name
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.RemoveThread
  L4_2 = A1_2.thread
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.top_modal
  if A1_2 == L2_2 then
    L2_2 = A1_2._prev_modal
    A0_2.top_modal = L2_2
  end
  L2_2 = A0_2.top_modal
  if not L2_2 then
    L2_2 = L2_1
    L3_2 = L2_2
    L2_2 = L2_2.hide_fade
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.present_modal
    L4_2 = A0_2.top_modal
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.on_modals_changed
  L2_2(L3_2)
end

L9_1.pop_modal = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.top_modal
  if L1_2 then
    L1_2 = A0_2.top_modal
    L2_2 = L1_2
    L1_2 = L1_2.on_show_modal
    L1_2(L2_2)
  end
end

L9_1.on_app_activated = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.top_modal
  if L1_2 then
    L1_2 = A0_2.top_modal
    L2_2 = L1_2
    L1_2 = L1_2.on_app_deactivated
    L1_2(L2_2)
  end
end

L9_1.on_app_deactivated = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L2_1
  L4_2 = L3_2
  L3_2 = L3_2.present
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_scene = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = L2_1.current_scene
  L3_2 = L3_2 == A0_2
  L2_2(L3_2)
  L2_2 = L2_1
  L3_2 = L2_2
  L2_2 = L2_2.pop_current
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L9_1.pop = L10_1

function L10_1(A0_2, A1_2)
end

L9_1.on_mouse_down = L10_1

function L10_1(A0_2, A1_2)
end

L9_1.on_mouse_up = L10_1

function L10_1(A0_2, A1_2)
end

L9_1.on_mouse_move = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.layout
  if L1_2 then
    L1_2 = A0_2.gui
    if L1_2 then
      L1_2 = L1_1.updateLayoutSize
      L2_2 = A0_2.layout
      L3_2 = A0_2.gui
      L1_2(L2_2, L3_2)
    end
  end
  L1_2 = A0_2.top_modal
  if L1_2 then
    L1_2 = A0_2.top_modal
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L1_2(L2_2)
  end
  L1_2 = L5_1.instance
  L1_2 = L1_2.advisor
  if L1_2 then
    L1_2 = L5_1.instance
    L1_2 = L1_2.advisor
    L2_2 = L1_2
    L1_2 = L1_2.reinit
    L1_2(L2_2)
    L1_2 = L5_1.instance
    L1_2 = L1_2.advisor
    L2_2 = L1_2
    L1_2 = L1_2.handle_screen_resize
    L1_2(L2_2)
    L1_2 = L5_1.instance
    L1_2 = L1_2.advisor
    L2_2 = L1_2
    L1_2 = L1_2.recreate_last
    L1_2(L2_2)
  end
  L1_2 = A0_2.npc_battle_dialog
  if L1_2 then
    L1_2 = A0_2.npc_battle_dialog
    L2_2 = L1_2
    L1_2 = L1_2.resize
    L1_2(L2_2)
  end
end

L9_1.on_screen_resize = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.try_close_current
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = L4_1.is_active
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = A0_2.top_modal
  if L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.InputManager
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.getTopModalWidget
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = A0_2.top_modal
      L2_2 = L2_2.root
      if L2_2 == L1_2 then
        L2_2 = A0_2.top_modal
        L3_2 = L2_2
        L2_2 = L2_2.on_back_pressed
        L2_2 = L2_2(L3_2)
        if L2_2 then
          L2_2 = true
          return L2_2
        end
      end
    end
    L2_2 = true
    return L2_2
  end
  L1_2 = false
  return L1_2
end

L9_1.on_back_pressed = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = GHL
  L3_2 = L3_2.Key
  L3_2 = L3_2.KEY_BACK
  if A1_2 == L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.on_back_pressed
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = true
      return L3_2
    end
    L3_2 = L2_1
    L4_2 = L3_2
    L3_2 = L3_2.get_next
    L3_2 = L3_2(L4_2)
    if L3_2 ~= "nil" then
      L3_2 = A0_2.close_scene_to_main
      if L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.close_scene_to_main
        L3_2(L4_2)
      else
        L4_2 = A0_2
        L3_2 = A0_2.pop
        L3_2(L4_2)
      end
      L3_2 = true
      return L3_2
    end
  end
  L3_2 = false
  return L3_2
end

L9_1.on_key_down = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._scene_container
  if L1_2 then
    L1_2 = A0_2._scene_container
    return L1_2
  end
  L1_2 = MyGUI
  L1_2 = L1_2.Gui
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.createWidget
  L3_2 = "SceneObjectWidget"
  L4_2 = "ng_common_object"
  L5_2 = MyGUI
  L5_2 = L5_2.IntCoord
  L6_2 = 0
  L7_2 = 0
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.width
  L9_2 = application
  L9_2 = L9_2.size
  L9_2 = L9_2.height
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = MyGUI
  L6_2 = L6_2.Align
  L7_2 = "Stretch"
  L6_2 = L6_2(L7_2)
  L7_2 = "Effects"
  L8_2 = "effects_scene"
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2._scene_widget = L1_2
  L1_2 = A0_2._scene_widget
  L1_2.needMouse = false
  L1_2 = A0_2._scene_container
  if not L1_2 then
    L1_2 = Sandbox
    L1_2 = L1_2.ContainerBlend
    L1_2 = L1_2()
  end
  A0_2._scene_container = L1_2
  L2_2 = A0_2._scene_widget
  L2_2.object = L1_2
  return L1_2
end

L9_1.get_effects_scene = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = MyGUI
  L1_2 = L1_2.Gui
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.createWidget
  L3_2 = "SceneObjectWidget"
  L4_2 = "ng_common_object"
  L5_2 = MyGUI
  L5_2 = L5_2.IntCoord
  L6_2 = 0
  L7_2 = 0
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.width
  L9_2 = application
  L9_2 = L9_2.size
  L9_2 = L9_2.height
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = MyGUI
  L6_2 = L6_2.Align
  L7_2 = "Stretch"
  L6_2 = L6_2(L7_2)
  L7_2 = "AnimEffects"
  L8_2 = "anim_tap"
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2._scenew_tap = L1_2
  L1_2 = A0_2._scenew_tap
  L1_2.needMouse = false
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  L2_2 = A0_2._scenew_tap
  L2_2.object = L1_2
  return L1_2
end

L9_1.create_tap_layer = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._scenew_tap
  if L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2._scenew_tap
    L1_2(L2_2, L3_2)
    A0_2._scenew_tap = nil
  end
end

L9_1.destroy_tap_layer = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._scene_widget
  if L1_2 then
    L1_2 = A0_2._scene_widget
    L2_2 = L1_2
    L1_2 = L1_2.upLayerItem
    L1_2(L2_2)
  end
end

L9_1.up_effect_scene = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = "Effects"
  return L1_2
end

L9_1.get_effect_layer = L10_1

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

L9_1.transition_effect = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.left
  L3_2 = A1_2.right
  if L2_2 > L3_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.top
  L3_2 = A1_2.bottom
  if L2_2 > L3_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.right
  L3_2 = A1_2.left
  if L2_2 < L3_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.bottom
  L3_2 = A1_2.top
  if L2_2 < L3_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = true
  return L2_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.locker
  if L2_2 then
    L2_2 = A1_2.locker
    L3_2 = L2_2
    L2_2 = L2_2.get_resource_name
    L2_2 = L2_2(L3_2)
    A1_2.resource = L2_2
  else
    L2_2 = A1_2.resource
    if not L2_2 then
      return
    end
  end
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[resource]"
  L4_2 = "SceneBase:drop_resource"
  L5_2 = A1_2.resource
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A1_2.resource
  L3_2 = "_label"
  L2_2 = L2_2 .. L3_2
  L2_2 = A0_2[L2_2]
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.drop_items
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  else
    L3_2 = A0_2._resources_popup
    if not L3_2 then
      L3_2 = require
      L4_2 = "ui.resource_popups"
      L3_2 = L3_2(L4_2)
      L3_2 = L3_2.create
      L4_2 = A0_2
      L3_2 = L3_2(L4_2)
      A0_2._resources_popup = L3_2
    end
    L3_2 = A0_2._resources_popup
    L4_2 = L3_2
    L3_2 = L3_2.drop_resource
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L9_1.drop_resource = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._resources_popup
  if not L2_2 then
    L2_2 = require
    L3_2 = "ui.resource_popups"
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2.create
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    A0_2._resources_popup = L2_2
  end
  L2_2 = A0_2._resources_popup
  L3_2 = L2_2
  L2_2 = L2_2.animate_spent
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_spent_resource = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if A1_2 then
    L2_2 = A1_2.drop_rewards
    if L2_2 then
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = "[resource]"
      L4_2 = "SceneBase: drop_rewards"
      L2_2(L3_2, L4_2)
      L2_2 = L6_1.drop_items
      L3_2 = A1_2.drop_rewards
      L4_2 = A0_2
      L2_2(L3_2, L4_2)
    end
    L2_2 = A1_2.drop_resources
    if L2_2 then
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = "[resource]"
      L4_2 = "SceneBase: drop_resources"
      L2_2(L3_2, L4_2)
      L2_2 = ipairs
      L3_2 = A1_2.drop_resources
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L8_2 = A0_2
        L7_2 = A0_2.drop_resource
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
      end
    end
  end
end

L9_1.drop_resources = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = nil
  L3_2 = type
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L3_2 == "function" then
    L3_2 = Sandbox
    L3_2 = L3_2.LuaThread
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  else
    L2_2 = A1_2
  end
  L4_2 = L2_2
  L3_2 = L2_2.Update
  L5_2 = 0
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.root_thread
    L4_2 = L3_2
    L3_2 = L3_2.AddThread
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L9_1.start_thread = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = {}
  L3_2.data = A1_2
  L3_2.config = A2_2
  A0_2.need_pop_data = L3_2
end

L9_1.pop_delayed = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L3_1.pop_to_top
  L2_2 = L2_2()
  L3_2 = L4_1.pop_to_top
  L3_2 = L3_2()
end

L9_1.on_modal_showed = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.gui
  if L1_2 then
    L1_2 = pairs
    L2_2 = L7_1
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = "drop_target_"
      L7_2 = L4_2
      L6_2 = L6_2 .. L7_2
      L7_2 = A0_2.gui
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      L9_2 = L5_2
      L8_2 = L5_2.get
      L8_2 = L8_2(L9_2)
      if L7_2 then
        L9_2 = L8_2.active
        if L9_2 then
          L10_2 = L5_2
          L9_2 = L5_2.create_gui_btn
          L11_2 = L7_2
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
end

L9_1.create_hidden_icons = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = A0_2.name
  L3_2 = "show preload interface"
  L1_2(L2_2, L3_2)
  L1_2 = battle
  L1_2 = L1_2.BusyIndicator
  if not L1_2 then
    return
  end
  L1_2 = L0_1.new
  L2_2 = {}
  L3_2 = battle
  L3_2 = L3_2.BusyIndicator
  L3_2 = L3_2()
  L4_2 = images
  L4_2 = L4_2.busy
  L4_2 = L4_2.indicator
  L2_2.img = L4_2
  L2_2.r1 = 50
  L2_2.r2 = 70
  L2_2.period = 0.1
  L4_2 = {}
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L5_2 = L5_2 / 2
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.height
  L6_2 = L6_2 / 2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2.pos = L4_2
  L2_2.scale = 1
  L2_2.clr = "#6DBCE5"
  L2_2.appear_time = 0.5
  L2_2[1] = L3_2
  L1_2 = L1_2(L2_2)
  A0_2._busy_indicator = L1_2
  L1_2 = A0_2._busy_indicator
  L1_2.Order = 1000
  L2_2 = A0_2
  L1_2 = A0_2.get_effects_scene
  L1_2 = L1_2(L2_2)
  L1_2.Color = "#969696"
  L3_2 = L1_2
  L2_2 = L1_2.AddObject
  L4_2 = A0_2._busy_indicator
  L2_2(L3_2, L4_2)
end

L9_1.show_preload_interface = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = A0_2.name
  L3_2 = "hide preload interface"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._busy_indicator
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_effects_scene
    L1_2 = L1_2(L2_2)
    L1_2.Color = "#ffffff"
    L1_2 = A0_2._busy_indicator
    L2_2 = L1_2
    L1_2 = L1_2.RemoveFromScene
    L1_2(L2_2)
    A0_2._busy_indicator = nil
  end
end

L9_1.hide_preload_interface = L11_1
return L9_1

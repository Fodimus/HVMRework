local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()
L3_1 = 2
L4_1 = 0.6
L2_1.current_scene = nil
L5_1 = {}
L2_1.scenes_stack = L5_1
L5_1 = {}
L2_1.registry = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.fade_counter = 0
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.SetMouseContext
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L1_2 = Sandbox
  L1_2 = L1_2.ColorModificator
  L1_2 = L1_2()
  A0_2._fade_color = L1_2
  L1_2 = MyGUI
  L1_2 = L1_2.LayerManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.getByName
  L3_2 = "Back"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._fade_color
  L1_2.color = L2_2
  L1_2 = MyGUI
  L1_2 = L1_2.LayerManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.getByName
  L3_2 = "Overlapped"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._fade_color
  L1_2.color = L2_2
  L1_2 = application
  L1_2 = L1_2.scene
  L2_2 = L1_2
  L1_2 = L1_2.SetColorModificator
  L3_2 = A0_2._fade_color
  L1_2(L2_2, L3_2)
  A0_2._fade_value = 0
  L1_2 = A0_2._fade_color
  L1_2.Color = "#ffffff"
  A0_2._offline = false
  A0_2._offline_status = false
  A0_2._offline_timer = 0
  L1_2 = MyGUI
  L1_2 = L1_2.Gui
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.createWidget
  L3_2 = "Widget"
  L4_2 = "PanelEmpty"
  L5_2 = MyGUI
  L5_2 = L5_2.IntCoord
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.rect
  L6_2 = L6_2.x
  L7_2 = application
  L7_2 = L7_2.size
  L7_2 = L7_2.rect
  L7_2 = L7_2.y
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.rect
  L8_2 = L8_2.w
  L9_2 = application
  L9_2 = L9_2.size
  L9_2 = L9_2.rect
  L9_2 = L9_2.h
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = MyGUI
  L6_2 = L6_2.Align
  L6_2 = L6_2.parse
  L7_2 = "Stretch"
  L6_2 = L6_2(L7_2)
  L7_2 = "BlockModals"
  L8_2 = "_root_block_modals"
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2._block_modals = L1_2
  L1_2 = A0_2._block_modals
  L1_2.needMouse = true
  L1_2 = A0_2._block_modals
  L1_2.visible = false
  L1_2 = A0_2._block_modals
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonPressed
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = log
    L0_3 = L0_3.info
    L1_3 = "block mouse button pressed"
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._block_modals
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonReleased
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = log
    L0_3 = L0_3.info
    L1_3 = "block mouse button released"
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    while true do
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3 = L0_3()
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.update
      L3_3 = L0_3
      L1_3(L2_3, L3_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L2_1.init = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.fade_counter
  L1_2 = L1_2 + 1
  A0_2.fade_counter = L1_2
  L1_2 = A0_2._block_modals
  L1_2.visible = true
end

L2_1.show_fade = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.fade_counter
  L1_2 = L1_2 - 1
  A0_2.fade_counter = L1_2
  L1_2 = A0_2.fade_counter
  if L1_2 <= 0 then
    L1_2 = A0_2.fade_counter
    if L1_2 < 0 then
    end
    A0_2.fade_counter = 0
  end
end

L2_1.hide_fade = L5_1

function L5_1(A0_2)
  local L1_2
end

L2_1.on_scene_changed = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.registry
  L3_2 = assert
  L4_2 = A1_2.name
  L3_2 = L3_2(L4_2)
  L2_2[L3_2] = A1_2
end

L2_1.register_scene = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.registry
  L2_2 = L2_2[A1_2]
  return L2_2
end

L2_1.get_scene = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = false
  L5_2 = A1_2
  L4_2 = A1_2.transition_effect
  L6_2 = A0_2.current_scene
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.on_pre_change
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
  end
  L4_2 = A0_2.current_scene
  if L4_2 then
    L4_2 = A0_2.current_scene
    L5_2 = L4_2
    L4_2 = L4_2.discard
    L4_2(L5_2)
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = A0_2.scenes_stack
    L6_2 = A0_2.current_scene
    L4_2(L5_2, L6_2)
  end
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = "[sm]"
  L6_2 = "push_scene gc->"
  L4_2(L5_2, L6_2)
  L4_2 = collectgarbage
  L5_2 = "collect"
  L4_2(L5_2)
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = "[sm]"
  L6_2 = "push_scene <-gc"
  L4_2(L5_2, L6_2)
  A0_2.current_scene = A1_2
  L4_2 = A0_2.current_scene
  L5_2 = L4_2
  L4_2 = L4_2.present
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.current_scene
  L5_2 = L4_2
  L4_2 = L4_2.drop_resources
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.on_scene_changed
  L4_2(L5_2)
  if L3_2 then
    L4_2 = MyGUI
    L4_2 = L4_2.InputManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.getMousePosition
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.current_scene
    L6_2 = L5_2
    L5_2 = L5_2.on_post_change
    L7_2 = {}
    L8_2 = L4_2.left
    L9_2 = L4_2.top
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L5_2(L6_2, L7_2)
  end
  L4_2 = A1_2.one_on_stack
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.remove_dublicated_scenes
    L6_2 = A1_2.name
    L4_2(L5_2, L6_2)
  end
end

L2_1.push_scene = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = assert
  L4_2 = A0_2.current_scene
  L3_2(L4_2)
  L3_2 = assert
  L4_2 = A0_2.scenes_stack
  L4_2 = #L4_2
  L4_2 = 0 < L4_2
  L3_2(L4_2)
  L3_2 = A0_2.current_scene
  L4_2 = L3_2
  L3_2 = L3_2.discard
  L3_2(L4_2)
  L3_2 = A0_2.current_scene
  L4_2 = L3_2
  L3_2 = L3_2.destroy
  L3_2(L4_2)
  A0_2.current_scene = nil
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "[sm]"
  L5_2 = "pop_current gc->"
  L3_2(L4_2, L5_2)
  L3_2 = collectgarbage
  L4_2 = "collect"
  L3_2(L4_2)
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "[sm]"
  L5_2 = "pop_current <-gc"
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.scenes_stack
  L4_2 = A0_2.scenes_stack
  L4_2 = #L4_2
  L3_2 = L3_2[L4_2]
  L4_2 = table
  L4_2 = L4_2.remove
  L5_2 = A0_2.scenes_stack
  L6_2 = A0_2.scenes_stack
  L6_2 = #L6_2
  L4_2(L5_2, L6_2)
  A0_2.current_scene = L3_2
  if A2_2 then
    L4_2 = A2_2.drop_modals
    if L4_2 then
      L4_2 = A0_2.current_scene
      L5_2 = L4_2
      L4_2 = L4_2.drop_modals
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2.current_scene
  L5_2 = L4_2
  L4_2 = L4_2.present
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.current_scene
  L5_2 = L4_2
  L4_2 = L4_2.drop_resources
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.on_scene_changed
  L4_2(L5_2)
  L4_2 = A0_2.current_scene
  return L4_2
end

L2_1.pop_current = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = assert
  L2_2 = A0_2.scenes_stack
  L2_2 = #L2_2
  L2_2 = 0 < L2_2
  L1_2(L2_2)
  L1_2 = A0_2.scenes_stack
  L2_2 = A0_2.scenes_stack
  L2_2 = #L2_2
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.move_modals_to
  L4_2 = A0_2.current_scene
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroy
  L2_2(L3_2)
  L2_2 = table
  L2_2 = L2_2.remove
  L3_2 = A0_2.scenes_stack
  L4_2 = A0_2.scenes_stack
  L4_2 = #L4_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.on_scene_changed
  L2_2(L3_2)
end

L2_1.absorb_prev_scene = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.scenes_stack
  L1_2 = #L1_2
  if 0 < L1_2 then
    L1_2 = A0_2.scenes_stack
    L2_2 = A0_2.scenes_stack
    L2_2 = #L2_2
    L1_2 = L1_2[L2_2]
    L1_2 = L1_2.name
    return L1_2
  end
  L1_2 = "nil"
  return L1_2
end

L2_1.get_next = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.current_scene
  if L3_2 then
    L3_2 = A0_2.current_scene
    L3_2 = L3_2.name
    if L3_2 ~= A1_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L3_2 = A0_2.current_scene
  L3_2 = L3_2.clear_stack_on_pop_to
  L4_2 = nil
  L5_2 = A0_2.scenes_stack
  L5_2 = #L5_2
  L6_2 = 1
  L7_2 = -1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A0_2.scenes_stack
    L9_2 = L9_2[L8_2]
    L10_2 = L9_2.name
    if L10_2 == A1_2 then
      L4_2 = L8_2
      break
    end
    if not L3_2 then
      L3_2 = L9_2.clear_stack_on_pop_to
    end
  end
  if not L3_2 then
    while true do
      L5_2 = A0_2.current_scene
      if not L5_2 then
        break
      end
      L5_2 = A0_2.current_scene
      L5_2 = L5_2.name
      if L5_2 == A1_2 then
        break
      end
      L5_2 = A0_2.current_scene
      L6_2 = L5_2
      L5_2 = L5_2.drop_modals
      L5_2(L6_2)
      L6_2 = A0_2
      L5_2 = A0_2.pop_current
      L7_2 = A2_2 or L7_2
      if A2_2 then
        L7_2 = A2_2.data
      end
      L8_2 = A2_2
      L5_2(L6_2, L7_2, L8_2)
    end
    return
  end
  L5_2 = assert
  L6_2 = L4_2
  L7_2 = "scene not found on stack: "
  L8_2 = tostring
  L9_2 = A1_2
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2 .. L8_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.current_scene
  L6_2 = L5_2
  L5_2 = L5_2.drop_modals
  L5_2(L6_2)
  while true do
    L5_2 = A0_2.scenes_stack
    L5_2 = #L5_2
    if not (L4_2 < L5_2) then
      break
    end
    L5_2 = table
    L5_2 = L5_2.remove
    L6_2 = A0_2.scenes_stack
    L5_2 = L5_2(L6_2)
    L7_2 = L5_2
    L6_2 = L5_2.drop_modals
    L6_2(L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.destroy
    L6_2(L7_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.pop_current
  L7_2 = A2_2 or L7_2
  if A2_2 then
    L7_2 = A2_2.data
  end
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
end

L2_1.pop_to = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.current_scene
  if L1_2 then
    L1_2 = A0_2.current_scene
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    L1_2 = A0_2.current_scene
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
  end
  L1_2 = {}
  A0_2.scenes_stack = L1_2
  A0_2.current_scene = nil
end

L2_1.pop_all = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.scenes_stack
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.scenes_stack
    L6_2 = L6_2[L5_2]
    L6_2 = L6_2.name
    if L6_2 ~= A1_2 then
      L6_2 = table
      L6_2 = L6_2.remove
      L7_2 = A0_2.scenes_stack
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L6_2
      L6_2 = L6_2.destroy
      L6_2(L7_2)
    else
      break
    end
  end
end

L2_1.remove_transit_scenes = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.scenes_stack
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.scenes_stack
    L6_2 = L6_2[L5_2]
    L6_2 = L6_2.name
    if L6_2 == A1_2 then
      L6_2 = table
      L6_2 = L6_2.remove
      L7_2 = A0_2.scenes_stack
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L6_2
      L6_2 = L6_2.destroy
      L6_2(L7_2)
    else
      break
    end
  end
end

L2_1.remove_dublicated_scenes = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = assert
  L4_2 = A0_2.registry
  L4_2 = L4_2[A1_2]
  L5_2 = "unknown scene "
  L6_2 = A1_2
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L5_2 = ctx
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.push_scene
  L7_2 = L4_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  return L4_2
end

L2_1.present = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = application
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.present
    L2_3 = A1_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
end

L2_1.present_delayed = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.current_scene
  if L2_2 then
    L2_2 = A0_2.current_scene
    L3_2 = L2_2
    L2_2 = L2_2.on_mouse_down
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L2_1.on_mouse_down = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.current_scene
  if L2_2 then
    L2_2 = A0_2.current_scene
    L3_2 = L2_2
    L2_2 = L2_2.on_mouse_up
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L2_1.on_mouse_up = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.current_scene
  if L2_2 then
    L2_2 = A0_2.current_scene
    L3_2 = L2_2
    L2_2 = L2_2.on_mouse_move
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L2_1.on_mouse_move = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.current_scene
  if L1_2 then
    L1_2 = A0_2.current_scene
    L2_2 = L1_2
    L1_2 = L1_2.on_app_deactivated
    L1_2(L2_2)
  end
end

L2_1.on_app_deactivated = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.current_scene
  if L1_2 then
    L1_2 = A0_2.current_scene
    L2_2 = L1_2
    L1_2 = L1_2.on_app_activated
    L1_2(L2_2)
  end
end

L2_1.on_app_activated = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = GHL
  L4_2 = L4_2.MouseButton
  L4_2 = L4_2.MOUSE_BUTTON_LEFT
  if A1_2 == L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.on_mouse_down
    L6_2 = Sandbox
    L6_2 = L6_2.Vector2f
    L7_2 = A2_2
    L8_2 = A3_2
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = true
    return L4_2
  end
  L4_2 = true
  return L4_2
end

L2_1.onDown = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = GHL
  L4_2 = L4_2.MouseButton
  L4_2 = L4_2.MOUSE_BUTTON_LEFT
  if A1_2 == L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.on_mouse_up
    L6_2 = Sandbox
    L6_2 = L6_2.Vector2f
    L7_2 = A2_2
    L8_2 = A3_2
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = true
    return L4_2
  end
  L4_2 = true
  return L4_2
end

L2_1.onUp = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = GHL
  L4_2 = L4_2.MouseButton
  L4_2 = L4_2.MOUSE_BUTTON_LEFT
  if A1_2 == L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.on_mouse_move
    L6_2 = Sandbox
    L6_2 = L6_2.Vector2f
    L7_2 = A2_2
    L8_2 = A3_2
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = true
    return L4_2
  end
  L4_2 = true
  return L4_2
end

L2_1.onMove = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.current_scene
  if L2_2 then
    L2_2 = A0_2.current_scene
    L3_2 = L2_2
    L2_2 = L2_2.on_visible_rect_changed
    L4_2 = {}
    L5_2 = A1_2.x
    L6_2 = A1_2.y
    L7_2 = A1_2.w
    L8_2 = A1_2.h
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L4_2[3] = L7_2
    L4_2[4] = L8_2
    L2_2(L3_2, L4_2)
  end
end

L2_1.onVisibleRectChanged = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.current_scene
  if L2_2 then
    L2_2 = A0_2.current_scene
    L3_2 = L2_2
    L2_2 = L2_2.on_keyboard_focus_changed
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L2_1.onKeyboardFocusChanged = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.current_scene
  if L1_2 then
    L1_2 = A0_2.current_scene
    L1_2 = L1_2.on_full_screen_state_changed
    if L1_2 then
      L1_2 = A0_2.current_scene
      L2_2 = L1_2
      L1_2 = L1_2.on_full_screen_state_changed
      L1_2(L2_2)
    end
  end
end

L2_1.onFullScreenChanged = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.current_scene
  if L1_2 then
    L1_2 = A0_2.current_scene
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L1_2(L2_2)
  end
end

L2_1.onResize = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.current_scene
  if L3_2 then
    L3_2 = A0_2.current_scene
    L4_2 = L3_2
    L3_2 = L3_2.on_key_down
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if L3_2 then
      L3_2 = true
      return L3_2
    end
  end
  L3_2 = GHL
  L3_2 = L3_2.Key
  L3_2 = L3_2.KEY_BACK
  if A1_2 == L3_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = false
  return L3_2
end

L2_1.on_key_down = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.fade_counter
  if 0 < L2_2 then
    L2_2 = A0_2._fade_value
    if L2_2 < 1 then
      L2_2 = A0_2._fade_value
      L3_2 = L3_1
      L3_2 = A1_2 * L3_2
      L2_2 = L2_2 + L3_2
      A0_2._fade_value = L2_2
      L2_2 = A0_2._fade_value
      if 1 < L2_2 then
        A0_2._fade_value = 1
      end
      L2_2 = L4_1
      L3_2 = A0_2._fade_value
      L2_2 = L2_2 * L3_2
      L2_2 = 1 - L2_2
      L3_2 = A0_2._fade_color
      L4_2 = Sandbox
      L4_2 = L4_2.Color
      L5_2 = L2_2
      L6_2 = L2_2
      L7_2 = L2_2
      L8_2 = 1
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      L3_2.Color = L4_2
    end
  else
    L2_2 = A0_2._fade_value
    if 0 < L2_2 then
      L2_2 = A0_2._fade_value
      L3_2 = L3_1
      L3_2 = A1_2 * L3_2
      L2_2 = L2_2 - L3_2
      A0_2._fade_value = L2_2
      L2_2 = A0_2._fade_value
      if L2_2 < 0 then
        A0_2._fade_value = 0
      end
      L2_2 = L4_1
      L3_2 = A0_2._fade_value
      L2_2 = L2_2 * L3_2
      L2_2 = 1 - L2_2
      L3_2 = A0_2._fade_color
      L4_2 = Sandbox
      L4_2 = L4_2.Color
      L5_2 = L2_2
      L6_2 = L2_2
      L7_2 = L2_2
      L8_2 = 1
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      L3_2.Color = L4_2
    end
    L2_2 = A0_2._block_modals
    L2_2.visible = false
  end
end

L2_1.process_fade = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.process_fade
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._offline_timer
  L2_2 = L2_2 + A1_2
  A0_2._offline_timer = L2_2
  L2_2 = A0_2._offline_timer
  if 0.5 < L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2._process_offline
    L2_2(L3_2)
    L2_2 = A0_2._offline_timer
    L2_2 = L2_2 - 0.5
    A0_2._offline_timer = L2_2
    L2_2 = A0_2._offline
    if L2_2 then
      L2_2 = A0_2._offline_widget
      L3_2 = A0_2._offline_widget
      L3_2 = L3_2.visible
      L3_2 = not L3_2
      L2_2.visible = L3_2
    end
  end
  L2_2 = A0_2.current_scene
  if L2_2 then
    L3_2 = L2_2.need_pop_data
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.pop_current
      L5_2 = L2_2.need_pop_data
      L5_2 = L5_2.data
      L6_2 = L2_2.need_pop_data
      L6_2 = L6_2.config
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L2_1.update = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2._offline_status = A1_2
  L3_2 = A0_2
  L2_2 = A0_2._process_offline
  L2_2(L3_2)
end

L2_1.set_offline = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = require
  L2_2 = "client.context"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._offline_status
  if not L2_2 then
    L2_2 = L1_2.instance
    L2_2 = L2_2.smartfox
    L3_2 = L2_2
    L2_2 = L2_2.is_connected
    L2_2 = L2_2(L3_2)
    L2_2 = not L2_2
  end
  L3_2 = A0_2._offline
  if L3_2 ~= L2_2 then
    A0_2._offline_timer = 0
    A0_2._offline = L2_2
    if L2_2 then
      L3_2 = A0_2._offline_widget
      if not L3_2 then
        L3_2 = MyGUI
        L3_2 = L3_2.Gui
        L3_2 = L3_2.getInstancePtr
        L3_2 = L3_2()
        L4_2 = L3_2
        L3_2 = L3_2.createWidget
        L5_2 = "ImageWidget"
        L6_2 = "ng_common_image_keep_aspect"
        L7_2 = MyGUI
        L7_2 = L7_2.IntCoord
        L8_2 = 2
        L9_2 = 32
        L10_2 = 28
        L11_2 = 23
        L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
        L8_2 = MyGUI
        L8_2 = L8_2.Align
        L8_2 = L8_2()
        L9_2 = "FadeBusy"
        L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
        A0_2._offline_widget = L3_2
        L3_2 = A0_2._offline_widget
        L3_2.needMouse = false
        L3_2 = A0_2._offline_widget
        L4_2 = images
        L4_2 = L4_2.icons
        L4_2 = L4_2.wifi
        L3_2.image = L4_2
      end
      L3_2 = A0_2._offline_widget
      L3_2.visible = true
    else
      L3_2 = A0_2._offline_widget
      if L3_2 then
        L3_2 = A0_2._offline_widget
        L3_2.visible = false
      end
    end
  end
end

L2_1._process_offline = L5_1
return L2_1

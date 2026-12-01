local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_manager"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2)
  local L1_2
  A0_2._line = nil
  A0_2._stage = nil
  A0_2._next_stage = nil
  A0_2._active = false
  A0_2._scene = "MainScene"
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2._line
  return L1_2
end

L2_1.get_line = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  A0_2._line = A1_2
  A0_2._stage = A2_2
  A0_2._next_stage = A3_2
  A0_2.thread = A4_2
end

L2_1.init = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2._active
  return L1_2
end

L2_1.is_active = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L1_1.current_scene
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = type
  L3_2 = A0_2._scene
  L2_2 = L2_2(L3_2)
  if L2_2 == "string" then
    L2_2 = L1_1.current_scene
    L2_2 = L2_2.name
    L3_2 = A0_2._scene
    if L2_2 ~= L3_2 then
      L2_2 = false
      return L2_2
    end
  else
    L2_2 = type
    L3_2 = A0_2._scene
    L2_2 = L2_2(L3_2)
    if L2_2 == "table" then
      L2_2 = false
      L3_2 = ipairs
      L4_2 = A0_2._scene
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L1_1.current_scene
        L8_2 = L8_2.name
        if L8_2 == L7_2 then
          L2_2 = true
          break
        end
      end
      if not L2_2 then
        L3_2 = false
        return L3_2
      end
    end
  end
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.tutorial
  L3_2 = A0_2._line
  L2_2 = L2_2[L3_2]
  L3_2 = A0_2._stage
  L2_2 = L2_2 == L3_2
  return L2_2
end

L2_1.check_start = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = MyGUI
  L1_2 = L1_2.InputManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.resetMouseCaptureWidget
  L1_2(L2_2)
  L1_2 = MyGUI
  L1_2 = L1_2.InputManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.resetMouseFocusWidget
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2.thread
  L1_2(L2_2, L3_2)
  A0_2._active = true
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "[tutorial]"
  L3_2 = "start stage "
  L4_2 = A0_2._line
  L5_2 = A0_2._stage
  L3_2 = L3_2 .. L4_2 .. L5_2
  L1_2(L2_2, L3_2)
end

L2_1.start = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "model.commands"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.tutorial_complete
  L3_2 = {}
  L4_2 = A0_2._line
  L3_2.line = L4_2
  L4_2 = A0_2._next_stage
  L3_2.stage = L4_2
  L2_2 = L2_2(L3_2)
  return L2_2
end

L2_1.create_complete_command = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = require
  L3_2 = "client.context"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.instance
  L4_2 = A0_2
  L3_2 = A0_2.create_complete_command
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
  end
  A0_2._active = false
  L4_2 = application
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.RemoveThread
  L6_2 = A0_2.thread
  L4_2(L5_2, L6_2)
  L4_2 = log
  L4_2 = L4_2.debug
  L5_2 = "[tutorial]"
  L6_2 = "end stage "
  L7_2 = A0_2._line
  L8_2 = A0_2._stage
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2(L5_2, L6_2)
  L4_2 = L2_2.tutorial
  L5_2 = L4_2
  L4_2 = L4_2.recheck_line
  L6_2 = A0_2._line
  L4_2(L5_2, L6_2)
end

L2_1.complete = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1.interrupt = L3_1
return L2_1

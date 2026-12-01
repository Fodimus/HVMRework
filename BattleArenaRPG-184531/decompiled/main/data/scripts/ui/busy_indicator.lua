local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()

function L2_1(A0_2, A1_2)
  local L2_2
  A0_2._widget = A1_2
  L2_2 = A0_2._widget
  L2_2.visible = false
end

L1_1._init = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2._widget
  L1_2.visible = true
  L1_2 = A0_2._scene
  if not L1_2 then
    L1_2 = 0
    L2_2 = Sandbox
    L2_2 = L2_2.Container
    L2_2 = L2_2()
    A0_2._scene = L2_2
    L2_2 = 1
    L3_2 = 12
    L4_2 = 1
    for L5_2 = L2_2, L3_2, L4_2 do
      L6_2 = Sandbox
      L6_2 = L6_2.Container
      L6_2 = L6_2()
      L6_2.Angle = L1_2
      L7_2 = Sandbox
      L7_2 = L7_2.Sprite
      L7_2 = L7_2()
      L8_2 = images
      L8_2 = L8_2.camomile_dark
      L7_2.Image = L8_2
      L8_2 = math
      L8_2 = L8_2.pi
      L8_2 = L8_2 / 6
      L1_2 = L1_2 + L8_2
      L9_2 = L6_2
      L8_2 = L6_2.AddObject
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      if L5_2 <= 3 then
        L8_2 = Sandbox
        L8_2 = L8_2.ColorizedSprite
        L8_2 = L8_2()
        L9_2 = images
        L9_2 = L9_2.camomile_light
        L8_2.Image = L9_2
        L10_2 = L6_2
        L9_2 = L6_2.AddObject
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
        L9_2 = L5_2 / 3
        L8_2.Alpha = L9_2
      end
      L8_2 = A0_2._scene
      L9_2 = L8_2
      L8_2 = L8_2.AddObject
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
    end
    L2_2 = A0_2._widget
    L3_2 = L2_2
    L2_2 = L2_2.findSkinWidget
    L4_2 = "busy_scene"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2._scene
    L2_2.object = L3_2
    L2_2 = Sandbox
    L2_2 = L2_2.LuaThread
    
    function L3_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2._widget
      L1_3 = 0
      while true do
        L2_3 = L0_3.visible
        if not L2_3 then
          break
        end
        L2_3 = A0_2._scene
        L2_3.Angle = L1_3
        L2_3 = math
        L2_3 = L2_3.pi
        L2_3 = L2_3 / 6
        L1_3 = L1_3 + L2_3
        L2_3 = math
        L2_3 = L2_3.pi
        L2_3 = L2_3 * 2
        if L1_3 > L2_3 then
          L2_3 = math
          L2_3 = L2_3.pi
          L2_3 = L2_3 * 2
          L1_3 = L1_3 - L2_3
        end
        L2_3 = L0_1.pause
        L3_3 = 0.1
        L2_3(L3_3)
      end
    end
    
    L2_2 = L2_2(L3_2)
    A0_2._rotate_thread = L2_2
  end
  L1_2 = L0_1.new
  L2_2 = {}
  L3_2 = Sandbox
  L3_2 = L3_2.ControllerAlpha
  L4_2 = A0_2._widget
  L4_2 = L4_2.Color
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._widget
  L4_2 = L4_2.Color
  L4_2 = L4_2.Alpha
  L2_2.Begin = L4_2
  L2_2.End = 1
  L2_2[1] = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = A0_2._processor
  if not L4_2 then
    L4_2 = Sandbox
    L4_2 = L4_2.Processor
    L4_2 = L4_2()
  end
  L3_2.Controller = L1_2
  L3_2.Time = 0.5
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L2_2.OnEnd = nil
  L4_2 = L2_2
  L3_2 = L2_2.Stop
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.Start
  L3_2(L4_2)
  L3_2 = A0_2._scene
  L4_2 = {}
  L5_2 = A0_2._widget
  L5_2 = L5_2.width
  L5_2 = L5_2 / 2
  L6_2 = A0_2._widget
  L6_2 = L6_2.height
  L6_2 = L6_2 / 2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Translate = L4_2
  L3_2 = A0_2._widget
  L3_2 = L3_2.Thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._widget
  L3_2 = L3_2.Thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = A0_2._rotate_thread
  L3_2(L4_2, L5_2)
  A0_2._processor = L2_2
end

L1_1.show = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._rotate_thread
  if L1_2 then
    L1_2 = L0_1.new
    L2_2 = {}
    L3_2 = Sandbox
    L3_2 = L3_2.ControllerAlpha
    L4_2 = A0_2._widget
    L4_2 = L4_2.Color
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2._widget
    L4_2 = L4_2.Color
    L4_2 = L4_2.Alpha
    L2_2.Begin = L4_2
    L2_2.End = 0
    L2_2[1] = L3_2
    L1_2 = L1_2(L2_2)
    L2_2 = L0_1.new
    L3_2 = {}
    L4_2 = A0_2._processor
    if not L4_2 then
      L4_2 = Sandbox
      L4_2 = L4_2.Processor
      L4_2 = L4_2()
    end
    L3_2.Controller = L1_2
    L3_2.Time = 0.2
    
    function L5_2()
      local L0_3, L1_3
      L0_3 = A0_2._widget
      L0_3.visible = false
    end
    
    L3_2.OnEnd = L5_2
    L3_2[1] = L4_2
    L2_2 = L2_2(L3_2)
    L4_2 = L2_2
    L3_2 = L2_2.Stop
    L3_2(L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.Start
    L3_2(L4_2)
    L3_2 = A0_2._widget
    L3_2 = L3_2.Thread
    L4_2 = L3_2
    L3_2 = L3_2.AddThread
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2._widget
    L3_2 = L3_2.Thread
    L4_2 = L3_2
    L3_2 = L3_2.RemoveThread
    L5_2 = A0_2._rotate_thread
    L3_2(L4_2, L5_2)
  end
end

L1_1.hide = L2_1
return L1_1

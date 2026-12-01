local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = assert
  L3_2 = A1_2.thread
  L2_2 = L2_2(L3_2)
  A0_2._thread = L2_2
  L2_2 = assert
  L3_2 = A1_2.scene
  L2_2 = L2_2(L3_2)
  A0_2._scene = L2_2
  L2_2 = images
  L2_2 = L2_2.particles
  L2_2 = L2_2.star
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  L3_2.Visible = false
  L4_2 = A0_2._scene
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.Sprite
  L6_2 = L6_2()
  L5_2.Image = L2_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = math
  L5_2 = L5_2.random
  L5_2 = L5_2()
  L5_2 = L5_2 * 0.3
  L5_2 = 0.3 + L5_2
  L7_2 = L3_2
  L6_2 = L3_2.AddObject
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerScale
  L10_2 = L3_2
  L9_2 = L3_2.GetTransformModificator
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L9_2(L10_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L7_2.Begin = L5_2
  L9_2 = math
  L9_2 = L9_2.random
  L9_2 = L9_2()
  L9_2 = L9_2 * 0.1
  L9_2 = 0.1 + L9_2
  L7_2.End = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = L0_1.new
  L8_2 = {}
  L9_2 = Sandbox
  L9_2 = L9_2.ControllerBidirect
  L10_2 = L6_2
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L9_2(L10_2)
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L8_2[5] = L13_2
  L8_2[6] = L14_2
  L8_2[7] = L15_2
  L8_2[8] = L16_2
  L8_2[9] = L17_2
  L7_2 = L7_2(L8_2)
  L8_2 = L0_1.new
  L9_2 = {}
  L10_2 = Sandbox
  L10_2 = L10_2.Processor
  L10_2 = L10_2()
  L9_2.Loop = true
  L11_2 = 0.5 + L5_2
  L9_2.Time = L11_2
  L9_2.Controller = L7_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L9_2 = L0_1.new
  L10_2 = {}
  L11_2 = Sandbox
  L11_2 = L11_2.ControllerAngle
  L13_2 = L3_2
  L12_2 = L3_2.GetTransformModificator
  L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L12_2(L13_2)
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L10_2.Begin = 0
  L10_2.End = 6.28
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L10_2 = L0_1.new
  L11_2 = {}
  L12_2 = Sandbox
  L12_2 = L12_2.Processor
  L12_2 = L12_2()
  L11_2.Loop = true
  L13_2 = L5_2 * 2
  L13_2 = 1.5 + L13_2
  L11_2.Time = L13_2
  L11_2.Controller = L9_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L11_2 = L0_1.new
  L12_2 = {}
  L13_2 = Sandbox
  L13_2 = L13_2.ControllerAlpha
  L15_2 = L3_2
  L14_2 = L3_2.GetColorModificator
  L14_2, L15_2, L16_2, L17_2 = L14_2(L15_2)
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
  L12_2.Begin = 1
  L12_2.End = 0
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = L0_1.new
  L13_2 = {}
  L14_2 = Sandbox
  L14_2 = L14_2.Processor
  L14_2 = L14_2()
  L15_2 = math
  L15_2 = L15_2.random
  L15_2 = L15_2()
  L15_2 = L15_2 * 0.4
  L15_2 = 0.1 + L15_2
  L13_2.Time = L15_2
  L13_2.Controller = L11_2
  
  function L15_2()
    local L0_3, L1_3, L2_3
    L3_2.Visible = false
    L0_3 = L8_2
    L1_3 = L0_3
    L0_3 = L0_3.Stop
    L0_3(L1_3)
    L0_3 = L10_2
    L1_3 = L0_3
    L0_3 = L0_3.Stop
    L0_3(L1_3)
    L0_3 = A0_2._thread
    L1_3 = L0_3
    L0_3 = L0_3.RemoveThread
    L2_3 = L8_2
    L0_3(L1_3, L2_3)
    L0_3 = A0_2._thread
    L1_3 = L0_3
    L0_3 = L0_3.RemoveThread
    L2_3 = L10_2
    L0_3(L1_3, L2_3)
    L0_3 = A0_2._new_pos
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.start
      L2_3 = A0_2._new_pos
      L0_3(L1_3, L2_3)
      A0_2._new_pos = nil
    end
  end
  
  L13_2.OnEnd = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L13_2 = L0_1.new
  L14_2 = {}
  L15_2 = Sandbox
  L15_2 = L15_2.ControllerAlpha
  L17_2 = L3_2
  L16_2 = L3_2.GetColorModificator
  L16_2, L17_2 = L16_2(L17_2)
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.Begin = 0
  L14_2.End = 1
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L14_2 = L0_1.new
  L15_2 = {}
  L16_2 = Sandbox
  L16_2 = L16_2.Processor
  L16_2 = L16_2()
  L17_2 = math
  L17_2 = L17_2.random
  L17_2 = L17_2()
  L17_2 = L17_2 * 0.4
  L17_2 = 0.1 + L17_2
  L15_2.Time = L17_2
  L15_2.Controller = L13_2
  L15_2[1] = L16_2
  L14_2 = L14_2(L15_2)
  A0_2._new_pos = nil
  A0_2.star_cont = L3_2
  A0_2.show_pr = L14_2
  A0_2.hide_pr = L12_2
  A0_2.scale_pr = L8_2
  A0_2.rotate_pr = L10_2
end

L1_1._init = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.hide_pr
  L3_2 = L2_2
  L2_2 = L2_2.Stop
  L2_2(L3_2)
  L2_2 = A0_2._thread
  L3_2 = L2_2
  L2_2 = L2_2.RemoveThread
  L4_2 = A0_2.hide_pr
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.show_pr
  L3_2 = L2_2
  L2_2 = L2_2.Start
  L2_2(L3_2)
  L2_2 = A0_2._thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2.show_pr
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.star_cont
  L2_2.Translate = A1_2
  L2_2 = A0_2.star_cont
  L2_2.Visible = true
  L2_2 = A0_2.scale_pr
  L3_2 = L2_2
  L2_2 = L2_2.Start
  L2_2(L3_2)
  L2_2 = A0_2.rotate_pr
  L3_2 = L2_2
  L2_2 = L2_2.Start
  L2_2(L3_2)
  L2_2 = A0_2._thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2.scale_pr
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2.rotate_pr
  L2_2(L3_2, L4_2)
end

L1_1.start = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.show_pr
  L2_2 = L1_2
  L1_2 = L1_2.Stop
  L1_2(L2_2)
  L1_2 = A0_2._thread
  L2_2 = L1_2
  L1_2 = L1_2.RemoveThread
  L3_2 = A0_2.show_pr
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.hide_pr
  L2_2 = L1_2
  L1_2 = L1_2.Start
  L1_2(L2_2)
  L1_2 = A0_2._thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2.hide_pr
  L1_2(L2_2, L3_2)
end

L1_1.stop = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2._new_pos = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.stop
  L2_2(L3_2)
end

L1_1.move = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.show_pr
  L2_2 = L1_2
  L1_2 = L1_2.Stop
  L1_2(L2_2)
  L1_2 = A0_2.hide_pr
  L2_2 = L1_2
  L1_2 = L1_2.Stop
  L1_2(L2_2)
  L1_2 = A0_2.scale_pr
  L2_2 = L1_2
  L1_2 = L1_2.Stop
  L1_2(L2_2)
  L1_2 = A0_2.rotate_pr
  L2_2 = L1_2
  L1_2 = L1_2.Stop
  L1_2(L2_2)
  L1_2 = A0_2._thread
  L2_2 = L1_2
  L1_2 = L1_2.RemoveThread
  L3_2 = A0_2.show_pr
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._thread
  L2_2 = L1_2
  L1_2 = L1_2.RemoveThread
  L3_2 = A0_2.hide_pr
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._thread
  L2_2 = L1_2
  L1_2 = L1_2.RemoveThread
  L3_2 = A0_2.scale_pr
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._thread
  L2_2 = L1_2
  L1_2 = L1_2.RemoveThread
  L3_2 = A0_2.rotate_pr
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.star_cont
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = A0_2._scene
  L2_2 = L1_2
  L1_2 = L1_2.RemoveObject
  L3_2 = A0_2.star_cont
  L1_2(L2_2, L3_2)
end

L1_1.dispose = L2_1
return L1_1

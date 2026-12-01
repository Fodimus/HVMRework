local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.animation"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()
L4_1 = L0_1.class
L4_1 = L4_1()
L3_1.EffectAnim = L4_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.load_animation
  L6_2 = A2_2.name
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.data
  L6_2 = L5_2
  L5_2 = L5_2.SetMix
  L7_2 = "Start"
  L8_2 = "Loop"
  L9_2 = 0
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = L4_2
  L5_2 = L4_2.create_object_and_controller
  L5_2(L6_2)
  L5_2 = L4_2.object
  L6_2 = L4_2.controller
  L7_2 = A2_2.attachments
  if L7_2 then
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.name
      L14_2 = L12_2.scale
      L15_2 = L12_2.slot
      L16_2 = L1_1
      L17_2 = L16_2
      L16_2 = L16_2.load_animation
      L18_2 = L13_2
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = L16_2.data
      L18_2 = L17_2
      L17_2 = L17_2.SetMix
      L19_2 = "Start"
      L20_2 = "Loop"
      L21_2 = 0
      L17_2(L18_2, L19_2, L20_2, L21_2)
      L18_2 = L16_2
      L17_2 = L16_2.create_object_and_controller
      L17_2(L18_2)
      L18_2 = L16_2
      L17_2 = L16_2.has_animation
      L19_2 = "Start"
      L17_2 = L17_2(L18_2, L19_2)
      if L17_2 then
        L17_2 = L16_2.controller
        L18_2 = L17_2
        L17_2 = L17_2.StartAnimation
        L19_2 = "Start"
        L20_2 = 1
        L17_2(L18_2, L19_2, L20_2)
      end
      L18_2 = L16_2
      L17_2 = L16_2.has_animation
      L19_2 = "Loop"
      L17_2 = L17_2(L18_2, L19_2)
      if L17_2 then
        L17_2 = L16_2.controller
        L18_2 = L17_2
        L17_2 = L17_2.AddAnimation
        L19_2 = "Loop"
        L20_2 = 0
        L17_2(L18_2, L19_2, L20_2)
      end
      L17_2 = Sandbox
      L17_2 = L17_2.TransformModificator
      L17_2 = L17_2()
      L18_2 = L14_2 or L18_2
      if not L14_2 then
        L18_2 = 1
      end
      L17_2.Scale = L18_2
      L18_2 = L16_2.object
      L19_2 = L18_2
      L18_2 = L18_2.SetTransformModificator
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
      L18_2 = Sandbox
      L18_2 = L18_2.Container
      L18_2 = L18_2()
      L20_2 = L18_2
      L19_2 = L18_2.AddObject
      L21_2 = L16_2.object
      L19_2(L20_2, L21_2)
      L20_2 = L5_2
      L19_2 = L5_2.SetAttachement
      L21_2 = L15_2
      L22_2 = L18_2
      L19_2(L20_2, L21_2, L22_2)
      L19_2 = A1_2.thread
      L20_2 = L19_2
      L19_2 = L19_2.AddThread
      L21_2 = L16_2.controller
      L19_2(L20_2, L21_2)
    end
  end
  L9_2 = L5_2
  L8_2 = L5_2.SetTransformModificator
  L10_2 = A3_2
  L8_2(L9_2, L10_2)
  L9_2 = L4_2
  L8_2 = L4_2.has_animation
  L10_2 = "Start"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = L6_2
    L8_2 = L6_2.StartAnimation
    L10_2 = "Start"
    L11_2 = 1
    L8_2(L9_2, L10_2, L11_2)
  end
  L9_2 = L4_2
  L8_2 = L4_2.has_animation
  L10_2 = "Loop"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = L6_2
    L8_2 = L6_2.AddAnimation
    L10_2 = "Loop"
    L11_2 = 0
    L8_2(L9_2, L10_2, L11_2)
  else
    function L8_2()
      local L0_3, L1_3
      
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.destroy
      L0_3(L1_3)
    end
    
    L6_2.OnEnd = L8_2
  end
  L8_2 = A2_2.z
  if not L8_2 then
    L8_2 = 0
  end
  L5_2.Order = L8_2
  A0_2._controller = L6_2
  A0_2._node = L5_2
  A0_2._effect = A1_2
  L8_2 = A3_2.ScaleX
  L9_2 = A2_2.scale
  if not L9_2 then
    L9_2 = 1
  end
  L8_2 = L8_2 * L9_2
  A3_2.ScaleX = L8_2
  L8_2 = A3_2.ScaleY
  L9_2 = A2_2.scale
  if not L9_2 then
    L9_2 = 1
  end
  L8_2 = L8_2 * L9_2
  A3_2.ScaleY = L8_2
  L8_2 = A1_2.container
  L9_2 = L8_2
  L8_2 = L8_2.AddObject
  L10_2 = L5_2
  L8_2(L9_2, L10_2)
  L8_2 = A1_2.thread
  L9_2 = L8_2
  L8_2 = L8_2.AddThread
  L10_2 = L6_2
  L8_2(L9_2, L10_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._controller
  if L1_2 then
    L1_2 = A0_2._effect
    L1_2 = L1_2.thread
    if L1_2 then
      L1_2 = A0_2._effect
      L1_2 = L1_2.thread
      L2_2 = L1_2
      L1_2 = L1_2.RemoveThread
      L3_2 = A0_2._controller
      L1_2(L2_2, L3_2)
    end
    L1_2 = A0_2._controller
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._controller = nil
    L1_2 = A0_2._effect
    L2_2 = L1_2
    L1_2 = L1_2.on_destroyed
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  end
end

L4_1.destroy_controller = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._controller
  if L1_2 then
    L1_2 = A0_2._controller
    L2_2 = L1_2
    L1_2 = L1_2.HasAnimation
    L3_2 = "End"
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L1_2 = A0_2._controller
      L2_2 = L1_2
      L1_2 = L1_2.StartAnimation
      L3_2 = "End"
      L4_2 = 1
      L1_2(L2_2, L3_2, L4_2)
      L1_2 = A0_2._controller
      
      function L2_2()
        local L0_3, L1_3
        L0_3 = A0_2._node
        if L0_3 then
          L0_3 = A0_2._node
          L1_3 = L0_3
          L0_3 = L0_3.RemoveFromScene
          L0_3(L1_3)
          A0_2._node = nil
        end
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.destroy_controller
        L0_3(L1_3)
      end
      
      L1_2.OnEnd = L2_2
  end
  else
    L1_2 = L2_1.fade_out
    L2_2 = A0_2._node
    L3_2 = 0.5
    
    function L4_2()
      local L0_3, L1_3
      L0_3 = A0_2._node
      if L0_3 then
        L0_3 = A0_2._node
        L1_3 = L0_3
        L0_3 = L0_3.RemoveFromScene
        L0_3(L1_3)
        A0_2._node = nil
      end
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.destroy_controller
      L0_3(L1_3)
    end
    
    L1_2 = L1_2(L2_2, L3_2, L4_2)
    L2_2 = A0_2._effect
    L2_2 = L2_2.thread
    L3_2 = L2_2
    L2_2 = L2_2.AddThread
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
end

L4_1.destroy = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  A0_2._effects = L2_2
  A0_2.container = A1_2
  L2_2 = Sandbox
  L2_2 = L2_2.ThreadsMgr
  L2_2 = L2_2()
  A0_2.thread = L2_2
end

L3_1._init = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L6_2 = Sandbox
  L6_2 = L6_2.TransformModificator
  L6_2 = L6_2()
  if A2_2 then
    L6_2.Translate = A2_2
  end
  L7_2 = type
  L8_2 = A3_2
  L7_2 = L7_2(L8_2)
  if L7_2 == "table" then
    L7_2 = A3_2[1]
    L6_2.ScaleX = L7_2
    L7_2 = A3_2[2]
    L6_2.ScaleY = L7_2
  else
    L7_2 = A3_2 or L7_2
    if not A3_2 then
      L7_2 = 1
    end
    L6_2.Scale = L7_2
  end
  L7_2 = {}
  L7_2.thread = A4_2
  L8_2 = A5_2 or L8_2
  if not A5_2 then
    L8_2 = A0_2.container
  end
  L7_2.container = L8_2
  L7_2.count = 1
  L8_2 = {}
  L7_2.animations = L8_2
  L8_2 = ipairs
  L9_2 = A1_2.animations
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L4_1
    L14_2 = L7_2
    L15_2 = L12_2
    L16_2 = L6_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L7_2.animations
    L14_2[L13_2] = true
  end
  L8_2 = A1_2.sound
  if L8_2 then
    L8_2 = next
    L9_2 = A1_2.sound
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = L2_1.get_effect_sound
      L9_2 = A1_2.sound
      L9_2 = L9_2.name
      L8_2 = L8_2(L9_2)
      L10_2 = L8_2
      L9_2 = L8_2.PlayExControl
      L11_2 = 0
      L12_2 = A1_2.sound
      L12_2 = L12_2.volume
      L12_2 = L12_2 / 100
      L13_2 = 0
      L9_2(L10_2, L11_2, L12_2, L13_2)
    end
  end
  L8_2 = A0_2
  
  function L9_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = pairs
    L2_3 = A0_3.animations
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L7_3 = L4_3
      L6_3 = L4_3.destroy
      L6_3(L7_3)
    end
    L1_3 = A0_3.count
    if L1_3 then
      A0_3.count = nil
    end
    L1_3 = A0_3.name
    if L1_3 then
      A0_3.name = nil
    end
    L1_3 = L8_2._effects
    L1_3[A0_3] = nil
  end
  
  L7_2.destroy = L9_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.animations
    L2_3[A1_3] = nil
    L2_3 = next
    L3_3 = A0_3.animations
    L2_3 = L2_3(L3_3)
    if not L2_3 then
      L2_3 = L8_2._effects
      L2_3[A0_3] = nil
    end
  end
  
  L7_2.on_destroyed = L9_2
  L9_2 = A0_2._effects
  L9_2[L7_2] = true
  return L7_2
end

L3_1.create_effect = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = A0_2
  L5_2 = A0_2.create_effect
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A0_2.thread
  L11_2 = A4_2
  return L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
end

L3_1.add = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = true
  while L1_2 do
    L1_2 = false
    L2_2 = pairs
    L3_2 = A0_2._effects
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L5_2.unremovable_effect
      if not L7_2 then
        L1_2 = true
        L8_2 = L5_2
        L7_2 = L5_2.destroy
        L7_2(L8_2)
        break
      end
    end
  end
end

L3_1.destroy_all = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.container
  L3_2 = L2_2
  L2_2 = L2_2.GlobalToLocal
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L3_1.global_pos = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.Update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.update = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2._effects
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L4_2._controller
    if L6_2 then
      L6_2 = L4_2._controller
      L7_2 = L6_2
      L6_2 = L6_2.Clear
      L6_2(L7_2)
    end
    L4_2._effect = nil
  end
  L1_2 = {}
  A0_2._effects = L1_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = A0_2.container
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
end

L3_1.destroy = L5_1
return L3_1

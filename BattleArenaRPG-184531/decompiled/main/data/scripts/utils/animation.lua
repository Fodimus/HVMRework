local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = Sandbox
L2_1 = L2_1.modules
if not L2_1 then
  L2_1 = Sandbox
  L3_1 = {}
  L2_1.modules = L3_1
end
L2_1 = Sandbox
L2_1 = L2_1.modules
L2_1 = L2_1.spine
if not L2_1 then
  L2_1 = Sandbox
  L2_1 = L2_1.SpineSceneObject
  L2_1 = L2_1[3]
  L3_1 = Sandbox
  L3_1 = L3_1.SpineSceneObject
  L3_1 = L3_1[3]
  L3_1 = L3_1.CheckHit
  L2_1.CheckHitLocal = L3_1
  L2_1 = Sandbox
  L2_1 = L2_1.SpineSceneObject
  L2_1 = L2_1[3]
  L3_1 = Sandbox
  L3_1 = L3_1.SpineSceneObject
  L3_1 = L3_1[3]
  L3_1 = L3_1.GetAttachment
  L2_1.GetSlot = L3_1
else
  L2_1 = Sandbox
  L2_1 = L2_1.SpineData
  L2_1 = L2_1[3]
  
  function L3_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2
    L3_2 = A0_2
    L2_2 = A0_2.GetSlot
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L3_2 = A0_2.DefaultSkin
      L4_2 = L3_2
      L3_2 = L3_2.GetAttachment
      L5_2 = L2_2
      L6_2 = L2_2.Attachment
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      if L3_2 then
        L4_2 = L3_2.Image
        return L4_2
      end
    end
    L3_2 = nil
    return L3_2
  end
  
  L2_1.GetSlotImage = L3_1
  L2_1 = Sandbox
  L2_1 = L2_1.SpineAnimation
  L2_1 = L2_1[3]
  
  function L3_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = A0_2.Data
    L3_2 = L2_2
    L2_2 = L2_2.HasAnimation
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end
  
  L2_1.HasAnimation = L3_1
end
L2_1 = "[anim]"

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = type
  L3_2 = A1_2[1]
  L3_2 = L3_2[1]
  L2_2 = L2_2(L3_2)
  if L2_2 == "table" then
    L2_2 = Sandbox
    L2_2 = L2_2.ControllerSplit
    L2_2 = L2_2()
    L4_2 = L2_2
    L3_2 = L2_2.Reserve
    L5_2 = A1_2[1]
    L5_2 = #L5_2
    L3_2(L4_2, L5_2)
    L3_2 = ipairs
    L4_2 = A1_2[1]
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = L2_2
      L8_2 = L2_2.AddController
      L10_2 = L0_1.new
      L11_2 = L7_2
      L10_2, L11_2 = L10_2(L11_2)
      L8_2(L9_2, L10_2, L11_2)
    end
    A0_2.Controller = L2_2
  else
    L2_2 = L0_1.new
    L3_2 = A1_2[1]
    L2_2 = L2_2(L3_2)
    A0_2.Controller = L2_2
  end
  L2_2 = A1_2.time
  A0_2.Time = L2_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A1_2[A2_2]
  if L4_2 then
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      
      L0_3 = A3_2
      if L0_3 then
        L0_3 = A3_2
        L0_3()
      end
      L0_3 = L3_1
      L1_3 = A0_2
      L2_3 = L4_2
      L0_3(L1_3, L2_3)
      L0_3 = L4_1
      L1_3 = A0_2
      L2_3 = A1_2
      L3_3 = A2_2
      L3_3 = L3_3 + 1
      L4_3 = L4_2.on_end
      L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
      A0_2.OnEnd = L0_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.Start
      L0_3(L1_3)
    end
    
    return L5_2
  else
    function L5_2()
      local L0_3, L1_3
      
      L0_3 = A3_2
      if L0_3 then
        L0_3 = A3_2
        L0_3()
      end
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.Clear
      L0_3(L1_3)
      L0_3 = A1_2.remove_from_scene
      if L0_3 then
        L0_3 = A1_2.remove_from_scene
        L1_3 = L0_3
        L0_3 = L0_3.RemoveFromScene
        L0_3(L1_3)
      end
    end
    
    return L5_2
  end
end

L5_1 = setmetatable
L6_1 = {}
L7_1 = {}
L7_1.__mode = "v"
L5_1 = L5_1(L6_1, L7_1)
L6_1 = setmetatable
L7_1 = {}
L8_1 = {}
L8_1.__mode = "kv"
L6_1 = L6_1(L7_1, L8_1)

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = application
  L1_2 = L1_2.sounds_ext
  if not L1_2 then
    L1_2 = application
    L1_2.sounds_ext = "ogg"
  end
  L1_2 = application
  L1_2 = L1_2.sound
  L2_2 = L1_2
  L1_2 = L1_2.GetSound
  L3_2 = "gamedata/sounds/"
  L4_2 = A0_2
  L5_2 = "."
  L6_2 = application
  L6_2 = L6_2.sounds_ext
  L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
  return L1_2(L2_2, L3_2)
end

L1_1.get_effect_sound = L7_1
L7_1 = nil
L8_1 = Sandbox
L8_1 = L8_1.modules
L8_1 = L8_1.spine
if L8_1 then
  function L8_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    
    L2_2 = L6_1[A0_2]
    if not L2_2 then
      return
    end
    L3_2 = A1_2.StringValue
    if L3_2 ~= "" then
      L4_2 = L1_1.get_effect_sound
      L5_2 = L3_2
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L5_2 = A1_2.IntValue
        if not L5_2 or L5_2 == 0 then
          L5_2 = 50
        end
        L7_2 = L4_2
        L6_2 = L4_2.PlayExControl
        L8_2 = 0
        L9_2 = L5_2 / 100
        L10_2 = 0
        L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
        L2_2._last_sound = L6_2
        L6_2 = L2_2._last_sound
        if L6_2 then
          L6_2 = L2_2._last_sound
          L6_2.Pitch = 1
        end
      end
    end
  end
  
  L7_1 = L8_1
else
  function L8_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    
    L2_2 = L6_1[A0_2]
    if not L2_2 then
      return
    end
    L4_2 = A1_2
    L3_2 = A1_2.GetString
    L5_2 = "value"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 ~= "" then
      L4_2 = L1_1.get_effect_sound
      L5_2 = L3_2
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L6_2 = A1_2
        L5_2 = A1_2.GetInt
        L7_2 = "value"
        L5_2 = L5_2(L6_2, L7_2)
        if not L5_2 or L5_2 == 0 then
          L5_2 = 50
        end
        L7_2 = L4_2
        L6_2 = L4_2.PlayExControl
        L8_2 = 0
        L9_2 = L5_2 / 100
        L10_2 = 0
        L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
        L2_2._last_sound = L6_2
        L6_2 = L2_2._last_sound
        if L6_2 then
          L6_2 = L2_2._last_sound
          L6_2.Pitch = 1
        end
      end
    end
  end
  
  L7_1 = L8_1
end
L8_1 = {}
L9_1 = {}

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._last_sound
  if L1_2 then
    L1_2 = A0_2._last_sound
    L2_2 = L1_2
    L1_2 = L1_2.Stop
    L1_2(L2_2)
    A0_2._last_sound = nil
  end
end

L9_1.stop_last_sound = L10_1

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._last_sound
  if L2_2 then
    L2_2 = A0_2._last_sound
    L2_2.Pitch = A1_2
  end
end

L9_1.set_speed = L10_1

function L10_1(A0_2)
  local L1_2
  A0_2._cache_hold = nil
  A0_2._last_sound = nil
  A0_2.data = nil
end

L9_1.discard = L10_1

function L10_1(A0_2)
  local L1_2
end

L9_1.wait_ready = L10_1
L10_1 = Sandbox
L10_1 = L10_1.modules
L10_1 = L10_1.spine
if L10_1 then
  function L10_1(A0_2)
    local L1_2, L2_2, L3_2
    
    L1_2 = A0_2.scene_cls
    if not L1_2 then
      L1_2 = Sandbox
      L1_2 = L1_2.SpineSceneObject
    end
    L2_2 = A0_2.data
    L1_2 = L1_2(L2_2)
    A0_2.object = L1_2
    L1_2 = A0_2.animation_cls
    if not L1_2 then
      L1_2 = Sandbox
      L1_2 = L1_2.SpineAnimation
    end
    L2_2 = A0_2.object
    L1_2 = L1_2(L2_2)
    A0_2.controller = L1_2
    L1_2 = {}
    L6_1[L1_2] = A0_2
    L2_2 = A0_2.controller
    
    function L3_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = L7_1
      L2_3 = L1_2
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L2_2.OnEvent = L3_2
  end
  
  L9_1.create_object_and_controller = L10_1
  
  function L10_1(A0_2)
    local L1_2, L2_2
    L1_2 = A0_2.scene_cls
    if not L1_2 then
      L1_2 = Sandbox
      L1_2 = L1_2.SpineSceneObject
    end
    L2_2 = A0_2.data
    L1_2 = L1_2(L2_2)
    A0_2.object = L1_2
  end
  
  L9_1.create_object = L10_1
  
  function L10_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = assert
    L2_2 = A0_2.object
    L3_2 = "need create object first"
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.animation_cls
    if not L1_2 then
      L1_2 = Sandbox
      L1_2 = L1_2.SpineAnimation
    end
    L2_2 = data
    L2_2 = L2_2.object
    L1_2 = L1_2(L2_2)
    L2_2 = {}
    L6_1[L2_2] = A0_2
    
    function L3_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = L7_1
      L2_3 = L2_2
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L1_2.OnEvent = L3_2
    return L1_2
  end
  
  L9_1.create_controller = L10_1
  
  function L10_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L3_2 = A0_2.data
    L4_2 = L3_2
    L3_2 = L3_2.GetAnimationEvents
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.StringValue
      if L9_2 ~= "" then
        A2_2[L9_2] = true
      end
    end
  end
  
  L9_1.collect_sounds = L10_1
  
  function L10_1(A0_2)
    local L1_2, L2_2
    L1_2 = A0_2.object
    L2_2 = L1_2
    L1_2 = L1_2.CalcBoundingBox
    return L1_2(L2_2)
  end
  
  L9_1.calc_bounding_box = L10_1
  
  function L10_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = A0_2.data
    L3_2 = L2_2
    L2_2 = L2_2.HasAnimation
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end
  
  L9_1.has_animation = L10_1
  
  function L10_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2, L7_2
    L3_2 = A0_2.data
    L3_2 = L3_2.DefaultSkin
    L4_2 = L3_2
    L3_2 = L3_2.GetAttachment
    L5_2 = A0_2.data
    L6_2 = L5_2
    L5_2 = L5_2.GetSlot
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = L3_2 or L4_2
    if L3_2 then
      L4_2 = L3_2.Image
    end
    return L4_2
  end
  
  L9_1.get_attachment_image = L10_1
  
  function L10_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = A0_2.object
    L3_2 = L2_2
    L2_2 = L2_2.GetSlot
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2.Color
    return L3_2
  end
  
  L9_1.get_slot_color = L10_1
  
  function L10_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = ipairs
    L2_2 = A0_2.SlotsList
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = string
      L6_2 = L6_2.match
      L7_2 = L5_2.Name
      L8_2 = "^SkipOl"
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L6_2 = application
        L6_2 = L6_2.app
        L6_2 = L6_2.SkipAttribute
        L5_2.DrawAttributes = L6_2
      end
    end
  end
  
  L1_1.apply_skip_attribute = L10_1
  
  function L10_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L1_2 = ipairs
    L2_2 = A0_2.SlotsList
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = string
      L6_2 = L6_2.match
      L7_2 = L5_2.Name
      L8_2 = "^Distortion"
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L6_2 = application
        L6_2 = L6_2.app
        L7_2 = L6_2
        L6_2 = L6_2.GetDistortion
        L6_2 = L6_2(L7_2)
        L6_2 = L6_2.DistortionAttribute
        L5_2.DrawAttributes = L6_2
      end
    end
  end
  
  L1_1.apply_spine_distortion = L10_1
else
  function L10_1(A0_2)
    local L1_2, L2_2, L3_2
    
    L1_2 = Sandbox
    L1_2 = L1_2.SpineAnimation
    L2_2 = A0_2.data
    L1_2 = L1_2(L2_2)
    A0_2.controller = L1_2
    L1_2 = Sandbox
    L1_2 = L1_2.SpineSceneObject
    L2_2 = A0_2.controller
    L1_2 = L1_2(L2_2)
    A0_2.object = L1_2
    L1_2 = {}
    L6_1[L1_2] = A0_2
    L2_2 = A0_2.controller
    
    function L3_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = L7_1
      L2_3 = L1_2
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L2_2.OnEvent = L3_2
  end
  
  L9_1.create_object_and_controller = L10_1
  
  function L10_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = assert
    L2_2 = A0_2.controller
    L3_2 = "need create controller first"
    L1_2(L2_2, L3_2)
    L1_2 = Sandbox
    L1_2 = L1_2.SpineSceneObject
    L2_2 = A0_2.controller
    L1_2 = L1_2(L2_2)
    A0_2.object = L1_2
  end
  
  L9_1.create_object = L10_1
  
  function L10_1(A0_2)
    local L1_2, L2_2
    L1_2 = Sandbox
    L1_2 = L1_2.SpineSceneObject
    L2_2 = A0_2.controller
    return L1_2(L2_2)
  end
  
  L9_1.create_new_object = L10_1
  
  function L10_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = Sandbox
    L1_2 = L1_2.SpineAnimation
    L2_2 = A0_2.data
    L1_2 = L1_2(L2_2)
    L2_2 = {}
    L6_1[L2_2] = A0_2
    
    function L3_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = L7_1
      L2_3 = L2_2
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L1_2.OnEvent = L3_2
    return L1_2
  end
  
  L9_1.create_controller = L10_1
  
  function L10_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
    L3_2 = Sandbox
    L3_2 = L3_2.SpineData
    L3_2 = L3_2[3]
    L3_2 = L3_2.GetAnimationEvents
    if L3_2 then
      L3_2 = A0_2.data
      L4_2 = L3_2
      L3_2 = L3_2.GetAnimationEvents
      L5_2 = A1_2
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = ipairs
      L5_2 = L3_2
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L10_2 = L8_2
        L9_2 = L8_2.GetString
        L11_2 = "value"
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 ~= "" then
          A2_2[L9_2] = true
        end
      end
    end
  end
  
  L9_1.collect_sounds = L10_1
  
  function L10_1(A0_2)
    local L1_2, L2_2
    L1_2 = A0_2.controller
    L2_2 = L1_2
    L1_2 = L1_2.CalcBoundingBox
    return L1_2(L2_2)
  end
  
  L9_1.calc_bounding_box = L10_1
  
  function L10_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = A0_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.HasAnimation
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end
  
  L9_1.has_animation = L10_1
  
  function L10_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2
    L3_2 = A0_2.data
    L4_2 = L3_2
    L3_2 = L3_2.GetAttachmentImage
    L5_2 = A1_2
    L6_2 = A2_2
    return L3_2(L4_2, L5_2, L6_2)
  end
  
  L9_1.get_attachment_image = L10_1
  
  function L10_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    L2_2 = A0_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.GetSlotColor
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    return L2_2
  end
  
  L9_1.get_slot_color = L10_1
  
  function L10_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    L2_2 = A0_2
    L1_2 = A0_2.GetSlotsCount
    L1_2 = L1_2(L2_2)
    L2_2 = 0
    L3_2 = L1_2 - 1
    L4_2 = 1
    for L5_2 = L2_2, L3_2, L4_2 do
      L7_2 = A0_2
      L6_2 = A0_2.GetSlotName
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = string
      L7_2 = L7_2.match
      L8_2 = L6_2
      L9_2 = "^SkipOl"
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L8_2 = A0_2
        L7_2 = A0_2.SetSlotAttribute
        L9_2 = L5_2
        L10_2 = application
        L10_2 = L10_2.app
        L10_2 = L10_2.SkipAttribute
        L7_2(L8_2, L9_2, L10_2)
      end
    end
  end
  
  L1_1.apply_skip_attribute = L10_1
  
  function L10_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
    L2_2 = A0_2
    L1_2 = A0_2.GetSlotsCount
    L1_2 = L1_2(L2_2)
    L2_2 = 0
    L3_2 = L1_2 - 1
    L4_2 = 1
    for L5_2 = L2_2, L3_2, L4_2 do
      L7_2 = A0_2
      L6_2 = A0_2.GetSlotName
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = string
      L7_2 = L7_2.match
      L8_2 = L6_2
      L9_2 = "^Distortion"
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L8_2 = A0_2
        L7_2 = A0_2.SetSlotAttribute
        L9_2 = L5_2
        L10_2 = application
        L10_2 = L10_2.app
        L11_2 = L10_2
        L10_2 = L10_2.GetDistortion
        L10_2 = L10_2(L11_2)
        L10_2 = L10_2.DistortionAttribute
        L7_2(L8_2, L9_2, L10_2)
      end
    end
  end
  
  L1_1.apply_spine_distortion = L10_1
end

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = setmetatable
  L2_2 = {}
  L3_2 = A0_2.data
  L2_2.data = L3_2
  L2_2._cache_hold = A0_2
  L3_2 = {}
  L4_2 = A0_2.mt
  if not L4_2 then
    L4_2 = L9_1
  end
  L3_2.__index = L4_2
  return L1_2(L2_2, L3_2)
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  L2_2 = nx
  L2_2 = L2_2.SpineMaskAttachmentDataProxy
  if not L2_2 then
    return
  end
  L2_2 = pairs
  L3_2 = A0_2.SkinsMap
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = pairs
    L9_2 = L6_2
    L8_2 = L6_2.GetSlotsNameMap
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2 = L8_2(L9_2)
    L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = string
      L12_2 = L12_2.match
      L13_2 = L10_2
      L14_2 = "^auto_mask_apply_from_(.+)$"
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L13_2 = pairs
        L14_2 = L11_2
        L13_2, L14_2, L15_2 = L13_2(L14_2)
        for L16_2, L17_2 in L13_2, L14_2, L15_2 do
          L18_2 = log
          L18_2 = L18_2.info
          L19_2 = "apply mask for "
          L20_2 = A1_2
          L21_2 = "/"
          L22_2 = L16_2
          L19_2 = L19_2 .. L20_2 .. L21_2 .. L22_2
          L18_2(L19_2)
          L18_2 = nx
          L18_2 = L18_2.SpineMaskAttachmentDataProxy
          L19_2 = L17_2
          L20_2 = L12_2
          L18_2 = L18_2(L19_2, L20_2)
          L19_2 = shaders
          L19_2 = L19_2.mask_clip
          L20_2 = L19_2
          L19_2 = L19_2.Clone
          L19_2 = L19_2(L20_2)
          L21_2 = A0_2
          L20_2 = A0_2.GetSlot
          L22_2 = L12_2
          L20_2 = L20_2(L21_2, L22_2)
          L21_2 = A0_2.DefaultSkin
          L22_2 = L21_2
          L21_2 = L21_2.GetAttachment
          L23_2 = L20_2
          L24_2 = L20_2.Attachment
          L21_2 = L21_2(L22_2, L23_2, L24_2)
          L22_2 = L21_2.Image
          L23_2 = L22_2.TextureRect
          L24_2 = L22_2.Texture
          L25_2 = L24_2.RealWidth
          L26_2 = L24_2.RealHeight
          L28_2 = L19_2
          L27_2 = L19_2.GetVec2Uniform
          L29_2 = "image_tl"
          L27_2 = L27_2(L28_2, L29_2)
          L28_2 = {}
          L29_2 = L23_2.Left
          L29_2 = L29_2 / L25_2
          L30_2 = L23_2.Top
          L30_2 = L30_2 / L26_2
          L28_2[1] = L29_2
          L28_2[2] = L30_2
          L27_2.Value = L28_2
          L28_2 = L19_2
          L27_2 = L19_2.GetVec2Uniform
          L29_2 = "image_br"
          L27_2 = L27_2(L28_2, L29_2)
          L28_2 = {}
          L29_2 = L23_2.Right
          L29_2 = L29_2 / L25_2
          L30_2 = L23_2.Bottom
          L30_2 = L30_2 / L26_2
          L28_2[1] = L29_2
          L28_2[2] = L30_2
          L27_2.Value = L28_2
          L18_2.Shader = L19_2
          L28_2 = L6_2
          L27_2 = L6_2.ReplaceAttachment
          L30_2 = A0_2
          L29_2 = A0_2.GetSlot
          L31_2 = L10_2
          L29_2 = L29_2(L30_2, L31_2)
          L30_2 = L16_2
          L31_2 = L18_2
          L27_2(L28_2, L29_2, L30_2, L31_2)
        end
      end
    end
  end
end

L1_1.apply_mask = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = L5_1[A0_2]
  if L3_2 then
    if A2_2 then
      A2_2[A0_2] = L3_2
    end
    L4_2 = L10_1
    L5_2 = L3_2
    return L4_2(L5_2)
  end
  L4_2 = A0_2
  L5_2 = L1_1.get_shared_spine_filename
  L6_2 = A0_2
  L5_2, L6_2 = L5_2(L6_2)
  L7_2 = nx
  L7_2 = L7_2.AnimationLoader
  L7_2 = L7_2.LoadSpine2
  L8_2 = L5_2
  L9_2 = L6_2
  L10_2 = application
  L10_2 = L10_2.resources
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if not L7_2 then
    L8_2 = log
    L8_2 = L8_2.error
    L9_2 = "not found animation "
    L10_2 = A0_2
    L9_2 = L9_2 .. L10_2
    L8_2(L9_2)
    L8_2 = L1_1.load_spine_skeleton
    L9_2 = "effects_common#animation_explosion"
    return L8_2(L9_2)
  end
  L8_2 = L1_1.apply_spine_distortion
  L9_2 = L7_2
  L8_2(L9_2)
  L8_2 = L1_1.apply_mask
  L9_2 = L7_2
  L10_2 = L4_2
  L8_2(L9_2, L10_2)
  L9_2 = L7_2
  L8_2 = L7_2.SetDefaultMix
  L10_2 = 0.2
  L8_2(L9_2, L10_2)
  if A1_2 then
    L8_2 = pairs
    L9_2 = A1_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.mix
      if L13_2 then
        L13_2 = pairs
        L14_2 = L12_2.mix
        L13_2, L14_2, L15_2 = L13_2(L14_2)
        for L16_2, L17_2 in L13_2, L14_2, L15_2 do
          L19_2 = L7_2
          L18_2 = L7_2.SetMix
          L20_2 = L16_2
          L21_2 = L11_2
          L22_2 = L17_2
          L18_2(L19_2, L20_2, L21_2, L22_2)
        end
      end
    end
  end
  L8_2 = {}
  L8_2.data = L7_2
  L8_2.path = L4_2
  L3_2 = L8_2
  if A2_2 then
    A2_2[L4_2] = L3_2
  end
  L5_1[L4_2] = L3_2
  L8_2 = L10_1
  L9_2 = L3_2
  return L8_2(L9_2)
end

L1_1.load_spine_skeleton = L11_1
L11_1 = nx
L11_1 = L11_1.ResourcesManager
if L11_1 then
  L11_1 = nx
  L11_1 = L11_1.ResourcesManager
  L11_1 = L11_1[3]
  L11_1 = L11_1.GetDelayedSpine
  if L11_1 then
    L11_1 = setmetatable
    L12_1 = {}
    L13_1 = battle
    L13_1 = L13_1.GameSpineScene
    L12_1.scene_cls = L13_1
    L13_1 = battle
    L13_1 = L13_1.GameSpineAnimation
    L12_1.animation_cls = L13_1
    L13_1 = {}
    L13_1.__index = L9_1
    L11_1 = L11_1(L12_1, L13_1)
    
    function L12_1(A0_2, A1_2)
      local L2_2, L3_2, L4_2
      L2_2 = A0_2.data
      if L2_2 then
        L2_2 = A0_2.data
        L2_2 = L2_2.loaded
        if not L2_2 then
          L2_2 = true
          return L2_2
        end
      end
      L2_2 = A0_2.data
      L3_2 = L2_2
      L2_2 = L2_2.HasAnimation
      L4_2 = A1_2
      return L2_2(L3_2, L4_2)
    end
    
    L11_1.has_animation = L12_1
    
    function L12_1(A0_2)
      local L1_2, L2_2
      while true do
        L1_2 = A0_2.data
        L2_2 = L1_2
        L1_2 = L1_2.process
        L1_2 = L1_2(L2_2)
        if L1_2 then
          break
        end
        L1_2 = coroutine
        L1_2 = L1_2.yield
        L1_2()
      end
    end
    
    L11_1.wait_ready = L12_1
    
    function L12_1(A0_2, A1_2, A2_2)
      local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
      L3_2 = L1_1.apply_spine_distortion
      L4_2 = A0_2
      L3_2(L4_2)
      L3_2 = L1_1.apply_mask
      L4_2 = A0_2
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
      L4_2 = A0_2
      L3_2 = A0_2.SetDefaultMix
      L5_2 = 0.2
      L3_2(L4_2, L5_2)
      if A2_2 then
        L3_2 = pairs
        L4_2 = A2_2
        L3_2, L4_2, L5_2 = L3_2(L4_2)
        for L6_2, L7_2 in L3_2, L4_2, L5_2 do
          L8_2 = L7_2.mix
          if L8_2 then
            L8_2 = pairs
            L9_2 = L7_2.mix
            L8_2, L9_2, L10_2 = L8_2(L9_2)
            for L11_2, L12_2 in L8_2, L9_2, L10_2 do
              L14_2 = A0_2
              L13_2 = A0_2.SetMix
              L15_2 = L11_2
              L16_2 = L6_2
              L17_2 = L12_2
              L13_2(L14_2, L15_2, L16_2, L17_2)
            end
          end
        end
      end
    end
    
    function L13_1(A0_2, A1_2)
      local L2_2, L3_2, L4_2, L5_2, L6_2
      L2_2 = nx
      L2_2 = L2_2.AnimationLoader
      L2_2 = L2_2.LoadSpineTo
      L3_2 = A1_2
      L4_2 = A0_2.filename
      L5_2 = A0_2.skeleton
      L6_2 = application
      L6_2 = L6_2.resources
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
      if L2_2 then
        L2_2 = L12_1
        L3_2 = A1_2
        L4_2 = A0_2.cname
        L5_2 = A0_2.animations_def
        L2_2(L3_2, L4_2, L5_2)
        L2_2 = true
        return L2_2
      end
    end
    
    L11_1.load_delayed = L13_1
    
    function L13_1(A0_2, A1_2, A2_2)
      local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
      L3_2 = L5_1[A0_2]
      if L3_2 then
        if A2_2 then
          A2_2[A0_2] = L3_2
        end
        L4_2 = L10_1
        L5_2 = L3_2
        return L4_2(L5_2)
      end
      L4_2 = A0_2
      L5_2 = L1_1.get_shared_spine_filename
      L6_2 = A0_2
      L5_2, L6_2 = L5_2(L6_2)
      L7_2 = application
      L7_2 = L7_2.resources
      L8_2 = L7_2
      L7_2 = L7_2.GetDelayedSpine
      L9_2 = L5_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L8_2 = L7_2.IsReady
        if not L8_2 then
          goto lbl_55
        end
      end
      L8_2 = nx
      L8_2 = L8_2.AnimationLoader
      L8_2 = L8_2.LoadSpine2
      L9_2 = L5_2
      L10_2 = L6_2
      L11_2 = application
      L11_2 = L11_2.resources
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if not L8_2 then
        L9_2 = log
        L9_2 = L9_2.error
        L10_2 = "not found animation "
        L11_2 = A0_2
        L10_2 = L10_2 .. L11_2
        L9_2(L10_2)
        L9_2 = L1_1.load_spine_skeleton
        L10_2 = "effects_common#animation_explosion"
        return L9_2(L10_2)
      end
      L9_2 = L12_1
      L10_2 = L8_2
      L11_2 = L4_2
      L12_2 = A1_2
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = {}
      L9_2.data = L8_2
      L9_2.path = L4_2
      L3_2 = L9_2
      goto lbl_78
      ::lbl_55::
      L9_2 = L7_2
      L8_2 = L7_2.Touch
      L8_2(L9_2)
      L8_2 = {}
      L8_2.path = L4_2
      L8_2.filename = L5_2
      L8_2.skeleton = L6_2
      L8_2.cname = L4_2
      L8_2.animations_def = A1_2
      L9_2 = L11_1
      L8_2.mt = L9_2
      L3_2 = L8_2
      L8_2 = battle
      L8_2 = L8_2.GameSpineData
      L9_2 = L7_2
      L10_2 = L6_2
      L11_2 = setmetatable
      L12_2 = L3_2
      L13_2 = {}
      L14_2 = L11_1
      L13_2.__index = L14_2
      L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2)
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L3_2.data = L8_2
      ::lbl_78::
      if A2_2 then
        A2_2[L4_2] = L3_2
      end
      L5_1[L4_2] = L3_2
      L8_2 = L10_1
      L9_2 = L3_2
      return L8_2(L9_2)
    end
    
    L1_1.load_shared_spine_skeleton = L13_1
end
else
  L11_1 = L1_1.load_spine_skeleton
  L1_1.load_shared_spine_skeleton = L11_1
end

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = string
  L1_2 = L1_2.sub
  L2_2 = A0_2
  L3_2 = 1
  L4_2 = 1
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L1_2 = L1_2 == "/"
  L2_2 = string
  L2_2 = L2_2.match
  L3_2 = A0_2
  L4_2 = "^(.+)#([%w_]+)"
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    A0_2 = L2_2
  else
    L3_2 = "skeleton"
  end
  L4_2 = L0_1.iif
  L5_2 = L1_2
  L6_2 = string
  L6_2 = L6_2.sub
  L7_2 = A0_2
  L8_2 = 2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = "gamedata/anim/"
  L8_2 = A0_2
  L9_2 = ".nxa"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2
  return L4_2, L5_2
end

L1_1.get_shared_spine_filename = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = nil
  L2_2 = 1
  L3_2 = A0_2[L2_2]
  L4_2 = A0_2.processor
  if not L4_2 then
    L4_2 = Sandbox
    L4_2 = L4_2.Processor
    L4_2 = L4_2()
  end
  L5_2 = L3_1
  L6_2 = L4_2
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L5_2 = L4_1
  L6_2 = L4_2
  L7_2 = A0_2
  L8_2 = L2_2 + 1
  L9_2 = L3_2.on_end
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L4_2.OnEnd = L5_2
  return L4_2
end

L1_1.build_sequency = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.shared
  if L1_2 then
    L1_2 = L1_1.load_shared_spine_skeleton
    L2_2 = A0_2.skelet
    L1_2 = L1_2(L2_2)
    if L1_2 then
      goto lbl_12
    end
  end
  L1_2 = L1_1.load_spine_skeleton
  L2_2 = A0_2.skelet
  L1_2 = L1_2(L2_2)
  ::lbl_12::
  L3_2 = L1_2
  L2_2 = L1_2.create_object_and_controller
  L2_2(L3_2)
  L2_2 = A0_2.skeleton_container
  if not L2_2 then
    L2_2 = Sandbox
    L2_2 = L2_2.Container
    L2_2 = L2_2()
  end
  L1_2.container = L2_2
  L2_2 = L1_2.container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = L1_2.object
  L2_2(L3_2, L4_2)
  L2_2 = L1_2.container
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L1_2.transform = L2_2
  L2_2 = A0_2.thread
  L1_2.thread = L2_2
  L2_2 = A0_2.scene
  L1_2.scene = L2_2
  L2_2 = A0_2.mix
  if L2_2 then
    L2_2 = L1_2.data
    L3_2 = L2_2
    L2_2 = L2_2.SetDefaultMix
    L4_2 = A0_2.mix
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.scale
  if L2_2 then
    L2_2 = L1_2.transform
    L3_2 = A0_2.scale
    L2_2.Scale = L3_2
  end
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_3.thread
    if L1_3 then
      L1_3 = A0_3.thread
      L2_3 = L1_3
      L1_3 = L1_3.RemoveThread
      L3_3 = A0_3.controller
      L1_3(L2_3, L3_3)
    end
    L1_3 = A0_3.container
    if L1_3 then
      L1_3 = A0_3.container
      L2_3 = L1_3
      L1_3 = L1_3.RemoveFromScene
      L1_3(L2_3)
    end
  end
  
  L1_2.stop = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3
    L2_3 = A0_3
    L1_3 = A0_3.stop
    L1_3(L2_3)
    L1_3 = A0_3.controller
    if L1_3 then
      L1_3 = A0_3.controller
      L2_3 = L1_3
      L1_3 = L1_3.Clear
      L1_3(L2_3)
    end
    A0_3.controller = nil
    A0_3.container = nil
    A0_3.object = nil
    A0_3.scene = nil
    A0_3.thread = nil
    L2_3 = A0_3
    L1_3 = A0_3.discard
    L1_3(L2_3)
  end
  
  L1_2.release = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    L3_3 = A0_3.thread
    L4_3 = L3_3
    L3_3 = L3_3.AddThread
    L5_3 = A0_3.controller
    L3_3(L4_3, L5_3)
    L3_3 = A0_3.scene
    if L3_3 then
      L3_3 = A0_3.scene
      L4_3 = L3_3
      L3_3 = L3_3.AddObject
      L5_3 = A0_3.container
      L3_3(L4_3, L5_3)
    end
    L3_3 = A0_3.controller
    L4_3 = L3_3
    L3_3 = L3_3.StartAnimation
    L5_3 = A1_3
    L6_3 = 1
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = A0_3.controller
    L4_3 = A2_3 or L4_3
    if not A2_3 then
      function L4_3()
        local L0_4, L1_4
        
        L0_4 = A0_3.container
        L1_4 = L0_4
        L0_4 = L0_4.RemoveFromScene
        L0_4(L1_4)
        L0_4 = A0_3.controller
        L1_4 = L0_4
        L0_4 = L0_4.Clear
        L0_4(L1_4)
      end
    end
    L3_3.OnEnd = L4_3
  end
  
  L1_2.play = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A0_3.thread
    L3_3 = L2_3
    L2_3 = L2_3.AddThread
    L4_3 = A0_3.controller
    L2_3(L3_3, L4_3)
    L2_3 = A0_3.scene
    if L2_3 then
      L2_3 = A0_3.scene
      L3_3 = L2_3
      L2_3 = L2_3.AddObject
      L4_3 = A0_3.container
      L2_3(L3_3, L4_3)
    end
    L2_3 = A0_3.controller
    L3_3 = L2_3
    L2_3 = L2_3.StartAnimation
    L4_3 = A1_3
    L5_3 = 0
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L1_2.play_loop = L2_2
  
  function L2_2(A0_3)
    local L1_3
    L1_3 = A0_3.container
    L1_3.Visible = false
  end
  
  L1_2.hide = L2_2
  
  function L2_2(A0_3)
    local L1_3
    L1_3 = A0_3.container
    L1_3.Visible = true
  end
  
  L1_2.show = L2_2
  L2_2 = Sandbox
  L2_2 = L2_2.modules
  L2_2 = L2_2.spine
  if L2_2 then
    function L2_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      
      L2_3 = A0_3.object
      L3_3 = L2_3
      L2_3 = L2_3.CalcBoundingBox
      L2_3 = L2_3(L3_3)
      L3_3 = A0_3.object
      L4_3 = L3_3
      L3_3 = L3_3.GlobalToLocal
      L5_3 = A1_3
      L3_3 = L3_3(L4_3, L5_3)
      L5_3 = L2_3
      L4_3 = L2_3.PointInside
      L6_3 = L3_3
      L4_3 = L4_3(L5_3, L6_3)
      if L4_3 then
        L5_3 = L2_3
        L4_3 = L2_3.CheckHitLocal
        L6_3 = L3_3
        L7_3 = application
        L7_3 = L7_3.resources
        return L4_3(L5_3, L6_3, L7_3)
      end
      L4_3 = false
      return L4_3
    end
    
    L1_2.check_touch = L2_2
  else
    function L2_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      
      L2_3 = A0_3.controller
      L3_3 = L2_3
      L2_3 = L2_3.CalcBoundingBox
      L2_3 = L2_3(L3_3)
      L3_3 = A0_3.object
      L4_3 = L3_3
      L3_3 = L3_3.GlobalToLocal
      L5_3 = A1_3
      L3_3 = L3_3(L4_3, L5_3)
      L5_3 = L2_3
      L4_3 = L2_3.PointInside
      L6_3 = L3_3
      L4_3 = L4_3(L5_3, L6_3)
      if L4_3 then
        L5_3 = L2_3
        L4_3 = L2_3.CheckHitLocal
        L6_3 = L3_3
        L7_3 = application
        L7_3 = L7_3.resources
        return L4_3(L5_3, L6_3, L7_3)
      end
      L4_3 = false
      return L4_3
    end
    
    L1_2.check_touch = L2_2
  end
  
  function L2_2(A0_3)
    local L1_3, L2_3
    L2_3 = A0_3
    L1_3 = A0_3.release
    L1_3(L2_3)
  end
  
  L1_2.destroy = L2_2
  return L1_2
end

L1_1.load_skeleton_animation = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L1_1.load_skeleton_animation
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.thread
  if not L2_2 then
    L2_2 = application
    L2_2 = L2_2.thread
  end
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = L1_2.controller
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = A0_2.play
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L5_2 == 1 then
      L7_2 = L1_2.controller
      L8_2 = L7_2
      L7_2 = L7_2.StartAnimation
      L9_2 = L6_2
      L10_2 = 0
      L7_2(L8_2, L9_2, L10_2)
    else
      L7_2 = L1_2.controller
      L8_2 = L7_2
      L7_2 = L7_2.AddAnimation
      L9_2 = L6_2
      L10_2 = 0
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L2_2 = A0_2.dnt_remove
  if not L2_2 then
    L2_2 = L1_2.controller
    
    function L3_2()
      local L0_3, L1_3
      L0_3 = L1_2.container
      L1_3 = L0_3
      L0_3 = L0_3.RemoveFromScene
      L0_3(L1_3)
      L0_3 = L1_2.controller
      L1_3 = L0_3
      L0_3 = L0_3.Clear
      L0_3(L1_3)
      L0_3 = L1_2
      L1_3 = L0_3
      L0_3 = L0_3.release
      L0_3(L1_3)
    end
    
    L2_2.OnEnd = L3_2
  end
  L2_2 = A0_2.container
  if L2_2 then
    L2_2 = A0_2.container
    L3_2 = L2_2
    L2_2 = L2_2.AddObject
    L4_2 = L1_2.container
    L2_2(L3_2, L4_2)
  end
  return L1_2
end

L1_1.play_skeleton_animation = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.ControllerAlpha
  L7_2 = A0_2
  L6_2 = A0_2.GetColorModificator
  L6_2, L7_2 = L6_2(L7_2)
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.Begin = 1
  L4_2.End = 0
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.Processor
  L6_2 = L6_2()
  L5_2.Controller = L3_2
  L5_2.Time = A1_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.Start
  L5_2(L6_2)
  if A2_2 then
    L4_2.OnEnd = A2_2
  end
  return L4_2
end

L1_1.fade_out = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2
  L5_2 = Sandbox
  L5_2 = L5_2.ControllerMap
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  L6_2 = 10
  L7_2 = 1 / L6_2
  L8_2 = L7_2 * L7_2
  L9_2 = L8_2 * L7_2
  L10_2 = 3 * L7_2
  L11_2 = 3 * L8_2
  L12_2 = 6 * L8_2
  L13_2 = 6 * L9_2
  L14_2 = -A1_2
  L14_2 = L14_2 * 2
  L14_2 = L14_2 + A3_2
  L15_2 = -A2_2
  L15_2 = L15_2 * 2
  L15_2 = L15_2 + A4_2
  L16_2 = A1_2 - A3_2
  L16_2 = L16_2 * 3
  L16_2 = L16_2 + 1
  L17_2 = A2_2 - A4_2
  L17_2 = L17_2 * 3
  L17_2 = L17_2 + 1
  L18_2 = A1_2 * L10_2
  L19_2 = L14_2 * L11_2
  L18_2 = L18_2 + L19_2
  L19_2 = L16_2 * L9_2
  L18_2 = L18_2 + L19_2
  L19_2 = A2_2 * L10_2
  L20_2 = L15_2 * L11_2
  L19_2 = L19_2 + L20_2
  L20_2 = L17_2 * L9_2
  L19_2 = L19_2 + L20_2
  L20_2 = L14_2 * L12_2
  L21_2 = L16_2 * L13_2
  L20_2 = L20_2 + L21_2
  L21_2 = L15_2 * L12_2
  L22_2 = L17_2 * L13_2
  L21_2 = L21_2 + L22_2
  L22_2 = L16_2 * L13_2
  L23_2 = L17_2 * L13_2
  L24_2 = L18_2
  L25_2 = L19_2
  L26_2 = 1
  L27_2 = 9
  L28_2 = 1
  for L29_2 = L26_2, L27_2, L28_2 do
    L31_2 = L5_2
    L30_2 = L5_2.SetPoint
    L32_2 = L24_2
    L33_2 = L25_2
    L30_2(L31_2, L32_2, L33_2)
    L18_2 = L18_2 + L20_2
    L19_2 = L19_2 + L21_2
    L20_2 = L20_2 + L22_2
    L21_2 = L21_2 + L23_2
    L24_2 = L24_2 + L18_2
    L25_2 = L25_2 + L19_2
  end
  return L5_2
end

L1_1.build_curve = L11_1
return L1_1

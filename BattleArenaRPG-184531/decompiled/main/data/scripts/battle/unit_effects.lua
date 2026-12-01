local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.animation"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.effects_stack"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L2_1
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "battle.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "battle.hp_bar_buff"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L2_1.EffectAnim
L6_1 = L6_1(L7_1)

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = L4_1
  L7_2 = L6_2
  L6_2 = L6_2.load_animation
  L8_2 = A2_2.name
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2.data
  L8_2 = L7_2
  L7_2 = L7_2.SetMix
  L9_2 = "Start"
  L10_2 = "Loop"
  L11_2 = 0
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = L6_2
  L7_2 = L6_2.create_object_and_controller
  L7_2(L8_2)
  L7_2 = L6_2.controller
  L8_2 = Sandbox
  L8_2 = L8_2.Container
  L8_2 = L8_2()
  A0_2._node = L8_2
  L8_2 = A0_2._node
  L9_2 = A2_2.z
  if not L9_2 then
    L9_2 = 0
  end
  L8_2.Order = L9_2
  L8_2 = L6_2.object
  A0_2._animation_node = L8_2
  A0_2._def = A2_2
  A0_2._reflection = A4_2
  A0_2._transform = A3_2
  A0_2._controller = L7_2
  A0_2._effect = A1_2
  L9_2 = A0_2
  L8_2 = A0_2.set_parent
  L10_2 = A1_2.parent
  L8_2(L9_2, L10_2)
  L9_2 = L6_2
  L8_2 = L6_2.has_animation
  L10_2 = "Start"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = L7_2
    L8_2 = L7_2.StartAnimation
    L10_2 = "Start"
    L11_2 = 1
    L8_2(L9_2, L10_2, L11_2)
  end
  L9_2 = L6_2
  L8_2 = L6_2.has_animation
  L10_2 = "Loop"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 and not A5_2 then
    L9_2 = L7_2
    L8_2 = L7_2.AddAnimation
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
    
    L7_2.OnEnd = L8_2
  end
  L8_2 = A1_2.container
  L9_2 = L8_2
  L8_2 = L8_2.AddObject
  L10_2 = A0_2._node
  L8_2(L9_2, L10_2)
  L8_2 = A1_2.thread
  L9_2 = L8_2
  L8_2 = L8_2.AddThread
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._node
  if not L2_2 then
    return
  end
  L2_2 = nil
  if A1_2 then
    L3_2 = A1_2.object
    if L3_2 then
      L3_2 = A0_2._def
      L3_2 = L3_2.slot
      if L3_2 then
        L3_2 = A0_2._def
        L3_2 = L3_2.slot
        if L3_2 ~= "" then
          L3_2 = A1_2.object
          L4_2 = L3_2
          L3_2 = L3_2.GetSlot
          L5_2 = A0_2._def
          L5_2 = L5_2.slot
          L3_2 = L3_2(L4_2, L5_2)
          L2_2 = L3_2
        end
      end
    end
  end
  L3_2 = A0_2._animation_node
  L4_2 = L3_2
  L3_2 = L3_2.RemoveFromScene
  L3_2(L4_2)
  L3_2 = A0_2._node
  L4_2 = L3_2
  L3_2 = L3_2.Clear
  L3_2(L4_2)
  L3_2 = A0_2._animation_node
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  if L2_2 then
    L4_2 = A0_2._node
    L5_2 = L4_2
    L4_2 = L4_2.SetTransformModificator
    L6_2 = A1_2.transform
    L4_2(L5_2, L6_2)
    L4_2 = Sandbox
    L4_2 = L4_2.ContainerTransformCopy
    L5_2 = L2_2
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2._def
    L5_2 = L5_2.scale
    L6_2 = A1_2.transform
    L6_2 = L6_2.Scale
    L5_2 = L5_2 / L6_2
    L3_2.Scale = L5_2
    L6_2 = L4_2
    L5_2 = L4_2.AddObject
    L7_2 = A0_2._animation_node
    L5_2(L6_2, L7_2)
    L5_2 = A0_2._node
    L6_2 = L5_2
    L5_2 = L5_2.AddObject
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  else
    L4_2 = A0_2._node
    L5_2 = L4_2
    L4_2 = L4_2.SetTransformModificator
    L6_2 = A0_2._transform
    L4_2(L5_2, L6_2)
    L4_2 = A0_2._def
    L4_2 = L4_2.scale
    L3_2.Scale = L4_2
    L4_2 = A0_2._node
    L5_2 = L4_2
    L4_2 = L4_2.AddObject
    L6_2 = A0_2._animation_node
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2._reflection
  if L4_2 then
    L4_2 = L3_2.ScaleX
    L4_2 = -L4_2
    L3_2.ScaleX = L4_2
  end
end

L6_1.set_parent = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2.object_container
  L2_2(L3_2, L4_2)
  L2_2 = Sandbox
  L2_2 = L2_2.ThreadsMgr
  L2_2 = L2_2()
  A0_2.scaled_thread = L2_2
  L2_2 = {}
  A0_2._stacks = L2_2
  A0_2._unit = A1_2
  L2_2 = {}
  A0_2.bars_buff = L2_2
end

L3_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._unit
  L3_2 = L1_2
  L2_2 = L1_2.get_slot_pos
  L4_2 = "effects_top"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.model
  L4_2 = L3_2
  L3_2 = L3_2.get_unit_scale
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.y
  L4_2 = L4_2 + 2
  L4_2 = L4_2 * L3_2
  L4_2 = L4_2 - 3
  L2_2.y = L4_2
  L4_2 = L2_2.x
  L4_2 = L4_2 * L3_2
  L2_2.x = L4_2
  return L2_2
end

L3_1.update_hp_position = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.bars_buff
  L4_2 = L5_1
  L5_2 = A2_2
  L6_2 = A0_2._unit
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2[A2_2] = L4_2
  L3_2 = A0_2._unit
  L3_2 = L3_2.battle
  L3_2 = L3_2.ui_scene
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.bars_buff
  L5_2 = L5_2[A2_2]
  L5_2 = L5_2._container
  L3_2(L4_2, L5_2)
end

L3_1.add_hp_progress = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = pairs
  L3_2 = A0_2.bars_buff
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L6_2 then
      L7_2 = L6_2._position
      if L7_2 then
        L7_2 = pairs
        L8_2 = L6_2.unit
        L8_2 = L8_2.model
        L8_2 = L8_2.buff_list
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = L11_2.def
          L12_2 = L12_2.id
          L13_2 = L6_2.buff_id
          if L12_2 == L13_2 then
            L12_2 = L11_2.shield
            if L12_2 then
              L12_2 = L11_2.def
              L12_2 = L12_2.not_need_mod
              if L12_2 then
                L12_2 = 1
                if L12_2 then
                  goto lbl_38
                end
              end
              L12_2 = L6_2.unit
              L12_2 = L12_2.model
              L12_2 = L12_2.config
              L12_2 = L12_2.hp_mod
              if not L12_2 then
                L12_2 = 1
              end
              ::lbl_38::
              L14_2 = L6_2
              L13_2 = L6_2.update_hp
              L15_2 = L11_2.shield
              L16_2 = L11_2.def
              L16_2 = L16_2.shield_value
              L16_2 = L16_2 * L12_2
              L15_2 = L15_2 / L16_2
              L16_2 = A1_2
              L13_2(L14_2, L15_2, L16_2)
            end
          end
        end
        L7_2 = A0_2._unit
        L7_2 = L7_2.pos_transform
        L7_2 = L7_2.TranslateX
        L8_2 = A0_2._unit
        L8_2 = L8_2.pos_transform
        L8_2 = L8_2.TranslateY
        L10_2 = L6_2
        L9_2 = L6_2.update_pos
        L11_2 = L7_2
        L12_2 = L8_2
        L14_2 = A0_2
        L13_2 = A0_2.update_hp_position
        L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2)
        L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      end
    end
  end
end

L3_1.update_hp_bars = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L3_1.baseclass
  L3_2 = L3_2.update
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.scaled_thread
  L4_2 = L3_2
  L3_2 = L3_2.Update
  L5_2 = A1_2 * A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_hp_bars
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L3_1.update = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = pairs
  L3_2 = A0_2._effects
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = pairs
    L7_2 = L5_2.animations
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2 in L6_2, L7_2, L8_2 do
      L11_2 = L9_2
      L10_2 = L9_2.set_parent
      L12_2 = A1_2
      L10_2(L11_2, L12_2)
    end
  end
end

L3_1.update_parent = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
  local L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  if A4_2 then
    L8_2 = A0_2._stacks
    L8_2 = L8_2[A1_2]
    if L8_2 then
      L9_2 = L8_2.count
      if L9_2 then
        L9_2 = L8_2.count
        L9_2 = L9_2 + 1
        L8_2.count = L9_2
        return L8_2
      end
    end
  end
  if A3_2 then
    L8_2 = A0_2.thread
    if L8_2 then
      goto lbl_20
    end
  end
  L8_2 = A0_2.scaled_thread
  ::lbl_20::
  L10_2 = A0_2
  L9_2 = A0_2.create_effect
  L11_2 = A1_2
  L12_2 = A2_2
  L13_2 = L8_2
  L14_2 = A5_2
  L15_2 = A6_2
  L16_2 = A7_2
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L10_2 = A0_2._stacks
  L10_2[A1_2] = L9_2
  return L9_2
end

L3_1.add = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L7_2 = Sandbox
  L7_2 = L7_2.TransformModificator
  L7_2 = L7_2()
  L8_2 = type
  L9_2 = A2_2
  L8_2 = L8_2(L9_2)
  if L8_2 == "table" then
    L8_2 = A2_2[1]
    L7_2.ScaleX = L8_2
    L8_2 = A2_2[2]
    L7_2.ScaleY = L8_2
  else
    L8_2 = A2_2 or L8_2
    if not A2_2 then
      L8_2 = 1
    end
    L7_2.Scale = L8_2
  end
  L8_2 = A0_2._unit
  L8_2 = L8_2.busy_indicator
  if not L8_2 then
    L8_2 = A0_2._unit
    L8_2 = L8_2.skeleton
  end
  L9_2 = {}
  L9_2.thread = A3_2
  L10_2 = A0_2.container
  L9_2.container = L10_2
  L9_2.parent = L8_2
  L10_2 = name
  L9_2.name = L10_2
  L9_2.count = 1
  L10_2 = {}
  L9_2.animations = L10_2
  L10_2 = ipairs
  L11_2 = A1_2.animations
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L6_1
    L16_2 = L9_2
    L17_2 = L14_2
    L18_2 = L7_2
    L19_2 = A5_2
    L20_2 = A6_2
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2)
    L16_2 = L9_2.animations
    L16_2[L15_2] = true
  end
  L9_2.parent = nil
  L10_2 = A1_2.sound
  if L10_2 then
    L10_2 = next
    L11_2 = A1_2.sound
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L10_2 = L1_1.get_effect_sound
      L11_2 = A1_2.sound
      L11_2 = L11_2.name
      L10_2 = L10_2(L11_2)
      L12_2 = L10_2
      L11_2 = L10_2.PlayExControl
      L13_2 = 0
      L14_2 = A1_2.sound
      L14_2 = L14_2.volume
      L14_2 = L14_2 / 100
      L15_2 = 0
      L11_2(L12_2, L13_2, L14_2, L15_2)
    end
  end
  L10_2 = A0_2
  if A4_2 then
    L11_2 = A4_2[1]
    if L11_2 == "shield_type" then
      L12_2 = A0_2
      L11_2 = A0_2.add_hp_progress
      L13_2 = A4_2
      L14_2 = A1_2
      L11_2(L12_2, L13_2, L14_2)
    end
  end
  
  function L11_2(A0_3)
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
    L1_3 = A0_3.shader
    if L1_3 then
      L1_3 = A0_3.shader
      L2_3 = L1_3
      L1_3 = L1_3.destroy
      L1_3(L2_3)
      A0_3.shader = nil
    end
    L1_3 = L10_2.bars_buff
    L2_3 = A1_2
    L1_3 = L1_3[L2_3]
    if L1_3 then
      L1_3 = L10_2.bars_buff
      L2_3 = A1_2
      L1_3 = L1_3[L2_3]
      L1_3 = L1_3._container
      if L1_3 then
        L1_3 = L10_2.bars_buff
        L2_3 = A1_2
        L1_3 = L1_3[L2_3]
        L1_3 = L1_3._container
        L2_3 = L1_3
        L1_3 = L1_3.RemoveFromScene
        L1_3(L2_3)
      end
    end
    L1_3 = L10_2._effects
    L1_3[A0_3] = nil
  end
  
  L9_2.destroy = L11_2
  
  function L11_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.animations
    L2_3[A1_3] = nil
    L2_3 = next
    L3_3 = A0_3.animations
    L2_3 = L2_3(L3_3)
    if not L2_3 then
      L2_3 = L10_2._effects
      L2_3[A0_3] = nil
    end
  end
  
  L9_2.on_destroyed = L11_2
  L11_2 = A0_2._effects
  L11_2[L9_2] = true
  return L9_2
end

L3_1.create_effect = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.destroy
  L2_2 = A0_2
  L1_2(L2_2)
end

L3_1.destroy = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  A0_2._stacks = L1_2
  A0_2._unit = nil
  L1_2 = A0_2.scaled_thread
  if L1_2 then
    L1_2 = A0_2.scaled_thread
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
  end
end

L3_1.discard = L7_1
return L3_1

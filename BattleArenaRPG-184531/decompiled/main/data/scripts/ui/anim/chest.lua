local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.animation"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = {}
  end
  A0_2._data = L2_2
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.destroy
  L2_2(L3_2)
  L2_2 = L2_1.chest_types
  L2_2 = L2_2.by_type
  L3_2 = A1_2.type
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = A1_2.view_coin
    if not L3_2 then
      L3_2 = L2_2.view_coin
    end
    A1_2.view_coin = L3_2
    L3_2 = A1_2.animation_name
    if not L3_2 then
      L3_2 = "/images/chests.nxa#"
      L4_2 = L2_2.drop_line
      L3_2 = L3_2 .. L4_2
    end
    A1_2.animation_name = L3_2
  end
  L3_2 = A1_2.widget
  if L3_2 then
    L3_2 = A1_2.widget
    A0_2._widget = L3_2
    L3_2 = A0_2._widget
    L3_2 = L3_2.Thread
    A0_2._thread = L3_2
  end
  L3_2 = A1_2.thread
  if L3_2 then
    L3_2 = A1_2.thread
    A0_2._thread = L3_2
  end
  L3_2 = L1_1.load_skeleton_animation
  L4_2 = {}
  L5_2 = A1_2.animation_name
  L4_2.skelet = L5_2
  L3_2 = L3_2(L4_2)
  A0_2._skeleton = L3_2
  L3_2 = A1_2.view_coin
  if L3_2 then
    L3_2 = A1_2.view_coin
    if L3_2 ~= "" then
      L3_2 = Sandbox
      L3_2 = L3_2.Container
      L3_2 = L3_2()
      L4_2 = L0_1.new
      L5_2 = {}
      L6_2 = Sandbox
      L6_2 = L6_2.Sprite
      L6_2 = L6_2()
      L7_2 = images
      L7_2 = L7_2.icons
      L7_2 = L7_2.currency
      L8_2 = A1_2.view_coin
      L7_2 = L7_2[L8_2]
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
      L5_2.Scale = 2.1
      L5_2 = A0_2._skeleton
      L5_2 = L5_2.object
      L6_2 = L5_2
      L5_2 = L5_2.SetAttachement
      L7_2 = "Coin"
      L8_2 = L3_2
      L5_2(L6_2, L7_2, L8_2)
    end
  end
  L3_2 = A1_2.shadow
  if L3_2 then
    L3_2 = L0_1.new
    L4_2 = {}
    L5_2 = Sandbox
    L5_2 = L5_2.Sprite
    L5_2 = L5_2()
    L6_2 = images
    L6_2 = L6_2.scenes
    L6_2 = L6_2.arena
    L6_2 = L6_2.chest_shadow
    L4_2.Image = L6_2
    L4_2.Order = -50
    L4_2[1] = L5_2
    L3_2 = L3_2(L4_2)
    A0_2._shadow = L3_2
    L3_2 = A0_2._skeleton
    L3_2 = L3_2.container
    L4_2 = L3_2
    L3_2 = L3_2.AddObject
    L5_2 = A0_2._shadow
    L3_2(L4_2, L5_2)
  end
  L3_2 = A1_2.pos
  if L3_2 then
    L3_2 = A0_2._skeleton
    L3_2 = L3_2.transform
    L4_2 = A1_2.pos
    L3_2.Translate = L4_2
  end
  L3_2 = A1_2.scale
  if L3_2 then
    L3_2 = A0_2._skeleton
    L3_2 = L3_2.transform
    L4_2 = A1_2.scale
    L3_2.Scale = L4_2
  end
  L3_2 = A1_2.widget
  if L3_2 then
    L3_2 = A0_2._widget
    L4_2 = A0_2._skeleton
    L4_2 = L4_2.container
    L3_2.object = L4_2
  end
  L3_2 = A1_2.container
  if L3_2 then
    L3_2 = A1_2.container
    A0_2._container = L3_2
    L3_2 = A0_2._container
    L4_2 = L3_2
    L3_2 = L3_2.AddObject
    L5_2 = A0_2._skeleton
    L5_2 = L5_2.container
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2._thread
  if L3_2 then
    L3_2 = A0_2._thread
    L4_2 = L3_2
    L3_2 = L3_2.AddThread
    L5_2 = A0_2._skeleton
    L5_2 = L5_2.controller
    L3_2(L4_2, L5_2)
  end
end

L3_1.load = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._skeleton
  if L2_2 then
    L2_2 = A0_2._skeleton
    L2_2 = L2_2.controller
    if L2_2 then
      L2_2 = A0_2._skeleton
      L2_2 = L2_2.controller
      L3_2 = L2_2
      L2_2 = L2_2.Update
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L3_1.update = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._skeleton
  if L3_2 then
    L3_2 = A0_2._skeleton
    L3_2 = L3_2.controller
    L4_2 = L3_2
    L3_2 = L3_2.StartAnimation
    L5_2 = A1_2
    if A2_2 then
      L6_2 = 0
      if L6_2 then
        goto lbl_14
      end
    end
    L6_2 = 1
    ::lbl_14::
    L3_2(L4_2, L5_2, L6_2)
  end
end

L3_1.play = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2._skeleton
  if L2_2 then
    L2_2 = #A1_2
    L3_2 = ipairs
    L4_2 = A1_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      if L6_2 == 1 then
        L8_2 = A0_2._skeleton
        L8_2 = L8_2.controller
        L9_2 = L8_2
        L8_2 = L8_2.StartAnimation
        L10_2 = L7_2
        L11_2 = 1
        L8_2(L9_2, L10_2, L11_2)
      else
        L8_2 = A0_2._skeleton
        L8_2 = L8_2.controller
        L9_2 = L8_2
        L8_2 = L8_2.AddAnimation
        L10_2 = L7_2
        if L6_2 == L2_2 then
          L11_2 = 0
          if L11_2 then
            goto lbl_28
          end
        end
        L11_2 = 1
        ::lbl_28::
        L8_2(L9_2, L10_2, L11_2)
      end
    end
  end
end

L3_1.play_seq = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._skeleton
  if L1_2 then
    L1_2 = A0_2._skeleton
    L2_2 = L1_2
    L1_2 = L1_2.release
    L1_2(L2_2)
    A0_2._skeleton = nil
  end
  L1_2 = A0_2._widget
  if L1_2 then
    L1_2 = A0_2._widget
    L1_2.object = nil
    A0_2._widget = nil
  end
  L1_2 = A0_2._anim_thread
  if L1_2 then
    L1_2 = A0_2._anim_thread
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._anim_thread = nil
  end
  A0_2._thread = nil
end

L3_1.destroy = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._widget
  if L1_2 then
    L1_2 = {}
    L2_2 = A0_2._widget
    L2_2 = L2_2.absolutePosition
    L2_2 = L2_2.left
    L3_2 = A0_2._widget
    L3_2 = L3_2.object
    L3_2 = L3_2.Translate
    L3_2 = L3_2.x
    L2_2 = L2_2 + L3_2
    L3_2 = A0_2._widget
    L3_2 = L3_2.absolutePosition
    L3_2 = L3_2.top
    L4_2 = A0_2._widget
    L4_2 = L4_2.object
    L4_2 = L4_2.Translate
    L4_2 = L4_2.y
    L3_2 = L3_2 + L4_2
    L1_2[1] = L2_2
    L1_2[2] = L3_2
    return L1_2
  end
  L1_2 = A0_2._skeleton
  if L1_2 then
    L1_2 = A0_2._skeleton
    L1_2 = L1_2.container
    L2_2 = L1_2
    L1_2 = L1_2.LocalToGlobal
    L3_2 = {}
    L4_2 = 0
    L5_2 = 0
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    return L1_2(L2_2, L3_2)
  end
end

L3_1.get_absolute_position = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._widget
  if L1_2 then
    L1_2 = A0_2._widget
    L1_2 = L1_2.object
    L2_2 = L1_2
    L1_2 = L1_2.GetTransformModificator
    L1_2 = L1_2(L2_2)
    L1_2 = L1_2.Scale
    return L1_2
  end
  L1_2 = A0_2._skeleton
  if L1_2 then
    L1_2 = A0_2._skeleton
    L1_2 = L1_2.container
    L2_2 = L1_2
    L1_2 = L1_2.LocalToGlobal
    L3_2 = {}
    L4_2 = 0
    L5_2 = 0
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2._skeleton
    L2_2 = L2_2.container
    L3_2 = L2_2
    L2_2 = L2_2.LocalToGlobal
    L4_2 = {}
    L5_2 = 0
    L6_2 = 1
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2 - L1_2
    L4_2 = L3_2
    L3_2 = L3_2.length
    return L3_2(L4_2)
  end
end

L3_1.get_scale = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._skeleton
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L3_1.show = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._skeleton
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L3_1.hide = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._skeleton
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2._skeleton
  L2_2 = L2_2.transform
  L4_2 = A0_2
  L3_2 = A0_2.get_scale
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.Scale
  L5_2 = A1_2.scale
  if not L5_2 then
    L5_2 = L3_2
  end
  L2_2.Scale = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.get_absolute_position
  L5_2 = L5_2(L6_2)
  L6_2 = L2_2.Translate
  L7_2 = A0_2._widget
  if L7_2 then
    L7_2 = A0_2._widget
    L7_2.object = nil
  end
  L7_2 = A0_2._container
  if L7_2 then
    L7_2 = A0_2._container
    L8_2 = L7_2
    L7_2 = L7_2.RemoveObject
    L9_2 = A0_2._skeleton
    L9_2 = L9_2.container
    L7_2(L8_2, L9_2)
  end
  L7_2 = A1_2.pos
  if not L7_2 then
    L7_2 = L5_2
  end
  L2_2.Translate = L7_2
  L7_2 = A0_2._shadow
  if L7_2 then
    L7_2 = A0_2._shadow
    L7_2.Visible = false
  end
  L7_2 = A1_2.container
  L8_2 = L7_2
  L7_2 = L7_2.AddObject
  L9_2 = A0_2._skeleton
  L9_2 = L9_2.container
  L7_2(L8_2, L9_2)
  L7_2 = A1_2.on_start
  if L7_2 then
    L7_2 = A1_2.on_start
    L7_2()
  end
  L7_2 = A0_2._thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.play
    L2_3 = "disable"
    L3_3 = true
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = L0_1.pause
    L1_3 = 0.2
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.play
    L2_3 = "chest_appearance"
    L3_3 = false
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = L1_1.build_sequency
    L1_3 = {}
    L2_3 = {}
    L3_3 = {}
    L4_3 = {}
    L5_3 = Sandbox
    L5_3 = L5_3.ControllerScale
    L6_3 = L2_2
    L5_3 = L5_3(L6_3)
    L6_3 = L2_2.Scale
    L4_3.Begin = L6_3
    L6_3 = L3_2
    L4_3.End = L6_3
    L4_3[1] = L5_3
    L5_3 = {}
    L6_3 = Sandbox
    L6_3 = L6_3.ControllerTranslate
    L7_3 = L2_2
    L6_3 = L6_3(L7_3)
    L7_3 = L2_2.Translate
    L5_3.Begin = L7_3
    L7_3 = L5_2
    L5_3.End = L7_3
    L5_3[1] = L6_3
    L3_3[1] = L4_3
    L3_3[2] = L5_3
    L2_3.time = 0.6
    
    function L4_3()
      local L0_4, L1_4, L2_4
      A0_2._anim_thread = nil
      L0_4 = A1_2.container
      L1_4 = L0_4
      L0_4 = L0_4.RemoveObject
      L2_4 = A0_2._skeleton
      L2_4 = L2_4.container
      L0_4(L1_4, L2_4)
      L0_4 = A0_2._skeleton
      L0_4 = L0_4.transform
      L1_4 = L6_2
      L0_4.Translate = L1_4
      L0_4 = A0_2._skeleton
      L0_4 = L0_4.transform
      L1_4 = L4_2
      L0_4.Scale = L1_4
      L0_4 = A0_2._widget
      if L0_4 then
        L0_4 = A0_2._widget
        L1_4 = A0_2._skeleton
        L1_4 = L1_4.container
        L0_4.object = L1_4
      end
      L0_4 = A0_2._shadow
      if L0_4 then
        L0_4 = A0_2._shadow
        L0_4.Visible = true
      end
      L0_4 = A0_2._container
      if L0_4 then
        L0_4 = A0_2._container
        L1_4 = L0_4
        L0_4 = L0_4.AddObject
        L2_4 = A0_2._skeleton
        L2_4 = L2_4.container
        L0_4(L1_4, L2_4)
      end
      L0_4 = A1_2.on_end
      if L0_4 then
        L0_4 = A1_2.on_end
        L0_4()
      end
    end
    
    L2_3.on_end = L4_3
    L2_3[1] = L3_3
    L1_3[1] = L2_3
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.Start
    L1_3(L2_3)
    A0_2._anim_thread = L0_3
    L1_3 = A0_2._thread
    L2_3 = L1_3
    L1_3 = L1_3.AddThread
    L3_3 = L0_3
    L1_3(L2_3, L3_3)
  end
  
  L7_2(L8_2, L9_2)
end

L3_1.show_appearance = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._skeleton
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2._skeleton
  L2_2 = L2_2.object
  L3_2 = L2_2
  L2_2 = L2_2.GlobalToLocal
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._skeleton
  L3_2 = L3_2.object
  L4_2 = L3_2
  L3_2 = L3_2.CheckHitLocal
  L5_2 = L2_2
  L6_2 = application
  L6_2 = L6_2.resources
  return L3_2(L4_2, L5_2, L6_2)
end

L3_1.check_touch = L4_1
return L3_1

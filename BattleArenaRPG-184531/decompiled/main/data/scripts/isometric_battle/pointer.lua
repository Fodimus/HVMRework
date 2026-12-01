local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = Sandbox
L4_1 = L4_1.Vector2f
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  A0_2.parent_scene = A1_2
  L3_2 = L2_1.create_delayed_container
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.pos = L5_2
  L4_2.scale = 0.5
  L3_2 = L3_2(L4_2)
  A0_2.root = L3_2
  L3_2 = A1_2.battle
  A0_2.battle = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  A0_2.transform = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.GetColorModificator
  L3_2 = L3_2(L4_2)
  A0_2._color = L3_2
  L3_2 = A2_2 or L3_2
  if not A2_2 then
    L3_2 = 0.5
  end
  A0_2.scale = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.initialize_art
  L3_2(L4_2)
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = "gamedata/art/depths_chaos/isometric/common/pointer/pointer_round.nxi"
  L2_2 = "gamedata/art/depths_chaos/isometric/common/pointer/pointer_arrow.nxi"
  L3_2 = A0_2.parent_scene
  L3_2 = L3_2.get_point_art
  if L3_2 then
    L3_2 = A0_2.parent_scene
    L3_2 = L3_2.get_point_art
    L3_2, L4_2 = L3_2()
    L2_2 = L4_2
    L1_2 = L3_2
  end
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L3_2 or not L4_2 then
    return
  end
  L5_2 = L0_1.new
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.Sprite
  L7_2 = L7_2()
  L6_2.Image = L3_2
  L8_2 = L4_1
  L9_2 = L3_2.Width
  L9_2 = -L9_2
  L9_2 = L9_2 / 2
  L10_2 = L3_2.Height
  L10_2 = -L10_2
  L10_2 = L10_2 / 2
  L8_2 = L8_2(L9_2, L10_2)
  L6_2.Pos = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = Sandbox
  L6_2 = L6_2.Container
  L6_2 = L6_2()
  L7_2 = L0_1.new
  L8_2 = {}
  L9_2 = Sandbox
  L9_2 = L9_2.Sprite
  L9_2 = L9_2()
  L8_2.Image = L4_2
  L10_2 = L4_1
  L11_2 = L3_2.Width
  L11_2 = L11_2 / 2
  L12_2 = L4_2.Height
  L12_2 = L12_2 / 2
  L12_2 = -L12_2
  L10_2 = L10_2(L11_2, L12_2)
  L8_2.Pos = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L9_2 = L6_2
  L8_2 = L6_2.AddObject
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  A0_2.arrow_container = L6_2
  L8_2 = A0_2.root
  L9_2 = A0_2.scale
  L8_2.Scale = L9_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.AddObject
  L10_2 = L6_2
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.AddObject
  L10_2 = L5_2
  L8_2(L9_2, L10_2)
end

L5_1.initialize_art = L6_1
L6_1 = 0.2
L7_1 = 0.27

function L8_1(A0_2)
  local L1_2
  L1_2 = 150
  return L1_2
end

L5_1.get_center_position_ofsef = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2.battle
  if L2_2 then
    L2_2 = A0_2.battle
    L2_2 = L2_2.model
    L2_2 = L2_2.main_hero
    if L2_2 then
      L2_2 = A0_2.battle
      L2_2 = L2_2.model
      L2_2 = L2_2.main_hero
      L2_2 = L2_2.delegate
      if L2_2 then
        L2_2 = A0_2.battle
        L2_2 = L2_2.model
        L2_2 = L2_2.nearest_poi
        A0_2.nearest_poi = L2_2
      end
    end
  end
  L2_2 = A0_2.nearest_poi
  if L2_2 then
    L2_2 = A0_2.arrow_container
    if L2_2 then
      L2_2 = L6_1
      L3_2 = application
      L3_2 = L3_2.size
      L3_2 = L3_2.rect
      L3_2 = L3_2.w
      L2_2 = L2_2 * L3_2
      L3_2 = L6_1
      L4_2 = application
      L4_2 = L4_2.size
      L4_2 = L4_2.rect
      L4_2 = L4_2.h
      L3_2 = L3_2 * L4_2
      L4_2 = L7_1
      L5_2 = application
      L5_2 = L5_2.size
      L5_2 = L5_2.rect
      L5_2 = L5_2.h
      L4_2 = L4_2 * L5_2
      L5_2 = application
      L5_2 = L5_2.size
      L5_2 = L5_2.rect
      L5_2 = L5_2.x
      L5_2 = L5_2 + L2_2
      L6_2 = application
      L6_2 = L6_2.size
      L6_2 = L6_2.rect
      L6_2 = L6_2.x
      L7_2 = application
      L7_2 = L7_2.size
      L7_2 = L7_2.rect
      L7_2 = L7_2.w
      L6_2 = L6_2 + L7_2
      L6_2 = L6_2 - L2_2
      L7_2 = application
      L7_2 = L7_2.size
      L7_2 = L7_2.rect
      L7_2 = L7_2.y
      L7_2 = L7_2 + L3_2
      L8_2 = application
      L8_2 = L8_2.size
      L8_2 = L8_2.rect
      L8_2 = L8_2.y
      L9_2 = application
      L9_2 = L9_2.size
      L9_2 = L9_2.rect
      L9_2 = L9_2.h
      L8_2 = L8_2 + L9_2
      L8_2 = L8_2 - L4_2
      L10_2 = A0_2
      L9_2 = A0_2.get_center_position_ofsef
      L9_2 = L9_2(L10_2)
      L10_2 = {}
      L11_2 = A0_2.nearest_poi
      L11_2 = L11_2.center_position
      L11_2 = L11_2[1]
      L12_2 = A0_2.nearest_poi
      L12_2 = L12_2.center_position
      L12_2 = L12_2[2]
      L12_2 = L12_2 - L9_2
      L10_2[1] = L11_2
      L10_2[2] = L12_2
      L11_2 = L1_1
      L12_2 = L11_2
      L11_2 = L11_2.transform_world
      L13_2 = L10_2
      L14_2 = 0
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = A0_2.battle
      L12_2 = L12_2.screen_scene
      L13_2 = L12_2
      L12_2 = L12_2.GlobalToLocal
      L14_2 = A0_2.battle
      L14_2 = L14_2.scene
      L15_2 = L14_2
      L14_2 = L14_2.LocalToGlobal
      L16_2 = L11_2
      L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L14_2(L15_2, L16_2)
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L11_2 = L12_2
      L12_2 = math
      L12_2 = L12_2.max
      L13_2 = L5_2
      L14_2 = math
      L14_2 = L14_2.min
      L15_2 = L11_2.x
      L16_2 = L6_2
      L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L14_2(L15_2, L16_2)
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L13_2 = math
      L13_2 = L13_2.max
      L14_2 = L7_2
      L15_2 = math
      L15_2 = L15_2.min
      L16_2 = L11_2.y
      L17_2 = L8_2
      L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L15_2(L16_2, L17_2)
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L14_2 = A0_2.transform
      L14_2.TranslateX = L12_2
      L14_2 = A0_2.transform
      L14_2.TranslateY = L13_2
      L14_2 = L1_1
      L15_2 = L14_2
      L14_2 = L14_2.transform_world
      L16_2 = A0_2.nearest_poi
      L16_2 = L16_2.center_position
      L17_2 = 0
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L15_2 = A0_2.battle
      L15_2 = L15_2.screen_scene
      L16_2 = L15_2
      L15_2 = L15_2.GlobalToLocal
      L17_2 = A0_2.battle
      L17_2 = L17_2.scene
      L18_2 = L17_2
      L17_2 = L17_2.LocalToGlobal
      L19_2 = L14_2
      L17_2, L18_2, L19_2, L20_2 = L17_2(L18_2, L19_2)
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2)
      L14_2 = L15_2
      L15_2 = L14_2.x
      L15_2 = L12_2 - L15_2
      L16_2 = L14_2.y
      L16_2 = L13_2 - L16_2
      L17_2 = A0_2.arrow_container
      L18_2 = math
      L18_2 = L18_2.atan2
      L19_2 = -L16_2
      L20_2 = -L15_2
      L18_2 = L18_2(L19_2, L20_2)
      L17_2.Angle = L18_2
      L18_2 = A0_2
      L17_2 = A0_2.change_alpha
      L19_2 = 1
      L17_2(L18_2, L19_2)
  end
  else
    L3_2 = A0_2
    L2_2 = A0_2.change_alpha
    L4_2 = 0
    L2_2(L3_2, L4_2)
  end
end

L5_1.update = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._color
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = 0
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = A1_2
  L7_2 = 1
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L2_2.Alpha = L3_2
end

L5_1.change_alpha = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.on_animated_state
  if L2_2 then
    return
  end
  A0_2.on_animated_state = true
  L2_2 = Sandbox
  L2_2 = L2_2.ControllerScale
  L3_2 = A0_2.transform
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.transform
  L3_2 = L3_2.Scale
  L4_2 = L3_2 * A1_2
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.Processor
  L6_2 = L6_2()
  L5_2.processor = L6_2
  L6_2 = {}
  L7_2 = {}
  L8_2 = L2_2
  L7_2.Begin = L3_2
  L7_2.End = L4_2
  L7_2[1] = L8_2
  L6_2.time = 0.2
  L6_2[1] = L7_2
  L7_2 = {}
  L8_2 = {}
  L9_2 = L2_2
  L8_2.Begin = L4_2
  L8_2.End = L3_2
  L8_2[1] = L9_2
  L7_2.time = 0.3
  
  function L9_2()
    local L0_3, L1_3
    A0_2.on_animated_state = nil
  end
  
  L7_2.on_end = L9_2
  L7_2[1] = L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = L3_1.build_sequency
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.parent_scene
  L7_2 = L7_2.root_thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.Start
  L7_2(L8_2)
end

L5_1.show_anim = L8_1
return L5_1

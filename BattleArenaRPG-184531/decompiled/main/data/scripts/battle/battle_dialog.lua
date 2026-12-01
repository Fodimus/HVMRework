local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()
L4_1 = 5
L5_1 = {}
L5_1.HeroForestPriestess = 0
L6_1 = {}
L6_1.HeroThunder = "Speach_idle"

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  A0_2.scene = A2_2
  A0_2.ui = A3_2
  A0_2.widget = A1_2
  L4_2 = A0_2.widget
  L4_2.visible = false
  L4_2 = A0_2.widget
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonPressed
  
  function L6_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.show_next
    L4_3(L5_3)
  end
  
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.resize
  L4_2(L5_2)
end

L3_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.widget
  L2_2 = MyGUI
  L2_2 = L2_2.IntSize
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.ceil
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.height
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L1_2.size = L2_2
  L1_2 = A0_2.widget
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "content"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = L1_2.left
  L4_2 = A0_2.widget
  L4_2 = L4_2.height
  L5_2 = L1_2.height
  L4_2 = L4_2 - L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L2_2 = A0_2.widget
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "enemy_art"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = A0_2.widget
  L4_2 = L4_2.width
  L5_2 = L2_2.width
  L4_2 = L4_2 - L5_2
  L5_2 = L2_2.top
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.position = L3_2
  L3_2 = A0_2.widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "top_panel"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = L3_2.left
    L6_2 = 0
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.position = L4_2
    L4_2 = MyGUI
    L4_2 = L4_2.IntSize
    L5_2 = L1_2.width
    L6_2 = 86
    L4_2 = L4_2(L5_2, L6_2)
    L1_2.size = L4_2
  end
end

L3_1.resize = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.widget
  L2_2.visible = true
  L2_2 = A0_2.widget
  L2_2.inheritsPick = false
  L2_2 = A0_2.widget
  L2_2.needMouse = true
  A0_2.show_data = A1_2
  A0_2.counter = 1
  L3_2 = A0_2
  L2_2 = A0_2.update_gui
  L4_2 = A1_2[1]
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.start_parent_action
  L4_2 = A1_2[1]
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_timer
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2._setup
  L4_2 = A1_2[1]
  L2_2(L3_2, L4_2)
end

L3_1.show = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = L4_1
  A0_2._timer = L1_2
end

L3_1.set_timer = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if not A1_2 then
    return
  end
  L2_2 = A0_2.widget
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_art"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.object
  if L3_2 then
    L3_2 = L2_2.Thread
    L4_2 = L3_2
    L3_2 = L3_2.Clear
    L3_2(L4_2)
    L3_2 = L2_2.object
    L4_2 = L3_2
    L3_2 = L3_2.Clear
    L3_2(L4_2)
    L2_2.object = nil
  end
  L3_2 = A0_2.widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "enemy_art"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.object
  if L4_2 then
    L4_2 = L3_2.Thread
    L5_2 = L4_2
    L4_2 = L4_2.Clear
    L4_2(L5_2)
    L4_2 = L3_2.object
    L5_2 = L4_2
    L4_2 = L4_2.Clear
    L4_2(L5_2)
    L3_2.object = nil
  end
  L4_2 = A1_2.hero
  if L4_2 then
    L4_2 = A1_2.hero
    L4_2 = L4_2.def
    L4_2 = L4_2.skelet
    if L4_2 then
      goto lbl_41
    end
  end
  L4_2 = A1_2.hero_unit_name
  ::lbl_41::
  if L4_2 then
    L5_2 = Sandbox
    L5_2 = L5_2.ContainerShader
    L5_2 = L5_2()
    L7_2 = L5_2
    L6_2 = L5_2.GetTransformModificator
    L6_2 = L6_2(L7_2)
    L8_2 = A0_2
    L7_2 = A0_2.load_anim
    L9_2 = L4_2
    L10_2 = false
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L5_1[L4_2]
    if not L8_2 then
      L8_2 = 25
    end
    L9_2 = Sandbox
    L9_2 = L9_2.Vector2f
    L10_2 = L2_2.width
    L10_2 = L10_2 * 0.5
    L11_2 = L2_2.height
    L11_2 = L11_2 + L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L6_2.Translate = L9_2
    L10_2 = L5_2
    L9_2 = L5_2.AddObject
    L11_2 = L7_2.container
    L9_2(L10_2, L11_2)
    L9_2 = L2_2.Thread
    L10_2 = L9_2
    L9_2 = L9_2.AddThread
    L11_2 = L7_2.controller
    L9_2(L10_2, L11_2)
    L9_2 = A1_2.is_hero
    if not L9_2 then
      L9_2 = shaders
      L9_2 = L9_2.fade
      L10_2 = L9_2
      L9_2 = L9_2.Clone
      L9_2 = L9_2(L10_2)
      L5_2.Shader = L9_2
      L9_2 = L5_2.Shader
      L10_2 = L9_2
      L9_2 = L9_2.GetFloatUniform
      L11_2 = "fade"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.Value = 1
    end
    L2_2.object = L5_2
  end
  L5_2 = A1_2.enemy
  if L5_2 then
    L5_2 = A1_2.enemy
    L5_2 = L5_2.def
    L5_2 = L5_2.skelet
    if L5_2 then
      goto lbl_94
    end
  end
  L5_2 = A1_2.enemy_unit_name
  ::lbl_94::
  if L5_2 then
    L6_2 = Sandbox
    L6_2 = L6_2.ContainerShader
    L6_2 = L6_2()
    L8_2 = L6_2
    L7_2 = L6_2.GetTransformModificator
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2.ScaleX
    L8_2 = -L8_2
    L7_2.ScaleX = L8_2
    L9_2 = A0_2
    L8_2 = A0_2.load_anim
    L10_2 = L5_2
    L11_2 = true
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = L5_1[L5_2]
    if not L9_2 then
      L9_2 = 25
    end
    L10_2 = Sandbox
    L10_2 = L10_2.Vector2f
    L11_2 = L3_2.width
    L11_2 = L11_2 * 0.5
    L12_2 = L3_2.height
    L12_2 = L12_2 + L9_2
    L10_2 = L10_2(L11_2, L12_2)
    L7_2.Translate = L10_2
    L11_2 = L6_2
    L10_2 = L6_2.AddObject
    L12_2 = L8_2.container
    L10_2(L11_2, L12_2)
    L10_2 = L3_2.Thread
    L11_2 = L10_2
    L10_2 = L10_2.AddThread
    L12_2 = L8_2.controller
    L10_2(L11_2, L12_2)
    L10_2 = A1_2.is_hero
    if L10_2 then
      L10_2 = shaders
      L10_2 = L10_2.fade
      L11_2 = L10_2
      L10_2 = L10_2.Clone
      L10_2 = L10_2(L11_2)
      L6_2.Shader = L10_2
      L10_2 = L6_2.Shader
      L11_2 = L10_2
      L10_2 = L10_2.GetFloatUniform
      L12_2 = "fade"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.Value = 1
    end
    L3_2.object = L6_2
  end
  L6_2 = A1_2.is_hero
  if L6_2 then
    L6_2 = "#ffc548"
    if L6_2 then
      goto lbl_148
    end
  end
  L6_2 = "#ff2419"
  ::lbl_148::
  L7_2 = A0_2.widget
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L9_2 = A1_2.name
  L10_2 = "#ffffff"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.caption = L8_2
end

L3_1.update_gui = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A1_2.speker
    if L2_2 then
      L2_2 = A1_2.speker
      L2_2 = L2_2.delegate
      if L2_2 then
        L2_2 = A1_2.speker
        L2_2 = L2_2.delegate
        L3_2 = L2_2
        L2_2 = L2_2.unfreeze
        L2_2(L3_2)
        L2_2 = A0_2.scene
        L2_2 = L2_2.on_start_npc_dialog
        if L2_2 then
          L2_2 = A0_2.scene
          L3_2 = L2_2
          L2_2 = L2_2.on_start_npc_dialog
          L4_2 = A1_2.speker
          L2_2(L3_2, L4_2)
        end
      end
    end
  end
end

L3_1.start_parent_action = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  if A1_2 then
    L2_2 = A1_2.npc_battle_dialog
    if not L2_2 then
      A1_2.npc_battle_dialog = A0_2
    end
  end
end

L3_1.put_to_scene = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = MyGUI
  L1_2 = L1_2.Gui
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.destroyWidget
  L3_2 = A0_2.widget
  L1_2(L2_2, L3_2)
  A0_2.widget = nil
end

L3_1.discard = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A1_2.text
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.setup_text
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L3_1._setup = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = A2_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.text
  L3_2 = type
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 == "string" then
    L3_2 = L7_1
    L4_2 = A0_2.widget
    L5_2 = "descr"
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
  else
    L3_2 = type
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if L3_2 == "table" then
      L3_2 = pairs
      L4_2 = L2_2
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = A0_2.widget
        L9_2 = L8_2
        L8_2 = L8_2.findWidget
        L10_2 = L6_2
        L8_2 = L8_2(L9_2, L10_2)
        if L8_2 then
          L9_2 = L7_1
          L10_2 = A0_2.widget
          L11_2 = L6_2
          L12_2 = L7_2
          L9_2(L10_2, L11_2, L12_2)
        end
      end
    end
  end
end

L3_1.setup_text = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.is_visible
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2._update_position
    L5_2 = A0_2
    L4_2 = A0_2.update_align
    L6_2 = A1_2
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
end

L3_1.realign = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.resizable
  if L2_2 then
    L2_2 = A0_2.ui
    if L2_2 then
      L2_2 = A0_2.ui
      L2_2 = L2_2.width
      L3_2 = A0_2.widget
      L4_2 = MyGUI
      L4_2 = L4_2.IntSize
      L5_2 = L2_2
      L6_2 = A0_2.widget
      L6_2 = L6_2.height
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.size = L4_2
    end
  end
end

L3_1.init_size = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.show_data
  L2_2 = A0_2.counter
  L1_2 = L1_2[L2_2]
  if L1_2 then
    L2_2 = L1_2.speker
    if L2_2 then
      L2_2 = L1_2.speker
      L2_2 = L2_2.delegate
      if L2_2 then
        L2_2 = L1_2.speker
        L2_2 = L2_2.delegate
        L3_2 = L2_2
        L2_2 = L2_2.freeze
        L2_2(L3_2)
        L2_2 = A0_2.scene
        L2_2 = L2_2.on_end_npc_dialog
        if L2_2 then
          L2_2 = A0_2.scene
          L3_2 = L2_2
          L2_2 = L2_2.on_end_npc_dialog
          L2_2(L3_2)
        end
      end
    end
  end
  L2_2 = A0_2.counter
  L2_2 = L2_2 + 1
  A0_2.counter = L2_2
  L2_2 = A0_2.show_data
  L3_2 = A0_2.counter
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.update_gui
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.start_parent_action
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.set_timer
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.setup_text
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.hide
    L3_2(L4_2)
  end
end

L3_1.show_next = L8_1

function L8_1(A0_2)
  local L1_2
  while true do
    L1_2 = A0_2.widget
    if not L1_2 then
      break
    end
    L1_2 = A0_2.widget
    L1_2 = L1_2.visible
    if not L1_2 then
      break
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

L3_1.wait_close = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.widget
  L2_2 = L2_2.visible
  if L2_2 then
    L2_2 = A0_2._timer
    if L2_2 then
      L2_2 = A0_2._timer
      L2_2 = L2_2 - A1_2
      A0_2._timer = L2_2
      L2_2 = A0_2._timer
      if L2_2 <= 0 then
        L3_2 = A0_2
        L2_2 = A0_2.show_next
        L2_2(L3_2)
      end
    end
  end
end

L3_1.update = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.widget
  L1_2.inheritsPick = true
  L1_2 = A0_2.widget
  L1_2.needMouse = false
  L1_2 = A0_2.widget
  L1_2.visible = false
  A0_2._timer = nil
end

L3_1.hide = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L1_1
  L4_2 = L3_2
  L3_2 = L3_2.load_animation
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.create_object_and_controller
  L4_2(L5_2)
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerBlend
  L4_2 = L4_2()
  L3_2.container = L4_2
  L4_2 = L3_2.container
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = L3_2.object
  L4_2(L5_2, L6_2)
  L4_2 = L3_2.container
  L5_2 = L4_2
  L4_2 = L4_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L3_2.transform = L4_2
  L4_2 = L2_1
  L5_2 = L4_2
  L4_2 = L4_2.get_animations_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2.scale
  if A2_2 then
    L4_2 = L4_2 * 1.1
  end
  L5_2 = L3_2.transform
  L6_2 = L4_2 * 1.5
  L5_2.Scale = L6_2
  L5_2 = L6_1[A1_2]
  if not L5_2 then
    L5_2 = "Idle"
  end
  L6_2 = L3_2.controller
  L7_2 = L6_2
  L6_2 = L6_2.StartAnimation
  L8_2 = L5_2
  L9_2 = 0
  L6_2(L7_2, L8_2, L9_2)
  return L3_2
end

L3_1.load_anim = L8_1
return L3_1

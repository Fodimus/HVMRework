local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.player_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.alpha_fade"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.animation"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.scene_manager"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "battle.pvp_battle"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "search_modal"
L10_1 = L0_1.class
L10_1 = L10_1()
L11_1 = 0.5

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = 0.5
  L3_2 = A1_2.parent
  A0_2._window = L3_2
  L3_2 = A1_2.widget
  L3_2 = L3_2.Thread
  A0_2._thread = L3_2
  A0_2._scale = L2_2
  L3_2 = A1_2.widget
  A0_2._widget = L3_2
  L3_2 = A1_2.sx
  if not L3_2 then
    L3_2 = 1
  end
  A0_2._scale_x = L3_2
  L3_2 = A1_2.root
  A0_2._scene_root = L3_2
  L3_2 = A1_2.scene
  L3_2 = L3_2.attach_search_panel
  if L3_2 then
    L3_2 = A1_2.scene
    L4_2 = L3_2
    L3_2 = L3_2.attach_search_panel
    L5_2 = A0_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2._thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3
    while true do
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update
      L2_3 = coroutine
      L2_3 = L2_3.yield
      L2_3 = L2_3()
      L0_3(L1_3, L2_3)
    end
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = A1_2.layout
  L6_2 = ""
  L7_2 = A1_2.widget
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2._layout = L3_2
  L3_2 = A0_2._widget
  L4_2 = L3_2
  L3_2 = L3_2.detachFromWidget
  L5_2 = "Effects"
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._widget
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.position = L4_2
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "user_name_frame"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.ControllerManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.createItem
  L6_2 = "ControllerPosition"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2._name_back = L4_2
  L4_2 = A0_2._name_back
  L5_2 = L3_2.position
  L4_2.position = L5_2
  L4_2 = A0_2._name_back
  L5_2 = L11_1
  L5_2 = L5_2 / 2
  L4_2.time = L5_2
  L4_2 = A0_2._name_back
  L4_2["function"] = "Inertional"
  L4_2 = {}
  L5_2 = L3_2.left
  L6_2 = 15
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.position = L4_2
  L4_2 = L6_1.load_skeleton_animation
  L5_2 = {}
  L5_2.skelet = "/images/animations/arena_opponent/appear.nxa"
  L5_2.scale = L2_2
  L4_2 = L4_2(L5_2)
  A0_2._show_skeleton = L4_2
  L4_2 = A0_2._show_skeleton
  L4_2 = L4_2.transform
  L4_2.Scale = L2_2
  L4_2 = A0_2._thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = A0_2._show_skeleton
  L6_2 = L6_2.controller
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._widget
  L4_2.visible = false
  L4_2 = A0_2._widget
  L4_2 = L4_2.Transform
  A0_2._root_transform = L4_2
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findSkinWidget
  L6_2 = "_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_1.absolute_center
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = Sandbox
  L6_2 = L6_2.Vector2f
  L7_2 = A1_2.pos
  L7_2 = L7_2[1]
  L8_2 = L5_2[1]
  L7_2 = L7_2 - L8_2
  L8_2 = A1_2.pos
  L8_2 = L8_2[2]
  L9_2 = L5_2[2]
  L8_2 = L8_2 - L9_2
  L6_2 = L6_2(L7_2, L8_2)
  A0_2._offset = L6_2
  L6_2 = A1_2.animate
  if L6_2 then
    L4_2.visible = false
    L6_2 = A0_2._layout
    L7_2 = L6_2
    L6_2 = L6_2.createWidgetS
    L8_2 = MyGUI
    L8_2 = L8_2.WidgetStyle
    L8_2 = L8_2.Overlapped
    L9_2 = "SceneObjectWidget"
    L10_2 = "ng_common_object"
    L11_2 = {}
    L12_2 = L4_2.absoluteLeft
    L13_2 = A0_2._layout
    L13_2 = L13_2.absoluteLeft
    L12_2 = L12_2 - L13_2
    L13_2 = L4_2.absoluteTop
    L14_2 = A0_2._layout
    L14_2 = L14_2.absoluteTop
    L13_2 = L13_2 - L14_2
    L14_2 = L4_2.width
    L15_2 = L4_2.height
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L11_2[3] = L14_2
    L11_2[4] = L15_2
    L12_2 = MyGUI
    L12_2 = L12_2.Align
    L12_2 = L12_2.parse
    L13_2 = "Center"
    L12_2 = L12_2(L13_2)
    L13_2 = ""
    L14_2 = "avatar_scene"
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L7_2 = Sandbox
    L7_2 = L7_2.Container
    L7_2 = L7_2()
    L6_2.object = L7_2
    L8_2 = {}
    L9_2 = L4_2.width
    L9_2 = L9_2 / 2
    L10_2 = L4_2.height
    L10_2 = L10_2 / 2
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L7_2.Translate = L8_2
    L9_2 = L7_2
    L8_2 = L7_2.GetTransformModificator
    L8_2 = L8_2(L9_2)
    L9_2 = A0_2._scale_x
    L8_2.ScaleX = L9_2
    L8_2 = Sandbox
    L8_2 = L8_2.ContainerMask
    L8_2 = L8_2()
    A0_2._avatar_cont = L8_2
    L9_2 = Sandbox
    L9_2 = L9_2.MaskMode
    L9_2 = L9_2.MASK_MODE_ALPHA
    L8_2.Mode = L9_2
    L9_2 = images
    L9_2 = L9_2.scenes
    L9_2 = L9_2.ui
    L9_2 = L9_2.avatar_mask_44
    L8_2.Image = L9_2
    L9_2 = {}
    L10_2 = L4_2.width
    L10_2 = -L10_2
    L10_2 = L10_2 / 2
    L11_2 = L4_2.height
    L11_2 = -L11_2
    L11_2 = L11_2 / 2
    L12_2 = L4_2.width
    L13_2 = L4_2.height
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L9_2[3] = L12_2
    L9_2[4] = L13_2
    L8_2.Rect = L9_2
    L9_2 = L6_1.load_skeleton_animation
    L10_2 = {}
    L10_2.skelet = "/images/animations/arena_opponent/slot.nxa"
    L10_2.scale = L2_2
    L9_2 = L9_2(L10_2)
    A0_2._slot_skeleton = L9_2
    L9_2 = A0_2._slot_skeleton
    L9_2 = L9_2.data
    L10_2 = L9_2
    L9_2 = L9_2.SetMix
    L11_2 = "Loop"
    L12_2 = "Choice"
    L13_2 = 0
    L9_2(L10_2, L11_2, L12_2, L13_2)
    L10_2 = L8_2
    L9_2 = L8_2.AddObject
    L11_2 = A0_2._slot_skeleton
    L11_2 = L11_2.container
    L9_2(L10_2, L11_2)
    L9_2 = A0_2._thread
    L10_2 = L9_2
    L9_2 = L9_2.AddThread
    L11_2 = A0_2._slot_skeleton
    L11_2 = L11_2.controller
    L9_2(L10_2, L11_2)
    L10_2 = L7_2
    L9_2 = L7_2.AddObject
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = L6_1.load_skeleton_animation
    L10_2 = {}
    L10_2.skelet = "/images/animations/arena_opponent/effect.nxa"
    L10_2.scale = L2_2
    L9_2 = L9_2(L10_2)
    A0_2._effect_skeleton = L9_2
    L9_2 = A0_2._effect_skeleton
    L9_2 = L9_2.container
    L9_2.Visible = false
    L9_2 = A0_2._thread
    L10_2 = L9_2
    L9_2 = L9_2.AddThread
    L11_2 = A0_2._effect_skeleton
    L11_2 = L11_2.controller
    L9_2(L10_2, L11_2)
    L10_2 = L7_2
    L9_2 = L7_2.AddObject
    L11_2 = A0_2._effect_skeleton
    L11_2 = L11_2.container
    L9_2(L10_2, L11_2)
  end
  L6_2 = Sandbox
  L6_2 = L6_2.Container
  L6_2 = L6_2()
  A0_2._root_mover = L6_2
  L6_2 = A0_2._show_skeleton
  L6_2 = L6_2.object
  L7_2 = L6_2
  L6_2 = L6_2.SetAttachement
  L8_2 = "PNG/nx_avatar_up_x2"
  L9_2 = A0_2._root_mover
  L6_2(L7_2, L8_2, L9_2)
  A0_2._state = "none"
end

L10_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "panel.show"
  L4_2 = A0_2._state
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._state
  if L2_2 ~= "none" then
    return
  end
  A0_2._state = "show"
  L2_2 = L2_1.fill_info
  L3_2 = A1_2
  L4_2 = A0_2._layout
  L5_2 = false
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A1_2.is_opponent
  if L2_2 then
    L2_2 = A0_2._layout
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "user_name_frame"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2
    L2_2 = L2_2.createWidget
    L4_2 = "TextWidget"
    L5_2 = "nx_label_h4"
    L6_2 = MyGUI
    L6_2 = L6_2.IntCoord
    L7_2 = 30
    L8_2 = 2
    L9_2 = 51
    L10_2 = 21
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L7_2 = MyGUI
    L7_2 = L7_2.Align
    L7_2 = L7_2()
    L8_2 = "seach_text"
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    L4_2 = L2_2
    L3_2 = L2_2.setProperty
    L5_2 = "FontName"
    L6_2 = "ng_main_10"
    L3_2(L4_2, L5_2, L6_2)
    L4_2 = L2_2
    L3_2 = L2_2.setProperty
    L5_2 = "TextAlign"
    L6_2 = "Center"
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = TRSTR
    L3_2 = L3_2["arena.search"]
    L2_2.caption = L3_2
  end
  L2_2 = A0_2._widget
  L2_2.visible = true
  L2_2 = A0_2._show_skeleton
  L2_2 = L2_2.controller
  L3_2 = L2_2
  L2_2 = L2_2.StartAnimation
  L4_2 = "Appear"
  L5_2 = 1
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2._slot_skeleton
  if L2_2 then
    L2_2 = A0_2._slot_skeleton
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.StartAnimation
    L4_2 = "Loop"
    L5_2 = 0
    L2_2(L3_2, L4_2, L5_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_pos
  L2_2(L3_2)
end

L10_1.show = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2._state
  if L2_2 == "none" then
    L2_2 = A0_2._show_skeleton
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.StartAnimation
    L4_2 = "Appear"
    L5_2 = 1
    L2_2(L3_2, L4_2, L5_2)
  end
  A0_2._state = "stop"
  L2_2 = A0_2._root_transform
  L3_2 = A0_2._scene_root
  L4_2 = L3_2
  L3_2 = L3_2.LocalToGlobal
  L5_2 = A0_2._offset
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.Translate = L3_2
  L2_2 = A0_2._widget
  L2_2.visible = true
  A0_2._root_mover = nil
  L2_2 = L2_1.fill_info
  L3_2 = A1_2
  L4_2 = A0_2._layout
  L5_2 = false
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "seach_text"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = false
  end
  L4_2 = A0_2._slot_skeleton
  if L4_2 then
    L4_2 = A0_2._avatar_cont
    if L4_2 and L2_2 then
      L4_2 = A0_2._avatar_cont
      L5_2 = Sandbox
      L5_2 = L5_2.MaskMode
      L5_2 = L5_2.MASK_MODE_ALPHA
      L4_2.Mode = L5_2
      L4_2 = A0_2._avatar_cont
      L5_2 = images
      L5_2 = L5_2.scenes
      L5_2 = L5_2.ui
      L5_2 = L5_2.avatar_mask_special_44
      L4_2.Image = L5_2
    end
    L4_2 = L0_1.new
    L5_2 = {}
    L6_2 = Sandbox
    L6_2 = L6_2.Container
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L6_2()
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L5_2[3] = L8_2
    L5_2[4] = L9_2
    L5_2[5] = L10_2
    L5_2[6] = L11_2
    L5_2[7] = L12_2
    L5_2[8] = L13_2
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2._layout
    L6_2 = L5_2
    L5_2 = L5_2.findSkinWidget
    L7_2 = "_icon"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L4_1.get_avatar_image
    L7_2 = A1_2.avatar
    if not L7_2 then
      L7_2 = A1_2.icon
      if not L7_2 then
        L7_2 = A1_2.user_icon
      end
    end
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.Clone
      L7_2 = L7_2(L8_2)
      L6_2 = L7_2
      L8_2 = L6_2
      L7_2 = L6_2.SetSize
      L9_2 = math
      L9_2 = L9_2.abs
      L10_2 = L6_2.TextureW
      L9_2 = L9_2(L10_2)
      L10_2 = math
      L10_2 = L10_2.abs
      L11_2 = L6_2.TextureH
      L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
      L7_2 = math
      L7_2 = L7_2.abs
      L8_2 = L6_2.Width
      L7_2 = L7_2(L8_2)
      L8_2 = math
      L8_2 = L8_2.abs
      L9_2 = L6_2.Height
      L8_2 = L8_2(L9_2)
      L9_2 = L0_1.new
      L10_2 = {}
      L11_2 = Sandbox
      L11_2 = L11_2.Sprite
      L11_2 = L11_2()
      L10_2.Image = L6_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L10_2 = L5_2.width
      L10_2 = L10_2 * 2
      L10_2 = L10_2 / L7_2
      L11_2 = {}
      L12_2 = -L7_2
      L12_2 = L12_2 * L10_2
      L12_2 = L12_2 / 2
      L13_2 = -L8_2
      L13_2 = L13_2 * L10_2
      L13_2 = L13_2 / 2
      L11_2[1] = L12_2
      L11_2[2] = L13_2
      L4_2.Translate = L11_2
      L4_2.Scale = L10_2
      L12_2 = L4_2
      L11_2 = L4_2.AddObject
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
    end
    L7_2 = A0_2._slot_skeleton
    L7_2 = L7_2.object
    L8_2 = L7_2
    L7_2 = L7_2.SetAttachement
    L9_2 = "PNG/avatar"
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = A0_2._slot_skeleton
    L7_2 = L7_2.controller
    L8_2 = L7_2
    L7_2 = L7_2.StartAnimation
    L9_2 = "Choice"
    L10_2 = 1
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = A0_2._effect_skeleton
    L7_2 = L7_2.container
    L7_2.Visible = true
    L7_2 = A0_2._effect_skeleton
    L7_2 = L7_2.controller
    L8_2 = L7_2
    L7_2 = L7_2.StartAnimation
    L9_2 = "Choice"
    L10_2 = 1
    L7_2(L8_2, L9_2, L10_2)
  end
end

L10_1.stop = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._root_mover
  if L1_2 then
    L1_2 = A0_2._root_mover
    L2_2 = L1_2
    L1_2 = L1_2.LocalToGlobal
    L3_2 = {}
    L4_2 = 0
    L5_2 = 0
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L1_2.x
    L3_2 = A0_2._scale_x
    L2_2 = L2_2 * L3_2
    L1_2.x = L2_2
    L2_2 = A0_2._root_transform
    L3_2 = A0_2._scene_root
    L4_2 = L3_2
    L3_2 = L3_2.LocalToGlobal
    L5_2 = A0_2._offset
    L5_2 = L1_2 + L5_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.Translate = L3_2
  end
end

L10_1.update_pos = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_pos
  L2_2(L3_2)
end

L10_1.update = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._widget
  if L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2._widget
    L1_2(L2_2, L3_2)
    A0_2._widget = nil
  end
  A0_2._state = "destroy"
end

L10_1.destroy = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  A0_2._state = "move_out"
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L5_2 = A1_2.absoluteLeft
  L6_2 = A1_2.absoluteTop
  L4_2 = L4_2(L5_2, L6_2)
  A1_2.visible = false
  A0_2._root_mover = nil
  L5_2 = A0_2._root_transform
  L6_2 = MyGUI
  L6_2 = L6_2.ControllerManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.addItem
  L8_2 = A0_2._layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "user_name_frame"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2._name_back
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L6_1.build_sequency
  L7_2 = {}
  L8_2 = {}
  L9_2 = {}
  L10_2 = L6_1.build_curve
  L11_2 = L0_1.new
  L12_2 = {}
  L13_2 = Sandbox
  L13_2 = L13_2.ControllerTranslate
  L14_2 = L5_2
  L13_2 = L13_2(L14_2)
  L14_2 = L5_2.Translate
  L12_2.Begin = L14_2
  L12_2.End = L4_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = 0.212
  L13_2 = 0.3
  L14_2 = 0.75
  L15_2 = 1
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L9_2[3] = L12_2
  L9_2[4] = L13_2
  L9_2[5] = L14_2
  L9_2[6] = L15_2
  L10_2 = L11_1
  L8_2.time = L10_2
  
  function L10_2()
    local L0_3, L1_3
    A1_2.visible = true
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.destroy
    L0_3(L1_3)
  end
  
  L8_2.on_end = L10_2
  L8_2[1] = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.Start
  L7_2(L8_2)
  L8_2 = A3_2
  L7_2 = A3_2.AddThread
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
end

L10_1.move_out = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2._state = "none"
  L2_2 = A1_2 or L2_2
  if A1_2 then
    L2_2 = A1_2.on_cancel
  end
  A0_2.on_cancel = L2_2
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "auto_battle"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = false
  end
  A0_2.auto_battle = L2_2
  A0_2.layout = "ui/arena/new_search_modal.layout"
end

L9_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2._state = "show"
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  A0_2._root_scene = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.get_effects_scene
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.AddObject
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
  L3_2 = 0.1
  L4_2 = L6_1.load_skeleton_animation
  L5_2 = {}
  L5_2.skelet = "/images/animations/tournament_request.nxa"
  L5_2.scale = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = L4_2.controller
  L5_2(L6_2, L7_2)
  L5_2 = {}
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.width
  L6_2 = L6_2 / 2
  L7_2 = application
  L7_2 = L7_2.size
  L7_2 = L7_2.height
  L7_2 = L7_2 / 2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L1_2.Translate = L5_2
  A0_2.fight_skeleton = L4_2
  L5_2 = L4_2.controller
  L6_2 = L5_2
  L5_2 = L5_2.StartAnimation
  L7_2 = "Idle"
  L8_2 = 0
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = {}
  L6_2 = -314 * L3_2
  L7_2 = -294 * L3_2
  L7_2 = L7_2 - 20
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = L4_2.transform
  L6_2.Translate = L5_2
  L7_2 = L1_2
  L6_2 = L1_2.AddObject
  L8_2 = L4_2.container
  L6_2(L7_2, L8_2)
  L6_2 = L10_1
  L7_2 = {}
  L7_2.parent = A0_2
  L7_2.sx = 1
  L7_2.root = L1_2
  L8_2 = {}
  L9_2 = -170
  L10_2 = -20
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.pos = L8_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "player_container"
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.widget = L8_2
  L7_2.layout = "ui/player_cell/player_cell.layout"
  L8_2 = L7_1.current_scene
  L7_2.scene = L8_2
  L6_2 = L6_2(L7_2)
  A0_2.player_panel = L6_2
  L6_2 = L10_1
  L7_2 = {}
  L7_2.parent = A0_2
  L7_2.animate = true
  L7_2.sx = -1
  L7_2.root = L1_2
  L8_2 = {}
  L9_2 = 170
  L10_2 = -20
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.pos = L8_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "opp_container"
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.widget = L8_2
  L7_2.layout = "ui/player_cell/opponent_player_cell.layout"
  L8_2 = L7_1.current_scene
  L7_2.scene = L8_2
  L6_2 = L6_2(L7_2)
  A0_2.opp_panel = L6_2
  L6_2 = L8_1
  L7_2 = L6_2
  L6_2 = L6_2.get_hero_info
  L6_2 = L6_2(L7_2)
  L8_2 = A0_2
  L7_2 = A0_2.start_thread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L0_1.pause
    L1_3 = 0.5
    L0_3(L1_3)
    A0_2._state = "search"
    L0_3 = A0_2.player_panel
    L1_3 = L0_3
    L0_3 = L0_3.show
    L2_3 = {}
    L2_3.is_opponent = false
    L3_3 = L6_2.name
    L2_3.name = L3_3
    L3_3 = L6_2.guild_name
    if not L3_3 then
      L3_3 = ""
    end
    L2_3.guild_name = L3_3
    L3_3 = L6_2.rating
    L2_3.rating = L3_3
    L3_3 = L6_2.vip_level
    L2_3.vip_level = L3_3
    L3_3 = L6_2.level
    L2_3.level = L3_3
    L3_3 = L6_2.avatar
    L2_3.avatar = L3_3
    L3_3 = L6_2.uid
    L2_3.uid = L3_3
    L0_3(L1_3, L2_3)
    L0_3 = A0_2.opp_panel
    L1_3 = L0_3
    L0_3 = L0_3.show
    L2_3 = {}
    L2_3.is_opponent = true
    L2_3.name = "  "
    L2_3.guild_name = "  "
    L2_3.rating = "?"
    L2_3.vip_level = 0
    L2_3.level = "?"
    L2_3.avatar = ""
    L0_3(L1_3, L2_3)
  end
  
  L7_2(L8_2, L9_2)
end

L9_1.on_show = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L3_2, L4_2 = ...
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._root_scene
  L2_2 = {}
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L3_2 = L3_2 / 2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L4_2 = L4_2 / 2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.Translate = L2_2
end

L9_1.on_screen_resize = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  A0_2._state = "close"
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L9_1.close = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2.closed
  if L3_2 then
    return
  end
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "search_modal:show_opp_found"
  L5_2 = L0_1.tostringf
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L0_1.tostringf
  L7_2 = A2_2
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L6_2(L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L3_2 = A0_2.fight_skeleton
  L3_2 = L3_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.StartAnimation
  L5_2 = "Stop"
  L6_2 = 0
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.player_panel
  L4_2 = L3_2
  L3_2 = L3_2.stop
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.opp_panel
  L4_2 = L3_2
  L3_2 = L3_2.stop
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  A0_2._state = "found"
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "cancel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L4_2.speed = 4
  L6_2 = L4_2
  L5_2 = L4_2.hide
  L5_2(L6_2)
  L5_2 = application
  L5_2 = L5_2.play_feedback_effect
  if L5_2 then
    L5_2 = application
    L6_2 = L5_2
    L5_2 = L5_2.play_feedback_effect
    L7_2 = "notification:success"
    L5_2(L6_2, L7_2)
  end
  L5_2 = Sandbox
  L5_2 = L5_2.Container
  L5_2 = L5_2()
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.Label
  L8_2 = L8_2()
  L9_2 = fonts
  L9_2 = L9_2.ng_main_17_ol
  L7_2.Font = L9_2
  L9_2 = Sandbox
  L9_2 = L9_2.FontAlign
  L9_2 = L9_2.ALIGN_CENTER
  L7_2.Align = L9_2
  L9_2 = TRSTR
  L9_2 = L9_2["arena.opponent_found"]
  L7_2.Text = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = Sandbox
  L7_2 = L7_2.TextDrawAttributes
  L7_2 = L7_2()
  L9_2 = L7_2
  L8_2 = L7_2.SetPassColor
  L10_2 = "Outline"
  L11_2 = "#000000"
  L8_2(L9_2, L10_2, L11_2)
  L6_2.DrawAttributes = L7_2
  L9_2 = L5_2
  L8_2 = L5_2.AddObject
  L10_2 = L6_2
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.get_effects_scene
  L8_2 = L8_2(L9_2)
  L9_2 = L8_2
  L8_2 = L8_2.AddObject
  L10_2 = L5_2
  L8_2(L9_2, L10_2)
  A0_2._label_cont = L5_2
  L9_2 = L5_2
  L8_2 = L5_2.GetTransformModificator
  L8_2 = L8_2(L9_2)
  L8_2.Scale = 0.2
  L9_2 = {}
  L10_2 = L3_2.absoluteLeft
  L11_2 = L3_2.width
  L11_2 = L11_2 / 2
  L10_2 = L10_2 + L11_2
  L11_2 = L3_2.absoluteTop
  L11_2 = L11_2 + 18
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.Translate = L9_2
  L10_2 = L5_2
  L9_2 = L5_2.GetColorModificator
  L9_2 = L9_2(L10_2)
  L9_2.Alpha = 0
  L10_2 = L6_1.build_sequency
  L11_2 = {}
  L12_2 = {}
  L13_2 = {}
  L14_2 = {}
  L15_2 = Sandbox
  L15_2 = L15_2.ControllerAlpha
  L16_2 = L9_2
  L15_2 = L15_2(L16_2)
  L14_2.Begin = 0
  L14_2.End = 1
  L14_2[1] = L15_2
  L15_2 = {}
  L16_2 = Sandbox
  L16_2 = L16_2.ControllerScale
  L17_2 = L8_2
  L16_2 = L16_2(L17_2)
  L15_2.Begin = 0.2
  L15_2.End = 0.8
  L15_2[1] = L16_2
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.time = 0.2
  L12_2[1] = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L12_2 = L10_2
  L11_2 = L10_2.Start
  L11_2(L12_2)
  L11_2 = A0_2.thread
  L12_2 = L11_2
  L11_2 = L11_2.AddThread
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
  L5_2 = L0_1.pause
  L6_2 = 0.8
  L5_2(L6_2)
end

L9_1.show_opp_found = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.closed
  if L2_2 then
    return
  end
  L2_2 = A1_2.gui
  L3_2 = A1_2.root_thread
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "cancel"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.get_effects_scene
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.player_panel
  L7_2 = L6_2
  L6_2 = L6_2.move_out
  L9_2 = L2_2
  L8_2 = L2_2.findWidget
  L10_2 = "hero"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L2_2
  L10_2 = L3_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = A0_2.opp_panel
  L7_2 = L6_2
  L6_2 = L6_2.move_out
  L9_2 = L2_2
  L8_2 = L2_2.findWidget
  L10_2 = "opponent"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L2_2
  L10_2 = L3_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L6_1.build_sequency
  L7_2 = {}
  L8_2 = {}
  L9_2 = {}
  L10_2 = Sandbox
  L10_2 = L10_2.ControllerAlpha
  L11_2 = A0_2.fight_skeleton
  L11_2 = L11_2.container
  L12_2 = L11_2
  L11_2 = L11_2.GetColorModificator
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L11_2(L12_2)
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L9_2.Begin = 1
  L9_2.End = 0
  L9_2[1] = L10_2
  L8_2.time = 0.5
  L8_2[1] = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.Start
  L7_2(L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.AddThread
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L6_2 = A0_2._label_cont
  L8_2 = L5_2
  L7_2 = L5_2.AddObject
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L9_2 = L6_2
  L8_2 = L6_2.GetColorModificator
  L8_2 = L8_2(L9_2)
  L9_2 = L6_1.build_sequency
  L10_2 = {}
  L11_2 = {}
  L12_2 = {}
  L13_2 = Sandbox
  L13_2 = L13_2.ControllerScale
  L14_2 = L7_2
  L13_2 = L13_2(L14_2)
  L12_2.Begin = 0.8
  L12_2.End = 1
  L12_2[1] = L13_2
  L11_2.time = 0.5
  L11_2[1] = L12_2
  L12_2 = {}
  L13_2 = {}
  L14_2 = {}
  L15_2 = Sandbox
  L15_2 = L15_2.ControllerScale
  L16_2 = L7_2
  L15_2 = L15_2(L16_2)
  L14_2.Begin = 1
  L14_2.End = 2
  L14_2[1] = L15_2
  L15_2 = {}
  L16_2 = Sandbox
  L16_2 = L16_2.ControllerAlpha
  L17_2 = L8_2
  L16_2 = L16_2(L17_2)
  L15_2.Begin = 1
  L15_2.End = 0
  L15_2[1] = L16_2
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L12_2.time = 0.5
  L12_2[1] = L13_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2 = L9_2(L10_2)
  L11_2 = L9_2
  L10_2 = L9_2.Start
  L10_2(L11_2)
  L11_2 = L3_2
  L10_2 = L3_2.AddThread
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
  L7_2 = A1_2
  L6_2 = A1_2.show_auras
  L8_2 = L11_1
  L6_2(L7_2, L8_2)
  A0_2.player_panel = nil
  A0_2.opp_panel = nil
  L7_2 = A0_2
  L6_2 = A0_2.close
  L6_2(L7_2)
end

L9_1.animate_out = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2._state
  L1_2 = L1_2 == "close"
  return L1_2
end

L9_1.allow_load = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L1_2()
  L1_2 = A0_2.player_panel
  if L1_2 then
    L1_2 = A0_2.player_panel
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
  end
  L1_2 = A0_2.opp_panel
  if L1_2 then
    L1_2 = A0_2.opp_panel
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
  end
end

L9_1.on_close = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "pvp_search_modal:on_cancel_MouseButtonClick"
  L1_2(L2_2)
  L1_2 = A0_2._state
  if L1_2 == "search" then
    A0_2.accepted = true
    L2_2 = A0_2
    L1_2 = A0_2.close
    L3_2 = {}
    L3_2.mute = true
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.on_cancel
    if L1_2 then
      L1_2 = A0_2.on_cancel
      L1_2()
    end
  end
end

L9_1.on_cancel_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.update = L12_1
return L9_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = require
L7_1 = "client.actions.action_base"
L6_1, L7_1, L8_1 = L6_1(L7_1)
L5_1 = L5_1(L6_1, L7_1, L8_1)
L6_1 = L0_1.class
L7_1 = require
L8_1 = "client.actions.animate_action_btn"
L7_1, L8_1 = L7_1(L8_1)
L6_1 = L6_1(L7_1, L8_1)
L5_1.btn = L6_1
L5_1.main_btn_layout = "ui/main/animate_action_icon.layout"
L6_1 = 0.55

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.main_btn_layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "scene"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.width
  L5_2 = L3_2.height
  L6_2 = L3_1.load_skeleton_animation
  L7_2 = {}
  L7_2.skelet = "/images/animations/action_anim_btn.nxa"
  L7_2.scale = 0.45
  L6_2 = L6_2(L7_2)
  L7_2 = Sandbox
  L7_2 = L7_2.ContainerBlend
  L7_2 = L7_2()
  A0_2._skeleton = L6_2
  L9_2 = L7_2
  L8_2 = L7_2.AddObject
  L10_2 = L6_2.container
  L8_2(L9_2, L10_2)
  L9_2 = L7_2
  L8_2 = L7_2.GetTransformModificator
  L8_2 = L8_2(L9_2)
  L9_2 = Sandbox
  L9_2 = L9_2.Vector2f
  L10_2 = L4_2 * 0.5
  L11_2 = L5_2 * 0.5
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.Translate = L9_2
  L3_2.object = L7_2
  L10_2 = A0_2
  L9_2 = A0_2.fill_units
  L9_2 = L9_2(L10_2)
  L10_2 = 1
  L11_2 = 2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = L9_2[L13_2]
    L15_2 = L5_1.create_avatar
    L16_2 = L14_2
    L15_2 = L15_2(L16_2)
    L16_2 = A0_2._skeleton
    L16_2 = L16_2.object
    L17_2 = L16_2
    L16_2 = L16_2.RemoveAttachement
    L18_2 = "ava_"
    L19_2 = L13_2
    L18_2 = L18_2 .. L19_2
    L16_2(L17_2, L18_2)
    L16_2 = A0_2._skeleton
    L16_2 = L16_2.object
    L17_2 = L16_2
    L16_2 = L16_2.SetAttachement
    L18_2 = "ava_"
    L19_2 = L13_2
    L18_2 = L18_2 .. L19_2
    L19_2 = L15_2
    L16_2(L17_2, L18_2, L19_2)
  end
  L11_2 = L2_2
  L10_2 = L2_2.eventMouseButtonClick
  
  function L12_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_click
    L0_3(L1_3)
  end
  
  L10_2(L11_2, L12_2)
  L10_2 = A0_2.additional_gui_setup
  if L10_2 then
    L11_2 = A0_2
    L10_2 = A0_2.additional_gui_setup
    L12_2 = L2_2
    L10_2(L11_2, L12_2)
  end
  L10_2 = A0_2.btn
  L11_2 = A0_2
  L12_2 = L2_2
  return L10_2(L11_2, L12_2)
end

L5_1.create_gui_btn = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L1_1
  L2_2 = L1_2
  L1_2 = L1_2.get_unit_icon
  L3_2 = A0_2
  L4_2 = nil
  L5_2 = nil
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = L2_1.get_avatar_icon
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.create_delayed_container
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.pos = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1
  L4_2.Scale = L5_2
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.Sprite
  L6_2 = L6_2()
  L5_2.Image = L2_2
  L7_2 = {}
  L8_2 = 0
  L9_2 = -30
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2.Pos = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.AddObject
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = Sandbox
  L5_2 = L5_2.ContainerMask
  L5_2 = L5_2()
  L6_2 = Sandbox
  L6_2 = L6_2.MaskMode
  L6_2 = L6_2.MASK_MODE_ALPHA
  L5_2.Mode = L6_2
  L6_2 = images
  L6_2 = L6_2.campaign_bp
  L6_2 = L6_2.mask
  L5_2.Image = L6_2
  L6_2 = {}
  L7_2 = 0
  L8_2 = 0
  L9_2 = 102
  L10_2 = 102
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L5_2.Rect = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.AddObject
  L8_2 = L3_2
  L6_2(L7_2, L8_2)
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerBlend
  L6_2 = L6_2()
  L8_2 = L6_2
  L7_2 = L6_2.AddObject
  L9_2 = L5_2
  L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L9_2 = -51
  L10_2 = -51
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.Translate = L8_2
  return L6_2
end

L5_1.create_avatar = L7_1

function L7_1(A0_2)
  local L1_2
end

L5_1.fill_units = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2._skeleton
  L4_2 = L4_2.controller
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._skeleton
  L2_2 = L2_2.controller
  L3_2 = L2_2
  L2_2 = L2_2.StartAnimation
  L4_2 = "Loop"
  L5_2 = 0
  L2_2(L3_2, L4_2, L5_2)
end

L5_1.push_to_scene = L7_1
return L5_1

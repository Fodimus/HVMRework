local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2, A1_2, A2_2)
  A0_2.root = A1_2
  A0_2.window = A2_2
  A0_2.scene_layout = "ui/pets/anim_scene.layout"
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = MyGUI
  L1_2 = L1_2.LayoutManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.loadLayout
  L3_2 = A0_2.scene_layout
  L4_2 = ""
  L5_2 = A0_2.root
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L1_2[1]
  A0_2.layout = L1_2
end

L7_1.load_layout = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = "atk"
  L2_2 = A0_2.pet_def
  L2_2 = L2_2.tap_preview_anim
  if L2_2 then
    L2_2 = A0_2.pet_def
    L2_2 = L2_2.tap_preview_anim
    if L2_2 ~= "" then
      L2_2 = A0_2.pet_def
      L1_2 = L2_2.tap_preview_anim
    end
  end
  L2_2 = A0_2.skeleton
  L2_2 = L2_2.controller
  L3_2 = L2_2
  L2_2 = L2_2.StartAnimation
  L4_2 = L1_2
  L5_2 = 1
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.skeleton
  L2_2 = L2_2.controller
  L3_2 = L2_2
  L2_2 = L2_2.AddAnimation
  L4_2 = "Idle"
  L5_2 = 0
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.on_click = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.load_layout
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_hero
  L1_2(L2_2)
end

L7_1.setup_hero = L8_1

function L8_1(A0_2, A1_2)
  A0_2.pet_scale = A1_2
end

L7_1.set_scale = L8_1

function L8_1(A0_2, A1_2)
  A0_2.pet_def = A1_2
end

L7_1.set_pet_def = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = A0_2.pet_scale
  L2_2 = L3_1.create_delayed_container
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = -50
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.pos = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_scene_click"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero_scene"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.width
  L7_2 = L5_2.height
  L9_2 = L4_2
  L8_2 = L4_2.eventMouseButtonClick
  
  function L10_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_click
    L0_3(L1_3)
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = L1_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2 = L8_2(L9_2)
  L9_2 = Sandbox
  L9_2 = L9_2.Vector2f
  L10_2 = L6_2 * 0.5
  L11_2 = L7_2 * 0.85
  L9_2 = L9_2(L10_2, L11_2)
  L3_2.Translate = L9_2
  L9_2 = A0_2.pet_def
  L9_2 = L9_2.action_scale
  if not L9_2 then
    L9_2 = 1
  end
  L10_2 = A0_2.pet_def
  L10_2 = L10_2.skelet
  L11_2 = L4_1.load_skeleton_animation
  L12_2 = {}
  L12_2.skelet = L10_2
  L12_2.shared = true
  L13_2 = L2_1
  L14_2 = L13_2
  L13_2 = L13_2.get_animations_info
  L15_2 = L10_2
  L13_2 = L13_2(L14_2, L15_2)
  L13_2 = L13_2.scale
  L13_2 = L13_2 * L1_2
  L13_2 = L13_2 * L9_2
  L12_2.scale = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = A0_2.window
  L12_2 = L12_2.thread
  L13_2 = L12_2
  L12_2 = L12_2.AddThread
  L14_2 = L11_2.controller
  L12_2(L13_2, L14_2)
  A0_2.skeleton = L11_2
  L12_2 = A0_2.skeleton
  L12_2 = L12_2.controller
  L13_2 = L12_2
  L12_2 = L12_2.StartAnimation
  L14_2 = "Idle"
  L15_2 = true
  L12_2(L13_2, L14_2, L15_2)
  L12_2 = Sandbox
  L12_2 = L12_2.ContainerBlend
  L12_2 = L12_2()
  L14_2 = L12_2
  L13_2 = L12_2.AddObject
  L15_2 = L11_2.container
  L13_2(L14_2, L15_2)
  L14_2 = L12_2
  L13_2 = L12_2.GetTransformModificator
  L13_2 = L13_2(L14_2)
  L14_2 = L6_1.get_skelet_fly_tr
  L15_2 = L10_2
  L14_2 = L14_2(L15_2)
  L15_2 = L14_2 * L7_2
  L15_2 = L15_2 * 0.4
  L16_2 = Sandbox
  L16_2 = L16_2.Vector2f
  L17_2 = 0
  L18_2 = L15_2
  L16_2 = L16_2(L17_2, L18_2)
  L13_2.Translate = L16_2
  L5_2.object = L2_2
  L16_2 = A0_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "hero_stand"
  L16_2 = L16_2(L17_2, L18_2)
  if not L16_2 then
    L16_2 = images
    L16_2 = L16_2.scenes
    L16_2 = L16_2.hero_info
    L16_2 = L16_2.stand
    L18_2 = L2_2
    L17_2 = L2_2.AddObject
    L19_2 = L0_1.new
    L20_2 = {}
    L21_2 = Sandbox
    L21_2 = L21_2.Sprite
    L21_2 = L21_2()
    L20_2.Image = L16_2
    L22_2 = {}
    L23_2 = 0
    L24_2 = 0
    L22_2[1] = L23_2
    L22_2[2] = L24_2
    L20_2.Pos = L22_2
    L20_2[1] = L21_2
    L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L19_2(L20_2)
    L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  end
  L17_2 = L2_2
  L16_2 = L2_2.AddObject
  L18_2 = L12_2
  L16_2(L17_2, L18_2)
  L16_2 = A0_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "hero_name"
  L16_2 = L16_2(L17_2, L18_2)
  if L16_2 then
    L17_2 = L6_1.get_pet_name
    L18_2 = A0_2.pet_def
    L18_2 = L18_2.id
    L17_2 = L17_2(L18_2)
    L16_2.caption = L17_2
  end
  L18_2 = A0_2
  L17_2 = A0_2.fill_tags
  L17_2(L18_2)
end

L7_1.load_pet = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L0_1.copy_list
  L2_2 = A0_2.pet_def
  L2_2 = L2_2.tags
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.window
  L2_2 = L2_2.tags_popup
  if not L2_2 then
    L2_2 = A0_2.window
    L3_2 = L5_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    L2_2.tags_popup = L3_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_stand"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L3_1.setup_tags_panel
    L3_2 = L1_2
    L4_2 = nil
    L5_2 = true
    L2_2(L3_2, L4_2, L5_2)
  else
    L2_2 = L3_1.setup_tags_panel
    L3_2 = L1_2
    L2_2(L3_2)
  end
end

L7_1.fill_tags = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.size_offset
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = A1_2.move_scene_offset
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_container"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 and L3_2 then
    L5_2 = MyGUI
    L5_2 = L5_2.IntPoint
    L6_2 = L4_2.position
    L6_2 = L6_2.left
    L7_2 = L4_2.position
    L7_2 = L7_2.top
    L7_2 = L7_2 + L3_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.position = L5_2
  end
  L5_2 = A0_2.root
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = A0_2.root
  L7_2 = L7_2.size
  L7_2 = L7_2.width
  L8_2 = A0_2.root
  L8_2 = L8_2.size
  L8_2 = L8_2.height
  L8_2 = L8_2 + L2_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.size = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "Root"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = L5_2.width
    L8_2 = L5_2.height
    L8_2 = L8_2 + L2_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.size = L6_2
  end
end

L7_1.resize = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L1_2 = L1_2.skill_popup
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.skill_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.window
  L1_2 = L1_2.tags_popup
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.tags_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L7_1.on_window_close = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.layout
  if not L2_2 then
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = A1_2 or L4_2
    if not A1_2 then
      L4_2 = A0_2.scene_layout
    end
    L5_2 = ""
    L6_2 = A0_2.root
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    A0_2.layout = L2_2
  end
  L2_2 = A0_2.pet_scale
  L3_2 = L3_1.create_delayed_container
  L4_2 = {}
  L5_2 = {}
  L6_2 = 0
  L7_2 = -50
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.pos = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero_scene"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.width
  L7_2 = L5_2.height
  L8_2 = L1_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2 = L8_2(L9_2)
  L9_2 = Sandbox
  L9_2 = L9_2.Vector2f
  L10_2 = L6_2 * 0.5
  L11_2 = L7_2 * 0.85
  L9_2 = L9_2(L10_2, L11_2)
  L4_2.Translate = L9_2
  L9_2 = A0_2.pet_def
  L9_2 = L9_2.action_scale
  L10_2 = L2_1
  L11_2 = L10_2
  L10_2 = L10_2.get_unit_skelet
  L12_2 = A0_2.pet_def
  L12_2 = L12_2.id
  L13_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = L4_1.load_skeleton_animation
  L12_2 = {}
  L12_2.skelet = L10_2
  L12_2.shared = true
  L13_2 = L2_1
  L14_2 = L13_2
  L13_2 = L13_2.get_animations_info
  L15_2 = L10_2
  L13_2 = L13_2(L14_2, L15_2)
  L13_2 = L13_2.scale
  L13_2 = L13_2 * L2_2
  L13_2 = L13_2 * L9_2
  L12_2.scale = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = A0_2.window
  L12_2 = L12_2.thread
  L13_2 = L12_2
  L12_2 = L12_2.AddThread
  L14_2 = L11_2.controller
  L12_2(L13_2, L14_2)
  A0_2.skeleton = L11_2
  L12_2 = A0_2.skeleton
  L12_2 = L12_2.controller
  L13_2 = L12_2
  L12_2 = L12_2.StartAnimation
  L14_2 = "Idle"
  L15_2 = true
  L12_2(L13_2, L14_2, L15_2)
  L5_2.object = L3_2
  L13_2 = L3_2
  L12_2 = L3_2.AddObject
  L14_2 = L11_2.container
  L12_2(L13_2, L14_2)
end

L7_1.load_animation_hero = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = assert
  L3_2 = L2_1.skill_slots
  L3_2 = L3_2.by_id
  L4_2 = A0_2.pet_def
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.groups
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = #L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = {}
    L7_2.idx = L6_2
    L8_2 = L2_2[L6_2]
    L8_2 = L8_2.skill_id
    L7_2.id = L8_2
    L8_2 = L2_2[L6_2]
    L7_2.group = L8_2
    L8_2 = L2_2[L6_2]
    L8_2 = L8_2.icon
    L7_2.icon = L8_2
    L8_2 = L2_1.skills
    L8_2 = L8_2.by_id
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L7_2.def = L8_2
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L1_2
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
  end
  L3_2 = L3_1.setup_skill_panel
  L4_2 = L1_2
  L5_2 = {}
  L5_2.anim_off = true
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L2_3 = A0_2.window
    L2_3 = L2_3.show_skill_popup
    if L2_3 then
      L2_3 = A0_2.window
      L3_3 = L2_3
      L2_3 = L2_3.show_skill_popup
      L4_3 = A0_3
      L5_3 = TRSTR
      L6_3 = "skill."
      L7_3 = A1_3.id
      L8_3 = ".name"
      L6_3 = L6_3 .. L7_3 .. L8_3
      L5_3 = L5_3[L6_3]
      L6_3 = TRSTR
      L7_3 = "skill."
      L8_3 = A1_3.id
      L9_3 = ".descr"
      L7_3 = L7_3 .. L8_3 .. L9_3
      L6_3 = L6_3[L7_3]
      L7_3 = "\n"
      L8_3 = TRSTR
      L8_3 = L8_3["pet.skill_popup.parameter"]
      L9_3 = " "
      L10_3 = TRSTR
      L11_3 = "ATTR_"
      L12_3 = A1_3.def
      L12_3 = L12_3.plus_attr
      L11_3 = L11_3 .. L12_3
      L10_3 = L10_3[L11_3]
      L6_3 = L6_3 .. L7_3 .. L8_3 .. L9_3 .. L10_3
      L2_3(L3_3, L4_3, L5_3, L6_3)
    end
  end
  
  L5_2.show_popup = L6_2
  L3_2(L4_2, L5_2)
end

L7_1.fill_skills = L8_1
return L7_1

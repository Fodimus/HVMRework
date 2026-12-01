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
  A0_2.scene_layout = "ui/titan/anim_scene.layout"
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
  L2_2 = A0_2.unit_def
  L2_2 = L2_2.tap_preview_anim
  if L2_2 then
    L2_2 = A0_2.unit_def
    L2_2 = L2_2.tap_preview_anim
    if L2_2 ~= "" then
      L2_2 = A0_2.unit_def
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
  A0_2.unit_scale = A1_2
end

L7_1.set_scale = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2.unit_def = A1_2
  L3_2 = A2_2 or L3_2
  if A2_2 == 0 or not A2_2 then
    L3_2 = nil
  end
  A0_2.skin_id = L3_2
end

L7_1.set_unit_def = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L1_2 = A0_2.unit_scale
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
  L9_2 = A0_2.unit_def
  L9_2 = L9_2.action_scale
  if not L9_2 then
    L9_2 = 1
  end
  L10_2 = L2_1
  L11_2 = L10_2
  L10_2 = L10_2.find_default_skin
  L12_2 = A0_2.unit_def
  L12_2 = L12_2.id
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L2_1
  L12_2 = L11_2
  L11_2 = L11_2.get_titan_skelet
  L13_2 = A0_2.unit_def
  L13_2 = L13_2.id
  L14_2 = A0_2.skin_id
  L14_2 = L10_2 or L14_2
  if not L14_2 and L10_2 then
    L14_2 = L10_2.id
  end
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = L4_1.load_skeleton_animation
  L13_2 = {}
  L13_2.skelet = L11_2
  L13_2.shared = true
  L14_2 = L2_1
  L15_2 = L14_2
  L14_2 = L14_2.get_animations_info
  L16_2 = L11_2
  L14_2 = L14_2(L15_2, L16_2)
  L14_2 = L14_2.scale
  L14_2 = L14_2 * L1_2
  L14_2 = L14_2 * L9_2
  L13_2.scale = L14_2
  L12_2 = L12_2(L13_2)
  L13_2 = A0_2.window
  L13_2 = L13_2.thread
  L14_2 = L13_2
  L13_2 = L13_2.AddThread
  L15_2 = L12_2.controller
  L13_2(L14_2, L15_2)
  A0_2.skeleton = L12_2
  L13_2 = A0_2.skeleton
  L13_2 = L13_2.controller
  L14_2 = L13_2
  L13_2 = L13_2.StartAnimation
  L15_2 = "Idle"
  L16_2 = true
  L13_2(L14_2, L15_2, L16_2)
  L13_2 = Sandbox
  L13_2 = L13_2.ContainerBlend
  L13_2 = L13_2()
  L15_2 = L13_2
  L14_2 = L13_2.AddObject
  L16_2 = L12_2.container
  L14_2(L15_2, L16_2)
  L15_2 = L13_2
  L14_2 = L13_2.GetTransformModificator
  L14_2 = L14_2(L15_2)
  L15_2 = L6_1.get_skelet_fly_tr
  L16_2 = L11_2
  L15_2 = L15_2(L16_2)
  L16_2 = L15_2 * L7_2
  L16_2 = L16_2 * 0.4
  L17_2 = Sandbox
  L17_2 = L17_2.Vector2f
  L18_2 = 0
  L19_2 = L16_2
  L17_2 = L17_2(L18_2, L19_2)
  L14_2.Translate = L17_2
  L5_2.object = L2_2
  L17_2 = A0_2.window
  L17_2 = L17_2.root
  L18_2 = L17_2
  L17_2 = L17_2.findWidget
  L19_2 = "hero_stand"
  L17_2 = L17_2(L18_2, L19_2)
  if not L17_2 then
    L17_2 = images
    L17_2 = L17_2.scenes
    L17_2 = L17_2.hero_info
    L17_2 = L17_2.stand
    L19_2 = L2_2
    L18_2 = L2_2.AddObject
    L20_2 = L0_1.new
    L21_2 = {}
    L22_2 = Sandbox
    L22_2 = L22_2.Sprite
    L22_2 = L22_2()
    L21_2.Image = L17_2
    L23_2 = {}
    L24_2 = 0
    L25_2 = 0
    L23_2[1] = L24_2
    L23_2[2] = L25_2
    L21_2.Pos = L23_2
    L21_2[1] = L22_2
    L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L20_2(L21_2)
    L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  end
  L18_2 = L2_2
  L17_2 = L2_2.AddObject
  L19_2 = L13_2
  L17_2(L18_2, L19_2)
  L17_2 = A0_2.root
  L18_2 = L17_2
  L17_2 = L17_2.findWidget
  L19_2 = "hero_name"
  L17_2 = L17_2(L18_2, L19_2)
  if L17_2 then
    L18_2 = L6_1.get_titan_name
    L19_2 = A0_2.unit_def
    L19_2 = L19_2.id
    L18_2 = L18_2(L19_2)
    L17_2.caption = L18_2
  end
  L19_2 = A0_2
  L18_2 = A0_2.fill_tags
  L18_2(L19_2)
end

L7_1.load_unit = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L0_1.copy_list
  L2_2 = A0_2.unit_def
  L2_2 = L2_2.element
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.window
  L2_2 = L2_2.element_popup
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
    L2_2.element_popup = L3_2
  end
  L2_2 = L3_1.setup_elements_panel
  L3_2 = L1_2
  L4_2 = A0_2.window
  L4_2 = L4_2.root
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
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
  L1_2 = L1_2.element_popup
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.element_popup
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
  L2_2 = A0_2.unit_scale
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
  L9_2 = A0_2.unit_def
  L9_2 = L9_2.action_scale
  L10_2 = L2_1
  L11_2 = L10_2
  L10_2 = L10_2.get_unit_skelet
  L12_2 = A0_2.unit_def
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
  L4_2 = A0_2.unit_def
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.groups
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = #L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2[L6_2]
    L7_2 = L7_2.skill_id
    L8_2 = A0_2.unit_def
    L8_2 = L8_2.basic_skill_id
    if L7_2 ~= L8_2 then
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
  end
  L3_2 = L3_1.setup_skill_panel
  L4_2 = L1_2
  L5_2 = {}
  L5_2.anim_off = true
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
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
      L2_3(L3_3, L4_3, L5_3, L6_3)
    end
  end
  
  L5_2.show_popup = L6_2
  L3_2(L4_2, L5_2)
end

L7_1.fill_skills = L8_1
return L7_1

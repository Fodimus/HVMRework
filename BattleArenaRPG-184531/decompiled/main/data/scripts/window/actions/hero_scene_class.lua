local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L7_1 = "utils.unit_utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L8_1 = L8_1()

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2
  A0_2.root = A1_2
  A0_2.window = A2_2
  A0_2.scene_layout = "ui/actions/action_hero_scene.layout"
  if not A3_2 then
    L4_2 = {}
    A3_2 = L4_2
  end
  L4_2 = A3_2.scene_layout
  if L4_2 then
    L4_2 = A3_2.scene_layout
    A0_2.scene_layout = L4_2
  end
  L4_2 = A3_2.hero_platform_image
  A0_2.hero_platform_image = L4_2
end

L8_1._init = L9_1

function L9_1(A0_2)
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

L8_1.load_layout = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.hero_def
  L1_2 = L1_2.tap_preview_anim
  if L1_2 == "" then
    L1_2 = "Cheer"
    if L1_2 then
      goto lbl_10
    end
  end
  L1_2 = A0_2.hero_def
  L1_2 = L1_2.tap_preview_anim
  ::lbl_10::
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

L8_1.on_click = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.load_layout
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_hero
  L1_2(L2_2)
end

L8_1.setup_hero = L9_1

function L9_1(A0_2, A1_2)
  A0_2.hero_scale = A1_2
end

L8_1.set_scale = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2.hero_def = A1_2
  L3_2 = A2_2 or L3_2
  if A2_2 == 0 or not A2_2 then
    L3_2 = nil
  end
  A0_2.skin_id = L3_2
end

L8_1.set_hero_def = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2.hero_scale
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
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
  L6_2 = L5_2.object
  if L6_2 then
    L6_2 = L5_2.object
    L7_2 = L6_2
    L6_2 = L6_2.Clear
    L6_2(L7_2)
    L5_2.object = nil
  end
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
  L9_2 = A0_2.hero_def
  L9_2 = L9_2.action_scale
  L10_2 = L2_1
  L11_2 = L10_2
  L10_2 = L10_2.find_default_skin
  L12_2 = A0_2.hero_def
  L12_2 = L12_2.id
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L2_1
  L12_2 = L11_2
  L11_2 = L11_2.get_unit_skelet
  L13_2 = A0_2.hero_def
  L13_2 = L13_2.id
  L14_2 = L8_2
  L15_2 = A0_2.skin_id
  if not L15_2 then
    L15_2 = L10_2.id
  end
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  L12_2 = L2_1
  L13_2 = L12_2
  L12_2 = L12_2.get_animations_info
  L14_2 = L11_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L4_1.load_skeleton_animation
  L14_2 = {}
  L14_2.shared = true
  L14_2.skelet = L11_2
  L15_2 = L12_2.scale
  L15_2 = L15_2 * L1_2
  L15_2 = L15_2 * L9_2
  L14_2.scale = L15_2
  L13_2 = L13_2(L14_2)
  L14_2 = A0_2.window
  L14_2 = L14_2.thread
  L15_2 = L14_2
  L14_2 = L14_2.AddThread
  L16_2 = L13_2.controller
  L14_2(L15_2, L16_2)
  A0_2.skeleton = L13_2
  L14_2 = A0_2.skeleton
  L14_2 = L14_2.controller
  L15_2 = L14_2
  L14_2 = L14_2.StartAnimation
  L16_2 = "Idle"
  L17_2 = true
  L14_2(L15_2, L16_2, L17_2)
  L14_2 = L3_1.create_delayed_container
  L15_2 = {}
  L16_2 = {}
  L17_2 = 0
  L18_2 = -50
  L16_2[1] = L17_2
  L16_2[2] = L18_2
  L15_2.pos = L16_2
  L14_2 = L14_2(L15_2)
  L16_2 = L14_2
  L15_2 = L14_2.AddObject
  L17_2 = L13_2.container
  L15_2(L16_2, L17_2)
  L16_2 = L14_2
  L15_2 = L14_2.GetTransformModificator
  L15_2 = L15_2(L16_2)
  L16_2 = L7_1.get_skelet_fly_tr
  L17_2 = L11_2
  L16_2 = L16_2(L17_2)
  L17_2 = L16_2 * L7_2
  L17_2 = L17_2 * 0.4
  L18_2 = Sandbox
  L18_2 = L18_2.Vector2f
  L19_2 = 0
  L20_2 = L17_2
  L18_2 = L18_2(L19_2, L20_2)
  L15_2.Translate = L18_2
  L5_2.object = L2_2
  L19_2 = A0_2
  L18_2 = A0_2.add_platform
  L20_2 = L2_2
  L18_2(L19_2, L20_2)
  L19_2 = L2_2
  L18_2 = L2_2.AddObject
  L20_2 = L14_2
  L18_2(L19_2, L20_2)
  L18_2 = A0_2.root
  L19_2 = L18_2
  L18_2 = L18_2.findWidget
  L20_2 = "hero_name"
  L18_2 = L18_2(L19_2, L20_2)
  L19_2 = L7_1.get_hero_name
  L20_2 = A0_2.hero_def
  L20_2 = L20_2.id
  L19_2 = L19_2(L20_2)
  L18_2.caption = L19_2
  L19_2 = A0_2
  L18_2 = A0_2.fill_skills
  L18_2(L19_2)
  L19_2 = A0_2
  L18_2 = A0_2.fill_resonance
  L18_2(L19_2)
  L19_2 = A0_2
  L18_2 = A0_2.fill_tags
  L18_2(L19_2)
end

L8_1.load_hero = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_stand"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_platform"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2.hero_platform_image
    if L4_2 then
      L4_2 = application
      L4_2 = L4_2.resources
      L5_2 = L4_2
      L4_2 = L4_2.GetDelayedImage
      L6_2 = A0_2.hero_platform_image
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.image = L4_2
  end
  else
    L4_2 = L6_1.is_premium
    L5_2 = A0_2.hero_def
    L5_2 = L5_2.id
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = images
      L5_2 = L5_2.scenes
      L5_2 = L5_2.hero_info
      L5_2 = L5_2.stand_gold
      if L5_2 then
        goto lbl_40
      end
    end
    L5_2 = images
    L5_2 = L5_2.scenes
    L5_2 = L5_2.hero_info
    L5_2 = L5_2.stand
    ::lbl_40::
    L7_2 = A1_2
    L6_2 = A1_2.AddObject
    L8_2 = L0_1.new
    L9_2 = {}
    L10_2 = Sandbox
    L10_2 = L10_2.Sprite
    L10_2 = L10_2()
    L9_2.Image = L5_2
    L11_2 = {}
    L12_2 = 0
    L13_2 = 0
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L9_2.Pos = L11_2
    L9_2[1] = L10_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  end
end

L8_1.add_platform = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = assert
  L3_2 = L2_1.skill_slots
  L3_2 = L3_2.by_id
  L4_2 = A0_2.hero_def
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
    L8_2 = L8_2.icon
    L7_2.icon = L8_2
    L8_2 = L2_1.skills
    L8_2 = L8_2.by_id
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L7_2.def = L8_2
    L9_2 = L7_2.id
    L10_2 = A0_2.hero_def
    L10_2 = L10_2.basic_skill
    L10_2 = L10_2.id
    if L9_2 ~= L10_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    end
  end
  L3_2 = A0_2.window
  L4_2 = L5_1
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/common/notification_popup2.layout"
  L8_2 = ""
  L9_2 = A0_2.root
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L6_2 = {}
  L6_2.resizable = true
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.skill_popup = L4_2
  L3_2 = L3_1.setup_skill_panel
  L4_2 = L1_2
  L5_2 = A0_2.setup_skill_data
  L3_2(L4_2, L5_2)
end

L8_1.fill_skills = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "resonance_container"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = L6_1.is_unic
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.id
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.hero_def
    L2_2 = L2_2.resonance_effect
  end
  L3_2 = not L2_2
  L3_2 = not L3_2
  L1_2.visible = L3_2
  if not L2_2 then
    return
  end
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "resonance_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L7_1.get_skill_icon
  L5_2 = "resonance_"
  L6_2 = A0_2.hero_def
  L6_2 = L6_2.id
  L7_2 = "_icon"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2(L5_2)
  L3_2.image = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.findSkinWidget
  L6_2 = "frame"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.changeWidgetSkin
  L6_2 = "ng_hero_info_resonance_frame"
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.findSkinWidget
  L6_2 = "frame"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.colour = "#ffffff"
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "resonance_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["resonance.unique_ability"]
  L4_2.caption = L5_2
  L4_2 = L3_1.setup_button_click
  L5_2 = L1_2
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L1_3 = A0_2.window
    L1_3 = L1_3.skill_popup
    L2_3 = L1_3
    L1_3 = L1_3.show_on_widget_vert
    L3_3 = A0_3
    L4_3 = {}
    L5_3 = L7_1.get_resonance_name
    L6_3 = A0_2.hero_def
    L6_3 = L6_3.id
    L5_3 = L5_3(L6_3)
    L4_3.name = L5_3
    L5_3 = L7_1.get_resonance_popup_descr
    L6_3 = A0_2.hero_def
    L7_3 = L1_1.instance
    L7_3 = L7_3.model
    L7_3 = L7_3.heroes
    L8_3 = A0_2.hero_def
    L8_3 = L8_3.id
    L7_3 = L7_3[L8_3]
    L7_3 = L7_3.resonance_level
    if not L7_3 then
      L7_3 = 0
    end
    L8_3 = true
    L5_3 = L5_3(L6_3, L7_3, L8_3)
    L4_3.description = L5_3
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L4_2(L5_2, L6_2)
end

L8_1.fill_resonance = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L0_1.copy_list
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.tags
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.tags
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2[L5_2]
    if L6_2 == "doctor" then
      L6_2 = table
      L6_2 = L6_2.remove
      L7_2 = L1_2
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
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
  L2_2 = L3_1.setup_tags_panel
  L3_2 = L1_2
  L2_2(L3_2)
end

L8_1.fill_tags = L9_1

function L9_1(A0_2, A1_2)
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

L8_1.resize = L9_1

function L9_1(A0_2)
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

L8_1.on_window_close = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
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
  L2_2 = A0_2.hero_scale
  L3_2 = Sandbox
  L3_2 = L3_2.ContainerBlend
  L3_2 = L3_2()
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
  L9_2 = A0_2.hero_def
  L9_2 = L9_2.action_scale
  L10_2 = L2_1
  L11_2 = L10_2
  L10_2 = L10_2.get_unit_skelet
  L12_2 = A0_2.hero_def
  L12_2 = L12_2.id
  L13_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = L2_1
  L12_2 = L11_2
  L11_2 = L11_2.get_animations_info
  L13_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L4_1.load_skeleton_animation
  L13_2 = {}
  L13_2.skelet = L10_2
  L13_2.shared = true
  L14_2 = L11_2.scale
  L14_2 = L14_2 * L2_2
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
  L5_2.object = L3_2
  L14_2 = L3_2
  L13_2 = L3_2.AddObject
  L15_2 = L12_2.container
  L13_2(L14_2, L15_2)
end

L8_1.load_animation_hero = L9_1
return L8_1

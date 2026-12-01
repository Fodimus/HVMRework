local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.anim.icon"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.new_hero_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = L2_1.class
L9_1 = L6_1
L8_1 = L8_1(L9_1)
L8_1.name = "new_pet_wnd"
L8_1.parent_visible = true
L8_1.show_sound = "tinkle_click_10"

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.layout = "ui/pets/new_pet.layout"
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 1
  L2_2 = 5
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "star_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A0_2.hero
    L6_2 = L6_2.stars
    L6_2 = L4_2 <= L6_2
    L5_2.enabled = L6_2
    L5_2.visible = true
    L6_2 = L3_1.animate_widget
    L7_2 = L5_2
    L6_2(L7_2)
    L6_2 = L5_2.enabled
    if L6_2 then
      L6_2 = L2_1.pause
      L7_2 = 0.1
      L6_2(L7_2)
    end
  end
end

L8_1.show_stars = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = ipairs
  L2_2 = A0_2.skill_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "skill_"
    L9_2 = L4_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = true
    L5_2.widget = L6_2
    L7_2 = L1_1.get_skill_icon
    L8_2 = L5_2.icon
    L7_2 = L7_2(L8_2)
    L6_2.image = L7_2
    L7_2 = L3_1.animate_widget
    L8_2 = L6_2
    L7_2(L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.eventMouseButtonPressed
    
    function L9_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      L0_3 = A0_2.skill_popup
      L1_3 = L0_3
      L0_3 = L0_3.show_on_widget
      L2_3 = L6_2
      L3_3 = {}
      L4_3 = TRSTR
      L5_3 = "skill."
      L6_3 = L5_2.id
      L7_3 = ".name"
      L5_3 = L5_3 .. L6_3 .. L7_3
      L4_3 = L4_3[L5_3]
      L3_3.name = L4_3
      L4_3 = TRSTR
      L5_3 = "skill."
      L6_3 = L5_2.id
      L7_3 = ".descr"
      L5_3 = L5_3 .. L6_3 .. L7_3
      L4_3 = L4_3[L5_3]
      L5_3 = "\n"
      L6_3 = TRSTR
      L6_3 = L6_3["pet.skill_popup.parameter"]
      L7_3 = " "
      L8_3 = TRSTR
      L9_3 = "ATTR_"
      L10_3 = L5_2.def
      L10_3 = L10_3.plus_attr
      L9_3 = L9_3 .. L10_3
      L8_3 = L8_3[L9_3]
      L4_3 = L4_3 .. L5_3 .. L6_3 .. L7_3 .. L8_3
      L3_3.description = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L7_2(L8_2, L9_2)
    L7_2 = L2_1.pause
    L8_2 = 0.1
    L7_2(L8_2)
  end
end

L8_1.show_skills = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = 0.2
  L2_2 = L0_1.units
  L2_2 = L2_2.by_id
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L7_1.create_delayed_container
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
  L8_2 = Sandbox
  L8_2 = L8_2.Vector2f
  L9_2 = L6_2 * 0.5
  L10_2 = L7_2 * 0.85
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.Translate = L8_2
  L8_2 = L2_2.skelet
  L9_2 = L4_1.load_skeleton_animation
  L10_2 = {}
  L10_2.skelet = L8_2
  L10_2.shared = true
  L11_2 = L0_1
  L12_2 = L11_2
  L11_2 = L11_2.get_animations_info
  L13_2 = L8_2
  L11_2 = L11_2(L12_2, L13_2)
  L11_2 = L11_2.scale
  L11_2 = L11_2 / L1_2
  L10_2.scale = L11_2
  L9_2 = L9_2(L10_2)
  L10_2 = A0_2.thread
  L11_2 = L10_2
  L10_2 = L10_2.AddThread
  L12_2 = L9_2.controller
  L10_2(L11_2, L12_2)
  A0_2.skeleton = L9_2
  L10_2 = A0_2.skeleton
  L10_2 = L10_2.controller
  L11_2 = L10_2
  L10_2 = L10_2.StartAnimation
  L12_2 = "Idle"
  L13_2 = 0
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = Sandbox
  L10_2 = L10_2.ContainerShader
  L10_2 = L10_2()
  L11_2 = shaders
  L11_2 = L11_2.show_hero
  L12_2 = L11_2
  L11_2 = L11_2.Clone
  L11_2 = L11_2(L12_2)
  L10_2.Shader = L11_2
  L11_2 = L2_2.bg_name
  if not L11_2 then
    L11_2 = "gothic"
  end
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "hero_stand"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = application
  L13_2 = L13_2.resources
  L14_2 = L13_2
  L13_2 = L13_2.GetDelayedImage
  L15_2 = "gamedata/art/common/heroes_stands/hero_stand_"
  L16_2 = L11_2
  L17_2 = ".nxi"
  L15_2 = L15_2 .. L16_2 .. L17_2
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.image = L13_2
  L13_2 = L10_2
  L12_2 = L10_2.AddObject
  L14_2 = L9_2.container
  L12_2(L13_2, L14_2)
  L12_2 = Sandbox
  L12_2 = L12_2.modules
  L12_2 = L12_2.spine
  if L12_2 then
    L13_2 = L10_2
    L12_2 = L10_2.GetTransformModificator
    L12_2 = L12_2(L13_2)
    L13_2 = math
    L13_2 = L13_2.pi
    L13_2 = L13_2 * 0.5
    L12_2.Angle = L13_2
  else
    L13_2 = L10_2
    L12_2 = L10_2.GetTransformModificator
    L12_2 = L12_2(L13_2)
    L13_2 = math
    L13_2 = L13_2.pi
    L13_2 = -L13_2
    L13_2 = L13_2 * 0.5
    L12_2.Angle = L13_2
  end
  L12_2 = L4_1.load_skeleton_animation
  L13_2 = {}
  L13_2.scale = L1_2
  L13_2.skelet = "/images/scenes/new_hero/hero_show_stand.nxa"
  L12_2 = L12_2(L13_2)
  L14_2 = L3_2
  L13_2 = L3_2.AddObject
  L15_2 = L12_2.container
  L13_2(L14_2, L15_2)
  L13_2 = A0_2.thread
  L14_2 = L13_2
  L13_2 = L13_2.AddThread
  L15_2 = L12_2.controller
  L13_2(L14_2, L15_2)
  L13_2 = L12_2.controller
  L14_2 = L13_2
  L13_2 = L13_2.StartAnimation
  L15_2 = "Start"
  L16_2 = 1
  L13_2(L14_2, L15_2, L16_2)
  L13_2 = L12_2.controller
  L14_2 = L13_2
  L13_2 = L13_2.AddAnimation
  L15_2 = "Loop"
  L16_2 = 0
  L13_2(L14_2, L15_2, L16_2)
  L13_2 = L12_2.object
  L14_2 = L13_2
  L13_2 = L13_2.SetAttachement
  L15_2 = "hero"
  L16_2 = L10_2
  L13_2(L14_2, L15_2, L16_2)
  A0_2.show_anim = L12_2
  L13_2 = A0_2.show_anim
  L14_2 = L10_2.Shader
  L15_2 = L14_2
  L14_2 = L14_2.GetColorUniform
  L16_2 = "color_slot"
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.color_slot = L14_2
  L13_2 = A0_2.show_anim
  L14_2 = L10_2.Shader
  L15_2 = L14_2
  L14_2 = L14_2.GetColorUniform
  L16_2 = "white_slot"
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.white_slot = L14_2
  L13_2 = A0_2.show_anim
  L13_2 = L13_2.color_slot
  L14_2 = {}
  L15_2 = 0
  L16_2 = 0
  L17_2 = 0
  L18_2 = 0
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L14_2[3] = L17_2
  L14_2[4] = L18_2
  L13_2.Value = L14_2
  L13_2 = A0_2.show_anim
  L13_2 = L13_2.white_slot
  L14_2 = {}
  L15_2 = 0
  L16_2 = 0
  L17_2 = 0
  L18_2 = 0
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L14_2[3] = L17_2
  L14_2[4] = L18_2
  L13_2.Value = L14_2
  L13_2 = L4_1.build_sequency
  L14_2 = {}
  L15_2 = {}
  L16_2 = {}
  L17_2 = Sandbox
  L17_2 = L17_2.ControllerAlpha
  L18_2 = L9_2.container
  L19_2 = L18_2
  L18_2 = L18_2.GetColorModificator
  L18_2, L19_2 = L18_2(L19_2)
  L17_2 = L17_2(L18_2, L19_2)
  L16_2.Begin = 0
  L16_2.End = 1
  L16_2[1] = L17_2
  L15_2.time = 0.5
  L15_2[1] = L16_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L15_2 = L13_2
  L14_2 = L13_2.Start
  L14_2(L15_2)
  L14_2 = A0_2.thread
  L15_2 = L14_2
  L14_2 = L14_2.AddThread
  L16_2 = L13_2
  L14_2(L15_2, L16_2)
  L5_2.object = L3_2
end

L8_1.show_hero = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.update
  L2_2 = A0_2
  L3_2, L4_2 = ...
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.show_anim
  if L1_2 then
    L1_2 = A0_2.show_anim
    L1_2 = L1_2.color_slot
    L2_2 = A0_2.show_anim
    L3_2 = L2_2
    L2_2 = L2_2.get_slot_color
    L4_2 = "_0000_body"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2
    L2_2 = L2_2.Premultiply
    L2_2 = L2_2(L3_2)
    L1_2.Value = L2_2
    L1_2 = A0_2.show_anim
    L1_2 = L1_2.white_slot
    L2_2 = A0_2.show_anim
    L3_2 = L2_2
    L2_2 = L2_2.get_slot_color
    L4_2 = "_0000_body_2"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2
    L2_2 = L2_2.Premultiply
    L2_2 = L2_2(L3_2)
    L1_2.Value = L2_2
  end
end

L8_1.update = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L0_1.units
  L1_2 = L1_2.by_id
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.bg_name
  if not L2_2 then
    L2_2 = "gothic"
  end
  L3_2 = L1_1.setup_hero_back
  L4_2 = L2_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "background_obj"
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L5_2(L6_2, L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L3_2 = {}
  A0_2.skill_list = L3_2
  L3_2 = L0_1.skill_slots
  L3_2 = L3_2.by_id
  L4_2 = A0_2.hero
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.groups
  L4_2 = 1
  L5_2 = #L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = {}
    L8_2.idx = L7_2
    L9_2 = L3_2[L7_2]
    L9_2 = L9_2.skill_id
    L8_2.id = L9_2
    L9_2 = L3_2[L7_2]
    L8_2.group = L9_2
    L9_2 = L3_2[L7_2]
    L9_2 = L9_2.icon
    L8_2.icon = L9_2
    L9_2 = L0_1.skills
    L9_2 = L9_2.by_id
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L8_2.def = L9_2
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.skill_list
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
  end
  A0_2.window_animation_completed = false
  L4_2 = L1_1.get_pet_name
  L5_2 = A0_2.hero
  L5_2 = L5_2.id
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L6_2 = L6_2.NEW_PET
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero_name"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.caption = L4_2
  L5_2 = L1_1.rank_to_color
  L6_2 = A0_2.hero
  L6_2 = L6_2.rank
  L5_2 = L5_2(L6_2)
  A0_2.color = L5_2
  L5_2 = L5_1
  L6_2 = MyGUI
  L6_2 = L6_2.LayoutManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.loadLayout
  L8_2 = "ui/common/notification_popup2.layout"
  L9_2 = ""
  L10_2 = A0_2.root
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L6_2[1]
  L7_2 = {}
  L7_2.resizable = true
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.skill_popup = L5_2
  L5_2 = 1
  L6_2 = 5
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "star_"
    L12_2 = L8_2
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = false
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "share"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "close"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L5_2 = 1
  L6_2 = 5
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "skill_"
    L12_2 = L8_2
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = false
  end
  L5_2 = A0_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  
  function L7_2()
    local L0_3, L1_3, L2_3
    L0_3 = L2_1.pause
    L1_3 = 0.5
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_hero
    L0_3(L1_3)
    L0_3 = L2_1.pause
    L1_3 = 0.5
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_stars
    L0_3(L1_3)
    L0_3 = L2_1.pause
    L1_3 = 0.1
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_skills
    L0_3(L1_3)
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "share"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.visible = true
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "close"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.visible = true
    A0_2.window_animation_completed = true
  end
  
  L5_2(L6_2, L7_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.skill_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L8_1.on_close = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window_animation_completed
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L8_1.on_window_close_pressed = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L8_1.on_close_MouseButtonClick = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = A0_2.root
    L1_2 = L1_2.alpha
    if 1 <= L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.on_window_close_pressed
      L1_2(L2_2)
    end
  end
end

L8_1.on__Main_MouseButtonClick = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L8_1.on_share_MouseButtonClick = L9_1
return L8_1

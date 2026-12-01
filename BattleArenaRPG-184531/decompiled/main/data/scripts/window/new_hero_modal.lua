local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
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
L4_1 = "ui.modal_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.anim.icon"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.animation"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.unit_utils"
L9_1 = L9_1(L10_1)
L10_1 = L2_1.class
L11_1 = L3_1
L10_1 = L10_1(L11_1)
L10_1.name = "new_hero"
L10_1.parent_visible = true
L10_1.show_sound = "tinkle_click_10"

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L10_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/new_hero/new_hero.layout"
  A0_2.hero = A1_2
  A0_2.without_share = A2_2
end

L10_1._init = L11_1

function L11_1(A0_2)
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
    L6_2 = L5_1.animate_widget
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

L10_1.show_stars = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.show_resonance
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "resonance_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.visible
  if L2_2 then
    L2_2 = L5_1.animate_widget
    L4_2 = L1_2
    L3_2 = L1_2.findWidget
    L5_2 = "resonance_icon"
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L3_2(L4_2, L5_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L2_2 = L2_1.pause
    L3_2 = 0.1
    L2_2(L3_2)
  end
  L2_2 = ipairs
  L3_2 = A0_2.skill_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "skill_"
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L6_2.widget = L7_2
    L8_2 = L1_1.get_skill_icon
    L9_2 = L6_2.icon
    L8_2 = L8_2(L9_2)
    L7_2.image = L8_2
    L8_2 = L5_1.animate_widget
    L9_2 = L7_2
    L8_2(L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.eventMouseButtonPressed
    
    function L10_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = A0_2.skill_popup
      L1_3 = L0_3
      L0_3 = L0_3.show_on_widget
      L2_3 = L7_2
      L3_3 = {}
      L4_3 = TRSTR
      L5_3 = "skill."
      L6_3 = L6_2.id
      L7_3 = ".name"
      L5_3 = L5_3 .. L6_3 .. L7_3
      L4_3 = L4_3[L5_3]
      L3_3.name = L4_3
      L4_3 = TRSTR
      L5_3 = "skill."
      L6_3 = L6_2.id
      L7_3 = ".descr"
      L5_3 = L5_3 .. L6_3 .. L7_3
      L4_3 = L4_3[L5_3]
      L3_3.description = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L8_2(L9_2, L10_2)
    L8_2 = L2_1.pause
    L9_2 = 0.1
    L8_2(L9_2)
  end
end

L10_1.show_skills = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = 0.2
  L2_2 = L0_1.units
  L2_2 = L2_2.by_id
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L8_1.create_delayed_container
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
  L8_2 = L4_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2 = L8_2(L9_2)
  L9_2 = L0_1
  L10_2 = L9_2
  L9_2 = L9_2.find_default_skin
  L11_2 = L2_2.id
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L0_1
  L11_2 = L10_2
  L10_2 = L10_2.get_unit_skelet
  L12_2 = L2_2.id
  L13_2 = L8_2
  L14_2 = L9_2.id
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = L6_1.load_skeleton_animation
  L12_2 = {}
  L12_2.skelet = L10_2
  L12_2.shared = true
  L13_2 = L0_1
  L14_2 = L13_2
  L13_2 = L13_2.get_animations_info
  L15_2 = L10_2
  L13_2 = L13_2(L14_2, L15_2)
  L13_2 = L13_2.scale
  L13_2 = L13_2 / L1_2
  L12_2.scale = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = A0_2.thread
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
  L15_2 = 0
  L12_2(L13_2, L14_2, L15_2)
  L12_2 = Sandbox
  L12_2 = L12_2.ContainerShader
  L12_2 = L12_2()
  L13_2 = shaders
  L13_2 = L13_2.show_hero
  L14_2 = L13_2
  L13_2 = L13_2.Clone
  L13_2 = L13_2(L14_2)
  L12_2.Shader = L13_2
  L13_2 = L9_1.is_premium
  L14_2 = L2_2.id
  L13_2 = L13_2(L14_2)
  L14_2 = L9_2.bg_name
  if L13_2 then
    L15_2 = application
    L15_2 = L15_2.resources
    L16_2 = L15_2
    L15_2 = L15_2.GetDelayedImage
    L17_2 = "gamedata/art/common/heroes_stands/hero_stand_leg.nxi"
    L15_2 = L15_2(L16_2, L17_2)
  end
  L15_2 = L14_2 or L15_2
  if not L15_2 and L14_2 then
    L15_2 = application
    L15_2 = L15_2.resources
    L16_2 = L15_2
    L15_2 = L15_2.GetDelayedImage
    L17_2 = "gamedata/art/common/heroes_stands/hero_stand_"
    L18_2 = L14_2
    L19_2 = ".nxi"
    L17_2 = L17_2 .. L18_2 .. L19_2
    L15_2 = L15_2(L16_2, L17_2)
  end
  L16_2 = A0_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "hero_stand"
  L16_2 = L16_2(L17_2, L18_2)
  if L15_2 and L16_2 then
    L16_2.image = L15_2
  end
  L18_2 = L12_2
  L17_2 = L12_2.AddObject
  L19_2 = L11_2.container
  L17_2(L18_2, L19_2)
  L17_2 = Sandbox
  L17_2 = L17_2.modules
  L17_2 = L17_2.spine
  if L17_2 then
    L18_2 = L12_2
    L17_2 = L12_2.GetTransformModificator
    L17_2 = L17_2(L18_2)
    L18_2 = math
    L18_2 = L18_2.pi
    L18_2 = L18_2 * 0.5
    L17_2.Angle = L18_2
  else
    L18_2 = L12_2
    L17_2 = L12_2.GetTransformModificator
    L17_2 = L17_2(L18_2)
    L18_2 = math
    L18_2 = L18_2.pi
    L18_2 = -L18_2
    L18_2 = L18_2 * 0.5
    L17_2.Angle = L18_2
  end
  L17_2 = L6_1.load_skeleton_animation
  L18_2 = {}
  L18_2.scale = L1_2
  L18_2.skelet = "/images/scenes/new_hero/hero_show_stand.nxa"
  L17_2 = L17_2(L18_2)
  L19_2 = L3_2
  L18_2 = L3_2.AddObject
  L20_2 = L17_2.container
  L18_2(L19_2, L20_2)
  L18_2 = A0_2.thread
  L19_2 = L18_2
  L18_2 = L18_2.AddThread
  L20_2 = L17_2.controller
  L18_2(L19_2, L20_2)
  L18_2 = L17_2.controller
  L19_2 = L18_2
  L18_2 = L18_2.StartAnimation
  L20_2 = "Start"
  L21_2 = 1
  L18_2(L19_2, L20_2, L21_2)
  L18_2 = L17_2.controller
  L19_2 = L18_2
  L18_2 = L18_2.AddAnimation
  L20_2 = "Loop"
  L21_2 = 0
  L18_2(L19_2, L20_2, L21_2)
  L18_2 = L17_2.object
  L19_2 = L18_2
  L18_2 = L18_2.SetAttachement
  L20_2 = "hero"
  L21_2 = L12_2
  L18_2(L19_2, L20_2, L21_2)
  A0_2.show_anim = L17_2
  L18_2 = A0_2.show_anim
  L19_2 = L12_2.Shader
  L20_2 = L19_2
  L19_2 = L19_2.GetColorUniform
  L21_2 = "color_slot"
  L19_2 = L19_2(L20_2, L21_2)
  L18_2.color_slot = L19_2
  L18_2 = A0_2.show_anim
  L19_2 = L12_2.Shader
  L20_2 = L19_2
  L19_2 = L19_2.GetColorUniform
  L21_2 = "white_slot"
  L19_2 = L19_2(L20_2, L21_2)
  L18_2.white_slot = L19_2
  L18_2 = A0_2.show_anim
  L18_2 = L18_2.color_slot
  L19_2 = {}
  L20_2 = 0
  L21_2 = 0
  L22_2 = 0
  L23_2 = 0
  L19_2[1] = L20_2
  L19_2[2] = L21_2
  L19_2[3] = L22_2
  L19_2[4] = L23_2
  L18_2.Value = L19_2
  L18_2 = A0_2.show_anim
  L18_2 = L18_2.white_slot
  L19_2 = {}
  L20_2 = 0
  L21_2 = 0
  L22_2 = 0
  L23_2 = 0
  L19_2[1] = L20_2
  L19_2[2] = L21_2
  L19_2[3] = L22_2
  L19_2[4] = L23_2
  L18_2.Value = L19_2
  L18_2 = L6_1.build_sequency
  L19_2 = {}
  L20_2 = {}
  L21_2 = {}
  L22_2 = Sandbox
  L22_2 = L22_2.ControllerAlpha
  L23_2 = L11_2.container
  L24_2 = L23_2
  L23_2 = L23_2.GetColorModificator
  L23_2, L24_2 = L23_2(L24_2)
  L22_2 = L22_2(L23_2, L24_2)
  L21_2.Begin = 0
  L21_2.End = 1
  L21_2[1] = L22_2
  L20_2.time = 0.5
  L20_2[1] = L21_2
  L19_2[1] = L20_2
  L18_2 = L18_2(L19_2)
  L20_2 = L18_2
  L19_2 = L18_2.Start
  L19_2(L20_2)
  L19_2 = A0_2.thread
  L20_2 = L19_2
  L19_2 = L19_2.AddThread
  L21_2 = L18_2
  L19_2(L20_2, L21_2)
  L5_2.object = L3_2
end

L10_1.show_hero = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L10_1.baseclass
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

L10_1.update = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  A0_2.skill_list = L1_2
  L1_2 = L0_1.skill_slots
  L1_2 = L1_2.by_id
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.groups
  L2_2 = L0_1.units
  L2_2 = L2_2.by_id
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L0_1
  L4_2 = L3_2
  L3_2 = L3_2.find_default_skin
  L5_2 = L2_2.id
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.bg_name
    if L4_2 then
      L4_2 = L1_1.setup_hero_back
      L5_2 = L3_2.bg_name
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "background_obj"
      L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2, L8_2)
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  end
  L4_2 = 1
  L5_2 = #L1_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = {}
    L8_2.idx = L7_2
    L9_2 = L1_2[L7_2]
    L9_2 = L9_2.skill_id
    L8_2.id = L9_2
    L9_2 = L1_2[L7_2]
    L9_2 = L9_2.icon
    L8_2.icon = L9_2
    L9_2 = L0_1.skills
    L9_2 = L9_2.by_id
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L8_2.def = L9_2
    L10_2 = L8_2.id
    L11_2 = L2_2.basic_skill
    L11_2 = L11_2.id
    if L10_2 ~= L11_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.skill_list
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
  end
  A0_2.window_animation_completed = false
  L4_2 = L1_1.get_hero_name
  L5_2 = A0_2.hero
  L5_2 = L5_2.id
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L6_2 = L6_2.NEW_HERO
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
  L5_2 = L7_1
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

L10_1.on_show = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.skill_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L10_1.on_close = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window_animation_completed
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L10_1.on_window_close_pressed = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L10_1.on_close_MouseButtonClick = L11_1

function L11_1(A0_2)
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

L10_1.on__Main_MouseButtonClick = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L10_1.on_share_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L1_1.resize_hero_back
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "background_obj"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2(L2_2, L3_2, L4_2)
end

L10_1.on_screen_resize = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L0_1.units
  L1_2 = L1_2.by_id
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = L9_1.is_unic
  L3_2 = L1_2.id
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L1_2.resonance_effect
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "resonance_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = not L2_2
  L4_2 = not L4_2
  L3_2.visible = L4_2
  if not L2_2 then
    return
  end
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "resonance_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.get_skill_icon
  L6_2 = "resonance_"
  L7_2 = L1_2.id
  L8_2 = "_icon"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2(L6_2)
  L4_2.image = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "frame"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.changeWidgetSkin
  L7_2 = "ng_hero_info_resonance_frame"
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "frame"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.colour = "#ffffff"
  L5_2 = L8_1.setup_button_click
  L6_2 = L4_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = A0_2.skill_popup
    L2_3 = L1_3
    L1_3 = L1_3.show_on_widget_vert
    L3_3 = A0_3
    L4_3 = {}
    L5_3 = L1_1.get_resonance_name
    L6_3 = L1_2.id
    L5_3 = L5_3(L6_3)
    L4_3.name = L5_3
    L5_3 = L1_1.get_resonance_popup_descr
    L6_3 = L1_2
    L7_3 = A0_2.hero
    L7_3 = L7_3.resonance_level
    if not L7_3 then
      L7_3 = 0
    end
    L5_3 = L5_3(L6_3, L7_3)
    L4_3.description = L5_3
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L5_2(L6_2, L7_2)
end

L10_1.show_resonance = L11_1
return L10_1

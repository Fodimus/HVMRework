local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L8_1 = require
L9_1 = "utils.unit_utils"
L8_1 = L8_1(L9_1)
L9_1 = L2_1.class
L10_1 = L6_1
L9_1 = L9_1(L10_1)
L9_1.name = "new_titan_wnd"
L9_1.parent_visible = true
L9_1.show_sound = "tinkle_click_10"

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L9_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.layout = "ui/titans/new_titan_window.layout"
end

L9_1._init = L10_1

function L10_1(A0_2)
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

L9_1.show_stars = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "panel"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = math
    L9_2 = L9_2.floor
    L10_2 = L7_2.width
    L11_2 = A0_2.skill_list
    L11_2 = #L11_2
    L11_2 = L11_2 * 30
    L11_2 = L11_2 - 5
    L10_2 = L10_2 - L11_2
    L10_2 = L10_2 / 2
    L9_2 = L9_2(L10_2)
    L10_2 = L4_2 - 1
    L10_2 = L10_2 * 30
    L9_2 = L9_2 + L10_2
    L10_2 = 2
    L8_2 = L8_2(L9_2, L10_2)
    L6_2.position = L8_2
    L6_2.visible = true
    L5_2.widget = L6_2
    L8_2 = L1_1.get_skill_icon
    L9_2 = L5_2.icon
    L8_2 = L8_2(L9_2)
    L6_2.image = L8_2
    L8_2 = L3_1.animate_widget
    L9_2 = L6_2
    L8_2(L9_2)
    L9_2 = L6_2
    L8_2 = L6_2.eventMouseButtonPressed
    
    function L10_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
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
      L3_3.description = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L8_2(L9_2, L10_2)
    L8_2 = L2_1.pause
    L9_2 = 0.1
    L8_2(L9_2)
  end
end

L9_1.show_skills = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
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
  L8_2 = L0_1.titans_skins
  L8_2 = L8_2.by_id
  L10_2 = A0_2
  L9_2 = A0_2.get_active_skin
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2[L9_2]
  if not L8_2 then
    L8_2 = L0_1
    L9_2 = L8_2
    L8_2 = L8_2.find_default_skin
    L10_2 = L2_2.id
    L8_2 = L8_2(L9_2, L10_2)
  end
  L9_2 = L0_1
  L10_2 = L9_2
  L9_2 = L9_2.get_titan_skelet
  L11_2 = L2_2.id
  L12_2 = L8_2 or L12_2
  if L8_2 then
    L12_2 = L8_2.id
  end
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = L4_1.load_skeleton_animation
  L11_2 = {}
  L11_2.skelet = L9_2
  L11_2.shared = true
  L12_2 = L0_1
  L13_2 = L12_2
  L12_2 = L12_2.get_animations_info
  L14_2 = L9_2
  L12_2 = L12_2(L13_2, L14_2)
  L12_2 = L12_2.scale
  L12_2 = L12_2 / L1_2
  L11_2.scale = L12_2
  L10_2 = L10_2(L11_2)
  L11_2 = A0_2.thread
  L12_2 = L11_2
  L11_2 = L11_2.AddThread
  L13_2 = L10_2.controller
  L11_2(L12_2, L13_2)
  A0_2.skeleton = L10_2
  L11_2 = A0_2.skeleton
  L11_2 = L11_2.controller
  L12_2 = L11_2
  L11_2 = L11_2.StartAnimation
  L13_2 = "Idle"
  L14_2 = 0
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = Sandbox
  L11_2 = L11_2.ContainerShader
  L11_2 = L11_2()
  L12_2 = shaders
  L12_2 = L12_2.show_hero
  L13_2 = L12_2
  L12_2 = L12_2.Clone
  L12_2 = L12_2(L13_2)
  L11_2.Shader = L12_2
  L13_2 = L11_2
  L12_2 = L11_2.AddObject
  L14_2 = L10_2.container
  L12_2(L13_2, L14_2)
  L12_2 = Sandbox
  L12_2 = L12_2.modules
  L12_2 = L12_2.spine
  if L12_2 then
    L13_2 = L11_2
    L12_2 = L11_2.GetTransformModificator
    L12_2 = L12_2(L13_2)
    L13_2 = math
    L13_2 = L13_2.pi
    L13_2 = L13_2 * 0.5
    L12_2.Angle = L13_2
  else
    L13_2 = L11_2
    L12_2 = L11_2.GetTransformModificator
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
  L16_2 = L11_2
  L13_2(L14_2, L15_2, L16_2)
  A0_2.show_anim = L12_2
  L13_2 = A0_2.show_anim
  L14_2 = L11_2.Shader
  L15_2 = L14_2
  L14_2 = L14_2.GetColorUniform
  L16_2 = "color_slot"
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.color_slot = L14_2
  L13_2 = A0_2.show_anim
  L14_2 = L11_2.Shader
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
  L5_2.object = L3_2
end

L9_1.show_hero = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1.baseclass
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

L9_1.update = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.baseclass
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
  L4_2 = A0_2
  L3_2 = A0_2.set_hero_bg
  L3_2(L4_2)
  L3_2 = 1
  L4_2 = #L1_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = {}
    L7_2.idx = L6_2
    L8_2 = L1_2[L6_2]
    L8_2 = L8_2.skill_id
    L7_2.id = L8_2
    L8_2 = L1_2[L6_2]
    L7_2.group = L8_2
    L8_2 = L1_2[L6_2]
    L8_2 = L8_2.icon
    L7_2.icon = L8_2
    L8_2 = L0_1.skills
    L8_2 = L8_2.by_id
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L7_2.def = L8_2
    L9_2 = L7_2.id
    L10_2 = L2_2.basic_skill_id
    if L9_2 ~= L10_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.skill_list
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    end
  end
  A0_2.window_animation_completed = false
  L3_2 = L1_1.get_titan_name
  L4_2 = A0_2.hero
  L4_2 = L4_2.id
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2.NEW_TITAN
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_name"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.caption = L3_2
  L4_2 = L1_1.titan_rank_to_color
  L5_2 = A0_2.hero
  L5_2 = L5_2.rank
  L4_2 = L4_2(L5_2)
  A0_2.color = L4_2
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
  A0_2.skill_popup = L4_2
  L4_2 = 1
  L5_2 = 5
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "star_"
    L11_2 = L7_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "share"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "close"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L4_2 = 1
  L5_2 = 6
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "skill_"
    L11_2 = L7_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
  end
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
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
  
  L4_2(L5_2, L6_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.skill_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L9_1.on_close = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window_animation_completed
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L9_1.on_window_close_pressed = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L9_1.on_close_MouseButtonClick = L10_1

function L10_1(A0_2)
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

L9_1.on__Main_MouseButtonClick = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L9_1.on_share_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.hero
  L1_2 = L1_2.active_skin
  if not L1_2 then
    L1_2 = 0
  end
  return L1_2
end

L9_1.get_active_skin = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L0_1.units
  L1_2 = L1_2.by_id
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = L0_1.titans_skins
  L2_2 = L2_2.by_id
  L4_2 = A0_2
  L3_2 = A0_2.get_active_skin
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L2_2 = L0_1
    L3_2 = L2_2
    L2_2 = L2_2.find_default_skin
    L4_2 = L1_2.id
    L2_2 = L2_2(L3_2, L4_2)
  end
  if L2_2 then
    L3_2 = L2_2.bg_name
    if L3_2 then
      goto lbl_26
    end
  end
  L3_2 = L1_2.bg_name
  if not L3_2 then
    L3_2 = "gothic"
  end
  ::lbl_26::
  L4_2 = L1_1.setup_hero_back
  L5_2 = L3_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "background_obj"
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = L8_1.is_premium
  L5_2 = L1_2.id
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = "leg"
    if L4_2 then
      goto lbl_42
    end
  end
  L4_2 = L3_2
  ::lbl_42::
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero_stand"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/common/heroes_stands/hero_stand_"
  L9_2 = L4_2
  L10_2 = ".nxi"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
end

L9_1.set_hero_bg = L10_1
return L9_1

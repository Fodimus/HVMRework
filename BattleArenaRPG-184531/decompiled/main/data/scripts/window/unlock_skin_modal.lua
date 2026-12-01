local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.common"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.modal_base"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.animation"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.attribs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.message_box"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.chest.sign_coins_chests_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.commands"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "client.iap"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.vip.vip_shop_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "utils.unit_utils"
L15_1 = L15_1(L16_1)
L16_1 = L3_1.class
L17_1 = L4_1
L16_1 = L16_1(L17_1)
L16_1.name = "unlock_skin"
L16_1.parent_visible = false

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L16_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/hero_info/unlock_skin.layout"
  A0_2.hero = A1_2
  A0_2.skin_id = A2_2
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = 0.2
  L2_2 = L0_1.units
  L2_2 = L2_2.by_id
  L3_2 = A0_2.hero
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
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
  L8_2 = Sandbox
  L8_2 = L8_2.Vector2f
  L9_2 = L6_2 * 0.5
  L10_2 = L7_2 * 0.85
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.Translate = L8_2
  L8_2 = L0_1.skins
  L8_2 = L8_2.by_id
  L9_2 = A0_2.skin_id
  L8_2 = L8_2[L9_2]
  L9_2 = L8_2.skelet
  L10_2 = L0_1
  L11_2 = L10_2
  L10_2 = L10_2.get_animations_info
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L6_1.load_skeleton_animation
  L12_2 = {}
  L12_2.skelet = L9_2
  L12_2.shared = true
  L13_2 = L10_2.scale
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
  L14_2 = L12_2
  L13_2 = L12_2.AddObject
  L15_2 = L11_2.container
  L13_2(L14_2, L15_2)
  L13_2 = Sandbox
  L13_2 = L13_2.modules
  L13_2 = L13_2.spine
  if L13_2 then
    L14_2 = L12_2
    L13_2 = L12_2.GetTransformModificator
    L13_2 = L13_2(L14_2)
    L14_2 = math
    L14_2 = L14_2.pi
    L14_2 = L14_2 * 0.5
    L13_2.Angle = L14_2
  else
    L14_2 = L12_2
    L13_2 = L12_2.GetTransformModificator
    L13_2 = L13_2(L14_2)
    L14_2 = math
    L14_2 = L14_2.pi
    L14_2 = -L14_2
    L14_2 = L14_2 * 0.5
    L13_2.Angle = L14_2
  end
  L13_2 = L15_1.is_premium
  L14_2 = L2_2.id
  L13_2 = L13_2(L14_2)
  L14_2 = L8_2.bg_name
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
  L5_2.object = L3_2
end

L16_1.show_hero = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.show_anim
  if L2_2 then
    L2_2 = A0_2.show_anim
    L2_2 = L2_2.color_slot
    L3_2 = A0_2.show_anim
    L4_2 = L3_2
    L3_2 = L3_2.get_slot_color
    L5_2 = "_0000_body"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_2
    L3_2 = L3_2.Premultiply
    L3_2 = L3_2(L4_2)
    L2_2.Value = L3_2
    L2_2 = A0_2.show_anim
    L2_2 = L2_2.white_slot
    L3_2 = A0_2.show_anim
    L4_2 = L3_2
    L3_2 = L3_2.get_slot_color
    L5_2 = "_0000_body_2"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_2
    L3_2 = L3_2.Premultiply
    L3_2 = L3_2(L4_2)
    L2_2.Value = L3_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_skin_donate_timer
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L16_1.update = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2._time
  if L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - A1_2
    A0_2._time = L2_2
    L2_2 = A0_2._time
    if L2_2 <= 0 then
      A0_2._time = 1
      L2_2 = L5_1.instance
      L3_2 = L2_2
      L2_2 = L2_2.server_time
      L2_2 = L2_2(L3_2)
      L3_2 = L5_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.user
      L3_2 = L3_2.stats
      L3_2 = L3_2.tz
      L4_2 = L0_1
      L5_2 = L4_2
      L4_2 = L4_2.get_skin_donate
      L6_2 = A0_2.skin_id
      L7_2 = L2_2
      L8_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      if not L4_2 then
        L5_2 = A0_2.locked
        if not L5_2 then
          L6_2 = A0_2
          L5_2 = A0_2.close
          L5_2(L6_2)
        end
      end
    end
  end
end

L16_1.update_skin_donate_timer = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L13_1
  L2_2 = L1_2
  L1_2 = L1_2.load_all_products
  L1_2(L2_2)
  A0_2.window_animation_completed = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "close"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L2_2 = A0_2
  L1_2 = A0_2.animation_started
  L1_2(L2_2)
  L1_2 = L5_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.tz
  L3_2 = L0_1
  L4_2 = L3_2
  L3_2 = L3_2.get_skin_donate
  L5_2 = A0_2.skin_id
  L6_2 = L1_2
  L7_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 then
    L4_2 = L3_2.end_sale_at
    if L4_2 then
      A0_2._time = 0
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.setup_ui
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_buttons
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_currency
  L4_2(L5_2)
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = L3_1.pause
    L1_3 = 0.5
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_hero
    L0_3(L1_3)
    L0_3 = L3_1.pause
    L1_3 = 0.5
    L0_3(L1_3)
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "close"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.visible = true
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.animation_completed
    L0_3(L1_3)
    A0_2.window_animation_completed = true
  end
  
  L4_2(L5_2, L6_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = L0_1.skins
  L1_2 = L1_2.by_id
  L2_2 = A0_2.skin_id
  L1_2 = L1_2[L2_2]
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.get_hero_name
  L4_2 = L1_2.hero_id
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = L2_1.skin_type_to_color
  L3_2 = L1_2.type
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "skin_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L5_2 = L2_1.get_skin_name
  L6_2 = A0_2.skin_id
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 .. L5_2
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "type"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L5_2 = TRSTR
  L6_2 = "hero_skin."
  L7_2 = L8_1.skin_types
  L7_2 = L7_2._tostring
  L8_2 = L1_2.type
  L7_2 = L7_2[L8_2]
  L8_2 = "_skin"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2 .. L5_2
  L3_2.caption = L4_2
  L3_2 = 0
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_desc_attribs"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L7_1.attrib_names
  L6_2 = L1_2.skin_template_def
  L6_2 = L6_2.levels
  L6_2 = #L6_2
  L7_2 = L1_2.skin_template_def
  L7_2 = L7_2.levels
  L7_2 = L7_2[L6_2]
  L8_2 = ipairs
  L9_2 = L5_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2
    L14_2 = "_INC"
    L13_2 = L13_2 .. L14_2
    L13_2 = L7_2[L13_2]
    if not L13_2 then
      L13_2 = 0
    end
    if 0 < L13_2 then
      L15_2 = L4_2
      L14_2 = L4_2.createWidget
      L16_2 = "TextBox"
      L17_2 = "nx_label_h3"
      L18_2 = MyGUI
      L18_2 = L18_2.IntCoord
      L19_2 = 0
      L20_2 = L3_2
      L21_2 = 240
      L22_2 = 15
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L19_2 = MyGUI
      L19_2 = L19_2.Align
      L19_2 = L19_2.parse
      L20_2 = "Left Top"
      L19_2 = L19_2(L20_2)
      L20_2 = ""
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L15_2 = MyGUI
      L15_2 = L15_2.Align
      L15_2 = L15_2.parse
      L16_2 = "Center VCenter"
      L15_2 = L15_2(L16_2)
      L14_2.textAlign = L15_2
      L15_2 = L3_1.format
      L16_2 = {}
      L17_2 = TRSTR
      L17_2 = L17_2["hero_skin.attrib_up_to"]
      L18_2 = TRSTR
      L19_2 = "ATTR_"
      L20_2 = L12_2
      L19_2 = L19_2 .. L20_2
      L18_2 = L18_2[L19_2]
      L16_2.attrib_name = L18_2
      L16_2.color = "#ffea70"
      L16_2.value = L13_2
      L16_2.max_value = ""
      L16_2[1] = L17_2
      L15_2 = L15_2(L16_2)
      L14_2.caption = L15_2
      L3_2 = L3_2 + 15
    end
  end
  L8_2 = L4_2.size
  L9_2 = L3_2 + 15
  L8_2.height = L9_2
  L4_2.size = L8_2
  L9_2 = L1_2.bg_name
  if L9_2 then
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "background_obj"
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L9_2 = L2_1.setup_hero_back
      L10_2 = L1_2.bg_name
      L11_2 = A0_2.root
      L12_2 = L11_2
      L11_2 = L11_2.findWidget
      L13_2 = "background_obj"
      L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L11_2(L12_2, L13_2)
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    end
  end
end

L16_1.setup_ui = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L0_1.skins
  L1_2 = L1_2.by_id
  L2_2 = A0_2.skin_id
  L1_2 = L1_2[L2_2]
  L2_2 = L2_1.skin_type_to_color
  L3_2 = L1_2.type
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "unlock_card"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "inapp_unlock_card"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.set_card_image
  L7_2 = L3_2
  L8_2 = L1_2
  L9_2 = L2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = A0_2
  L5_2 = A0_2.set_card_image
  L7_2 = L4_2
  L8_2 = L1_2
  L9_2 = L2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = A0_2
  L5_2 = A0_2.set_unlock_card
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.set_inapp_card
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L16_1.setup_buttons = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "unlock_card"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "inapp_unlock_card"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L16_1.animation_started = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "unlock_card"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "inapp_unlock_card"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
end

L16_1.animation_completed = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  L4_2 = L0_1
  L5_2 = L4_2
  L4_2 = L4_2.get_skin_donate
  L6_2 = A0_2.skin_id
  L7_2 = L2_2
  L8_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if L4_2 then
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "upgrade"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L0_1.donate
    L6_2 = L6_2.by_id
    L7_2 = L4_2.donate_id
    L6_2 = L6_2[L7_2]
    L7_2 = L13_1
    L8_2 = L7_2
    L7_2 = L7_2.get_localized_price
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.caption = L7_2
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "vip_points"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L3_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["vip_shop.base_gems_format"]
    L11_2 = L6_2.vip_points
    if not L11_2 then
      L11_2 = L6_2.gems
    end
    L9_2.points = L11_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L7_2.caption = L8_2
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "bonus"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = "+"
    L9_2 = L1_1.int_to_string
    L10_2 = L4_2.bonus
    L9_2 = L9_2(L10_2)
    L10_2 = TRSTR
    L11_2 = "icon_"
    L12_2 = L8_1.currency
    L12_2 = L12_2._tostring
    L13_2 = L4_2.currency
    L12_2 = L12_2[L13_2]
    L11_2 = L11_2 .. L12_2
    L10_2 = L10_2[L11_2]
    L8_2 = L8_2 .. L9_2 .. L10_2
    L7_2.caption = L8_2
    L7_2 = L9_1.setup_button_click
    L8_2 = L5_2
    
    function L9_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.inapp_click
      L2_3 = L6_2
      L0_3(L1_3, L2_3)
    end
    
    L7_2(L8_2, L9_2)
  end
end

L16_1.set_inapp_card = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  A0_2.locked = true
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = {}
    L1_3 = A1_2.id
    L0_3.donate_id = L1_3
    L1_3 = A0_2.skin_id
    L0_3.skin_id = L1_3
    L1_3 = L5_1.instance
    L2_3 = L1_3
    L1_3 = L1_3.exec_sync_command
    L3_3 = L12_1.skin_product_set
    L4_3 = L0_3
    L3_3, L4_3, L5_3, L6_3, L7_3 = L3_3(L4_3)
    L1_3, L2_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
    if L1_3 and L2_3 then
      L3_3 = L14_1.purchas_item_select
      L4_3 = A1_2
      L5_3 = A0_2
      L6_3 = nil
      L7_3 = true
      L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
      if L3_3 then
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.update_currency
        L3_3(L4_3)
        L3_3 = L5_1.instance
        L4_3 = L3_3
        L3_3 = L3_3.force_checker
        L5_3 = "unlock_skin"
        L3_3(L4_3, L5_3)
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.close
        L3_3(L4_3)
      else
        A0_2.locked = false
      end
    else
      A0_2.locked = false
    end
  end
  
  L2_2(L3_2, L4_2)
end

L16_1.inapp_click = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L0_1.skin_unlocks
  L2_2 = L2_2.by_id
  L3_2 = A0_2.skin_id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L4_2 = A1_2
    L3_2 = A1_2.findWidget
    L5_2 = "upgrade"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L5_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.user
    L6_2 = L4_2
    L5_2 = L4_2.get_resource
    L7_2 = L2_2.currency
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L2_2.price
    L5_2 = L5_2 >= L6_2
    L7_2 = L3_2
    L6_2 = L3_2.changeWidgetSkin
    if L5_2 then
      L8_2 = "nx_common_green_button"
      if L8_2 then
        goto lbl_28
      end
    end
    L8_2 = "nx_common_gray_button"
    ::lbl_28::
    L6_2(L7_2, L8_2)
    L6_2 = TRSTR
    L7_2 = "icon_"
    L8_2 = L8_1.currency
    L8_2 = L8_2._tostring
    L9_2 = L2_2.currency
    L8_2 = L8_2[L9_2]
    L7_2 = L7_2 .. L8_2
    L6_2 = L6_2[L7_2]
    L7_2 = L1_1.int_to_string
    L8_2 = L2_2.price
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L3_2.caption = L6_2
    L6_2 = L9_1.setup_button_click
    L7_2 = L3_2
    
    function L8_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.unlock_click
      L2_3 = L2_2
      L0_3(L1_3, L2_3)
    end
    
    L6_2(L7_2, L8_2)
  end
end

L16_1.set_unlock_card = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.locked
  if L2_2 then
    return
  end
  A0_2.locked = true
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L4_2 = L2_2
  L3_2 = L2_2.get_resource
  L5_2 = A1_2.currency
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.price
  L3_2 = L3_2 >= L4_2
  if L3_2 then
    L4_2 = A0_2.thread
    L5_2 = L4_2
    L4_2 = L4_2.AddThread
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
      L0_3 = {}
      L1_3 = A0_2.hero
      L1_3 = L1_3.id
      L0_3.hero_id = L1_3
      L1_3 = A0_2.skin_id
      L0_3.skin_id = L1_3
      L1_3 = L12_1.skin_unlock
      L2_3 = L0_3
      L1_3 = L1_3(L2_3)
      L2_3 = L5_1.instance
      L3_3 = L2_3
      L2_3 = L2_3.execute
      L4_3 = L1_3
      L2_3 = L2_3(L3_3, L4_3)
      if L2_3 then
        L2_3 = L1_3.spent_resources
        if L2_3 then
          L2_3 = pairs
          L3_3 = L1_3.spent_resources
          L2_3, L3_3, L4_3 = L2_3(L3_3)
          for L5_3, L6_3 in L2_3, L3_3, L4_3 do
            L7_3 = application
            L7_3 = L7_3.stat
            L8_3 = L7_3
            L7_3 = L7_3.send_event
            L9_3 = "spent"
            L10_3 = {}
            L11_3 = "skins"
            L10_3.k1 = "unlock"
            L10_3.type = "items"
            L10_3.sub_type = "sign"
            L10_3.item = L5_3
            L10_3.count = L6_3
            L12_3 = L2_2
            L13_3 = L12_3
            L12_3 = L12_3.get_resource
            L14_3 = A1_2.currency
            L12_3 = L12_3(L13_3, L14_3)
            L10_3.value = L12_3
            L10_3[1] = L11_3
            L7_3(L8_3, L9_3, L10_3)
          end
        end
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.update_currency
        L2_3(L3_3)
        L2_3 = L5_1.instance
        L3_3 = L2_3
        L2_3 = L2_3.force_checker
        L4_3 = "unlock_skin"
        L2_3(L3_3, L4_3)
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.close
        L2_3(L3_3)
      else
        A0_2.locked = false
      end
    end
    
    L4_2(L5_2, L6_2)
  else
    A0_2.locked = false
    L4_2 = L10_1.show
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["hero_skin.insufficient_sign"]
    L5_2.text = L6_2
    L6_2 = {}
    
    function L7_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2.thread
      L1_3 = L0_3
      L0_3 = L0_3.AddThread
      
      function L2_3()
        local L0_4, L1_4, L2_4
        L0_4 = L11_1
        L1_4 = "skin_coins"
        L0_4 = L0_4(L1_4)
        L2_4 = L0_4
        L1_4 = L0_4.show
        L1_4(L2_4)
        L2_4 = L0_4
        L1_4 = L0_4.wait_close
        L1_4(L2_4)
        L1_4 = A0_2
        L2_4 = L1_4
        L1_4 = L1_4.update_currency
        L1_4(L2_4)
      end
      
      L0_3(L1_3, L2_3)
    end
    
    L6_2.on = L7_2
    L5_2.ok = L6_2
    L6_2 = {}
    L6_2.red = true
    L5_2.cancel = L6_2
    L4_2(L5_2)
  end
end

L16_1.unlock_click = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = ""
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = ipairs
  L4_2 = L8_1.skin_currency
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L2_2
    L8_2 = L2_2.get_resource
    L10_2 = L8_1.currency
    L10_2 = L10_2[L7_2]
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L1_2
    L10_2 = "      "
    L11_2 = L1_1.int_to_string
    L12_2 = L8_2
    L11_2 = L11_2(L12_2)
    L12_2 = TRSTR
    L13_2 = "icon_"
    L14_2 = L7_2
    L13_2 = L13_2 .. L14_2
    L12_2 = L12_2[L13_2]
    L1_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "currency"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = L1_2
end

L16_1.update_currency = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A1_2
  L4_2 = A1_2.findSkinWidget
  L6_2 = "hero_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.get_avatar_icon
  L6_2 = A2_2.icon
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = {}
    L7_2 = math
    L7_2 = L7_2.abs
    L8_2 = math
    L8_2 = L8_2.min
    L9_2 = 0
    L10_2 = L5_2.TextureH
    L11_2 = L5_2.TextureW
    L10_2 = L10_2 - L11_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2, L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L8_2 = math
    L8_2 = L8_2.max
    L9_2 = 0
    L10_2 = L5_2.TextureH
    L11_2 = L5_2.TextureW
    L10_2 = L10_2 - L11_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2, L10_2)
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L6_2[3] = L9_2
    L6_2[4] = L10_2
    L6_2[5] = L11_2
    L6_2[6] = L12_2
    L6_2[7] = L13_2
    L8_2 = L5_2
    L7_2 = L5_2.SetTextureRect
    L9_2 = L5_2.TextureX
    L10_2 = L6_2[1]
    L10_2 = L10_2 / 2
    L9_2 = L9_2 + L10_2
    L10_2 = L5_2.TextureY
    L11_2 = L6_2[2]
    L11_2 = L11_2 / 2
    L10_2 = L10_2 + L11_2
    L11_2 = L5_2.TextureW
    L12_2 = L6_2[1]
    L11_2 = L11_2 - L12_2
    L12_2 = L5_2.TextureH
    L13_2 = L6_2[2]
    L12_2 = L12_2 - L13_2
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  end
  L4_2.image = L5_2
  L7_2 = L4_2
  L6_2 = L4_2.findSkinWidget
  L8_2 = "hero_frame"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2.colour = A3_2
  end
end

L16_1.set_card_image = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L16_1.on_close = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window_animation_completed
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L16_1.on_window_close_pressed = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L16_1.on_close_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.resize_hero_back
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "background_obj"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2(L2_2, L3_2, L4_2)
end

L16_1.on_screen_resize = L17_1
return L16_1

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
L4_1 = "ui.modal_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.attribs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.unit_utils"
L8_1 = L8_1(L9_1)
L9_1 = L2_1.class
L10_1 = L3_1
L9_1 = L9_1(L10_1)
L9_1.name = "new_skin"
L9_1.parent_visible = false

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = L9_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.layout = "ui/hero_info/new_skin.layout"
  A0_2.skin_id = A1_2
  if A2_2 then
    L4_2 = A2_2.preview
    A0_2.preview = L4_2
    L4_2 = A2_2.status
    A0_2.status_text = L4_2
    L4_2 = A2_2.header
    A0_2.header = L4_2
  end
  A0_2._action = A3_2
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_scene"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "anim_scene_w"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.type
  L5_2 = L6_1.skin_types
  L5_2 = L5_2.epic
  if L4_2 == L5_2 then
    L4_2 = "purple_glow.nxa"
    if L4_2 then
      goto lbl_18
    end
  end
  L4_2 = "green_glow.nxa"
  ::lbl_18::
  L5_2 = A1_2.skelet
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "tap_hero"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.eventMouseButtonClick
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_hero_click
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerBlend
  L6_2 = L6_2()
  L8_2 = L6_2
  L7_2 = L6_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L8_2 = L1_1.get_skelet_fly_tr
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  L9_2 = L2_2.height
  L9_2 = L8_2 * L9_2
  L10_2 = Sandbox
  L10_2 = L10_2.Vector2f
  L11_2 = L2_2.width
  L11_2 = L11_2 * 0.5
  L12_2 = L2_2.height
  L12_2 = L12_2 * 0.85
  L12_2 = L12_2 + L9_2
  L10_2 = L10_2(L11_2, L12_2)
  L7_2.Translate = L10_2
  L10_2 = L4_1.load_skeleton_animation
  L11_2 = {}
  L11_2.skelet = L5_2
  L11_2.shared = true
  L12_2 = A0_2.scale_hero
  if not L12_2 then
    L12_2 = L0_1
    L13_2 = L12_2
    L12_2 = L12_2.get_animations_info
    L14_2 = L5_2
    L12_2 = L12_2(L13_2, L14_2)
    L12_2 = L12_2.scale
    L12_2 = L12_2 * 1.2
  end
  L11_2.scale = L12_2
  L10_2 = L10_2(L11_2)
  L11_2 = A0_2.thread
  L12_2 = L11_2
  L11_2 = L11_2.AddThread
  L13_2 = L10_2.controller
  L11_2(L12_2, L13_2)
  L11_2 = Sandbox
  L11_2 = L11_2.Container
  L11_2 = L11_2()
  L13_2 = L11_2
  L12_2 = L11_2.GetTransformModificator
  L12_2 = L12_2(L13_2)
  L13_2 = Sandbox
  L13_2 = L13_2.Vector2f
  L14_2 = L2_2.width
  L14_2 = L14_2 * 0.5
  L15_2 = L2_2.height
  L15_2 = L15_2 * 0.5
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.Translate = L13_2
  L13_2 = L4_1.load_skeleton_animation
  L14_2 = {}
  L14_2.scale = 0.2
  L15_2 = "/images/animations/"
  L16_2 = L4_2
  L15_2 = L15_2 .. L16_2
  L14_2.skelet = L15_2
  L13_2 = L13_2(L14_2)
  L14_2 = A0_2.thread
  L15_2 = L14_2
  L14_2 = L14_2.AddThread
  L16_2 = L13_2.controller
  L14_2(L15_2, L16_2)
  L14_2 = L10_2.controller
  L15_2 = L14_2
  L14_2 = L14_2.StartAnimation
  L16_2 = "Idle"
  L17_2 = 0
  L14_2(L15_2, L16_2, L17_2)
  L14_2 = L13_2.controller
  L15_2 = L14_2
  L14_2 = L14_2.StartAnimation
  L16_2 = "Start"
  L17_2 = 0
  L14_2(L15_2, L16_2, L17_2)
  A0_2.animation = L10_2
  L14_2 = L8_1.is_premium
  L15_2 = A1_2.hero_id
  L14_2 = L14_2(L15_2)
  L15_2 = A1_2.bg_name
  if L14_2 then
    L16_2 = application
    L16_2 = L16_2.resources
    L17_2 = L16_2
    L16_2 = L16_2.GetDelayedImage
    L18_2 = "gamedata/art/common/heroes_stands/hero_stand_leg.nxi"
    L16_2 = L16_2(L17_2, L18_2)
  end
  L16_2 = L15_2 or L16_2
  if not L16_2 and L15_2 then
    L16_2 = application
    L16_2 = L16_2.resources
    L17_2 = L16_2
    L16_2 = L16_2.GetDelayedImage
    L18_2 = "gamedata/art/common/heroes_stands/hero_stand_"
    L19_2 = L15_2
    L20_2 = ".nxi"
    L18_2 = L18_2 .. L19_2 .. L20_2
    L16_2 = L16_2(L17_2, L18_2)
  end
  L17_2 = A0_2.root
  L18_2 = L17_2
  L17_2 = L17_2.findWidget
  L19_2 = "hero_stand"
  L17_2 = L17_2(L18_2, L19_2)
  if L16_2 and L17_2 then
    L17_2.image = L16_2
  end
  L3_2.object = L11_2
  L19_2 = L11_2
  L18_2 = L11_2.AddObject
  L20_2 = L13_2.container
  L18_2(L19_2, L20_2)
  L2_2.object = L6_2
  L19_2 = L6_2
  L18_2 = L6_2.AddObject
  L20_2 = L10_2.container
  L18_2(L19_2, L20_2)
end

L9_1.show_hero = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.animation
  if L2_2 then
    L2_2 = A0_2.animation
    L3_2 = L0_1.units
    L3_2 = L3_2.by_id
    L4_2 = A1_2.hero_id
    L3_2 = L3_2[L4_2]
    if L2_2 and L3_2 then
      L4_2 = L3_2.tap_preview_anim
      if L4_2 == "" then
        L4_2 = "Cheer"
        if L4_2 then
          goto lbl_20
        end
      end
      L4_2 = L3_2.tap_preview_anim
      ::lbl_20::
      L5_2 = L2_2.controller
      L6_2 = L5_2
      L5_2 = L5_2.StartAnimation
      L7_2 = L4_2
      L8_2 = 1
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = L2_2.controller
      L6_2 = L5_2
      L5_2 = L5_2.AddAnimation
      L7_2 = "Idle"
      L8_2 = 0
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

L9_1.on_hero_click = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.window_animation_completed = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "close"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = TRSTR
  L1_2 = L1_2["hero_skin.unlocked_header"]
  L2_2 = A0_2.preview
  if L2_2 then
    L2_2 = A0_2._action
    if L2_2 then
      L2_2 = L1_1.get_locale_or_default_by_key
      L3_2 = "hero_skin."
      L4_2 = A0_2._action
      L5_2 = "_reward_header"
      L3_2 = L3_2 .. L4_2 .. L5_2
      L4_2 = "default_preview_reward_header"
      L2_2 = L2_2(L3_2, L4_2)
      L1_2 = L2_2
    else
      L2_2 = TRSTR
      L1_2 = L2_2["hero_skin.bp_reward_header"]
    end
  end
  L2_2 = A0_2.header
  if L2_2 then
    L1_2 = A0_2.header
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.caption = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_skin
  L2_2(L3_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L0_1.skins
  L1_2 = L1_2.by_id
  L2_2 = A0_2.skin_id
  L1_2 = L1_2[L2_2]
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.get_hero_name
  L4_2 = L1_2.hero_id
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = L1_1.skin_type_to_color
  L3_2 = L1_2.type
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "skin_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L5_2 = L1_1.get_skin_name
  L6_2 = A0_2.skin_id
  L5_2 = L5_2(L6_2)
  L6_2 = " - "
  L7_2 = L2_2
  L8_2 = TRSTR
  L9_2 = "hero_skin."
  L10_2 = L6_1.skin_types
  L10_2 = L10_2._tostring
  L11_2 = L1_2.type
  L10_2 = L10_2[L11_2]
  L11_2 = "_skin"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
  L3_2.caption = L4_2
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L9_1.fill_text_info = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_text_info
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = L1_2.bg_name
  if L3_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "background_obj"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = L1_1.setup_hero_back
      L4_2 = L1_2.bg_name
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "background_obj"
      L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L5_2(L6_2, L7_2)
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    end
  end
  L3_2 = 0
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_desc_attribs"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L6_2 = L4_2
  L5_2 = L4_2.destroyAllChilds
  L5_2(L6_2)
  L5_2 = L5_1.attrib_names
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
      L17_2 = "nx_label_h3_ol"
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
      L16_2 = L14_2
      L15_2 = L14_2.setProperty
      L17_2 = "TextOutlineColour"
      L18_2 = "#000000"
      L15_2(L16_2, L17_2, L18_2)
      L15_2 = L2_1.format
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
  L8_2.height = L3_2
  L4_2.size = L8_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "green_btn"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = false
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = L9_2.position
  L11_2 = L11_2.left
  L12_2 = L4_2.position
  L12_2 = L12_2.top
  L13_2 = L4_2.size
  L13_2 = L13_2.height
  L12_2 = L12_2 + L13_2
  L12_2 = L12_2 + 10
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.position = L10_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "status"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2.status_text
  if L11_2 then
    L10_2.visible = true
    L11_2 = A0_2.status_text
    L10_2.caption = L11_2
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = L10_2.position
    L12_2 = L12_2.left
    L13_2 = L9_2.position
    L13_2 = L13_2.top
    L14_2 = L9_2.size
    L14_2 = L14_2.height
    L13_2 = L13_2 + L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.position = L11_2
  else
    L10_2.visible = false
  end
  L11_2 = L7_1.setup_button_click
  L12_2 = L9_2
  
  function L13_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_window_close_pressed
    L0_3(L1_3)
  end
  
  L11_2(L12_2, L13_2)
  L11_2 = A0_2.thread
  L12_2 = L11_2
  L11_2 = L11_2.AddThread
  
  function L13_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_hero
    L2_3 = L1_2
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_hero_click
    L2_3 = L1_2
    L0_3(L1_3, L2_3)
    L0_3 = L2_1.pause
    L1_3 = 0.6
    L0_3(L1_3)
    L4_2.visible = true
    L0_3 = L2_1.pause
    L1_3 = 0.5
    L0_3(L1_3)
    L9_2.visible = true
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "close"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.visible = true
    A0_2.window_animation_completed = true
  end
  
  L11_2(L12_2, L13_2)
end

L9_1.setup_skin = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L9_1.on_close = L10_1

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
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1.baseclass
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

L9_1.on_screen_resize = L10_1
return L9_1

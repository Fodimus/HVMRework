local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "he_rules"

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/hero_event/rules_window.layout"
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L5_1.instance
  L2_2 = L1_2.hero_event
  L3_2 = L2_2
  L2_2 = L2_2.get_action_info
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2._reskin = "common"
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.current_season
    L3_2 = L3_2.reskin
    A0_2._reskin = L3_2
    L3_2 = L2_2.current_season
    L3_2 = L3_2.hero_id
    A0_2._hero_id = L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.fill_data
  L3_2(L4_2)
end

L7_1.on_show = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.width
  L3_2 = 0
  L4_2 = L2_2 - 12
  L5_2 = 6
  L6_2 = 4
  L7_2 = L2_1.get_legend_hero_color
  L7_2 = L7_2()
  L8_2 = L7_1.create_text_widget
  L9_2 = L1_2
  L10_2 = L3_2
  L11_2 = L5_2
  L12_2 = L4_2
  L13_2 = "nx_label_h2"
  L14_2 = L7_2
  L15_2 = TRSTR
  L15_2 = L15_2["he_rules.general.title"]
  L14_2 = L14_2 .. L15_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = L8_2.height
  L9_2 = L5_2 + L9_2
  L5_2 = L9_2 + L6_2
  L9_2 = L7_1.create_text_widget
  L10_2 = L1_2
  L11_2 = L3_2
  L12_2 = L5_2
  L13_2 = L4_2
  L14_2 = "nx_label_h4_ol"
  L15_2 = TRSTR
  L15_2 = L15_2["he_rules.general.text"]
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L10_2 = L9_2.height
  L10_2 = L5_2 + L10_2
  L5_2 = L10_2 + L6_2
  L10_2 = A0_2._hero_id
  if L10_2 then
    L11_2 = A0_2
    L10_2 = A0_2.load_hero_animation
    L12_2 = L1_2
    L13_2 = L5_2
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L5_2 + L6_2
    L5_2 = L10_2 + 104
  end
  L10_2 = L7_1.create_text_widget
  L11_2 = L1_2
  L12_2 = L3_2
  L13_2 = L5_2
  L14_2 = L4_2
  L15_2 = "nx_label_h2"
  L16_2 = L7_2
  L17_2 = TRSTR
  L17_2 = L17_2["he_rules.gameplay.title"]
  L16_2 = L16_2 .. L17_2
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L8_2 = L10_2
  L10_2 = L8_2.height
  L10_2 = L5_2 + L10_2
  L5_2 = L10_2 + L6_2
  L10_2 = L7_1.create_text_widget
  L11_2 = L1_2
  L12_2 = L3_2
  L13_2 = L5_2
  L14_2 = L4_2
  L15_2 = "nx_label_h4_ol"
  L16_2 = TRSTR
  L16_2 = L16_2["he_rules.gameplay.text"]
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L9_2 = L10_2
  L10_2 = L9_2.height
  L10_2 = L5_2 + L10_2
  L5_2 = L10_2 + L6_2
  L10_2 = L7_1.create_text_widget
  L11_2 = L1_2
  L12_2 = L3_2
  L13_2 = L5_2
  L14_2 = L4_2
  L15_2 = "nx_label_h2"
  L16_2 = TRSTR
  L16_2 = L16_2["he_rules.opponents.title"]
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L8_2 = L10_2
  L10_2 = L8_2.height
  L10_2 = L5_2 + L10_2
  L5_2 = L10_2 + L6_2
  L10_2 = {}
  L11_2 = "common"
  L12_2 = "recover"
  L13_2 = "fortune"
  L14_2 = "hire"
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L10_2[4] = L14_2
  L11_2 = ipairs
  L12_2 = L10_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L17_2 = A0_2
    L16_2 = A0_2.load_point
    L18_2 = L1_2
    L19_2 = L5_2
    L20_2 = L15_2
    L16_2(L17_2, L18_2, L19_2, L20_2)
    L16_2 = L5_2 + 50
    L5_2 = L16_2 + L6_2
  end
  L11_2 = L7_1.create_text_widget
  L12_2 = L1_2
  L13_2 = L3_2
  L14_2 = L5_2
  L15_2 = L4_2
  L16_2 = "nx_label_h4_ol"
  L17_2 = TRSTR
  L17_2 = L17_2["he_rules.opponents.text"]
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L9_2 = L11_2
  L11_2 = L9_2.height
  L11_2 = L5_2 + L11_2
  L11_2 = L11_2 + L6_2
  L5_2 = L11_2 + 35
  L12_2 = A0_2
  L11_2 = A0_2.load_point
  L13_2 = L1_2
  L14_2 = L5_2
  L15_2 = "main_boss"
  L16_2 = true
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  L11_2 = L5_2 + 50
  L5_2 = L11_2 + L6_2
  L5_2 = L5_2 + 6
  L11_2 = MyGUI
  L11_2 = L11_2.IntSize
  L12_2 = L1_2.canvasSize
  L12_2 = L12_2.width
  L13_2 = L5_2
  L11_2 = L11_2(L12_2, L13_2)
  L1_2.canvasSize = L11_2
end

L7_1.fill_data = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L7_2 = A0_2
  L6_2 = A0_2.createWidget
  L8_2 = "TextWidget"
  L9_2 = A4_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntCoord
  L11_2 = A1_2 + 6
  L12_2 = A2_2
  L13_2 = A3_2 - 12
  L14_2 = 10
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = MyGUI
  L11_2 = L11_2.Align
  L11_2 = L11_2()
  L12_2 = ""
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L8_2 = L6_2
  L7_2 = L6_2.setProperty
  L9_2 = "WordWrap"
  L10_2 = "true"
  L7_2(L8_2, L9_2, L10_2)
  L6_2.caption = A5_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L6_2.width
  L9_2 = L6_2.textSize
  L9_2 = L9_2.height
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.size = L7_2
  return L6_2
end

L7_1.create_text_widget = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  A2_2 = A2_2 + 4
  L3_2 = L7_1.create_text_widget
  L4_2 = A1_2
  L5_2 = 0
  L6_2 = A2_2
  L7_2 = A1_2.width
  L8_2 = "nx_label_h2"
  L9_2 = ""
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = TRSTR
  L4_2 = L4_2["he_rules.hero.title"]
  L5_2 = L2_1.get_unit_name
  L6_2 = A0_2._hero_id
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 .. L5_2
  L3_2.caption = L4_2
  L4_2 = L3_2.height
  L4_2 = A2_2 + L4_2
  A2_2 = L4_2 + 4
  L4_2 = L6_1.units
  L4_2 = L4_2.by_id
  L5_2 = A0_2._hero_id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.skelet
  L5_2 = L2_1.get_skelet_fly_tr
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "scene"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = MyGUI
  L7_2 = L7_2.IntPoint
  L8_2 = L6_2.left
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.position = L7_2
  L7_2 = L3_1.create_delayed_container
  L8_2 = {}
  L9_2 = {}
  L10_2 = 0
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.pos = L9_2
  L7_2 = L7_2(L8_2)
  L9_2 = L7_2
  L8_2 = L7_2.GetTransformModificator
  L8_2 = L8_2(L9_2)
  L9_2 = Sandbox
  L9_2 = L9_2.Vector2f
  L10_2 = L6_2.width
  L10_2 = L10_2 * 0.5
  L11_2 = L6_2.height
  L11_2 = L11_2 * 0.5
  L11_2 = L11_2 + L5_2
  L11_2 = L11_2 - 20
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.Translate = L9_2
  L9_2 = L4_1.load_skeleton_animation
  L10_2 = {}
  L11_2 = L6_1
  L12_2 = L11_2
  L11_2 = L11_2.get_animations_info
  L13_2 = L4_2
  L11_2 = L11_2(L12_2, L13_2)
  L11_2 = L11_2.scale
  L11_2 = L11_2 * 0.8
  L10_2.scale = L11_2
  L10_2.skelet = L4_2
  L10_2.shared = true
  L9_2 = L9_2(L10_2)
  L6_2.object = L7_2
  L11_2 = L7_2
  L10_2 = L7_2.AddObject
  L12_2 = L9_2.container
  L10_2(L11_2, L12_2)
  L10_2 = L9_2.controller
  L11_2 = L10_2
  L10_2 = L10_2.StartAnimation
  L12_2 = "Idle"
  L13_2 = 0
  L10_2(L11_2, L12_2, L13_2)
end

L7_1.load_hero_animation = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L5_2 = A0_2._reskin
  if L5_2 == "winter" then
    L5_2 = "winter/"
    if L5_2 then
      goto lbl_8
    end
  end
  L5_2 = "common/"
  ::lbl_8::
  L6_2 = A3_2
  if A3_2 == "common" then
    L6_2 = "common_1"
  end
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "scene_"
  L10_2 = A3_2
  L9_2 = L9_2 .. L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = MyGUI
  L8_2 = L8_2.IntPoint
  L9_2 = L7_2.left
  L10_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.position = L8_2
  L8_2 = L3_1.create_delayed_container
  L9_2 = {}
  L10_2 = {}
  L11_2 = 0
  L12_2 = 0
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.pos = L10_2
  L8_2 = L8_2(L9_2)
  L10_2 = L8_2
  L9_2 = L8_2.GetTransformModificator
  L9_2 = L9_2(L10_2)
  L10_2 = Sandbox
  L10_2 = L10_2.Vector2f
  L11_2 = L7_2.width
  L11_2 = L11_2 * 0.5
  L12_2 = 0
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.Translate = L10_2
  L10_2 = L4_1.load_skeleton_animation
  L11_2 = {}
  L11_2.scale = 0.38
  L12_2 = "/images/scenes/hero_event/map/"
  L13_2 = L5_2
  L14_2 = L6_2
  L15_2 = ".nxa"
  L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
  L11_2.skelet = L12_2
  L11_2.shared = true
  L10_2 = L10_2(L11_2)
  L7_2.object = L8_2
  L12_2 = L8_2
  L11_2 = L8_2.AddObject
  L13_2 = L10_2.container
  L11_2(L12_2, L13_2)
  L11_2 = L10_2.controller
  L12_2 = L11_2
  L11_2 = L11_2.StartAnimation
  L13_2 = "idle"
  L14_2 = 0
  L11_2(L12_2, L13_2, L14_2)
  if not A4_2 then
    L11_2 = L7_1.create_text_widget
    L12_2 = A1_2
    L13_2 = 50
    L14_2 = A2_2 + 20
    L15_2 = A1_2.width
    L15_2 = L15_2 - 60
    L16_2 = "nx_label_h4_ol"
    L17_2 = TRSTR
    L18_2 = "he_rules."
    L19_2 = A3_2
    L20_2 = ".text"
    L18_2 = L18_2 .. L19_2 .. L20_2
    L17_2 = L17_2[L18_2]
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  end
end

L7_1.load_point = L8_1
return L7_1

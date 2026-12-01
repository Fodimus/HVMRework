local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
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
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.unit_utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "depths_chaos_rules"
L9_1.parent_visible = true

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/actions/depths_chaos/rules_window.layout"
  L2_2 = A1_2 or L2_2
  if not A1_2 or A1_2 == "" or not A1_2 then
    L2_2 = "common"
  end
  A0_2.reskin = L2_2
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2)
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
  L8_2 = L9_1.create_text_widget
  L9_2 = L1_2
  L10_2 = L3_2
  L11_2 = L5_2
  L12_2 = L4_2
  L13_2 = "nx_label_h2"
  L14_2 = L7_2
  L15_2 = TRSTR
  L15_2 = L15_2["depths_chaos.general.title"]
  L14_2 = L14_2 .. L15_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = L8_2.height
  L9_2 = L5_2 + L9_2
  L5_2 = L9_2 + L6_2
  L9_2 = L9_1.create_text_widget
  L10_2 = L1_2
  L11_2 = L3_2
  L12_2 = L5_2
  L13_2 = L4_2
  L14_2 = "nx_label_h4_ol"
  L15_2 = TRSTR
  L15_2 = L15_2["depths_chaos.general.text"]
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L10_2 = L9_2.height
  L10_2 = L5_2 + L10_2
  L5_2 = L10_2 + L6_2
  L10_2 = L9_1.create_text_widget
  L11_2 = L1_2
  L12_2 = L3_2
  L13_2 = L5_2
  L14_2 = L4_2
  L15_2 = "nx_label_h2"
  L16_2 = L7_2
  L17_2 = TRSTR
  L17_2 = L17_2["depths_chaos.gameplay.title"]
  L16_2 = L16_2 .. L17_2
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L8_2 = L10_2
  L10_2 = L8_2.height
  L10_2 = L5_2 + L10_2
  L5_2 = L10_2 + L6_2
  L10_2 = L9_1.create_text_widget
  L11_2 = L1_2
  L12_2 = L3_2
  L13_2 = L5_2
  L14_2 = L4_2
  L15_2 = "nx_label_h4_ol"
  L16_2 = TRSTR
  L16_2 = L16_2["depths_chaos.gameplay.text"]
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L9_2 = L10_2
  L10_2 = L9_2.height
  L10_2 = L5_2 + L10_2
  L5_2 = L10_2 + L6_2
  L10_2 = L9_1.create_text_widget
  L11_2 = L1_2
  L12_2 = L3_2
  L13_2 = L5_2
  L14_2 = L4_2
  L15_2 = "nx_label_h2"
  L16_2 = L7_2
  L17_2 = TRSTR
  L17_2 = L17_2["depths_chaos.season_heroes.title"]
  L16_2 = L16_2 .. L17_2
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L8_2 = L10_2
  L10_2 = L8_2.height
  L10_2 = L5_2 + L10_2
  L5_2 = L10_2 + L6_2
  L10_2 = L9_1.create_text_widget
  L11_2 = L1_2
  L12_2 = L3_2
  L13_2 = L5_2
  L14_2 = L4_2
  L15_2 = "nx_label_h4_ol"
  L16_2 = TRSTR
  L16_2 = L16_2["depths_chaos.season_heroes.text"]
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L9_2 = L10_2
  L10_2 = L9_2.height
  L10_2 = L5_2 + L10_2
  L5_2 = L10_2 + L6_2
  L11_2 = A0_2
  L10_2 = A0_2.fill_season_heroes_info
  L12_2 = L1_2
  L13_2 = L5_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L5_2 = L10_2
  L5_2 = L5_2 + L6_2
  L10_2 = L9_1.create_text_widget
  L11_2 = L1_2
  L12_2 = L3_2
  L13_2 = L5_2
  L14_2 = L4_2
  L15_2 = "nx_label_h2"
  L16_2 = TRSTR
  L16_2 = L16_2["depths_chaos.opponents.title"]
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L8_2 = L10_2
  L10_2 = L8_2.height
  L10_2 = L5_2 + L10_2
  L5_2 = L10_2 + L6_2
  L10_2 = {}
  L11_2 = "battle"
  L12_2 = "bonfire"
  L13_2 = "buff"
  L14_2 = "mercenary"
  L15_2 = "shop"
  L16_2 = "arena"
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L10_2[4] = L14_2
  L10_2[5] = L15_2
  L10_2[6] = L16_2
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
  L11_2 = L9_1.create_text_widget
  L12_2 = L1_2
  L13_2 = L3_2
  L14_2 = L5_2
  L15_2 = L4_2
  L16_2 = "nx_label_h4_ol"
  L17_2 = TRSTR
  L17_2 = L17_2["depths_chaos.opponents.text"]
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
  L15_2 = "boss"
  L16_2 = true
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  L12_2 = A0_2
  L11_2 = A0_2.load_point
  L13_2 = L1_2
  L14_2 = L5_2
  L15_2 = "main_boss"
  L16_2 = true
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  L11_2 = L5_2 + 60
  L5_2 = L11_2 + L6_2
  L11_2 = L9_1.create_text_widget
  L12_2 = L1_2
  L13_2 = L3_2
  L14_2 = L5_2
  L15_2 = L4_2
  L16_2 = "nx_label_h4_ol"
  L17_2 = TRSTR
  L17_2 = L17_2["depths_chaos.decor.text"]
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
  L15_2 = "crystal"
  L16_2 = true
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  L12_2 = A0_2
  L11_2 = A0_2.load_point
  L13_2 = L1_2
  L14_2 = L5_2
  L15_2 = "chest"
  L16_2 = true
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  L12_2 = A0_2
  L11_2 = A0_2.load_point
  L13_2 = L1_2
  L14_2 = L5_2
  L15_2 = "entrance"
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

L9_1.fill_data = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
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

L9_1.create_text_widget = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L3_2 = A1_2.width
  L4_2 = L5_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.depths_chaos
  L5_2 = L4_2
  L4_2 = L4_2.get_season_units
  L4_2 = L4_2(L5_2)
  L5_2 = L9_1.create_text_widget
  L6_2 = A1_2
  L7_2 = 6
  L8_2 = A2_2
  L9_2 = L3_2 - 6
  L10_2 = "nx_label_h4_ol"
  L11_2 = "#0fe7ff"
  L12_2 = TRSTR
  L12_2 = L12_2["eq_arena.this_season_heroes"]
  L11_2 = L11_2 .. L12_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = L5_2.height
  L6_2 = A2_2 + L6_2
  A2_2 = L6_2 + 4
  L7_2 = A1_2
  L6_2 = A1_2.createWidget
  L8_2 = "Widget"
  L9_2 = "PanelEmpty"
  L10_2 = MyGUI
  L10_2 = L10_2.IntCoord
  L11_2 = 0
  L12_2 = A2_2
  L13_2 = L3_2
  L14_2 = 64
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = MyGUI
  L11_2 = L11_2.Align
  L11_2 = L11_2()
  L12_2 = ""
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = L3_2 - 180
  L7_2 = L7_2 - 40
  L7_2 = L7_2 / 2
  L8_2 = L7_2
  L9_2 = 0
  L10_2 = 0
  L11_2 = ipairs
  L12_2 = L4_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L9_2 = L9_2 + 1
    if 6 < L9_2 then
      L9_2 = 0
      L10_2 = L10_2 + 34
      L8_2 = L7_2
    end
    L17_2 = L6_2
    L16_2 = L6_2.createWidget
    L18_2 = "MaskImageWidget"
    L19_2 = "nx_hero_cell_icon"
    L20_2 = MyGUI
    L20_2 = L20_2.IntCoord
    L21_2 = L8_2
    L22_2 = L10_2
    L23_2 = 30
    L24_2 = 30
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
    L21_2 = MyGUI
    L21_2 = L21_2.Align
    L22_2 = "Center"
    L21_2 = L21_2(L22_2)
    L22_2 = "hero_icon"
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    L17_2 = L6_1.fill_layout
    L18_2 = L16_2
    L19_2 = {}
    L19_2.id = L15_2
    L19_2.rank = 1
    L20_2 = {}
    L17_2(L18_2, L19_2, L20_2)
    L17_2 = L7_1.is_premium
    L18_2 = L15_2
    L17_2 = L17_2(L18_2)
    if L17_2 then
      L18_2 = L16_2
      L17_2 = L16_2.findSkinWidget
      L19_2 = "hero_frame"
      L17_2 = L17_2(L18_2, L19_2)
      L18_2 = L2_1.get_legend_hero_color
      L18_2 = L18_2()
      L17_2.colour = L18_2
    end
    L16_2.inheritsPick = false
    L16_2.needMouse = true
    L17_2 = L3_1.setup_button_click
    L18_2 = L16_2
    
    function L19_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_popup
      L2_3 = L16_2
      L3_3 = L2_1.get_hero_name
      L4_3 = L15_2
      L3_3, L4_3 = L3_3(L4_3)
      L0_3(L1_3, L2_3, L3_3, L4_3)
    end
    
    L17_2(L18_2, L19_2)
    L17_2 = L8_2 + 30
    L8_2 = L17_2 + 10
  end
  L11_2 = L6_2.height
  L11_2 = A2_2 + L11_2
  A2_2 = L11_2 + 2
  L11_2 = L9_1.create_text_widget
  L12_2 = A1_2
  L13_2 = 6
  L14_2 = A2_2
  L15_2 = L3_2 - 12
  L16_2 = "nx_label_h4_ol"
  L17_2 = "#0fe7ff"
  L18_2 = TRSTR
  L18_2 = L18_2["depths_chaos.this_season_bonuses"]
  L17_2 = L17_2 .. L18_2
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L5_2 = L11_2
  L11_2 = L5_2.height
  L11_2 = A2_2 + L11_2
  A2_2 = L11_2 + 2
  L11_2 = L5_1.instance
  L11_2 = L11_2.depths_chaos
  L12_2 = L11_2
  L11_2 = L11_2.fill_season_bonus_caption
  L13_2 = "eq_arena.bonus.descr"
  L11_2, L12_2 = L11_2(L12_2, L13_2)
  L13_2 = L9_1.create_text_widget
  L14_2 = A1_2
  L15_2 = 6
  L16_2 = A2_2
  L17_2 = L3_2 - 12
  L18_2 = "nx_label_h4_ol"
  L19_2 = L11_2
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L5_2 = L13_2
  L13_2 = L5_2.height
  A2_2 = A2_2 + L13_2
  return A2_2
end

L9_1.fill_season_heroes_info = L10_1
L10_1 = {}
L11_1 = {}
L11_1.s = nil
L11_1.x = 24
L11_1.y = 40
L10_1.bonfire = L11_1
L11_1 = {}
L11_1.s = 0.12
L11_1.x = 0
L11_1.y = 0
L10_1.shop = L11_1
L11_1 = {}
L11_1.s = 0.28
L11_1.x = 0
L11_1.y = 0
L10_1.arena = L11_1
L11_1 = {}
L11_1.s = 0.1
L11_1.x = 0
L11_1.y = -30
L10_1.boss = L11_1
L11_1 = {}
L11_1.s = 0.1
L11_1.x = 0
L11_1.y = -30
L10_1.main_boss = L11_1
L11_1 = {}
L11_1.s = 0.08
L11_1.x = 0
L11_1.y = -30
L10_1.entrance = L11_1
L11_1 = {}
L11_1.s = 0.25
L11_1.x = 0
L11_1.y = -10
L10_1.crystal = L11_1
L11_1 = {}
L11_1.s = 0.25
L11_1.x = 0
L11_1.y = -10
L10_1.chest = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = A3_2
  if A3_2 ~= "boss" and A3_2 ~= "main_boss" and A3_2 ~= "entrance" then
    L6_2 = L5_2
    L7_2 = "_3"
    L5_2 = L6_2 .. L7_2
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "scene_"
  L9_2 = A3_2
  L8_2 = L8_2 .. L9_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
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
    L6_2.object = L7_2
    L8_2 = L10_1[A3_2]
    if not L8_2 then
      L8_2 = {}
    end
    L9_2 = L8_2.x
    if not L9_2 then
      L9_2 = 0
    end
    L10_2 = L8_2.y
    if not L10_2 then
      L10_2 = 0
    end
    L12_2 = L7_2
    L11_2 = L7_2.GetTransformModificator
    L11_2 = L11_2(L12_2)
    L12_2 = Sandbox
    L12_2 = L12_2.Vector2f
    L13_2 = 0 + L9_2
    L14_2 = 0 + L10_2
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.Translate = L12_2
    L12_2 = A0_2.reskin
    if A3_2 == "boss" or A3_2 == "main_boss" then
      L12_2 = "common"
    end
    L13_2 = L4_1.load_skeleton_animation
    L14_2 = {}
    L15_2 = L8_2.s
    if not L15_2 then
      L15_2 = 0.18
    end
    L14_2.scale = L15_2
    L15_2 = "/images/animations/isometric_"
    L16_2 = L12_2
    L17_2 = "_"
    L18_2 = L5_2
    L19_2 = ".nxa"
    L15_2 = L15_2 .. L16_2 .. L17_2 .. L18_2 .. L19_2
    L14_2.skelet = L15_2
    L14_2.shared = true
    L13_2 = L13_2(L14_2)
    L15_2 = L7_2
    L14_2 = L7_2.AddObject
    L16_2 = L13_2.container
    L14_2(L15_2, L16_2)
    L14_2 = A0_2.thread
    L15_2 = L14_2
    L14_2 = L14_2.AddThread
    L16_2 = L13_2.controller
    L14_2(L15_2, L16_2)
    L14_2 = L13_2.controller
    L15_2 = L14_2
    L14_2 = L14_2.StartAnimation
    L16_2 = "idle"
    L17_2 = 0
    L14_2(L15_2, L16_2, L17_2)
  end
  if not A4_2 then
    L7_2 = L9_1.create_text_widget
    L8_2 = A1_2
    L9_2 = 50
    L10_2 = A2_2 + 20
    L11_2 = A1_2.width
    L11_2 = L11_2 - 60
    L12_2 = "nx_label_h4_ol"
    L13_2 = TRSTR
    L14_2 = "depths_chaos_rules."
    L15_2 = A3_2
    L16_2 = ".text"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2 = L13_2[L14_2]
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  end
end

L9_1.load_point = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L8_1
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
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_popup = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L11_1
return L9_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.hero_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.unit_utils"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = require
L10_1 = "ui.tab_page_base"
L9_1, L10_1, L11_1, L12_1, L13_1 = L9_1(L10_1)
L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1)
L8_1.name = "rules_tab"

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/equality_arena/rules_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
end

L8_1._init = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_content"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.hide_trophy_road
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L8_1.get_need_notification = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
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
  L7_2 = L6_1.get_legend_hero_color
  L7_2 = L7_2()
  L8_2 = L8_1.create_text_widget
  L9_2 = L1_2
  L10_2 = L3_2
  L11_2 = L5_2
  L12_2 = L4_2
  L13_2 = "nx_label_h2"
  L14_2 = L7_2
  L15_2 = TRSTR
  L15_2 = L15_2["eq_arena.rules.title"]
  L14_2 = L14_2 .. L15_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = L8_2.height
  L9_2 = L5_2 + L9_2
  L5_2 = L9_2 + L6_2
  L9_2 = L3_1.actions
  L9_2 = L9_2.by_name
  L9_2 = L9_2.equality_arena
  L9_2 = L9_2.level
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["eq_arena.rules.descr"]
  L11_2.level = L9_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L11_2 = L8_1.create_text_widget
  L12_2 = L1_2
  L13_2 = L3_2
  L14_2 = L5_2
  L15_2 = L4_2
  L16_2 = "nx_label_h4_ol"
  L17_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L12_2 = L11_2.height
  L12_2 = L5_2 + L12_2
  L5_2 = L12_2 + L6_2
  L12_2 = L8_1.create_text_widget
  L13_2 = L1_2
  L14_2 = L3_2
  L15_2 = L5_2
  L16_2 = L4_2
  L17_2 = "nx_label_h2"
  L18_2 = L7_2
  L19_2 = TRSTR
  L19_2 = L19_2["eq_arena.rules.title_season_heroes"]
  L18_2 = L18_2 .. L19_2
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L8_2 = L12_2
  L12_2 = L8_2.height
  L12_2 = L5_2 + L12_2
  L5_2 = L12_2 + L6_2
  L12_2 = L8_1.create_text_widget
  L13_2 = L1_2
  L14_2 = L3_2
  L15_2 = L5_2
  L16_2 = L4_2
  L17_2 = "nx_label_h4_ol"
  L18_2 = TRSTR
  L18_2 = L18_2["eq_arena.rules.descr_season_heroes"]
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L11_2 = L12_2
  L12_2 = L11_2.height
  L12_2 = L5_2 + L12_2
  L5_2 = L12_2 + L6_2
  L13_2 = A0_2
  L12_2 = A0_2.fill_season_heroes_info
  L14_2 = L1_2
  L15_2 = L5_2
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L5_2 = L12_2
  L5_2 = L5_2 + L6_2
  L12_2 = L8_1.create_text_widget
  L13_2 = L1_2
  L14_2 = L3_2
  L15_2 = L5_2
  L16_2 = L4_2
  L17_2 = "nx_label_h2"
  L18_2 = L7_2
  L19_2 = TRSTR
  L19_2 = L19_2["eq_arena.rules.title_leagues"]
  L18_2 = L18_2 .. L19_2
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L8_2 = L12_2
  L12_2 = L8_2.height
  L12_2 = L5_2 + L12_2
  L5_2 = L12_2 + L6_2
  L12_2 = L8_1.create_text_widget
  L13_2 = L1_2
  L14_2 = L3_2
  L15_2 = L5_2
  L16_2 = L4_2
  L17_2 = "nx_label_h4_ol"
  L18_2 = TRSTR
  L18_2 = L18_2["eq_arena.rules.descr_leagues"]
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L11_2 = L12_2
  L12_2 = L11_2.height
  L12_2 = L5_2 + L12_2
  L5_2 = L12_2 + L6_2
  L13_2 = A0_2
  L12_2 = A0_2.fill_league_info
  L14_2 = L1_2
  L15_2 = L5_2
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L5_2 = L12_2
  L12_2 = L8_1.create_text_widget
  L13_2 = L1_2
  L14_2 = L3_2
  L15_2 = L5_2
  L16_2 = L4_2
  L17_2 = "nx_label_h2"
  L18_2 = L7_2
  L19_2 = TRSTR
  L19_2 = L19_2["eq_arena.rules.title_legend_league"]
  L18_2 = L18_2 .. L19_2
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L8_2 = L12_2
  L12_2 = L8_2.height
  L12_2 = L5_2 + L12_2
  L5_2 = L12_2 + L6_2
  L12_2 = L8_1.create_text_widget
  L13_2 = L1_2
  L14_2 = L3_2
  L15_2 = L5_2
  L16_2 = L4_2
  L17_2 = "nx_label_h4_ol"
  L18_2 = TRSTR
  L18_2 = L18_2["eq_arena.rules.descr_legend_league"]
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L11_2 = L12_2
  L12_2 = L11_2.height
  L12_2 = L5_2 + L12_2
  L5_2 = L12_2 + L6_2
  L5_2 = L5_2 + 6
  L12_2 = MyGUI
  L12_2 = L12_2.IntSize
  L13_2 = L1_2.canvasSize
  L13_2 = L13_2.width
  L14_2 = L5_2
  L12_2 = L12_2(L13_2, L14_2)
  L1_2.canvasSize = L12_2
end

L8_1.fill_data = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L3_2 = A1_2.width
  L4_2 = L1_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.equality_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_season_heroes
  L4_2 = L4_2(L5_2)
  L5_2 = L8_1.create_text_widget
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
  L7_2 = L3_2 - 150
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
    if 5 < L9_2 then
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
    L17_2 = L5_1.fill_layout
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
      L18_2 = L6_1.get_legend_hero_color
      L18_2 = L18_2()
      L17_2.colour = L18_2
    end
    L16_2.inheritsPick = false
    L16_2.needMouse = true
    L17_2 = L2_1.setup_button_click
    L18_2 = L16_2
    
    function L19_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2.window
      L1_3 = L0_3
      L0_3 = L0_3.show_popup
      L2_3 = L16_2
      L3_3 = L6_1.get_hero_name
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
  L11_2 = L8_1.create_text_widget
  L12_2 = A1_2
  L13_2 = 6
  L14_2 = A2_2
  L15_2 = L3_2 - 12
  L16_2 = "nx_label_h4_ol"
  L17_2 = "#0fe7ff"
  L18_2 = TRSTR
  L18_2 = L18_2["eq_arena.this_season_bonuses"]
  L17_2 = L17_2 .. L18_2
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L5_2 = L11_2
  L11_2 = L5_2.height
  L11_2 = A2_2 + L11_2
  A2_2 = L11_2 + 2
  L11_2 = L1_1.instance
  L11_2 = L11_2.equality_arena
  L12_2 = L11_2
  L11_2 = L11_2.fill_season_bonus_caption
  L13_2 = "eq_arena.bonus.descr"
  L11_2, L12_2 = L11_2(L12_2, L13_2)
  L13_2 = L8_1.create_text_widget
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

L8_1.fill_season_heroes_info = L9_1
L9_1 = 0
L10_1 = 44
L11_1 = 30
L12_1 = 104

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L3_2 = {}
  L4_2 = "max_h_arena"
  L5_2 = "max_h_level"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = {}
  L5_2 = "skin_avail"
  L6_2 = "rune_avail"
  L7_2 = "paragon_avail"
  L8_2 = "potential_avail"
  L9_2 = "legend_avail"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L4_2[5] = L9_2
  L6_2 = A1_2
  L5_2 = A1_2.createWidget
  L7_2 = "Widget"
  L8_2 = "PanelEmpty"
  L9_2 = MyGUI
  L9_2 = L9_2.IntCoord
  L10_2 = 0
  L11_2 = A2_2
  L12_2 = A1_2.width
  L12_2 = L12_2 - 12
  L13_2 = 254
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L10_2 = MyGUI
  L10_2 = L10_2.Align
  L10_2 = L10_2()
  L11_2 = ""
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = L9_1
  L7_2 = L10_1
  L7_2 = L6_2 + L7_2
  L8_2 = L5_2.width
  L9_2 = L6_2 * 2
  L8_2 = L8_2 - L9_2
  L9_2 = L5_2.height
  L10_2 = L6_2 * 2
  L9_2 = L9_2 - L10_2
  L11_2 = L5_2
  L10_2 = L5_2.createWidget
  L12_2 = "Widget"
  L13_2 = "eq_arena_line"
  L14_2 = MyGUI
  L14_2 = L14_2.IntCoord
  L15_2 = L6_2
  L16_2 = L7_2
  L17_2 = L8_2
  L18_2 = 1
  L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
  L15_2 = MyGUI
  L15_2 = L15_2.Align
  L15_2 = L15_2()
  L16_2 = ""
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L10_2 = L12_1
  L6_2 = L6_2 + L10_2
  L10_2 = L3_1.eq_arena_leagues
  L10_2 = L10_2.by_id_sorted
  L10_2 = #L10_2
  L11_2 = L10_2
  L12_2 = 1
  L13_2 = -1
  for L14_2 = L11_2, L12_2, L13_2 do
    L15_2 = L3_1.eq_arena_leagues
    L15_2 = L15_2.by_id
    L15_2 = L15_2[L14_2]
    L17_2 = L5_2
    L16_2 = L5_2.createWidget
    L18_2 = "Widget"
    L19_2 = "eq_arena_line"
    L20_2 = MyGUI
    L20_2 = L20_2.IntCoord
    L21_2 = L6_2
    L22_2 = L9_1
    L23_2 = 1
    L24_2 = L9_2
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
    L21_2 = MyGUI
    L21_2 = L21_2.Align
    L21_2 = L21_2()
    L22_2 = ""
    L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    L16_2 = L4_1.create_image_widget
    L17_2 = L5_2
    L18_2 = {}
    L18_2.w = 40
    L18_2.h = 40
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = MyGUI
    L17_2 = L17_2.IntPoint
    L18_2 = L6_2 + 3
    L19_2 = L9_1
    L19_2 = L19_2 + 3
    L17_2 = L17_2(L18_2, L19_2)
    L16_2.position = L17_2
    L17_2 = L1_1.instance
    L17_2 = L17_2.equality_arena
    L17_2 = L17_2.fill_league_icon_name
    L18_2 = nil
    L19_2 = L15_2.id
    L20_2 = 1
    L17_2 = L17_2(L18_2, L19_2, L20_2)
    L18_2 = application
    L18_2 = L18_2.resources
    L19_2 = L18_2
    L18_2 = L18_2.GetDelayedImage
    L20_2 = "gamedata/art/eq_arena/leagues/"
    L21_2 = L17_2
    L22_2 = ".nxi"
    L20_2 = L20_2 .. L21_2 .. L22_2
    L18_2 = L18_2(L19_2, L20_2)
    L16_2.image = L18_2
    L18_2 = L10_1
    L6_2 = L6_2 + L18_2
  end
  L11_2 = ipairs
  L12_2 = L3_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L17_2 = L5_2
    L16_2 = L5_2.createWidget
    L18_2 = "TextWidget"
    L19_2 = "nx_label_h2_autosize"
    L20_2 = MyGUI
    L20_2 = L20_2.IntCoord
    L21_2 = L9_1
    L21_2 = L21_2 + 2
    L22_2 = L7_2
    L23_2 = L12_1
    L23_2 = L23_2 - 4
    L24_2 = L11_1
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
    L21_2 = MyGUI
    L21_2 = L21_2.Align
    L21_2 = L21_2()
    L22_2 = ""
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    L18_2 = L16_2
    L17_2 = L16_2.setProperty
    L19_2 = "WordWrap"
    L20_2 = "true"
    L17_2(L18_2, L19_2, L20_2)
    L18_2 = L16_2
    L17_2 = L16_2.setProperty
    L19_2 = "TextAlign"
    L20_2 = "Left VCenter"
    L17_2(L18_2, L19_2, L20_2)
    L17_2 = TRSTR
    L18_2 = "eq_arena_info."
    L19_2 = L15_2
    L18_2 = L18_2 .. L19_2
    L17_2 = L17_2[L18_2]
    L16_2.caption = L17_2
    L18_2 = A0_2
    L17_2 = A0_2.fill_league_data
    L19_2 = L5_2
    L20_2 = L7_2
    L21_2 = L15_2
    L22_2 = false
    L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
    L17_2 = L11_1
    L7_2 = L7_2 + L17_2
    L18_2 = L5_2
    L17_2 = L5_2.createWidget
    L19_2 = "Widget"
    L20_2 = "eq_arena_line"
    L21_2 = MyGUI
    L21_2 = L21_2.IntCoord
    L22_2 = L9_1
    L23_2 = L7_2
    L24_2 = L8_2
    L25_2 = 1
    L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
    L22_2 = MyGUI
    L22_2 = L22_2.Align
    L22_2 = L22_2()
    L23_2 = ""
    L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
  end
  L11_2 = ipairs
  L12_2 = L4_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L17_2 = L5_2
    L16_2 = L5_2.createWidget
    L18_2 = "TextWidget"
    L19_2 = "nx_label_h2_autosize"
    L20_2 = MyGUI
    L20_2 = L20_2.IntCoord
    L21_2 = L9_1
    L21_2 = L21_2 + 2
    L22_2 = L7_2
    L23_2 = L12_1
    L23_2 = L23_2 - 4
    L24_2 = L11_1
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
    L21_2 = MyGUI
    L21_2 = L21_2.Align
    L21_2 = L21_2()
    L22_2 = ""
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    L18_2 = L16_2
    L17_2 = L16_2.setProperty
    L19_2 = "WordWrap"
    L20_2 = "true"
    L17_2(L18_2, L19_2, L20_2)
    L18_2 = L16_2
    L17_2 = L16_2.setProperty
    L19_2 = "TextAlign"
    L20_2 = "Left VCenter"
    L17_2(L18_2, L19_2, L20_2)
    L17_2 = TRSTR
    L18_2 = "eq_arena_info."
    L19_2 = L15_2
    L18_2 = L18_2 .. L19_2
    L17_2 = L17_2[L18_2]
    L16_2.caption = L17_2
    L18_2 = A0_2
    L17_2 = A0_2.fill_league_data
    L19_2 = L5_2
    L20_2 = L7_2
    L21_2 = L15_2
    L22_2 = true
    L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
    L17_2 = L11_1
    L7_2 = L7_2 + L17_2
    if L15_2 ~= "legend_avail" then
      L18_2 = L5_2
      L17_2 = L5_2.createWidget
      L19_2 = "Widget"
      L20_2 = "eq_arena_line"
      L21_2 = MyGUI
      L21_2 = L21_2.IntCoord
      L22_2 = L9_1
      L23_2 = L7_2
      L24_2 = L8_2
      L25_2 = 1
      L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
      L22_2 = MyGUI
      L22_2 = L22_2.Align
      L22_2 = L22_2()
      L23_2 = ""
      L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    end
  end
  L11_2 = A2_2 + L7_2
  A2_2 = L11_2 + 6
  return A2_2
end

L8_1.fill_league_info = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L5_2 = L1_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.equality_arena
  L6_2 = L5_2
  L5_2 = L5_2.get_current_league
  L5_2 = L5_2(L6_2)
  L6_2 = L9_1
  L7_2 = L12_1
  L6_2 = L6_2 + L7_2
  L7_2 = L3_1.eq_arena_leagues
  L7_2 = L7_2.by_id_sorted
  L7_2 = #L7_2
  L8_2 = L7_2
  L9_2 = 1
  L10_2 = -1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L3_1.eq_arena_leagues
    L12_2 = L12_2.by_id
    L12_2 = L12_2[L11_2]
    L13_2 = L12_2.id
    L13_2 = L13_2 == L5_2
    L14_2 = L12_2[A3_2]
    if A4_2 then
      if L14_2 then
        L15_2 = L10_1
        L15_2 = L15_2 - 14
        L15_2 = L15_2 * 0.5
        L16_2 = L11_1
        L16_2 = L16_2 - 12
        L16_2 = L16_2 * 0.5
        L18_2 = A1_2
        L17_2 = A1_2.createWidget
        L19_2 = "Widget"
        L20_2 = "choose_tick_mini"
        L21_2 = MyGUI
        L21_2 = L21_2.IntCoord
        L22_2 = L6_2 + L15_2
        L23_2 = A2_2 + L16_2
        L24_2 = 14
        L25_2 = 12
        L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
        L22_2 = MyGUI
        L22_2 = L22_2.Align
        L22_2 = L22_2()
        L23_2 = ""
        L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      else
        L16_2 = A1_2
        L15_2 = A1_2.createWidget
        L17_2 = "TextWidget"
        L18_2 = "nx_label_h2_blue"
        L19_2 = MyGUI
        L19_2 = L19_2.IntCoord
        L20_2 = L6_2
        L21_2 = A2_2
        L22_2 = L10_1
        L23_2 = L11_1
        L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
        L20_2 = MyGUI
        L20_2 = L20_2.Align
        L20_2 = L20_2()
        L21_2 = ""
        L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
        L17_2 = L15_2
        L16_2 = L15_2.setProperty
        L18_2 = "TextOutlineColour"
        L19_2 = "#03151e"
        L16_2(L17_2, L18_2, L19_2)
        L15_2.caption = "-"
      end
    else
      L16_2 = A1_2
      L15_2 = A1_2.createWidget
      L17_2 = "TextWidget"
      L18_2 = "nx_label_h2_blue"
      L19_2 = MyGUI
      L19_2 = L19_2.IntCoord
      L20_2 = L6_2
      L21_2 = A2_2
      L22_2 = L10_1
      L23_2 = L11_1
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
      L20_2 = MyGUI
      L20_2 = L20_2.Align
      L20_2 = L20_2()
      L21_2 = ""
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
      L17_2 = L15_2
      L16_2 = L15_2.setProperty
      L18_2 = "TextOutlineColour"
      L19_2 = "#03151e"
      L16_2(L17_2, L18_2, L19_2)
      if L13_2 then
        L17_2 = L15_2
        L16_2 = L15_2.setProperty
        L18_2 = "TextColour"
        L19_2 = "#24D540"
        L16_2(L17_2, L18_2, L19_2)
      end
      if A3_2 == "max_h_arena" then
        L16_2 = L3_1.pvp_arena_leagues
        L16_2 = L16_2.by_id_sorted
        L17_2 = #L16_2
        L17_2 = L16_2[L17_2]
        L17_2 = L17_2.id
        if not L14_2 then
          L14_2 = L17_2
        end
      end
      L15_2.caption = L14_2
    end
    if L13_2 then
      L16_2 = A1_2
      L15_2 = A1_2.createWidget
      L17_2 = "Widget"
      L18_2 = "eq_arena_selection"
      L19_2 = MyGUI
      L19_2 = L19_2.IntCoord
      L20_2 = L6_2
      L21_2 = 0
      L22_2 = L10_1
      L23_2 = A1_2.height
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
      L20_2 = MyGUI
      L20_2 = L20_2.Align
      L20_2 = L20_2()
      L21_2 = ""
      L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
    end
    L15_2 = L10_1
    L6_2 = L6_2 + L15_2
  end
end

L8_1.fill_league_data = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L7_2 = A0_2
  L6_2 = A0_2.createWidget
  L8_2 = "TextWidget"
  L9_2 = A4_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntCoord
  L11_2 = A1_2
  L12_2 = A2_2
  L13_2 = A3_2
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

L8_1.create_text_widget = L13_1
return L8_1

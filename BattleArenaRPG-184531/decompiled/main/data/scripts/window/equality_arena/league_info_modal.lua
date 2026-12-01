local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.rewards_fill"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = L1_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)
L5_1.name = "eq_arena_league_info"
L5_1.parent_visible = true
L6_1 = 94
L7_1 = 46
L8_1 = 30
L9_1 = 6
L10_1 = {}
L11_1 = "max_h_arena"
L12_1 = "max_h_level"
L10_1[1] = L11_1
L10_1[2] = L12_1
L11_1 = {}
L12_1 = "skin_avail"
L13_1 = "rune_avail"
L14_1 = "paragon_avail"
L15_1 = "potential_avail"
L16_1 = "legend_avail"
L11_1[1] = L12_1
L11_1[2] = L13_1
L11_1[3] = L14_1
L11_1[4] = L15_1
L11_1[5] = L16_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/equality_arena/league_info_window.layout"
end

L5_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L5_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "bg"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.width
  L3_2 = L9_1
  L3_2 = L3_2 * 2
  L2_2 = L2_2 - L3_2
  L4_2 = A0_2
  L3_2 = A0_2.create_header
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L10_1
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L1_2
    L9_2 = L1_2.createWidget
    L11_2 = "TextWidget"
    L12_2 = "nx_label_h2_autosize"
    L13_2 = MyGUI
    L13_2 = L13_2.IntCoord
    L14_2 = L9_1
    L14_2 = L14_2 + 2
    L15_2 = L3_2
    L16_2 = L6_1
    L16_2 = L16_2 - 4
    L17_2 = L8_1
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = MyGUI
    L14_2 = L14_2.Align
    L14_2 = L14_2()
    L15_2 = ""
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L11_2 = L9_2
    L10_2 = L9_2.setProperty
    L12_2 = "WordWrap"
    L13_2 = "true"
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = L9_2
    L10_2 = L9_2.setProperty
    L12_2 = "TextAlign"
    L13_2 = "Left VCenter"
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = TRSTR
    L11_2 = "eq_arena_info."
    L12_2 = L8_2
    L11_2 = L11_2 .. L12_2
    L10_2 = L10_2[L11_2]
    L9_2.caption = L10_2
    L11_2 = A0_2
    L10_2 = A0_2.fill_league_info
    L12_2 = L1_2
    L13_2 = L3_2
    L14_2 = L8_2
    L15_2 = false
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    L10_2 = L8_1
    L3_2 = L3_2 + L10_2
    L11_2 = L1_2
    L10_2 = L1_2.createWidget
    L12_2 = "Widget"
    L13_2 = "eq_arena_line"
    L14_2 = MyGUI
    L14_2 = L14_2.IntCoord
    L15_2 = L9_1
    L16_2 = L3_2
    L17_2 = L2_2
    L18_2 = 1
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L15_2 = MyGUI
    L15_2 = L15_2.Align
    L15_2 = L15_2()
    L16_2 = ""
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  end
  L4_2 = ipairs
  L5_2 = L11_1
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L1_2
    L9_2 = L1_2.createWidget
    L11_2 = "TextWidget"
    L12_2 = "nx_label_h2_autosize"
    L13_2 = MyGUI
    L13_2 = L13_2.IntCoord
    L14_2 = L9_1
    L14_2 = L14_2 + 2
    L15_2 = L3_2
    L16_2 = L6_1
    L16_2 = L16_2 - 4
    L17_2 = L8_1
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = MyGUI
    L14_2 = L14_2.Align
    L14_2 = L14_2()
    L15_2 = ""
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L11_2 = L9_2
    L10_2 = L9_2.setProperty
    L12_2 = "WordWrap"
    L13_2 = "true"
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = L9_2
    L10_2 = L9_2.setProperty
    L12_2 = "TextAlign"
    L13_2 = "Left VCenter"
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = TRSTR
    L11_2 = "eq_arena_info."
    L12_2 = L8_2
    L11_2 = L11_2 .. L12_2
    L10_2 = L10_2[L11_2]
    L9_2.caption = L10_2
    L11_2 = A0_2
    L10_2 = A0_2.fill_league_info
    L12_2 = L1_2
    L13_2 = L3_2
    L14_2 = L8_2
    L15_2 = true
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    L10_2 = L8_1
    L3_2 = L3_2 + L10_2
    if L8_2 ~= "legend_avail" then
      L11_2 = L1_2
      L10_2 = L1_2.createWidget
      L12_2 = "Widget"
      L13_2 = "eq_arena_line"
      L14_2 = MyGUI
      L14_2 = L14_2.IntCoord
      L15_2 = L9_1
      L16_2 = L3_2
      L17_2 = L2_2
      L18_2 = 1
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
      L15_2 = MyGUI
      L15_2 = L15_2.Align
      L15_2 = L15_2()
      L16_2 = ""
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    end
  end
end

L5_1.setup_window = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L5_2 = L4_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.equality_arena
  L6_2 = L5_2
  L5_2 = L5_2.get_current_league
  L5_2 = L5_2(L6_2)
  L6_2 = L9_1
  L7_2 = L6_1
  L6_2 = L6_2 + L7_2
  L7_2 = L0_1.eq_arena_leagues
  L7_2 = L7_2.by_id_sorted
  L7_2 = #L7_2
  L8_2 = L7_2
  L9_2 = 1
  L10_2 = -1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L0_1.eq_arena_leagues
    L12_2 = L12_2.by_id
    L12_2 = L12_2[L11_2]
    L13_2 = L12_2.id
    L13_2 = L13_2 == L5_2
    L14_2 = L12_2[A3_2]
    if A4_2 then
      if L14_2 then
        L15_2 = L7_1
        L15_2 = L15_2 - 14
        L15_2 = L15_2 * 0.5
        L16_2 = L8_1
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
        L22_2 = L7_1
        L23_2 = L8_1
        L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
        L20_2 = MyGUI
        L20_2 = L20_2.Align
        L20_2 = L20_2()
        L21_2 = ""
        L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
        L15_2.caption = "-"
        L17_2 = L15_2
        L16_2 = L15_2.setProperty
        L18_2 = "TextOutlineColour"
        L19_2 = "#03151e"
        L16_2(L17_2, L18_2, L19_2)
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
      L22_2 = L7_1
      L23_2 = L8_1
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
        L16_2 = L0_1.pvp_arena_leagues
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
      L22_2 = L7_1
      L23_2 = A1_2.height
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
      L20_2 = MyGUI
      L20_2 = L20_2.Align
      L20_2 = L20_2()
      L21_2 = ""
      L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
    end
    L15_2 = L7_1
    L6_2 = L6_2 + L15_2
  end
end

L5_1.fill_league_info = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = L9_1
  L2_2 = L7_1
  L2_2 = L1_2 + L2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "bg"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.width
  L5_2 = L1_2 * 2
  L4_2 = L4_2 - L5_2
  L5_2 = L3_2.height
  L6_2 = L1_2 * 2
  L5_2 = L5_2 - L6_2
  L7_2 = L3_2
  L6_2 = L3_2.createWidget
  L8_2 = "Widget"
  L9_2 = "eq_arena_line"
  L10_2 = MyGUI
  L10_2 = L10_2.IntCoord
  L11_2 = L1_2
  L12_2 = L2_2
  L13_2 = L4_2
  L14_2 = 1
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = MyGUI
  L11_2 = L11_2.Align
  L11_2 = L11_2()
  L12_2 = ""
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2 = L6_1
  L1_2 = L1_2 + L6_2
  L6_2 = L0_1.eq_arena_leagues
  L6_2 = L6_2.by_id_sorted
  L6_2 = #L6_2
  L7_2 = L6_2
  L8_2 = 1
  L9_2 = -1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L0_1.eq_arena_leagues
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    L13_2 = L3_2
    L12_2 = L3_2.createWidget
    L14_2 = "Widget"
    L15_2 = "eq_arena_line"
    L16_2 = MyGUI
    L16_2 = L16_2.IntCoord
    L17_2 = L1_2
    L18_2 = L9_1
    L19_2 = 1
    L20_2 = L5_2
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L17_2 = MyGUI
    L17_2 = L17_2.Align
    L17_2 = L17_2()
    L18_2 = ""
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L12_2 = L3_1.create_image_widget
    L13_2 = L3_2
    L14_2 = {}
    L14_2.w = 40
    L14_2.h = 40
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = MyGUI
    L13_2 = L13_2.IntPoint
    L14_2 = L1_2 + 3
    L15_2 = L9_1
    L15_2 = L15_2 + 3
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.position = L13_2
    L13_2 = L4_1.instance
    L13_2 = L13_2.equality_arena
    L13_2 = L13_2.fill_league_icon_name
    L14_2 = nil
    L15_2 = L11_2.id
    L16_2 = 1
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = application
    L14_2 = L14_2.resources
    L15_2 = L14_2
    L14_2 = L14_2.GetDelayedImage
    L16_2 = "gamedata/art/eq_arena/leagues/"
    L17_2 = L13_2
    L18_2 = ".nxi"
    L16_2 = L16_2 .. L17_2 .. L18_2
    L14_2 = L14_2(L15_2, L16_2)
    L12_2.image = L14_2
    L14_2 = L7_1
    L1_2 = L1_2 + L14_2
  end
  return L2_2
end

L5_1.create_header = L12_1
return L5_1

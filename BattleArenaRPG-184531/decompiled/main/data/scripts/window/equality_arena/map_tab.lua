local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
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
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_info_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.icon"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = require
L10_1 = "ui.tab_page_base"
L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1 = L9_1(L10_1)
L8_1 = L8_1(L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1)
L8_1.name = "map_tab"

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/equality_arena/map_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = {}
  A0_2._rewards_w = L2_2
  L2_2 = {}
  A0_2._positions = L2_2
end

L8_1._init = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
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
  L1_2 = L1_2.show_trophy_road
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "map_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/eq_arena/map_bg.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_map
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.scroll_to_current
  L1_2(L2_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = L3_1.eq_arena_leagues
  L1_2 = L1_2.by_id
  L2_2 = L3_1.eq_arena_leagues
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.id
  L2_2 = {}
  L3_2 = L1_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = {}
    league_rank = 1
    L8_2 = ipairs
    L9_2 = L3_1.eq_arena_map
    L9_2 = L9_2.by_league
    L9_2 = L9_2[L6_2]
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = league_rank
      L13_2 = L7_2[L13_2]
      if not L13_2 then
        L13_2 = league_rank
        L14_2 = {}
        L7_2[L13_2] = L14_2
      end
      L13_2 = L12_2.league_rank
      L14_2 = league_rank
      if L13_2 == L14_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = league_rank
        L14_2 = L7_2[L14_2]
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      else
        L13_2 = L12_2.league_rank
        if not L13_2 then
          L13_2 = 1
        end
        league_rank = L13_2
        L13_2 = league_rank
        L14_2 = {}
        L7_2[L13_2] = L14_2
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = league_rank
        L14_2 = L7_2[L14_2]
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
    L2_2[L6_2] = L7_2
  end
  A0_2._config = L2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "area"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 0
  A0_2.max_h = 0
  L6_2 = L1_2
  L7_2 = 1
  L8_2 = -1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = A0_2._rewards_w
    L11_2 = {}
    L10_2[L9_2] = L11_2
    L10_2 = A0_2._positions
    L11_2 = {}
    L10_2[L9_2] = L11_2
    L10_2 = ipairs
    L11_2 = L2_2[L9_2]
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = A0_2._positions
      L15_2 = L15_2[L9_2]
      L15_2[L13_2] = L5_2
      L15_2 = A0_2._rewards_w
      L15_2 = L15_2[L9_2]
      L17_2 = A0_2
      L16_2 = A0_2.create_steps
      L18_2 = L4_2
      L19_2 = L14_2
      L20_2 = L5_2
      L21_2 = L9_2
      L22_2 = L13_2
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
      L15_2[L13_2] = L16_2
      L5_2 = L5_2 + 40
    end
  end
  L6_2 = L5_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L6_2
  L9_2 = L4_2.height
  L7_2 = L7_2(L8_2, L9_2)
  L4_2.size = L7_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L6_2
  L9_2 = L3_2.canvasSize
  L9_2 = L9_2.height
  L7_2 = L7_2(L8_2, L9_2)
  L3_2.canvasSize = L7_2
end

L8_1.fill_map = L9_1
L9_1 = 20
L10_1 = 10
L11_1 = 10
L12_1 = L10_1
L13_1 = 13
L14_1 = 24
L15_1 = 30
L16_1 = 27
L17_1 = "#969696"

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2
  L6_2 = "league_"
  L7_2 = A4_2
  L6_2 = L6_2 .. L7_2
  if A5_2 and 1 < A4_2 then
    L7_2 = L6_2
    L8_2 = "_"
    L9_2 = A5_2
    L6_2 = L7_2 .. L8_2 .. L9_2
  end
  L7_2 = L1_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.equality_arena
  L8_2 = L7_2
  L7_2 = L7_2.get_step
  L7_2, L8_2 = L7_2(L8_2)
  L9_2 = L8_2.league
  L9_2 = L9_2 == A4_2
  L10_2 = {}
  L11_2 = L1_1.instance
  L11_2 = L11_2.model
  L11_2 = L11_2.equality_arena_map
  L12_2 = A1_2.height
  L12_2 = L12_2 - 8
  L13_2 = nil
  L14_2 = nil
  L15_2 = 0
  if L6_2 == "league_1" then
    L15_2 = A0_2.max_h
    L16_2 = L4_1.create_image_widget
    L17_2 = A1_2
    L18_2 = {}
    L18_2.w = 35
    L18_2.h = L15_2
    L16_2 = L16_2(L17_2, L18_2)
    L14_2 = L16_2
    L16_2 = MyGUI
    L16_2 = L16_2.IntPoint
    L17_2 = A3_2 + 3
    L18_2 = L12_2 - L15_2
    L16_2 = L16_2(L17_2, L18_2)
    L14_2.position = L16_2
    L16_2 = application
    L16_2 = L16_2.resources
    L17_2 = L16_2
    L16_2 = L16_2.GetDelayedImage
    L18_2 = "gamedata/art/eq_arena/last_column.nxi"
    L16_2 = L16_2(L17_2, L18_2)
    L14_2.image = L16_2
    L13_2 = true
  else
    L16_2 = L14_1
    L17_2 = L13_1
    L16_2 = L16_2 + L17_2
    L17_2 = L12_1
    L18_2 = #A2_2
    L17_2 = L17_2 * L18_2
    L16_2 = L16_2 + L17_2
    L15_2 = L16_2 + 2
    L17_2 = A1_2
    L16_2 = A1_2.createWidget
    L18_2 = "Widget"
    L19_2 = "eq_arena_column"
    L20_2 = MyGUI
    L20_2 = L20_2.IntCoord
    L21_2 = A3_2 + 5
    L22_2 = L12_2 - L15_2
    L23_2 = 30
    L24_2 = L15_2
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
    L21_2 = MyGUI
    L21_2 = L21_2.Align
    L21_2 = L21_2()
    L22_2 = ""
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    L14_2 = L16_2
    L14_2.inheritsPick = true
    L16_2 = A0_2.max_h
    if L15_2 > L16_2 then
      A0_2.max_h = L15_2
    end
  end
  L16_2 = L4_1.create_image_widget
  L17_2 = A1_2
  L18_2 = {}
  L19_2 = L15_1
  L18_2.w = L19_2
  L19_2 = L15_1
  L18_2.h = L19_2
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = MyGUI
  L17_2 = L17_2.IntPoint
  L18_2 = A3_2 + 5
  L19_2 = L12_2 - L15_2
  L20_2 = L16_1
  L19_2 = L19_2 - L20_2
  L17_2 = L17_2(L18_2, L19_2)
  L16_2.position = L17_2
  L17_2 = application
  L17_2 = L17_2.resources
  L18_2 = L17_2
  L17_2 = L17_2.GetDelayedImage
  L19_2 = "gamedata/art/eq_arena/leagues/"
  L20_2 = L6_2
  L21_2 = ".nxi"
  L19_2 = L19_2 .. L20_2 .. L21_2
  L17_2 = L17_2(L18_2, L19_2)
  L16_2.image = L17_2
  if L9_2 then
    L17_2 = "#ffffff"
    if L17_2 then
      goto lbl_117
    end
  end
  L17_2 = L17_1
  ::lbl_117::
  L16_2.colour = L17_2
  L16_2.inheritsPick = false
  L17_2 = L2_1.setup_button_click
  L18_2 = L16_2
  
  function L19_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = nil
    L2_3 = L9_2
    if L2_3 then
      L2_3 = TRSTR
      L2_3 = L2_3["eq_arena.player_league"]
      L3_3 = " - "
      L4_3 = TRSTR
      L5_3 = "eq_arena.league."
      L6_3 = A4_2
      L7_3 = ".name"
      L5_3 = L5_3 .. L6_3 .. L7_3
      L4_3 = L4_3[L5_3]
      L1_3 = L2_3 .. L3_3 .. L4_3
      L2_3 = A5_2
      if L2_3 then
        L2_3 = A4_2
        if 1 < L2_3 then
          L2_3 = L1_3
          L3_3 = " "
          L4_3 = A5_2
          L1_3 = L2_3 .. L3_3 .. L4_3
        end
      end
    else
      L2_3 = TRSTR
      L3_3 = "eq_arena.league."
      L4_3 = A4_2
      L5_3 = ".name"
      L3_3 = L3_3 .. L4_3 .. L5_3
      L1_3 = L2_3[L3_3]
      L2_3 = A5_2
      if L2_3 then
        L2_3 = A4_2
        if 1 < L2_3 then
          L2_3 = L1_3
          L3_3 = " "
          L4_3 = A5_2
          L1_3 = L2_3 .. L3_3 .. L4_3
        end
      end
    end
    L2_3 = A0_2.window
    L3_3 = L2_3
    L2_3 = L2_3.show_popup
    L4_3 = A0_3
    L5_3 = L1_3
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L17_2(L18_2, L19_2)
  L17_2 = L14_2.height
  L18_2 = ipairs
  L19_2 = A2_2
  L18_2, L19_2, L20_2 = L18_2(L19_2)
  for L21_2, L22_2 in L18_2, L19_2, L20_2 do
    L24_2 = L11_2
    L23_2 = L11_2.get
    L25_2 = L22_2.id
    L23_2 = L23_2(L24_2, L25_2)
    L25_2 = L23_2
    L24_2 = L23_2.get_reward_def
    L24_2 = L24_2(L25_2)
    if L24_2 then
      L25_2 = L14_1
      L17_2 = L17_2 - L25_2
      L25_2 = MyGUI
      L25_2 = L25_2.LayoutManager
      L25_2 = L25_2.getInstancePtr
      L25_2 = L25_2()
      L26_2 = L25_2
      L25_2 = L25_2.loadLayout
      L27_2 = "ui/treasure/reward_empty.layout"
      L28_2 = ""
      L29_2 = L14_2
      L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2)
      L25_2 = L25_2[1]
      L26_2 = MyGUI
      L26_2 = L26_2.IntPoint
      if L13_2 then
        L27_2 = 6
        if L27_2 then
          goto lbl_155
        end
      end
      L27_2 = 3
      ::lbl_155::
      L28_2 = L17_2
      L26_2 = L26_2(L27_2, L28_2)
      L25_2.position = L26_2
      L26_2 = MyGUI
      L26_2 = L26_2.IntSize
      L27_2 = L14_1
      L28_2 = L14_1
      L26_2 = L26_2(L27_2, L28_2)
      L25_2.size = L26_2
      L26_2 = L22_2.id
      L10_2.id = L26_2
      L10_2.cont = L25_2
      L27_2 = A0_2
      L26_2 = A0_2.fill_reward_widget
      L28_2 = L10_2
      L26_2(L27_2, L28_2)
      L26_2 = L10_2.drop_widget
      if L26_2 then
        L26_2 = L1_1.instance
        L26_2 = L26_2.equality_arena
        L27_2 = L26_2
        L26_2 = L26_2.parse_reward
        L28_2 = L24_2
        L26_2 = L26_2(L27_2, L28_2)
        L27_2 = L2_1.setup_button_click
        L28_2 = L25_2
        
        function L29_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3
          L1_3 = L23_2
          L2_3 = L1_3
          L1_3 = L1_3.is_available
          L1_3 = L1_3(L2_3)
          if L1_3 then
            L1_3 = L23_2
            L2_3 = L1_3
            L1_3 = L1_3.is_taken
            L1_3 = L1_3(L2_3)
            if not L1_3 then
              L1_3 = A0_2
              L2_3 = L1_3
              L1_3 = L1_3.take_reward
              L3_3 = L22_2.id
              L1_3(L2_3, L3_3)
          end
          else
            L1_3 = L6_1.get_reward_info
            L2_3 = L26_2
            L1_3 = L1_3(L2_3)
            L2_3 = A0_2.window
            L2_3 = L2_3.sb_popup
            L3_3 = L2_3
            L2_3 = L2_3.update_info
            L4_3 = L1_3
            L2_3(L3_3, L4_3)
            L2_3 = A0_2.window
            L2_3 = L2_3.sb_popup
            L2_3 = L2_3.root
            L3_3 = L2_3
            L2_3 = L2_3.show_on_widget
            L4_3 = A0_3
            L2_3(L3_3, L4_3)
          end
        end
        
        L27_2(L28_2, L29_2)
      end
    end
    if L13_2 then
      break
    end
    L25_2 = L10_1
    L17_2 = L17_2 - L25_2
    L26_2 = L14_2
    L25_2 = L14_2.createWidget
    L27_2 = "MultistateWidget"
    L28_2 = "eq_arena_step"
    L29_2 = MyGUI
    L29_2 = L29_2.IntCoord
    L30_2 = 5
    L31_2 = L17_2
    L32_2 = L9_1
    L33_2 = L10_1
    L29_2 = L29_2(L30_2, L31_2, L32_2, L33_2)
    L30_2 = MyGUI
    L30_2 = L30_2.Align
    L30_2 = L30_2()
    L31_2 = ""
    L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)
    L25_2.inheritsPick = true
    L26_2 = L22_2.type
    L25_2.multistate = L26_2
    L27_2 = L23_2
    L26_2 = L23_2.is_available
    L26_2 = L26_2(L27_2)
    if L26_2 then
      L25_2.colour = "#ffffff"
    else
      L26_2 = L17_1
      L25_2.colour = L26_2
    end
    L26_2 = L8_2.id
    L27_2 = L22_2.id
    if L26_2 == L27_2 then
      L27_2 = L25_2
      L26_2 = L25_2.createWidget
      L28_2 = "Widget"
      L29_2 = "eq_arena_step_frame_"
      L30_2 = L22_2.type
      L29_2 = L29_2 .. L30_2
      L30_2 = MyGUI
      L30_2 = L30_2.IntCoord
      L31_2 = 0
      L32_2 = 0
      L33_2 = L9_1
      L34_2 = L10_1
      L30_2 = L30_2(L31_2, L32_2, L33_2, L34_2)
      L31_2 = MyGUI
      L31_2 = L31_2.Align
      L31_2 = L31_2()
      L32_2 = ""
      L26_2(L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
    end
  end
  return L10_2
end

L8_1.create_steps = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.equality_arena_map
  L4_2 = L2_2
  L3_2 = L2_2.get
  L5_2 = A1_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_reward_def
  L4_2 = L4_2(L5_2)
  L5_2 = L1_1.instance
  L5_2 = L5_2.equality_arena
  L6_2 = L5_2
  L5_2 = L5_2.parse_reward
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_1.fill_event_reward
  L7_2 = A1_2.cont
  L8_2 = L5_2
  L9_2 = {}
  L9_2.is_mini_24 = true
  L11_2 = L3_2
  L10_2 = L3_2.is_taken
  L10_2 = L10_2(L11_2)
  L9_2.disabled = L10_2
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
  L9_2 = L3_2
  L8_2 = L3_2.is_available
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L9_2 = L3_2
    L8_2 = L3_2.is_taken
    L8_2 = L8_2(L9_2)
    if not L8_2 then
      L8_2 = L7_1.pulse_widget
      L9_2 = L6_2
      L10_2 = nil
      L11_2 = 1.1
      L12_2 = 2
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
  end
  A1_2.drop_widget = L7_2
end

L8_1.fill_reward_widget = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.equality_arena_map
  L3_2 = L1_2
  L2_2 = L1_2.has_available
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = A0_2.window
  L2_2 = L2_2.trophy_road
  if L2_2 then
    L2_2 = A0_2.window
    L2_2 = L2_2.trophy_road
    L3_2 = L2_2
    L2_2 = L2_2.need_notification
    return L2_2(L3_2)
  end
end

L8_1.get_need_notification = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.equality_arena_map
  L5_2 = L3_2
  L4_2 = L3_2.get
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.is_available
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_taken
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      goto lbl_16
    end
  end
  do return end
  ::lbl_16::
  L5_2 = L4_2.def
  L5_2 = L5_2.league
  L6_2 = L4_2.def
  L6_2 = L6_2.league_rank
  L7_2 = A0_2._rewards_w
  L7_2 = L7_2[L5_2]
  L7_2 = L7_2[L6_2]
  if L7_2 then
    L8_2 = L7_2.drop_widget
    if L8_2 then
      goto lbl_29
    end
  end
  do return end
  ::lbl_29::
  L9_2 = L4_2
  L8_2 = L4_2.get_reward_def
  L8_2 = L8_2(L9_2)
  L9_2 = L2_2.equality_arena
  L10_2 = L9_2
  L9_2 = L9_2.take_progress_reward
  L11_2 = A1_2
  L12_2 = L8_2
  L13_2 = L7_2.drop_widget
  L14_2 = A0_2.window
  L14_2 = L14_2.thread
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L10_2 = A0_2
  L9_2 = A0_2.update_reward
  L11_2 = A1_2
  L9_2(L10_2, L11_2)
end

L8_1.take_reward = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.eq_arena_map
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.league
  L4_2 = L2_2.league_rank
  L5_2 = A0_2._rewards_w
  L5_2 = L5_2[L3_2]
  L5_2 = L5_2[L4_2]
  if L5_2 then
    L6_2 = L5_2.cont
    if L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.fill_reward_widget
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
end

L8_1.update_reward = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.instance
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "area"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.equality_arena_map
  L5_2 = L3_2
  L4_2 = L3_2.has_available
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L4_2.league
    L6_2 = L4_2.league_rank
    L7_2 = A0_2._positions
    L7_2 = L7_2[L5_2]
    L7_2 = L7_2[L6_2]
    if L7_2 then
      L2_2.scroll = L7_2
    end
  else
    L5_2 = L1_2.model
    L5_2 = L5_2.equality_arena
    L6_2 = L5_2
    L5_2 = L5_2.get_step
    L5_2, L6_2 = L5_2(L6_2)
    L7_2 = L6_2.league
    L8_2 = L6_2.league_rank
    L9_2 = A0_2._positions
    L9_2 = L9_2[L7_2]
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L2_2.scroll = L9_2
    end
  end
end

L8_1.scroll_to_current = L18_1
return L8_1

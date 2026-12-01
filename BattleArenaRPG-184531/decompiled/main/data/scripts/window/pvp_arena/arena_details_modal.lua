local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.chest.chest_info_base_modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.anim.chest"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.context"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.utils"
L11_1 = L11_1(L12_1)
L12_1 = "#91ff1c"
L13_1 = L0_1.class
L14_1 = L1_1
L13_1 = L13_1(L14_1)
L13_1.name = "arena_details_modal"
L14_1 = 0

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A1_2.level
  A0_2.level = L2_2
  A0_2.layout = "ui/arena/arena_level_details.layout"
end

L13_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.level
  L2_2 = L14_1
  if L1_2 > L2_2 then
    L1_2 = A0_2.level
    L1_2 = L1_2 - 1
    A0_2.level = L1_2
    L2_2 = A0_2
    L1_2 = A0_2.fill_data
    L1_2(L2_2)
  end
end

L13_1.on_window_prev_pressed = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.level
  L2_2 = L5_1.pvp_arena_leagues
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L2_2 = L2_2 - 1
  if L1_2 < L2_2 then
    L1_2 = A0_2.level
    L1_2 = L1_2 + 1
    A0_2.level = L1_2
    L2_2 = A0_2
    L1_2 = A0_2.fill_data
    L1_2(L2_2)
  end
end

L13_1.on_window_next_pressed = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L1_2 = L8_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.item_popup = L1_2
end

L13_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L13_1.on_close = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L13_1.show_baloon_popup = L15_1
L15_1 = {}
L16_1 = 1
L17_1 = 2
L18_1 = 3
L19_1 = 4
L15_1[1] = L16_1
L15_1[2] = L17_1
L15_1[3] = L18_1
L15_1[4] = L19_1
L16_1 = {}
L17_1 = {}
L17_1.x = 13
L17_1.y = -8
L17_1.scale = 0.32
L16_1[0] = L17_1
L17_1 = {}
L17_1.x = 12
L17_1.y = 11
L17_1.scale = 0.27
L16_1[1] = L17_1
L17_1 = {}
L17_1.x = 10
L17_1.y = 9
L16_1[2] = L17_1
L17_1 = {}
L17_1.x = 8
L17_1.y = 9
L16_1[3] = L17_1
L17_1 = {}
L17_1.x = -5
L17_1.y = 8
L16_1[4] = L17_1
L17_1 = {}
L17_1.x = 4
L17_1.y = 7
L17_1.scale = 0.27
L16_1[5] = L17_1
L17_1 = {}
L17_1.x = -6
L17_1.y = 4
L17_1.scale = 0.27
L16_1[6] = L17_1
L17_1 = {}
L17_1.x = 5
L17_1.y = 4
L16_1[7] = L17_1
L17_1 = {}
L17_1.x = 8
L17_1.y = 3
L17_1.scale = 0.26
L16_1[8] = L17_1
L17_1 = {}
L17_1.x = 7
L17_1.y = 12
L17_1.scale = 0.26
L16_1[10] = L17_1
L17_1 = {}
L17_1.x = 13
L17_1.y = 8
L17_1.scale = 0.26
L16_1[11] = L17_1
L17_1 = {}
L17_1.x = 7
L17_1.y = 13
L17_1.scale = 0.26
L16_1[12] = L17_1
L17_1 = {}
L17_1.x = 13
L17_1.y = 14
L17_1.scale = 0.23
L16_1[13] = L17_1
L17_1 = {}
L17_1.x = -5
L17_1.y = 3
L17_1.scale = 0.32
L16_1[14] = L17_1
L17_1 = {}
L17_1.x = 2
L16_1[15] = L17_1
L17_1 = {}
L17_1.x = 4
L17_1.y = 6
L17_1.scale = 0.26
L16_1[16] = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2
  L1_2 = A0_2.root
  L2_2 = A0_2.level
  L2_2 = L16_1[L2_2]
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = "/images/scenes/arena/leagues/arena_"
  L4_2 = A0_2.level
  L5_2 = ".nxa"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "image"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.load_skeleton_animation
  L6_2 = {}
  L6_2.skelet = L3_2
  L7_2 = L2_2.scale
  if not L7_2 then
    L7_2 = 0.28
  end
  L6_2.scale = L7_2
  L6_2.shared = true
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  L8_2 = L5_2.controller
  L6_2(L7_2, L8_2)
  L6_2 = L11_1.create_delayed_container
  L7_2 = {}
  L8_2 = {}
  L9_2 = 70
  L10_2 = 75
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.pos = L8_2
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.AddObject
  L9_2 = L5_2.container
  L7_2(L8_2, L9_2)
  L4_2.object = L6_2
  L7_2 = {}
  L8_2 = L2_2.x
  if not L8_2 then
    L8_2 = 0
  end
  L9_2 = L2_2.y
  if not L9_2 then
    L9_2 = 0
  end
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = L5_2.transform
  L8_2.Translate = L7_2
  L8_2 = L5_2.controller
  L9_2 = L8_2
  L8_2 = L8_2.StartAnimation
  L10_2 = "Normal"
  L11_2 = 0
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L5_1.pvp_arena_leagues
  L8_2 = L8_2.by_id_sorted
  L9_2 = A0_2.level
  L9_2 = L9_2 + 1
  L8_2 = L8_2[L9_2]
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWindowButtonWidget
  L11_2 = "prev"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWindowButtonWidget
  L12_2 = "next"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2.level
  L12_2 = L14_1
  L11_2 = L11_2 > L12_2
  L9_2.visible = L11_2
  L11_2 = A0_2.level
  L11_2 = L11_2 + 1
  L12_2 = L5_1.pvp_arena_leagues
  L12_2 = L12_2.by_id_sorted
  L12_2 = #L12_2
  L11_2 = L11_2 < L12_2
  L10_2.visible = L11_2
  L12_2 = L1_2
  L11_2 = L1_2.findSkinWidget
  L13_2 = "Caption"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["arena_info.arena_format"]
  L15_2 = L8_2.id
  L13_2.level = L15_2
  L15_2 = TRSTR
  L16_2 = "pvp_arena.league."
  L17_2 = A0_2.level
  L18_2 = ".name"
  L16_2 = L16_2 .. L17_2 .. L18_2
  L15_2 = L15_2[L16_2]
  L13_2.arena_name = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L1_2.caption = L12_2
  L12_2 = {}
  L13_2 = 0
  L14_2 = 0
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L11_2.position = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntSize
  L13_2 = L1_2.size
  L13_2 = L13_2.width
  L13_2 = L13_2 - 60
  L14_2 = L11_2.textSize
  L14_2 = L14_2.height
  L14_2 = L14_2 + 10
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.size = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.Align
  L12_2 = L12_2.parse
  L13_2 = "Center VCenter"
  L12_2 = L12_2(L13_2)
  L11_2.textAlign = L12_2
  L13_2 = L1_2
  L12_2 = L1_2.findWidget
  L14_2 = "rating"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L6_1.int_to_string
  L14_2 = L8_2.rating_in
  L13_2 = L13_2(L14_2)
  L14_2 = "#ffffff"
  L15_2 = TRSTR
  L15_2 = L15_2.icon_sword
  L13_2 = L13_2 .. L14_2 .. L15_2
  L12_2.caption = L13_2
  L12_2 = L8_2.arena_coins
  if L12_2 ~= 0 then
    L14_2 = L1_2
    L13_2 = L1_2.findWidget
    L15_2 = "get_coins"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L6_1.int_to_string
    L15_2 = L12_2
    L14_2 = L14_2(L15_2)
    L15_2 = "x"
    L16_2 = L6_1.int_to_string
    L17_2 = L8_2.win_rewards_count
    L16_2 = L16_2(L17_2)
    L17_2 = "#ffffff"
    L18_2 = TRSTR
    L18_2 = L18_2.icon_arena_coins
    L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2 .. L18_2
    L13_2.caption = L14_2
  else
    L14_2 = L1_2
    L13_2 = L1_2.findWidget
    L15_2 = "get_coins"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L6_1.int_to_string
    L15_2 = L12_2
    L14_2 = L14_2(L15_2)
    L15_2 = "#ffffff"
    L16_2 = TRSTR
    L16_2 = L16_2.icon_arena_coins
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2.caption = L14_2
  end
  L13_2 = L10_1.instance
  L14_2 = L13_2.ds
  L14_2 = L14_2.bonus_cards
  L15_2 = L14_2
  L14_2 = L14_2.is_active
  L16_2 = "arena_chests"
  L18_2 = L13_2
  L17_2 = L13_2.server_time
  L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2 = L17_2(L18_2)
  L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2)
  L15_2 = ipairs
  L16_2 = L15_1
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L20_2 = L5_1.pvp_arena_chest_types
    L20_2 = L20_2.by_id
    L20_2 = L20_2[L19_2]
    L21_2 = L5_1.chest_types
    L21_2 = L21_2.by_type
    L22_2 = L20_2.chest_type_name
    L21_2 = L21_2[L22_2]
    if L14_2 then
      L22_2 = L5_1.pvp_arena_chest_types
      L22_2 = L22_2.by_id
      L23_2 = L20_2.bonus_type_id
      L20_2 = L22_2[L23_2]
      L22_2 = L5_1.chest_types
      L22_2 = L22_2.by_type
      L23_2 = L20_2.chest_type_name
      L21_2 = L22_2[L23_2]
    end
    L22_2 = A0_2.level
    L23_2 = L18_2
    L25_2 = L1_2
    L24_2 = L1_2.findWidget
    L26_2 = "chest"
    L27_2 = L23_2
    L26_2 = L26_2 .. L27_2
    L24_2 = L24_2(L25_2, L26_2)
    L26_2 = L1_2
    L25_2 = L1_2.findWidget
    L27_2 = "chest_reward"
    L28_2 = L23_2
    L27_2 = L27_2 .. L28_2
    L25_2 = L25_2(L26_2, L27_2)
    L27_2 = L1_2
    L26_2 = L1_2.findWidget
    L28_2 = "area"
    L29_2 = L23_2
    L28_2 = L28_2 .. L29_2
    L26_2 = L26_2(L27_2, L28_2)
    while true do
      L28_2 = L25_2
      L27_2 = L25_2.getChildCount
      L27_2 = L27_2(L28_2)
      if not (0 < L27_2) then
        break
      end
      L27_2 = MyGUI
      L27_2 = L27_2.Gui
      L27_2 = L27_2.getInstancePtr
      L27_2 = L27_2()
      L28_2 = L27_2
      L27_2 = L27_2.destroyWidget
      L30_2 = L25_2
      L29_2 = L25_2.getChildAt
      L31_2 = 0
      L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2 = L29_2(L30_2, L31_2)
      L27_2(L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2)
    end
    L27_2 = L9_1
    L27_2 = L27_2()
    L29_2 = L27_2
    L28_2 = L27_2.load
    L30_2 = {}
    L31_2 = L21_2.type
    L30_2.type = L31_2
    L30_2.widget = L24_2
    L31_2 = {}
    L32_2 = L24_2.width
    L32_2 = L32_2 / 2
    L33_2 = L24_2.height
    L33_2 = L33_2 / 4
    L33_2 = L33_2 * 3
    L31_2[1] = L32_2
    L31_2[2] = L33_2
    L30_2.pos = L31_2
    L30_2.scale = 0.2
    L31_2 = A0_2.thread
    L30_2.thread = L31_2
    L28_2(L29_2, L30_2)
    L29_2 = L27_2
    L28_2 = L27_2.play
    L30_2 = "static"
    L31_2 = true
    L28_2(L29_2, L30_2, L31_2)
    L28_2 = L4_1.final_generate_slots
    L29_2 = A0_2
    L30_2 = L21_2
    L31_2 = L22_2
    L28_2 = L28_2(L29_2, L30_2, L31_2)
    L29_2 = 0
    L30_2 = ipairs
    L31_2 = L28_2
    L30_2, L31_2, L32_2 = L30_2(L31_2)
    for L33_2, L34_2 in L30_2, L31_2, L32_2 do
      L35_2 = MyGUI
      L35_2 = L35_2.LayoutManager
      L35_2 = L35_2.getInstancePtr
      L35_2 = L35_2()
      L36_2 = L35_2
      L35_2 = L35_2.loadLayout
      L37_2 = "ui/chest_info/pico_item_cell.layout"
      L38_2 = ""
      L39_2 = L25_2
      L35_2 = L35_2(L36_2, L37_2, L38_2, L39_2)
      L35_2 = L35_2[1]
      L36_2 = MyGUI
      L36_2 = L36_2.IntPoint
      L37_2 = L35_2.position
      L37_2 = L37_2.left
      L37_2 = L37_2 + L29_2
      L38_2 = L35_2.position
      L38_2 = L38_2.top
      L36_2 = L36_2(L37_2, L38_2)
      L35_2.position = L36_2
      L35_2.inheritsPick = false
      L36_2 = L34_2.type
      if L36_2 == "hero" then
        L36_2 = L4_1.setup_item_hero
        L37_2 = L35_2
        L38_2 = L34_2
        L39_2 = A0_2
        L36_2(L37_2, L38_2, L39_2)
      else
        L36_2 = L34_2.type
        if L36_2 == "money" then
          L36_2 = L4_1.setup_item_money
          L37_2 = L35_2
          L38_2 = L34_2
          L39_2 = A0_2
          L36_2(L37_2, L38_2, L39_2)
        else
          L36_2 = L4_1.setup_item_other
          L37_2 = L35_2
          L38_2 = L34_2
          L39_2 = A0_2
          L36_2(L37_2, L38_2, L39_2)
        end
      end
      L37_2 = L35_2
      L36_2 = L35_2.findWidget
      L38_2 = "amount"
      L36_2 = L36_2(L37_2, L38_2)
      if L14_2 then
        L37_2 = L12_1
        L36_2.textColour = L37_2
      end
      L37_2 = L35_2.size
      L37_2 = L37_2.width
      L29_2 = L29_2 + L37_2
    end
    L31_2 = L26_2
    L30_2 = L26_2.findSkinWidget
    L32_2 = "HScroll"
    L30_2 = L30_2(L31_2, L32_2)
    L30_2.visible = false
    L30_2 = MyGUI
    L30_2 = L30_2.IntSize
    L31_2 = L29_2 + 6
    L32_2 = L25_2.height
    L30_2 = L30_2(L31_2, L32_2)
    L25_2.size = L30_2
    L30_2 = MyGUI
    L30_2 = L30_2.IntSize
    L31_2 = L29_2 + 6
    L32_2 = L26_2.canvasSize
    L32_2 = L32_2.height
    L30_2 = L30_2(L31_2, L32_2)
    L26_2.canvasSize = L30_2
  end
  L15_2 = L5_1.item_requests
  L15_2 = L15_2.by_league
  L16_2 = A0_2.level
  L15_2 = L15_2[L16_2]
  L16_2 = {}
  L17_2 = {}
  L18_2 = pairs
  L19_2 = L15_2.categories
  L19_2 = L19_2.by_category
  L18_2, L19_2, L20_2 = L18_2(L19_2)
  for L21_2, L22_2 in L18_2, L19_2, L20_2 do
    L23_2 = {}
    L24_2 = ipairs
    L25_2 = L22_2.qualities
    L24_2, L25_2, L26_2 = L24_2(L25_2)
    for L27_2, L28_2 in L24_2, L25_2, L26_2 do
      L29_2 = table
      L29_2 = L29_2.insert
      L30_2 = L23_2
      L31_2 = L28_2
      L29_2(L30_2, L31_2)
    end
    L24_2 = table
    L24_2 = L24_2.sort
    L25_2 = L23_2
    
    function L26_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.quality
      L3_3 = A1_3.quality
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L24_2(L25_2, L26_2)
    L24_2 = ipairs
    L25_2 = L23_2
    L24_2, L25_2, L26_2 = L24_2(L25_2)
    for L27_2, L28_2 in L24_2, L25_2, L26_2 do
      L29_2 = L28_2.request
      if L29_2 then
        L29_2 = L28_2.request
        if L29_2 ~= 0 then
          L29_2 = table
          L29_2 = L29_2.insert
          L30_2 = L16_2
          L31_2 = {}
          L31_2.category = L21_2
          L32_2 = L28_2.quality
          L31_2.quality = L32_2
          L32_2 = L28_2.request
          L31_2.amount = L32_2
          L29_2(L30_2, L31_2)
        end
      end
      L29_2 = L28_2.send
      if L29_2 then
        L29_2 = L28_2.request
        if L29_2 ~= 0 then
          L29_2 = table
          L29_2 = L29_2.insert
          L30_2 = L17_2
          L31_2 = {}
          L31_2.category = L21_2
          L32_2 = L28_2.quality
          L31_2.quality = L32_2
          L32_2 = L28_2.send
          L31_2.amount = L32_2
          L29_2(L30_2, L31_2)
        end
      end
    end
  end
  L19_2 = A0_2
  L18_2 = A0_2.fill_requests
  L20_2 = A0_2.root
  L21_2 = L20_2
  L20_2 = L20_2.findWidget
  L22_2 = "request_panel"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = L16_2
  L18_2(L19_2, L20_2, L21_2)
  L19_2 = A0_2
  L18_2 = A0_2.fill_requests
  L20_2 = A0_2.root
  L21_2 = L20_2
  L20_2 = L20_2.findWidget
  L22_2 = "donate_panel"
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = L17_2
  L18_2(L19_2, L20_2, L21_2)
end

L13_1.fill_data = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  while true do
    L4_2 = A1_2
    L3_2 = A1_2.getChildCount
    L3_2 = L3_2(L4_2)
    if not (0 < L3_2) then
      break
    end
    L3_2 = MyGUI
    L3_2 = L3_2.Gui
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.destroyWidget
    L6_2 = A1_2
    L5_2 = A1_2.getChildAt
    L7_2 = 0
    L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2, L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  end
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = A2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = MyGUI
    L9_2 = L9_2.LayoutManager
    L9_2 = L9_2.getInstancePtr
    L9_2 = L9_2()
    L10_2 = L9_2
    L9_2 = L9_2.loadLayout
    L11_2 = "ui/chest_info/pico_item_cell.layout"
    L12_2 = ""
    L13_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L9_2 = L9_2[1]
    L10_2 = MyGUI
    L10_2 = L10_2.IntPoint
    L11_2 = L9_2.position
    L11_2 = L11_2.left
    L11_2 = L11_2 + L3_2
    L12_2 = L9_2.position
    L12_2 = L12_2.top
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.position = L10_2
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = L9_2.size
    L11_2 = L11_2.width
    L11_2 = L11_2 - 4
    L12_2 = L9_2.size
    L12_2 = L12_2.height
    L12_2 = L12_2 - 4
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.size = L10_2
    L10_2 = L8_2.category
    L11_2 = L2_1.item_category_types
    L11_2 = L11_2.soul_stone
    if L10_2 == L11_2 then
      L11_2 = L9_2
      L10_2 = L9_2.findWidget
      L12_2 = "icon"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = images
      L11_2 = L11_2.icons
      L11_2 = L11_2.loot
      L11_2 = L11_2.icon_sphere
      L10_2.image = L11_2
      L12_2 = L9_2
      L11_2 = L9_2.findSkinWidget
      L13_2 = "item_container"
      L11_2 = L11_2(L12_2, L13_2)
      L11_2.visible = false
    else
      L10_2 = L7_1.fill_variant_layout
      L11_2 = L9_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
    L11_2 = L9_2
    L10_2 = L9_2.findWidget
    L12_2 = "amount"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = "x"
    L12_2 = L6_1.int_to_string
    L13_2 = L8_2.amount
    L12_2 = L12_2(L13_2)
    L11_2 = L11_2 .. L12_2
    L10_2.caption = L11_2
    L11_2 = L9_2.size
    L11_2 = L11_2.width
    L3_2 = L3_2 + L11_2
  end
end

L13_1.fill_requests = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L13_1.on_ok_MouseButtonClick = L17_1
return L13_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = 36
L6_1 = 10
L7_1 = L0_1.class
L8_1 = L2_1
L7_1 = L7_1(L8_1)
L7_1.name = "guild_guild_challenge_cup_info_modal"

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/guild/guild_challenge_cup_info_window.layout"
  A0_2.guild_controller = A1_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_list
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.scrollBegin
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2.cup_popup
    if L0_3 then
      L0_3 = A0_2.cup_popup
      L1_3 = L0_3
      L0_3 = L0_3.hide
      L0_3(L1_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L7_1.on_show = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L1_2 = A0_2.cup_popup
  if not L1_2 then
    L1_2 = L4_1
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
    A0_2.cup_popup = L1_2
  end
  L1_2 = A0_2.guild_controller
  L1_2 = L1_2.guild
  L1_2 = L1_2.challenges_cups
  L2_2 = A0_2.guild_controller
  L2_2 = L2_2.guild
  L2_2 = L2_2.boss_cups
  L3_2 = A0_2.guild_controller
  L3_2 = L3_2.guild
  L3_2 = L3_2.clanwar_cups
  L4_2 = A0_2.guild_controller
  L4_2 = L4_2.guild
  L4_2 = L4_2.festive_cups
  L5_2 = L1_1.merge_guild_cups
  L6_2 = {}
  L6_2.challenges = L1_2
  L6_2.boss = L2_2
  L6_2.clanwar = L3_2
  L6_2.festive = L4_2
  L7_2 = A0_2.guild_controller
  L7_2 = L7_2.guild
  L7_2 = L7_2.depths_chaos_event_cups
  L6_2.depths_chaos_event = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "challenges_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "scroll_w"
  L7_2 = L7_2(L8_2, L9_2)
  if L6_2 then
    L8_2 = #L5_2
    if 0 < L8_2 then
      L8_2 = {}
      L9_2 = L6_2.width
      L10_2 = #L5_2
      L10_2 = L10_2 * 70
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L6_2.size = L8_2
      L8_2 = MyGUI
      L8_2 = L8_2.IntSize
      L9_2 = L7_2.canvasSize
      L9_2 = L9_2.width
      L10_2 = #L5_2
      L10_2 = L10_2 * 70
      L10_2 = 6 + L10_2
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.canvasSize = L8_2
    end
  end
  L8_2 = ipairs
  L9_2 = L5_2 or L9_2
  if not L5_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    if L6_2 then
      L13_2 = L11_2 - 1
      L13_2 = L13_2 * 64
      L15_2 = L6_2
      L14_2 = L6_2.createWidget
      L16_2 = "TextWidget"
      L17_2 = "nx_label_h2"
      L18_2 = MyGUI
      L18_2 = L18_2.IntCoord
      L19_2 = 0
      L20_2 = 4 + L13_2
      L21_2 = 448
      L22_2 = 14
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L19_2 = MyGUI
      L19_2 = L19_2.Align
      L20_2 = "Center"
      L19_2 = L19_2(L20_2)
      L20_2 = ""
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L15_2 = L3_1.challenge_seasons
      L15_2 = L15_2.by_id
      L16_2 = L12_2.season_id
      L15_2 = L15_2[L16_2]
      L16_2 = L0_1.format
      L17_2 = {}
      L18_2 = TRSTR
      L19_2 = "challenge.info.season_text."
      L20_2 = L15_2.name
      L19_2 = L19_2 .. L20_2
      L18_2 = L18_2[L19_2]
      L17_2[1] = L18_2
      L16_2 = L16_2(L17_2)
      L14_2.caption = L16_2
      L14_2.visible = true
      L17_2 = L6_2
      L16_2 = L6_2.createWidget
      L18_2 = "Widget"
      L19_2 = "nx_common_panel_line"
      L20_2 = MyGUI
      L20_2 = L20_2.IntCoord
      L21_2 = 6
      L22_2 = 28 + L13_2
      L23_2 = 444
      L24_2 = 24
      L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
      L21_2 = MyGUI
      L21_2 = L21_2.Align
      L22_2 = "Center"
      L21_2 = L21_2(L22_2)
      L22_2 = ""
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
      L16_2.visible = true
      L17_2 = L1_1.merge_same_cups_array
      L18_2 = L12_2.cups
      L17_2 = L17_2(L18_2)
      L12_2.cups = L17_2
      L17_2 = math
      L17_2 = L17_2.min
      L18_2 = L6_1
      L19_2 = L12_2.cups
      L19_2 = #L19_2
      L17_2 = L17_2(L18_2, L19_2)
      L18_2 = 1
      L19_2 = L17_2
      L20_2 = 1
      for L21_2 = L18_2, L19_2, L20_2 do
        L22_2 = L12_2.cups
        L22_2 = L22_2[L21_2]
        L23_2 = L6_2.size
        L23_2 = L23_2.width
        L24_2 = L5_1
        L24_2 = L24_2 + 6
        L24_2 = L17_2 * L24_2
        L23_2 = L23_2 - L24_2
        L23_2 = L23_2 / 2
        L24_2 = L21_2 - 1
        L25_2 = L5_1
        L25_2 = 6 + L25_2
        L24_2 = L24_2 * L25_2
        L23_2 = L23_2 + L24_2
        L24_2 = L1_1.create_guild_cup_widget
        L25_2 = L6_2
        L26_2 = {}
        L27_2 = A0_2.cup_popup
        L26_2.popup = L27_2
        L26_2.cup = L22_2
        L26_2.skin = "nx_guild_challenge_cup_league"
        L27_2 = {}
        L28_2 = L23_2
        L29_2 = 22 + L13_2
        L27_2[1] = L28_2
        L27_2[2] = L29_2
        L26_2.pos = L27_2
        L27_2 = {}
        L28_2 = L5_1
        L29_2 = L5_1
        L27_2[1] = L28_2
        L27_2[2] = L29_2
        L26_2.size = L27_2
        L26_2.text_size = "nx_label_h4"
        L24_2(L25_2, L26_2)
      end
    end
  end
end

L7_1.setup_list = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.cup_popup
  if L1_2 then
    L1_2 = A0_2.cup_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.on_close = L8_1
return L7_1

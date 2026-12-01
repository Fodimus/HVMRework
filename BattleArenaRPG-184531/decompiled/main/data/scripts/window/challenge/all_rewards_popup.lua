local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.rewards_fill"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.guild.battle_pass.reward_popup"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rune_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L5_1
  L7_2 = L4_2
  L6_2 = L4_2.loadLayout
  L8_2 = "ui/challenge/all_reward_popup.layout"
  L9_2 = ""
  L10_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L6_2[1]
  L5_2 = L5_2(L6_2)
  A0_2.root = L5_2
  L5_2 = assert
  L6_2 = A2_2
  L5_2 = L5_2(L6_2)
  A0_2._window = L5_2
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L2_1.show
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L6_1.show = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "title"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "content"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "rewards_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "info_lb"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.destroyAllChilds
  L7_2(L8_2)
  L7_2 = 6
  L8_2 = 0
  L9_2 = {}
  L9_2.x = 0
  L9_2.y = 0
  L10_2 = ipairs
  L11_2 = A1_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.conf
    if not L15_2 then
      L15_2 = {}
    end
    L16_2 = nil
    L17_2 = L14_2.type
    L18_2 = L3_1.extra_reward_type
    L18_2 = L18_2.rune_rnd
    if L17_2 == L18_2 then
      L18_2 = L5_2
      L17_2 = L5_2.createWidget
      L19_2 = "Widget"
      L20_2 = "nx_rune_32"
      L21_2 = MyGUI
      L21_2 = L21_2.IntCoord
      L22_2 = L9_2.x
      L23_2 = L9_2.y
      L23_2 = L23_2 - 4
      L24_2 = 32
      L25_2 = 32
      L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
      L22_2 = MyGUI
      L22_2 = L22_2.Align
      L22_2 = L22_2()
      L23_2 = ""
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      L16_2 = L17_2
      L17_2 = L4_1.fill_rnd_rune
      L18_2 = L16_2
      L19_2 = {}
      L20_2 = L3_1.extra_reward_type
      L20_2 = L20_2.rune_rnd
      L19_2.type = L20_2
      L20_2 = L14_2.amount
      L19_2.amount = L20_2
      L20_2 = tonumber
      L21_2 = L14_2.tag
      L20_2 = L20_2(L21_2)
      L19_2.quality = L20_2
      L17_2(L18_2, L19_2)
    else
      L17_2 = L14_2.type
      L18_2 = L3_1.extra_reward_type
      L18_2 = L18_2.pair_chest
      if L17_2 == L18_2 then
        L17_2 = L1_1.create_pair_chest_item
        L18_2 = L5_2
        L19_2 = {}
        L20_2 = L14_2.id
        L19_2.id = L20_2
        L20_2 = {}
        L20_2.skin = "nx_challenge_reward_quantum_chest"
        L20_2.position = L9_2
        L21_2 = true
        L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
        L16_2 = L17_2
      else
        L17_2 = L14_2.type
        L18_2 = L3_1.extra_reward_type
        L18_2 = L18_2.legend_titan_soul_stone_rnd
        if L17_2 ~= L18_2 then
          L17_2 = L14_2.type
          L18_2 = L3_1.extra_reward_type
          L18_2 = L18_2.titan_soul_stone_rnd
          if L17_2 ~= L18_2 then
            goto lbl_141
          end
        end
        L18_2 = L5_2
        L17_2 = L5_2.createWidget
        L19_2 = "Widget"
        L20_2 = "titan_soul_stone_30"
        L21_2 = MyGUI
        L21_2 = L21_2.IntCoord
        L22_2 = L9_2.x
        L22_2 = L22_2 + 1
        L23_2 = L9_2.y
        L23_2 = L23_2 - 3
        L24_2 = 30
        L25_2 = 30
        L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
        L22_2 = MyGUI
        L22_2 = L22_2.Align
        L22_2 = L22_2()
        L23_2 = ""
        L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
        L16_2 = L17_2
        L17_2 = L14_2.type
        L18_2 = L3_1.extra_reward_type
        L18_2 = L18_2.legend_titan_soul_stone_rnd
        if L17_2 == L18_2 then
          L17_2 = images
          L17_2 = L17_2.icons
          L17_2 = L17_2.loot
          L17_2 = L17_2.icon_legend_titan_sphere
          if L17_2 then
            goto lbl_129
          end
        end
        L17_2 = images
        L17_2 = L17_2.icons
        L17_2 = L17_2.loot
        L17_2 = L17_2.icon_titan_sphere
        ::lbl_129::
        L19_2 = L16_2
        L18_2 = L16_2.findSkinWidget
        L20_2 = "icon_stone"
        L18_2 = L18_2(L19_2, L20_2)
        L18_2.image = L17_2
        L19_2 = L16_2
        L18_2 = L16_2.findSkinWidget
        L20_2 = "x_value"
        L18_2 = L18_2(L19_2, L20_2)
        L19_2 = "x"
        L20_2 = L14_2.amount
        L19_2 = L19_2 .. L20_2
        L18_2.caption = L19_2
        goto lbl_207
        ::lbl_141::
        L17_2 = L14_2.type
        L18_2 = L3_1.extra_reward_type
        L18_2 = L18_2.legend_soul_stone_rnd
        if L17_2 ~= L18_2 then
          L17_2 = L14_2.type
          L18_2 = L3_1.extra_reward_type
          L18_2 = L18_2.soul_stone_rnd
          if L17_2 ~= L18_2 then
            goto lbl_200
          end
        end
        L18_2 = L5_2
        L17_2 = L5_2.createWidget
        L19_2 = "Widget"
        L20_2 = "nx_item_drop_24x24"
        L21_2 = MyGUI
        L21_2 = L21_2.IntCoord
        L22_2 = L9_2.x
        L23_2 = L9_2.y
        L24_2 = 24
        L25_2 = 24
        L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
        L22_2 = MyGUI
        L22_2 = L22_2.Align
        L22_2 = L22_2()
        L23_2 = ""
        L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
        L16_2 = L17_2
        L17_2 = L14_2.type
        L18_2 = L3_1.extra_reward_type
        L18_2 = L18_2.legend_soul_stone_rnd
        if L17_2 == L18_2 then
          L17_2 = images
          L17_2 = L17_2.icons
          L17_2 = L17_2.loot
          L17_2 = L17_2.icon_legend_sphere
          if L17_2 then
            goto lbl_182
          end
        end
        L17_2 = images
        L17_2 = L17_2.icons
        L17_2 = L17_2.loot
        L17_2 = L17_2.icon_sphere
        ::lbl_182::
        L19_2 = L16_2
        L18_2 = L16_2.findSkinWidget
        L20_2 = "icon"
        L18_2 = L18_2(L19_2, L20_2)
        L18_2.image = L17_2
        L19_2 = L16_2
        L18_2 = L16_2.findSkinWidget
        L20_2 = "x_value"
        L18_2 = L18_2(L19_2, L20_2)
        L19_2 = "x"
        L20_2 = L14_2.amount
        L19_2 = L19_2 .. L20_2
        L18_2.caption = L19_2
        L19_2 = MyGUI
        L19_2 = L19_2.IntPoint
        L20_2 = L18_2.left
        L21_2 = 17
        L19_2 = L19_2(L20_2, L21_2)
        L18_2.position = L19_2
        goto lbl_207
        ::lbl_200::
        L17_2 = L1_1.create_mini_reward_item
        L18_2 = L5_2
        L19_2 = L14_2
        L20_2 = L9_2
        L21_2 = L15_2
        L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
        L16_2 = L17_2
      end
    end
    ::lbl_207::
    L17_2 = L9_2.x
    L18_2 = L16_2.width
    L17_2 = L17_2 + L18_2
    L17_2 = L17_2 + 3
    L9_2.x = L17_2
    L17_2 = L15_2.text_color
    if L17_2 then
      L18_2 = L16_2
      L17_2 = L16_2.findSkinWidget
      L19_2 = "x_value"
      L17_2 = L17_2(L18_2, L19_2)
      L18_2 = MyGUI
      L18_2 = L18_2.LanguageManager
      L18_2 = L18_2.getOnlyText
      L19_2 = L17_2.caption
      L18_2 = L18_2(L19_2)
      L19_2 = L15_2.text_color
      L20_2 = L18_2
      L19_2 = L19_2 .. L20_2
      L17_2.caption = L19_2
    end
  end
  L10_2 = L9_2.x
  L11_2 = math
  L11_2 = L11_2.max
  L12_2 = 180
  L13_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = TRSTR
  L12_2 = L12_2["season_battle.all_rewards"]
  L3_2.caption = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = 0
  L14_2 = 0
  L12_2 = L12_2(L13_2, L14_2)
  L3_2.position = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntSize
  L13_2 = L11_2
  L14_2 = L3_2.textSize
  L14_2 = L14_2.height
  L12_2 = L12_2(L13_2, L14_2)
  L3_2.size = L12_2
  L12_2 = L3_2.top
  L13_2 = L3_2.height
  L12_2 = L12_2 + L13_2
  L12_2 = L12_2 + L7_2
  L13_2 = MyGUI
  L13_2 = L13_2.IntPoint
  L14_2 = L11_2 - L10_2
  L14_2 = L14_2 / 2
  L15_2 = L12_2
  L13_2 = L13_2(L14_2, L15_2)
  L5_2.position = L13_2
  L13_2 = MyGUI
  L13_2 = L13_2.IntSize
  L14_2 = L10_2
  L15_2 = 40
  L13_2 = L13_2(L14_2, L15_2)
  L5_2.size = L13_2
  L13_2 = L5_2.height
  L13_2 = L12_2 + L13_2
  L12_2 = L13_2 + L7_2
  if L6_2 and A2_2 then
    L6_2.visible = true
    L6_2.caption = A2_2
    L13_2 = MyGUI
    L13_2 = L13_2.IntPoint
    L14_2 = 0
    L15_2 = L12_2 - L7_2
    L15_2 = L15_2 - 6
    L13_2 = L13_2(L14_2, L15_2)
    L6_2.position = L13_2
    L13_2 = MyGUI
    L13_2 = L13_2.IntSize
    L14_2 = L11_2
    L15_2 = L6_2.textSize
    L15_2 = L15_2.height
    L13_2 = L13_2(L14_2, L15_2)
    L6_2.size = L13_2
    L13_2 = L6_2.height
    L13_2 = L12_2 + L13_2
    L12_2 = L13_2 + L7_2
  elseif L6_2 then
    L6_2.visible = false
  end
  L13_2 = MyGUI
  L13_2 = L13_2.IntPoint
  L14_2 = 12
  L15_2 = 12
  L13_2 = L13_2(L14_2, L15_2)
  L4_2.position = L13_2
  L13_2 = MyGUI
  L13_2 = L13_2.IntSize
  L14_2 = L11_2
  L15_2 = L12_2
  L13_2 = L13_2(L14_2, L15_2)
  L4_2.size = L13_2
  L13_2 = A0_2.root
  L13_2 = L13_2.widget
  L14_2 = MyGUI
  L14_2 = L14_2.IntSize
  L15_2 = L4_2.width
  L15_2 = L15_2 + 18
  L16_2 = L12_2 + 5
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.size = L14_2
end

L6_1.update_info = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L6_1.close = L7_1
return L6_1

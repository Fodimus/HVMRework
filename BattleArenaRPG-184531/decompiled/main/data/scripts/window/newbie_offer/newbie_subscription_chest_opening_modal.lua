local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.chest.chest_opening_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L3_1.name = "newbie_subscription_chest_opening"

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.layout = "ui/chests/currency_opening_window.layout"
end

L3_1._init = L4_1

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = L1_2.absolutePosition
  L3_2 = L3_2.left
  L3_2 = L3_2 + 282
  L4_2 = L1_2.absolutePosition
  L4_2 = L4_2.top
  L4_2 = L4_2 + 90
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.chest_pos = L2_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.prepare_gui
  L3_2 = A0_2
  L4_2, L5_2 = ...
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = L2_2.left
  L5_2 = 280
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.position = L3_2
end

L3_1.prepare_gui = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L1_2.gold = "add_gold_label_button"
  L1_2.gems = "add_crystals_label_button"
  A0_2.money_widgets = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "currency_label_root"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L3_1.prepare_money_widgets = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2.rewards
  L3_2 = {}
  L4_2 = 69
  L5_2 = 75
  L6_2 = {}
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = L2_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = ipairs
    L14_2 = L12_2
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L7_2 = L7_2 + 1
    end
  end
  L8_2 = A0_2.data
  L8_2 = L8_2.multiple_chests
  if L8_2 then
    L8_2 = max_items
    if L7_2 > L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2.clean_rewards
      L10_2 = L2_2
      L11_2 = A1_2
      L12_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
      L7_2 = L8_2
    end
  end
  L8_2 = math
  L8_2 = L8_2.max
  L9_2 = L7_2 - 7
  L10_2 = 2
  L8_2 = L8_2(L9_2, L10_2)
  L6_2[1] = L8_2
  L8_2 = L6_2[1]
  L8_2 = L7_2 - L8_2
  L6_2[2] = L8_2
  L3_2[1] = 0
  L3_2[2] = 75
  L8_2 = {}
  A0_2.items_positions = L8_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "container"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = 0
  L10_2 = 0
  L11_2 = 0
  L12_2 = 1
  L13_2 = L7_2
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L16_2 = L6_2[L9_2]
    if L16_2 then
      L16_2 = L6_2[L9_2]
      if not (L16_2 < 1) then
        goto lbl_74
      end
    end
    L9_2 = L9_2 + 1
    L16_2 = L6_2[L9_2]
    L16_2 = L16_2 * L4_2
    L17_2 = math
    L17_2 = L17_2.floor
    L18_2 = L8_2.width
    L18_2 = L18_2 - L16_2
    L18_2 = L18_2 / 2
    L17_2 = L17_2(L18_2)
    L10_2 = L17_2
    L11_2 = L3_2[L9_2]
    ::lbl_74::
    L16_2 = A0_2.items_positions
    L17_2 = {}
    L18_2 = math
    L18_2 = L18_2.floor
    L19_2 = L4_2 / 2
    L19_2 = L10_2 + L19_2
    L18_2 = L18_2(L19_2)
    L19_2 = math
    L19_2 = L19_2.floor
    L20_2 = L5_2 / 2
    L20_2 = L11_2 + L20_2
    L19_2, L20_2 = L19_2(L20_2)
    L17_2[1] = L18_2
    L17_2[2] = L19_2
    L17_2[3] = L20_2
    L16_2[L15_2] = L17_2
    L10_2 = L10_2 + L4_2
    L16_2 = L6_2[L9_2]
    L16_2 = L16_2 - 1
    L6_2[L9_2] = L16_2
  end
end

L3_1.build_positions = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = {}
  L3_2 = "newbie_subscription_chest"
  L4_2 = A0_2.chest
  L4_2 = L4_2.type
  L2_2.k1 = L4_2
  L4_2 = A0_2.chest
  L4_2 = L4_2.level
  L2_2.k2 = L4_2
  L2_2[1] = L3_2
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "chest_open"
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L2_1.stat_rewards
  L4_2 = A0_2.rewards
  L5_2 = L0_1.merge
  L6_2 = L2_2
  L7_2 = A1_2 or L7_2
  if not A1_2 then
    L7_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L3_1.send_stat = L4_1
return L3_1

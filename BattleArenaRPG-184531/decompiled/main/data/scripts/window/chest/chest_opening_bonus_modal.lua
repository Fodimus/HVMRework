local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.chest.chest_opening_base_modal"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L9_1
L10_1 = L10_1(L11_1)
L10_1.name = "chest_opening"

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.layout = "ui/chests/opening_window.layout"
  A0_2.mechanics = "mail_bonus"
end

L10_1._init = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.data
  L2_2 = L2_2.multiple_chests
  if L2_2 then
    L2_2 = MyGUI
    L2_2 = L2_2.IntPoint
    L3_2 = 0
    L4_2 = -10
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.position = L2_2
  end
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
  L3_2 = A0_2
  L2_2 = A0_2.update_price
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "more"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "more_panel_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.prepare_gui
  L3_2 = A0_2
  L4_2 = ...
  L2_2(L3_2, L4_2)
end

L10_1.prepare_gui = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = {}
  L1_2.gold = "add_gold_label_button"
  L1_2.gems = "add_crystals_label_button"
  A0_2.money_widgets = L1_2
end

L10_1.prepare_money_widgets = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.update_price = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.accept_hero
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.heroes_amount
  L3_2 = L3_2 - 1
  A0_2.heroes_amount = L3_2
  L3_2 = A0_2.heroes_amount
  if L3_2 <= 0 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "more"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.enabled = true
  end
  return L2_2
end

L10_1.accept_hero = L11_1
return L10_1

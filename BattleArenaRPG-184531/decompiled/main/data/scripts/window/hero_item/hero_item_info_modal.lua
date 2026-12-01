local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.hero_item.hero_item_modal"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)
L4_1.parent_visible = true
L4_1.name = "hero_get_item_info"

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.equip_item = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.err_msg_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["get_item.equip_block"]
  L2_2(L3_2, L4_2, L5_2)
end

L4_1.on_equip_MouseButtonClick = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.enchant_item = L5_1

function L5_1(A0_2, A1_2)
end

L4_1.on_enchant_MouseButtonClick = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "equip"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.stateSelected = false
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "enchant"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
end

L4_1.setup_equip_button = L5_1
return L4_1

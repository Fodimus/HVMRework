local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.modal_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.hero_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = L2_1.class
L7_1 = L3_1
L6_1 = L6_1(L7_1)
L6_1.parent_visible = true
L6_1.name = "already_have_titan"

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/alerts/already_have_titan.layout"
  L2_2 = A1_2.unit_def
  A0_2.unit_def = L2_2
  L2_2 = A1_2.stone_count
  A0_2.stone_count = L2_2
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_cell"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans
  L3_2 = A0_2.unit_def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2
  L2_2 = L2_2.dump
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.unit_def
  L2_2.def = L3_2
  L3_2 = L4_1.fill_layout
  L4_2 = L1_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = L5_1.get_unit_name
  L4_2 = A0_2.unit_def
  L4_2 = L4_2.id
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "description"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["alert.new_titan.already_has_format"]
  L6_2.hero = L3_2
  L8_2 = A0_2.stone_count
  L6_2.stone_count = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
end

L6_1.on_show = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L6_1.on_ok_MouseButtonClick = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L6_1.on_window_cancel_pressed = L7_1
return L6_1

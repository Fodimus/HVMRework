local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.bastion.defenders_list"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.container = A1_2
  A0_2.layout = "ui/bastion/class_requested.layout"
  A0_2.parent = A2_2
  L3_2 = A2_2.window
  A0_2.window = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.load_layout
  L3_2(L4_2)
  L3_2 = L2_1
  L4_2 = A0_2.root
  L5_2 = A0_2.parent
  L6_2 = "ui/bastion/requested_slot.layout"
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.defenders_list = L3_2
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = assert
  L2_2 = L1_1.loadLayout
  L3_2 = {}
  L4_2 = assert
  L5_2 = A0_2.layout
  L4_2 = L4_2(L5_2)
  L3_2.name = L4_2
  L4_2 = A0_2.container
  L3_2.parent = L4_2
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.root = L1_2
  L1_2 = L1_1.bindEvents
  L2_2 = A0_2.root
  L3_2 = A0_2.__index
  L4_2 = A0_2
  L5_2 = nil
  L6_2 = false
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
end

L3_1.load_layout = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.defenders_list
  L2_2 = L1_2
  L1_2 = L1_2.fill
  L1_2(L2_2)
end

L3_1.fill = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.container
  L1_2.visible = true
end

L3_1.activate = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.container
  L1_2.visible = false
end

L3_1.deactivate = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.on_hide = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.on_close = L4_1

function L4_1(A0_2, A1_2)
end

L3_1.update = L4_1

function L4_1(A0_2, A1_2)
end

L3_1.update_current_state = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.on_off_bnt_click
  L2_2(L3_2)
end

L3_1.on_off_bnt_MouseButtonClick = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill
  L1_2(L2_2)
end

L3_1.on_show_modal = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L3_1.get_need_notification = L4_1
return L3_1

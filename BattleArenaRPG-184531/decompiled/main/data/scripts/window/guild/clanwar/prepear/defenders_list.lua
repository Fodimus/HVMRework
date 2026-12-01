local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.notification_popup"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()
L4_1 = L0_1.class
L5_1 = require
L6_1 = "window.guild.clanwar.prepear.defender_class"
L5_1, L6_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1)
L3_1.slot_class = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  A0_2.window = A2_2
  A0_2.root = A1_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "defenders"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.container = L4_2
  L4_2 = L2_1
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/common/baloon_title.layout"
  L8_2 = ""
  L9_2 = A0_2.root
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L4_2 = L4_2(L5_2)
  A0_2.popup = L4_2
  L4_2 = A0_2.slot_class
  L4_2.layout = A3_2
  L4_2 = {}
  A0_2.slots = L4_2
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = 1
  L6_2 = L1_1.clanwar_squads_count
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A0_2.slot_class
    L10_2 = L8_2
    L11_2 = A0_2
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.load_layout
    L12_2 = A0_2.container
    L10_2(L11_2, L12_2)
    L10_2 = L9_2.root
    L10_2.position = L4_2
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.slots
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L10_2 = L4_2[2]
    L11_2 = tonumber
    L12_2 = A0_2.container
    L13_2 = L12_2
    L12_2 = L12_2.getUserString
    L14_2 = "Step"
    L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L10_2 = L10_2 + L11_2
    L4_2[2] = L10_2
  end
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.slots
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.fill
    L6_2(L7_2)
  end
end

L3_1.fill = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if A1_2 then
    L2_2 = A0_2.slots
    L2_2 = L2_2[A1_2]
    if L2_2 then
      goto lbl_16
    end
  end
  L2_2 = ipairs
  L3_2 = A0_2.slots
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.fill
    L7_2(L8_2)
  end
  goto lbl_20
  ::lbl_16::
  L2_2 = A0_2.slots
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2
  L2_2 = L2_2.fill
  L2_2(L3_2)
  ::lbl_20::
end

L3_1.update_defenders = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L3_1.on_hide = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L3_1.on_close = L4_1
return L3_1

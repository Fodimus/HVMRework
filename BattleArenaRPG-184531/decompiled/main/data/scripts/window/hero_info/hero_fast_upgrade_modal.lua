local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.item_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.parent_visible = true
L4_1.name = "fast_upgrade"

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/hero_info/fast_upgrade.layout"
  A0_2.items = A1_2
  A0_2.gold = A2_2
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.gold
  if L1_2 then
    L1_2 = A0_2.gold
    if 0 < L1_2 then
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "gold"
      L1_2 = L1_2(L2_2, L3_2)
      L2_2 = A0_2.gold
      L3_2 = TRSTR
      L3_2 = L3_2.icon_gold
      L2_2 = L2_2 .. L3_2
      L1_2.caption = L2_2
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.fill_items
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.resize
  L1_2(L2_2)
end

L4_1.on_show = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L3_1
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
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findSkinWidget
  L4_2 = "loot_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.delegate
  L4_2 = A0_2.items
  L5_2 = A0_2
  L6_2 = "nx_item_51x46"
  L7_2 = L2_2
  L8_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L2_2.delegate = L3_2
end

L4_1.fill_items = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  A0_2.accepted = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L4_1.on_ok_MouseButtonClick = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  if 3 < A1_2 then
    L2_2 = 20
    if L2_2 then
      goto lbl_7
    end
  end
  L2_2 = 0
  ::lbl_7::
  return L2_2
end

L4_1.size_up = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A0_2 then
    L2_2 = MyGUI
    L2_2 = L2_2.IntSize
    L3_2 = A0_2.size
    L3_2 = L3_2.width
    L4_2 = A0_2.size
    L4_2 = L4_2.height
    L4_2 = L4_2 + A1_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.size = L2_2
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A0_2 then
    L2_2 = MyGUI
    L2_2 = L2_2.IntPoint
    L3_2 = A0_2.position
    L3_2 = L3_2.left
    L4_2 = A0_2.position
    L4_2 = L4_2.top
    L4_2 = L4_2 + A1_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.position = L2_2
  end
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "ok"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.gold
  if L3_2 then
    L3_2 = A0_2.gold
    if not L3_2 then
      goto lbl_36
    end
    L3_2 = A0_2.gold
    if L3_2 ~= 0 then
      goto lbl_36
    end
  end
  L3_2 = {}
  L4_2 = L1_2
  L5_2 = L2_2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = pairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L6_1
    L10_2 = L8_2
    L11_2 = -16
    L9_2(L10_2, L11_2)
  end
  L4_2 = L5_1
  L5_2 = A0_2.root
  L6_2 = -16
  L4_2(L5_2, L6_2)
  ::lbl_36::
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = A0_2.items
  L4_2 = #L4_2
  L4_2 = L4_2 / 5
  L3_2 = L3_2(L4_2)
  if 1 < L3_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findSkinWidget
    L6_2 = "loot_list"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findSkinWidget
    L7_2 = "main_panel"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = {}
    L7_2 = L2_2
    L8_2 = L4_2
    L9_2 = L5_2
    L10_2 = A0_2.root
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L6_2[3] = L9_2
    L6_2[4] = L10_2
    L7_2 = math
    L7_2 = L7_2.min
    L8_2 = L3_2
    L9_2 = 3
    L7_2 = L7_2(L8_2, L9_2)
    L7_2 = L7_2 - 1
    L7_2 = L7_2 * 51
    L9_2 = A0_2
    L8_2 = A0_2.size_up
    L10_2 = L3_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2 = L7_2 + L8_2
    L8_2 = pairs
    L9_2 = L6_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L5_1
      L14_2 = L12_2
      L15_2 = L7_2
      L13_2(L14_2, L15_2)
    end
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = L1_2.position
    L9_2 = L9_2.left
    L10_2 = L1_2.position
    L10_2 = L10_2.top
    L10_2 = L10_2 + L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L1_2.position = L8_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.center_root
  L4_2(L5_2)
end

L4_1.resize = L7_1
return L4_1

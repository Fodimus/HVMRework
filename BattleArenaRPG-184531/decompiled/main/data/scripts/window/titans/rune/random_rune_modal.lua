local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.rune.random_rune_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.rune_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.parent_visible = true
L4_1.name = "random_titans_rune_modal"
L4_1.show_sound = "tinkle_click_06"
L5_1 = 3
L6_1 = 0.4
L7_1 = -30
L8_1 = 24
L9_1 = 4
L10_1 = 5

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L3_1.runes
    L9_2 = L9_2.by_id
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    if L9_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L2_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    else
      L10_2 = L3_1.titans_runes
      L10_2 = L10_2.by_id
      L11_2 = L8_2.id
      L9_2 = L10_2[L11_2]
      if L9_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L3_2
        L12_2 = L8_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  A0_2._runes = L3_2
  A0_2._other_runes = L2_2
end

L4_1.prepare_runes = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A2_2
  L6_2 = "ui/rune/drop_cell.layout"
  L5_2 = L5_2(L6_2)
  L6_2 = L2_1.fill_layout
  L7_2 = L5_2
  L8_2 = {}
  L9_2 = A1_2.id
  L8_2.id = L9_2
  L8_2.level = 1
  L9_2 = A1_2.amount
  L8_2.amount = L9_2
  L6_2(L7_2, L8_2)
  if A3_2 then
    L7_2 = L5_2
    L6_2 = L5_2.eventMouseButtonPressed
    
    function L8_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = L3_1.titans_runes
      L1_3 = L1_3.by_id
      L2_3 = A1_2.id
      L1_3 = L1_3[L2_3]
      L2_3 = TRSTR
      L3_3 = "rune."
      L4_3 = L1_3.group_id
      L5_3 = ".name"
      L3_3 = L3_3 .. L4_3 .. L5_3
      L2_3 = L2_3[L3_3]
      L3_3 = "\n"
      L4_3 = TRSTR
      L4_3 = L4_3["titans_rune.descr"]
      L2_3 = L2_3 .. L3_3 .. L4_3
      L3_3 = A3_2
      L4_3 = L3_3
      L3_3 = L3_3.show_baloon_popup
      L5_3 = A0_3
      L6_3 = L2_3
      L3_3(L4_3, L5_3, L6_3)
    end
    
    L6_2(L7_2, L8_2)
  end
  return L5_2
end

L4_1.create_item_widget = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._other_runes
  if L1_2 then
    L1_2 = A0_2._other_runes
    L1_2 = L1_2[1]
    if L1_2 then
      L1_2 = require
      L2_2 = "window.rune.random_rune_modal"
      L1_2 = L1_2(L2_2)
      L2_2 = L1_2
      L3_2 = A0_2._other_runes
      L4_2 = A0_2.drop
      L5_2 = true
      L2_2 = L2_2(L3_2, L4_2, L5_2)
      L4_2 = L2_2
      L3_2 = L2_2.show
      L3_2(L4_2)
    end
  end
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = ui_event_sound
  L2_2 = "tap_gui"
  L1_2(L2_2)
end

L4_1.on_close = L11_1
return L4_1

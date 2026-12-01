local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.rules_modal"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L2_1.name = "rules_btn_modal"
L3_1 = {}
L4_1 = "rules_first_btn"
L5_1 = "rules_second_btn"
L6_1 = "rules_third_btn"
L3_1[1] = L4_1
L3_1[2] = L5_1
L3_1[3] = L6_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L2_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = A1_2
  L3_2 = L3_1
  A0_2.rules_info_bnt = L3_2
  L3_2 = A2_2.title
  A0_2.title = L3_2
  L3_2 = A2_2.text
  A0_2.text = L3_2
  L3_2 = A2_2.rules_info_text
  A0_2.rules_info_text = L3_2
end

L2_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = A0_2.rules_info_bnt
  L3_2 = L3_2[1]
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.stateSelected = true
end

L2_1.on_show = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2.rules_info_bnt
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2.stateSelected = false
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = A0_2.rules_info_bnt
  L4_2 = L4_2[A1_2]
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.stateSelected = true
  L3_2 = A0_2.rules_info_text
  L3_2 = L3_2[A1_2]
  A0_2.text = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "text_info"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.text
  L3_2.caption = L4_2
end

L2_1.info_button_click = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.info_button_click
  L3_2 = 1
  L1_2(L2_2, L3_2)
end

L2_1.on_rules_first_btn_MouseButtonClick = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.info_button_click
  L3_2 = 2
  L1_2(L2_2, L3_2)
end

L2_1.on_rules_second_btn_MouseButtonClick = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.info_button_click
  L3_2 = 3
  L1_2(L2_2, L3_2)
end

L2_1.on_rules_third_btn_MouseButtonClick = L4_1
return L2_1

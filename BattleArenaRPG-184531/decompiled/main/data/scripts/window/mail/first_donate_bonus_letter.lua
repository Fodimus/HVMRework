local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.mail.letter"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.item_cell"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.item_icon
  if L1_2 then
    L1_2 = A0_2.layout
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "item_icon"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
    L2_2 = A0_2
    L1_2 = A0_2.get_rewards
    L1_2 = L1_2(L2_2)
    L2_2 = L3_1.fill_layout
    L3_2 = A0_2.layout
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "item_icon"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L1_2[1]
    L5_2 = false
    L2_2(L3_2, L4_2, L5_2)
  else
    L1_2 = A0_2.layout
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "letter_icon"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
  end
end

L4_1.build_icon = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.findSkinWidget
  L3_2 = "item_icon"
  L1_2 = L1_2(L2_2, L3_2)
  return L1_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.setup
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "get_button"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = true
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = require
    L2_3 = "ui.scene_manager"
    L1_3 = L1_3(L2_3)
    L2_3 = L5_1
    L3_3 = A0_2.layout
    L2_3 = L2_3(L3_3)
    L3_3 = L1_1.drop_widget
    L4_3 = L2_3
    L5_3 = L1_3.current_scene
    L3_3(L4_3, L5_3)
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.on_btn_click
    L5_3 = A0_3
    L3_3(L4_3, L5_3)
  end
  
  L4_2 = L1_1.setup_button_click
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L4_1.setup = L6_1
return L4_1

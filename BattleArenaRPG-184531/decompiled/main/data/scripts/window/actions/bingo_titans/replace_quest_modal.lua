local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.actions"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)
L5_1.parent_visible = true

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/actions/bingo_titans/replace_quest.layout"
  A0_2.timer = 0
  A0_2.price = A1_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "top_text_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["bingo_titans.replace_text1"]
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "bot_text_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["bingo_titans.replace_text2"]
  L1_2.caption = L2_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.resources
  L1_2 = L1_2.gems
  L2_2 = A0_2.price
  if L1_2 >= L2_2 then
    L2_2 = ""
    if L2_2 then
      goto lbl_32
    end
  end
  L2_2 = L3_1.colors
  L2_2 = L2_2.insufficient
  ::lbl_32::
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "buy_button"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["bingo_titans.replace_quest_for"]
  L7_2 = L2_2
  L8_2 = A0_2.price
  L9_2 = "#ffffff"
  L10_2 = TRSTR
  L10_2 = L10_2.icon_gems
  L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
  L5_2.price = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
end

L5_1.on_show = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gems
  L4_2 = A0_2.price
  if L3_2 < L4_2 then
    L4_2 = L4_1.need_more_gems
    L5_2 = {}
    L5_2.text_format = "actions.not_enought_resource_for_buy_bingo_skip_format"
    L6_2 = A0_2.price
    L5_2.cost = L6_2
    
    function L6_2()
      local L0_3, L1_3, L2_3
      L0_3 = L2_2.model
      L0_3 = L0_3.user
      L0_3 = L0_3.resources
      L0_3 = L0_3.gems
      L1_3 = A0_2.price
      if L0_3 >= L1_3 then
        A0_2.bought = true
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.close
        L1_3(L2_3)
      else
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.close
        L1_3(L2_3)
      end
    end
    
    L5_2.wait_callback = L6_2
    L4_2(L5_2)
  else
    A0_2.bought = true
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
  end
end

L5_1.on_buy_button_MouseButtonClick = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L5_1.on_close_button_MouseButtonClick = L6_1
return L5_1

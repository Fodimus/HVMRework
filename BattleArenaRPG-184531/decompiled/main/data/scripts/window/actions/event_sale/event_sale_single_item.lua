local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.actions.event_sale.event_sale_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.item_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rune_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L3_1
L9_1 = L9_1(L10_1)

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L9_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A2_2.rewards
  A0_2.reward = L4_2
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.has_quantum_converter
  if L1_2 then
    L1_2 = "ui/actions/event_sale/event_sale_single_items_big.layout"
    if L1_2 then
      goto lbl_8
    end
  end
  L1_2 = "ui/actions/event_sale/event_sale_single_items.layout"
  ::lbl_8::
  return L1_2
end

L9_1.get_layout = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L2_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L4_2 = L1_2
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_common_info
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "icon_container"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L3_2 = A0_2.reward
  L3_2 = L3_2[1]
  if L3_2 then
    L5_2 = L2_2
    L4_2 = L2_2.findWidget
    L6_2 = "rune_container"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L2_2
    L5_2 = L2_2.findWidget
    L7_2 = "item_container"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L3_2.type
    L7_2 = L1_1.extra_reward_type
    L7_2 = L7_2.rune_rnd
    if L6_2 == L7_2 then
      L7_2 = L4_2
      L6_2 = L4_2.destroyAllChilds
      L6_2(L7_2)
      L4_2.visible = true
      L5_2.visible = false
      L6_2 = L7_1.fill_rnd_rune
      L7_2 = L4_2
      L8_2 = {}
      L9_2 = L3_2.type
      L8_2.type = L9_2
      L9_2 = L3_2.amount
      L8_2.amount = L9_2
      L9_2 = tonumber
      L10_2 = L3_2.tag
      L9_2 = L9_2(L10_2)
      L8_2.quality = L9_2
      L6_2(L7_2, L8_2)
    else
      L6_2 = L3_2.type
      L7_2 = L1_1.reward_type
      L7_2 = L7_2.paragon_mana
      if L6_2 ~= L7_2 then
        L6_2 = L3_2.type
        L7_2 = L1_1.reward_type
        L7_2 = L7_2.essence
        if L6_2 ~= L7_2 then
          goto lbl_92
        end
      end
      L6_2 = L5_1.resource_cell
      L7_2 = L5_2
      L8_2 = {}
      L9_2 = L1_1.reward_type
      L9_2 = L9_2._tostring
      L10_2 = L3_2.type
      L9_2 = L9_2[L10_2]
      L8_2.resource_name = L9_2
      L9_2 = L3_2.amount
      L8_2.amount = L9_2
      L6_2(L7_2, L8_2)
      L7_2 = L5_2
      L6_2 = L5_2.findSkinWidget
      L8_2 = "x_value"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = "x"
      L8_2 = L3_2.amount
      L7_2 = L7_2 .. L8_2
      L6_2.caption = L7_2
      L7_2 = L5_2
      L6_2 = L5_2.setUserString
      L8_2 = "create_fireworks"
      L9_2 = L1_1.reward_type
      L9_2 = L9_2._tostring
      L10_2 = L3_2.type
      L9_2 = L9_2[L10_2]
      L6_2(L7_2, L8_2, L9_2)
      L7_2 = L5_2
      L6_2 = L5_2.setUserString
      L8_2 = "item_amount"
      L9_2 = tostring
      L10_2 = L3_2.amount
      L9_2, L10_2 = L9_2(L10_2)
      L6_2(L7_2, L8_2, L9_2, L10_2)
      L7_2 = L5_2
      L6_2 = L5_2.setUserString
      L8_2 = "dnt_destroy"
      L9_2 = "true"
      L6_2(L7_2, L8_2, L9_2)
      goto lbl_102
      ::lbl_92::
      L4_2.visible = false
      L5_2.visible = true
      L6_2 = L5_1.fill_layout
      L7_2 = L5_2
      L8_2 = {}
      L9_2 = L3_2.id
      L8_2.id = L9_2
      L9_2 = L3_2.amount
      L8_2.amount = L9_2
      L6_2(L7_2, L8_2)
    end
  end
  ::lbl_102::
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "price_tb"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.is_available
  L5_2 = L5_2(L6_2)
  L4_2.stateSelected = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "old_price_tb"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
end

L9_1.fill_layout = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.fill_common_info
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.reward
  L1_2 = L1_2[1]
  if L1_2 then
    L2_2 = L1_2.type
    L3_2 = L1_1.extra_reward_type
    L3_2 = L3_2.rune_rnd
    if L2_2 == L3_2 then
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "element_name_tb"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = TRSTR
      L4_2 = "purchase."
      L5_2 = A0_2.def
      L5_2 = L5_2.id
      L6_2 = ".name"
      L4_2 = L4_2 .. L5_2 .. L6_2
      L3_2 = L3_2[L4_2]
      L2_2.caption = L3_2
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "descr_info"
      L2_2 = L2_2(L3_2, L4_2)
      L2_2.visible = true
      L3_2 = L6_1.setup_button_click
      L4_2 = L2_2
      
      function L5_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
        L0_3 = L8_1.quality_to_color
        L1_3 = tonumber
        L2_3 = L1_2.tag
        L1_3, L2_3, L3_3, L4_3, L5_3 = L1_3(L2_3)
        L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
        L1_3 = L8_1.quality_to_name
        L2_3 = tonumber
        L3_3 = L1_2.tag
        L2_3, L3_3, L4_3, L5_3 = L2_3(L3_3)
        L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
        L2_3 = "#ffffff"
        L0_3 = L0_3 .. L1_3 .. L2_3
        L1_3 = {}
        L1_3.color = "#ffffff"
        L2_3 = L0_1.format
        L3_3 = {}
        L4_3 = TRSTR
        L4_3 = L4_3["rnd_rune.quality"]
        L3_3.quality = L0_3
        L3_3[1] = L4_3
        L2_3 = L2_3(L3_3)
        L1_3.title = L2_3
        L2_3 = TRSTR
        L2_3 = L2_3["rune.descr"]
        L1_3.description = L2_3
        L2_3 = A0_2.window
        L3_3 = L2_3
        L2_3 = L2_3.show_reward_popup
        L4_3 = L2_2
        L5_3 = L1_3
        L2_3(L3_3, L4_3, L5_3)
      end
      
      L3_2(L4_2, L5_2)
    else
      L2_2 = L1_2.type
      L3_2 = L1_1.reward_type
      L3_2 = L3_2.essence
      if L2_2 ~= L3_2 then
        L2_2 = L1_2.type
        L3_2 = L1_1.reward_type
        L3_2 = L3_2.paragon_mana
        if L2_2 ~= L3_2 then
          goto lbl_83
        end
      end
      L2_2 = L1_1.reward_type
      L2_2 = L2_2._tostring
      L3_2 = L1_2.type
      L2_2 = L2_2[L3_2]
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "element_name_tb"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = TRSTR
      L4_2 = L4_2[L2_2]
      L3_2.caption = L4_2
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "descr_info"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.visible = true
      L4_2 = nil
      L5_2 = L1_2.type
      L6_2 = L1_1.reward_type
      L6_2 = L6_2.paragon_mana
      if L5_2 == L6_2 then
        L5_2 = TRSTR
        L4_2 = L5_2["paragon.popup.paragon_mana"]
      else
        L5_2 = TRSTR
        L6_2 = L2_2
        L7_2 = ".descr"
        L6_2 = L6_2 .. L7_2
        L4_2 = L5_2[L6_2]
      end
      L5_2 = L6_1.setup_button_click
      L6_2 = L3_2
      
      function L7_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = {}
        L0_3.color = "#ffffff"
        L1_3 = TRSTR
        L2_3 = L2_2
        L1_3 = L1_3[L2_3]
        L0_3.title = L1_3
        L1_3 = L4_2
        L0_3.description = L1_3
        L1_3 = A0_2.window
        L2_3 = L1_3
        L1_3 = L1_3.show_reward_popup
        L3_3 = L3_2
        L4_3 = L0_3
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L5_2(L6_2, L7_2)
      goto lbl_94
      ::lbl_83::
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "element_name_tb"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = TRSTR
      L4_2 = "item."
      L5_2 = L1_2.id
      L6_2 = ".name"
      L4_2 = L4_2 .. L5_2 .. L6_2
      L3_2 = L3_2[L4_2]
      L2_2.caption = L3_2
    end
  end
  ::lbl_94::
end

L9_1.fill_common_info = L10_1
return L9_1

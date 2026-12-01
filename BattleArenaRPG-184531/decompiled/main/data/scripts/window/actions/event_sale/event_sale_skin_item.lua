local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.actions.event_sale.event_sale_base"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rewards_fill"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.item_cell"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L7_1
L10_1 = L10_1(L11_1)

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L10_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A2_2.rewards
  A0_2.rewards = L4_2
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2.has_quantum_converter
  if L1_2 then
    L1_2 = "ui/actions/event_sale/event_sale_skin_item_big.layout"
    if L1_2 then
      goto lbl_8
    end
  end
  L1_2 = "ui/actions/event_sale/event_sale_skin_item.layout"
  ::lbl_8::
  return L1_2
end

L10_1.get_layout = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.fill_common_info
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.rewards
  L1_2 = L1_2[1]
  if L1_2 then
    L1_2 = A0_2.rewards
    L1_2 = L1_2[1]
    L1_2 = L1_2.id
    if L1_2 then
      goto lbl_17
    end
  end
  L1_2 = A0_2.rewards
  L1_2 = L1_2[1]
  L1_2 = L1_2.rewards_id
  ::lbl_17::
  if not L1_2 then
    return
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "element_name_tb"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "skin."
  L5_2 = L1_2
  L6_2 = ".name"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "skin_descr_info"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L6_1.setup_button_click
  L4_2 = L2_2
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = L1_1.skin_unlocks
    L0_3 = L0_3.by_id
    L1_3 = L1_2
    L0_3 = L0_3[L1_3]
    L1_3 = L0_1.format
    L2_3 = {}
    L3_3 = TRSTR
    L3_3 = L3_3["hero_skin.action_popup"]
    L2_3.line_space = "\n"
    L2_3.color = "#0fe7ff"
    L4_3 = "#ffffff"
    L5_3 = L3_1.int_to_string
    L6_3 = L0_3.price
    L5_3 = L5_3(L6_3)
    L6_3 = TRSTR
    L7_3 = "icon_"
    L8_3 = L2_1.currency
    L9_3 = L0_3.currency
    L8_3 = L8_3[L9_3]
    L7_3 = L7_3 .. L8_3
    L6_3 = L6_3[L7_3]
    L4_3 = L4_3 .. L5_3 .. L6_3
    L2_3.skin_coins = L4_3
    L2_3[1] = L3_3
    L1_3 = L1_3(L2_3)
    L2_3 = A0_2.window
    L3_3 = L2_3
    L2_3 = L2_3.show_popup
    L4_3 = L2_2
    L5_3 = L1_3
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L3_2(L4_2, L5_2)
end

L10_1.fill_common_info = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L4_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L4_2 = L1_2
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_common_info
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heap_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "icon_container"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L2_2.visible = false
  L4_2 = ipairs
  L5_2 = A0_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L3_2
    L9_2 = L3_2.findWidget
    L11_2 = "item_"
    L12_2 = L7_2
    L13_2 = "_container"
    L11_2 = L11_2 .. L12_2 .. L13_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 and L7_2 == 1 then
      L9_2.visible = true
      L10_2 = L8_1.fill_season_reward
      L11_2 = L9_2
      L12_2 = {}
      L13_2 = A0_2.reward
      if L13_2 then
        L13_2 = A0_2.reward
        L13_2 = L13_2.type
      end
      L12_2.reward_type = L13_2
      L13_2 = A0_2.reward
      L13_2 = L13_2.tag
      L12_2.reward_tag = L13_2
      L13_2 = A0_2.state
      L14_2 = L2_1.donate_state
      L14_2 = L14_2.available
      L13_2 = L13_2 ~= L14_2
      L12_2.completed = L13_2
      L13_2 = A0_2.reward
      L13_2 = L13_2.id
      L12_2.reward_id = L13_2
      L13_2 = A0_2.reward
      L13_2 = L13_2.amount
      L12_2.reward_amount = L13_2
      L13_2 = {}
      L14_2 = A0_2.multistate
      L13_2.multistate = L14_2
      L10_2(L11_2, L12_2, L13_2)
      L10_2 = L6_1.setup_button_click
      L12_2 = L3_2
      L11_2 = L3_2.findWidget
      L13_2 = "item_1_container"
      L11_2 = L11_2(L12_2, L13_2)
      
      function L12_2()
        local L0_3, L1_3, L2_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_icon_click
        L2_3 = L9_2
        L0_3(L1_3, L2_3)
      end
      
      L10_2(L11_2, L12_2)
    elseif L9_2 then
      L9_2.visible = true
      L10_2 = L9_1.fill_layout
      L11_2 = L9_2
      L12_2 = {}
      L13_2 = L8_2.id
      L12_2.id = L13_2
      L13_2 = L8_2.amount
      L12_2.amount = L13_2
      L10_2(L11_2, L12_2)
    end
  end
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

L10_1.fill_layout = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "item_1_container"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 == A1_2 then
    L3_2 = A0_2.reward
    if L3_2 then
      L3_2 = A0_2.reward
      L3_2 = L3_2.id
    end
    L4_2 = nil
    L5_2 = {}
    L5_2.reward_id = L3_2
    L5_2.reward_tag = ""
    L6_2 = A0_2.reward
    L6_2 = L6_2.type
    L5_2.reward_type = L6_2
    L4_2 = L5_2
    L5_2 = A0_2.window
    L6_2 = L5_2
    L5_2 = L5_2.show_icon_popup
    L7_2 = L2_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.is_available
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A0_2.window
      L4_2 = L3_2
      L3_2 = L3_2.on_purchase_item
      L5_2 = A0_2
      L6_2 = A1_2
      L3_2(L4_2, L5_2, L6_2)
    else
      L3_2 = A0_2.window
      L4_2 = L3_2
      L3_2 = L3_2.show_popup
      L6_2 = A1_2
      L5_2 = A1_2.findWidget
      L7_2 = "price_tb"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = TRSTR
      L6_2 = L6_2["action.event_sale.bought.popup"]
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L10_1.on_icon_click = L11_1
return L10_1

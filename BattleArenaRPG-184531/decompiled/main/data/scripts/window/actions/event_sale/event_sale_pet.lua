local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.item_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L3_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L8_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A2_2.rewards
  A0_2.reward = L4_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.has_quantum_converter
  if L1_2 then
    L1_2 = "ui/actions/event_sale/event_sale_pets_big.layout"
    if L1_2 then
      goto lbl_8
    end
  end
  L1_2 = "ui/actions/event_sale/event_sale_pets.layout"
  ::lbl_8::
  return L1_2
end

L8_1.get_layout = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L2_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L4_2 = L1_2
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_common_info
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "icon_container"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L3_2 = {}
  L4_2 = 0
  L5_2 = 51
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = ipairs
  L5_2 = A0_2.reward
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L5_1.fill_season_reward
    L10_2 = L2_2
    L11_2 = {}
    L12_2 = L8_2.type
    L11_2.reward_type = L12_2
    L12_2 = A0_2.state
    L13_2 = L1_1.donate_state
    L13_2 = L13_2.available
    L12_2 = L12_2 ~= L13_2
    L11_2.completed = L12_2
    L12_2 = L8_2.amount
    L11_2.reward_amount = L12_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L10_2 = {}
      L11_2 = L3_2[L7_2]
      if not L11_2 then
        L11_2 = 0
      end
      L12_2 = 0
      L10_2[1] = L11_2
      L10_2[2] = L12_2
      L9_2.position = L10_2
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

L8_1.fill_layout = L9_1
return L8_1

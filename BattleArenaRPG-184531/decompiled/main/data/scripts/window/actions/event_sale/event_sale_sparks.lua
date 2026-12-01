local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.actions.event_sale.event_sale_base"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L4_1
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
  L1_2 = L3_1.instance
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
    L12_2 = L8_2.tag
    L11_2.reward_tag = L12_2
    L12_2 = A0_2.state
    L13_2 = L1_1.donate_state
    L13_2 = L13_2.available
    L12_2 = L12_2 ~= L13_2
    L11_2.completed = L12_2
    L12_2 = L8_2.id
    L11_2.reward_id = L12_2
    L12_2 = L8_2.amount
    L11_2.reward_amount = L12_2
    L12_2 = {}
    L13_2 = A0_2.multistate
    L12_2.multistate = L13_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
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

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.fill_common_info
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.reward
  L1_2 = L1_2[1]
  if L1_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "descr_info"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
    L3_2 = L2_1.items
    L3_2 = L3_2.by_id
    L4_2 = L1_2.id
    L3_2 = L3_2[L4_2]
    L4_2 = L7_1.quality_to_color
    L5_2 = L3_2.quality
    L4_2 = L4_2(L5_2)
    L5_2 = L7_1.quality_to_name
    L6_2 = L3_2.quality
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2 .. L5_2
    L5_2 = A0_2.reward
    L5_2 = L5_2[2]
    if L5_2 then
      L5_2 = L2_1.items
      L5_2 = L5_2.by_id
      L6_2 = A0_2.reward
      L6_2 = L6_2[2]
      L6_2 = L6_2.id
      L3_2 = L5_2[L6_2]
      L5_2 = L4_2
      L6_2 = "#ffffff, "
      L7_2 = L7_1.quality_to_color
      L8_2 = L3_2.quality
      L7_2 = L7_2(L8_2)
      L8_2 = L7_1.quality_to_name
      L9_2 = L3_2.quality
      L8_2 = L8_2(L9_2)
      L4_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
    end
    L5_2 = L6_1.setup_button_click
    L6_2 = L2_2
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = {}
      L1_3 = L0_1.format
      L2_3 = {}
      L3_3 = TRSTR
      L3_3 = L3_3.rune_spark_quality
      L4_3 = L4_2
      L2_3.quality = L4_3
      L2_3[1] = L3_3
      L1_3 = L1_3(L2_3)
      L0_3.title = L1_3
      L0_3.color = "#ffffff"
      L1_3 = TRSTR
      L1_3 = L1_3["rune_spark.descr"]
      L0_3.description = L1_3
      L1_3 = A0_2.window
      L2_3 = L1_3
      L1_3 = L1_3.show_reward_popup
      L3_3 = L2_2
      L4_3 = L0_3
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L5_2(L6_2, L7_2)
  end
end

L8_1.fill_common_info = L9_1
return L8_1

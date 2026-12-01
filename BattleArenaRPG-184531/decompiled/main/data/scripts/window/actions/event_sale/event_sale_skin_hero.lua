local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.actions.event_sale.event_sale_skin_item"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_fill"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L5_1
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
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L3_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.update_data
  L4_2 = L1_2
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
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
      L10_2 = L6_1.fill_season_reward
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
      L10_2 = L4_1.setup_button_click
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
      L10_2 = L1_1.units
      L10_2 = L10_2.by_id
      L11_2 = L8_2.id
      L10_2 = L10_2[L11_2]
      L11_2 = L10_2.soul_stone_id
      L12_2 = L1_1.evolve_levels
      L12_2 = L12_2.by_id
      L13_2 = L10_2.initial_stars
      if not L13_2 then
        L13_2 = 1
      end
      L12_2 = L12_2[L13_2]
      L12_2 = L12_2.summon_fragments
      L13_2 = L7_1.fill_layout
      L14_2 = L9_2
      L15_2 = {}
      L15_2.id = L11_2
      L15_2.amount = L12_2
      L13_2(L14_2, L15_2)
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

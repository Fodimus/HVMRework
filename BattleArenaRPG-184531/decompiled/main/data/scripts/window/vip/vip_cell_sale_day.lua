local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.rewards_fill"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = require
L5_1 = "window.vip.vip_cell_donate"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L3_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.layout = "ui/vip_shop/sale_day_item_cell.layout"
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.sale_day
  L3_2 = L2_2
  L2_2 = L2_2.get_reward
  L4_2 = A0_2.def
  L4_2 = L4_2.id
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L5_2(L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "icon_container"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "item_"
    L11_2 = L6_2
    L12_2 = "_container"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = L2_1.fill_season_reward
      L10_2 = L8_2
      L11_2 = {}
      L12_2 = L7_2.type
      L11_2.reward_type = L12_2
      L12_2 = L7_2.id
      L11_2.reward_id = L12_2
      L12_2 = L7_2.amount
      L11_2.reward_amount = L12_2
      L9_2(L10_2, L11_2)
    end
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "badge"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/actions/sale_day_icon.nxi"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_common_info
  L3_2(L4_2)
end

L3_1.fill_layout = L4_1
return L3_1

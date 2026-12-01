local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = L1_1.class
L3_1 = require
L4_1 = "client.actions.action_base"
L3_1, L4_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1)

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "money_box_newbie"
  L1_2(L2_2, L3_2)
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = require
    L3_2 = "window.actions.money_box_newbie_modal"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L3_2 = L3_2()
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
  end
end

L2_1.on_click = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L0_1.instance
  L2_2 = L2_1.baseclass
  L2_2 = L2_2.get
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.money_box_newbie
  L5_2 = L3_2
  L4_2 = L3_2.is_active
  L7_2 = L1_2
  L6_2 = L1_2.server_time
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L2_2.active = L4_2
  L4_2 = L2_2.active
  if not L4_2 then
    return L2_2
  end
  L5_2 = L3_2
  L4_2 = L3_2.can_take_reward
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L2_2.icon = "actions/icon_money_box_newbie_full.nxi"
    L4_2 = TRSTR
    L4_2 = L4_2["action.money_box_newbie_full.text"]
    L2_2.override_text = L4_2
  else
    L2_2.icon = "actions/icon_money_box_newbie.nxi"
    L4_2 = L1_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["action.money_box_newbie.text"]
    L5_2.energy = 1
    L8_2 = L3_2
    L7_2 = L3_2.get_exchange_rate
    L7_2 = L7_2(L8_2)
    L5_2.gems = L7_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L2_2.override_text = L4_2
  end
  return L2_2
end

L2_1.get = L3_1
return L2_1

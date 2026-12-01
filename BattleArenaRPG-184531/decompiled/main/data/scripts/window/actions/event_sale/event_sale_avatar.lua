local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
L5_1 = L0_1.class
L6_1 = L3_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L5_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  A0_2.multistate = 1
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.has_avatar
  L1_2 = L1_2(L2_2)
  L2_2 = not L1_2
  return L2_2
end

L5_1.is_available = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.state
  L3_2 = L1_1.donate_state
  L3_2 = L3_2.available
  if L2_2 ~= L3_2 then
    L2_2 = A0_2.window
    L3_2 = L2_2
    L2_2 = L2_2.show_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["action.event_sale.bought.popup"]
    L2_2(L3_2, L4_2, L5_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.has_avatar
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2.window
      L4_2 = L3_2
      L3_2 = L3_2.show_popup
      L5_2 = A1_2
      L6_2 = TRSTR
      L6_2 = L6_2["action.event_sale.popup.has_avatar"]
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L5_1.show_price_popup = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.is_available
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.window
    L3_2 = L2_2
    L2_2 = L2_2.on_purchase_item
    L4_2 = A0_2
    L5_2 = A1_2
    L2_2(L3_2, L4_2, L5_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.has_avatar
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2.state
      L4_2 = L1_1.donate_state
      L4_2 = L4_2.available
      if L3_2 == L4_2 then
        L3_2 = A0_2.window
        L4_2 = L3_2
        L3_2 = L3_2.show_popup
        L5_2 = A1_2
        L6_2 = TRSTR
        L6_2 = L6_2["action.event_sale.popup.has_avatar"]
        L3_2(L4_2, L5_2, L6_2)
    end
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

L5_1.on_icon_click = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = A0_2.reward
  L2_2 = L2_2.tag
  L4_2 = L1_2
  L3_2 = L1_2.has_avatar
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L5_1.has_avatar = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.fill_common_info
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.reward
  if L1_2 then
    L1_2 = A0_2.reward
    L1_2 = L1_2.tag
  end
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L4_1.special_avatars
    L2_2 = L2_2.by_name
    L2_2 = L2_2[L1_2]
    if L2_2 then
      L2_2 = L4_1.special_avatars
      L2_2 = L2_2.by_name
      L2_2 = L2_2[L1_2]
      L2_2 = L2_2.avatar_name
    end
  end
  if L2_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "element_name_tb"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["action.event_sale.avatar_name"]
    L7_2 = TRSTR
    L7_2 = L7_2[L2_2]
    L5_2.name = L7_2
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
  end
end

L5_1.fill_common_info = L6_1
return L5_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.inventory.sell_item_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.titan_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.item_cell"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L6_1.name = "titans_sell_item_modal"
L6_1.parent_visible = true

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A0_2._category = A2_2
  L3_2 = L6_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._category
  if L1_2 == "titans_items" then
    L1_2 = L4_1.fill_item_layout
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "item_container"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2.item_id
    L1_2(L2_2, L3_2)
  else
    L1_2 = L5_1.fill_layout
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "item_container"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2.item_id
    L1_2(L2_2, L3_2)
  end
end

L6_1.fill_item = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._category
  if L1_2 == "titans_items" then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "name"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L3_1.get_titan_item_name
    L3_2 = A0_2.item_id
    L2_2 = L2_2(L3_2)
    L1_2.caption = L2_2
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "name"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L3_1.get_item_name
    L3_2 = A0_2.item_id
    L2_2 = L2_2(L3_2)
    L1_2.caption = L2_2
  end
end

L6_1.fill_captions = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = A0_2._category
  if L2_2 == "titans_items" then
    L3_2 = L1_2
    L2_2 = L1_2.get_titans_items_count
    L4_2 = A0_2.item_id
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.item_amount = L2_2
  else
    L3_2 = L1_2
    L2_2 = L1_2.get_items_count
    L4_2 = A0_2.item_id
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.item_amount = L2_2
  end
end

L6_1.update_item_amount = L7_1
return L6_1

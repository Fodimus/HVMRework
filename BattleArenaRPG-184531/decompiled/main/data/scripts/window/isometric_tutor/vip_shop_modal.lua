local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L4_1 = "window.vip.vip_shop_modal"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.vip.vip_cell_donate"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L2_1
L7_1 = L7_1(L8_1)
L7_1.name = "tutor_vip_shop"
L8_1 = L3_1.setup_credits
L7_1.setup_credits = L8_1
L8_1 = L3_1.send_open_stat
L7_1.send_open_stat = L8_1
L8_1 = L3_1.fill_category
L7_1.fill_category = L8_1
L8_1 = L3_1.failed_purchase
L7_1.failed_purchase = L8_1
L8_1 = L3_1.on_purchase_item
L7_1.on_purchase_item = L8_1
L8_1 = L3_1.drop_rewards
L7_1.drop_rewards = L8_1
L8_1 = {}
L9_1 = L5_1.donate_type
L9_1 = L9_1.pack
L8_1[L9_1] = true
L9_1 = L5_1.donate_type
L9_1 = L9_1.onetime
L8_1[L9_1] = true

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/tutorial/vip_shop_window.layout"
end

L7_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  A0_2.elements = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_credits
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_items
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.send_open_stat
  L1_2(L2_2)
end

L7_1.on_show = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2.type
  L3_2 = L8_1[L3_2]
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L5_1.donate_state
  L3_2 = L3_2.disabled
  if A1_2 == L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.disabled
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.window
  if L3_2 then
    L3_2 = A0_2.window
    L3_2 = L3_2 == "vip_shop_modal"
  end
  return L3_2
end

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_credits
  L1_2(L2_2)
end

L7_1.on_show_modal = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2.elements
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.id
    L1_2[L7_2] = L6_2
  end
  L2_2 = {}
  A0_2.elements = L2_2
  L2_2 = L1_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = pairs
  L5_2 = L4_1.donate
  L5_2 = L5_2.by_id
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L2_2.model
    L9_2 = L9_2.donate
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L10_2 = L9_2
    L9_2 = L9_2.state
    L11_2 = L3_2
    L9_2, L10_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_1
    L12_2 = L8_2
    L13_2 = L9_2
    L14_2 = A0_2.name
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L11_2 = L6_1.get_id
      L12_2 = L8_2
      L11_2 = L11_2(L12_2)
      L12_2 = L1_2[L11_2]
      if not L12_2 then
        L13_2 = L6_1
        L14_2 = L8_2
        L15_2 = L9_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2 = L13_2
      end
      L14_2 = L12_2
      L13_2 = L12_2.update_data
      L15_2 = L2_2
      L16_2 = L3_2
      L13_2(L14_2, L15_2, L16_2)
      L1_2[L11_2] = nil
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A0_2.elements
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L4_2 = {}
  L5_2 = L5_1.donate_type
  L5_2 = L5_2.pack
  L4_2[L5_2] = 10
  L5_2 = L5_1.donate_type
  L5_2 = L5_2.onetime
  L4_2[L5_2] = 5
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = A0_2.elements
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L3_3 = A0_3
    L2_3 = A0_3.get_donate_type
    L2_3 = L2_3(L3_3)
    L2_3 = L4_2[L2_3]
    L4_3 = A1_3
    L3_3 = A1_3.get_donate_type
    L3_3 = L3_3(L4_3)
    L3_3 = L4_2[L3_3]
    if L2_3 == L3_3 then
      L5_3 = A0_3
      L4_3 = A0_3.get_sort_order
      L4_3 = L4_3(L5_3)
      L6_3 = A1_3
      L5_3 = A1_3.get_sort_order
      L5_3 = L5_3(L6_3)
      L6_3 = L4_3 < L5_3
      return L6_3
    else
      L4_3 = L2_3 > L3_3
      return L4_3
    end
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = A0_2.elements
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L9_2.idx = L8_2
  end
end

L7_1.fill_data = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.update
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L1_2 = false
  L2_2 = L1_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = A0_2.elements
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.update
    L11_2 = L2_2
    L12_2 = L3_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if L9_2 then
      L1_2 = true
    end
  end
  if L1_2 then
    L5_2 = A0_2
    L4_2 = A0_2.fill_items
    L4_2(L5_2)
  end
end

L7_1.update = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.on_mouse_clicked
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
end

L7_1.on_item_mouse_clicked = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.elements
  L2_2 = #L2_2
  L2_2 = L2_2 == 0
  L1_2.visible = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "item_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 0
  L3_2 = 4
  L4_2 = 4
  L5_2 = 2
  L6_2 = 2
  L7_2 = 20
  L8_2 = 4
  L9_2 = nil
  L10_2 = {}
  L10_2.x = L2_2
  L10_2.y = L3_2
  L11_2 = 0
  L12_2 = 0
  
  function L13_2()
    local L0_3, L1_3
    L0_3 = L10_2.x
    L1_3 = L2_2
    if L0_3 ~= L1_3 then
      L0_3 = L2_2
      L10_2.x = L0_3
      L0_3 = L10_2.y
      L1_3 = L11_2
      L0_3 = L0_3 + L1_3
      L1_3 = L5_2
      L0_3 = L0_3 + L1_3
      L10_2.y = L0_3
      L0_3 = 0
      L12_2 = L0_3
    end
  end
  
  L14_2 = ipairs
  L15_2 = A0_2.elements
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L20_2 = L18_2
    L19_2 = L18_2.get_grouping_type
    L19_2 = L19_2(L20_2)
    if L9_2 ~= L19_2 then
      L20_2 = L13_2
      L20_2()
      L9_2 = L19_2
      L11_2 = L18_2.height
    elseif L12_2 == L8_2 then
      L20_2 = L13_2
      L20_2()
    end
    L21_2 = L18_2
    L20_2 = L18_2.update_layout
    L22_2 = {}
    L23_2 = L10_2.x
    L24_2 = L10_2.y
    L22_2[1] = L23_2
    L22_2[2] = L24_2
    L23_2 = L1_2
    
    function L24_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_item_mouse_clicked
      L2_3 = L18_2
      L0_3(L1_3, L2_3)
    end
    
    L20_2(L21_2, L22_2, L23_2, L24_2)
    L20_2 = L10_2.x
    L21_2 = L18_2.width
    L20_2 = L20_2 + L21_2
    L20_2 = L20_2 + L4_2
    L10_2.x = L20_2
    L12_2 = L12_2 + 1
  end
  L14_2 = L13_2
  L14_2()
  L14_2 = {}
  L15_2 = L1_2.canvasSize
  L15_2 = L15_2.width
  L16_2 = L10_2.y
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L1_2.canvasSize = L14_2
  L14_2 = L10_2.y
  L15_2 = L1_2.height
  L14_2 = L14_2 > L15_2
  L1_2.manualScroll = L14_2
end

L7_1.fill_items = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.world_change
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_data
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.fill_items
    L2_2(L3_2)
  end
end

L7_1.process_events = L10_1

function L10_1(A0_2, ...)
  local L1_2
end

L7_1.on_vip_description_MouseButtonClick = L10_1
return L7_1

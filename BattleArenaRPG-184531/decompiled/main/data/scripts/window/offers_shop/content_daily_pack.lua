local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.popup"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = require
L11_1 = "window.offers_shop.content_offer_pack"
L10_1, L11_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1)
L9_1.name = "daily_pack"

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L9_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._pack_def
  L1_2 = L1_2.name
  L2_2 = L3_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2[L1_2]
  L4_2 = L3_2
  L3_2 = L3_2.get_packs
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  return L3_2(L4_2, L5_2, L6_2)
end

L9_1.get_packs = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  A0_2.items = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_packs
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = {}
    L7_2._num = L5_2
    L7_2._def = L6_2
    L8_2 = L6_2.id
    L7_2.id = L8_2
    L8_2 = L1_1.donate
    L8_2 = L8_2.by_id
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L7_2.donate_def = L8_2
    L9_2 = L5_1
    L10_2 = L9_2
    L9_2 = L9_2.get_localized_price
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L7_2.localized_price = L9_2
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.items
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
  end
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.findSkinWidget
  L4_2 = "action_name"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_name
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
end

L9_1.fill_items = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2._window
  L4_2 = L3_2
  L3_2 = L3_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = A0_2._window
    L1_3 = L0_3
    L0_3 = L0_3.lock_scroll
    L0_3(L1_3)
    L0_3 = L8_1.show
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["guild.applying_command"]
    L1_3.text = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = {}
    L2_3 = A1_2._def
    L2_3 = L2_3.pack_id
    L1_3.pack_id = L2_3
    L2_3 = L3_1.instance
    L3_3 = L2_3
    L2_3 = L2_3.exec_sync_command
    L4_3 = L2_1.daily_offer_product_set
    L5_3 = L1_3
    L4_3, L5_3, L6_3, L7_3, L8_3 = L4_3(L5_3)
    L2_3, L3_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
    L5_3 = L0_3
    L4_3 = L0_3.close
    L4_3(L5_3)
    if L2_3 and L3_3 then
      L4_3 = A0_2._window
      L5_3 = L4_3
      L4_3 = L4_3.do_purchase_item
      L6_3 = A0_2
      L7_3 = A1_2
      L8_3 = A2_2
      L4_3(L5_3, L6_3, L7_3, L8_3)
    end
    L4_3 = A0_2._window
    L5_3 = L4_3
    L4_3 = L4_3.unlock_scroll
    L4_3(L5_3)
  end
  
  L3_2(L4_2, L5_2)
end

L9_1.on_purchase_click = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A0_2
  L3_2 = A0_2.set_hot
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = {}
  L4_2 = L3_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.model
  L6_2 = L6_2.offer_shop
  L7_2 = A2_2.id
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2
  L6_2 = L6_2.get_curr_taken
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A2_2._def
  L7_2 = L7_2.available_purchase_count
  L7_2 = L7_2 - L6_2
  L8_2 = ipairs
  L9_2 = A2_2._def
  L9_2 = L9_2.rewards
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L3_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  L8_2 = ipairs
  L9_2 = A2_2._def
  L9_2 = L9_2.special_rewards
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.type
    L14_2 = L6_1.offer_pack_reward_type
    L14_2 = L14_2.pair_chest
    if L13_2 == L14_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L3_2
      L15_2 = {}
      L16_2 = L6_1.extra_reward_type
      L16_2 = L16_2.pair_chest
      L15_2.type = L16_2
      L16_2 = L12_2.id
      L15_2.id = L16_2
      L16_2 = L12_2.amount
      L15_2.amount = L16_2
      L13_2(L14_2, L15_2)
    else
      L13_2 = L12_2.type
      L14_2 = L6_1.offer_pack_reward_type
      L14_2 = L14_2.skin_silver_shop
      if L13_2 ~= L14_2 then
        L13_2 = L12_2.type
        L14_2 = L6_1.offer_pack_reward_type
        L14_2 = L14_2.skin_gold_shop
        if L13_2 ~= L14_2 then
          L13_2 = L12_2.type
          L14_2 = L6_1.offer_pack_reward_type
          L14_2 = L14_2.skin_royal_shop
          if L13_2 ~= L14_2 then
            goto lbl_81
          end
        end
      end
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L3_2
      L15_2 = {}
      L15_2.type = "skin_chest"
      L16_2 = L6_1.offer_pack_reward_type
      L17_2 = L12_2.type
      L16_2 = L16_2[L17_2]
      L15_2.chest_type = L16_2
      L15_2.id = nil
      L15_2.amount = 1
      L13_2(L14_2, L15_2)
    end
    ::lbl_81::
  end
  L8_2 = A2_2.donate_def
  L9_2 = table
  L9_2 = L9_2.insert
  L10_2 = L3_2
  L11_2 = {}
  L12_2 = L6_1.reward_type
  L12_2 = L12_2.gems
  L11_2.type = L12_2
  L12_2 = L3_1.instance
  L12_2 = L12_2.model
  L12_2 = L12_2.donate
  L13_2 = L8_2.id
  L12_2 = L12_2[L13_2]
  L13_2 = L12_2
  L12_2 = L12_2.gems_all
  L12_2 = L12_2(L13_2)
  L11_2.amount = L12_2
  L9_2(L10_2, L11_2)
  L10_2 = A0_2
  L9_2 = A0_2.add_converter_stones
  L11_2 = A2_2._def
  L12_2 = L3_2
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "rewards_container"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.destroyAllChilds
  L10_2(L11_2)
  L10_2 = L4_1.fill_mixed
  L11_2 = L9_2
  L12_2 = L3_2
  L13_2 = {}
  L13_2.x = 5
  L13_2.y = 10
  L13_2.step = 50
  L13_2.scale = 1.75
  L14_2 = A0_2._window
  L14_2 = L14_2.item_popup
  L13_2.popup = L14_2
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = A0_2
  L10_2 = A0_2.get_buy_info_container
  L12_2 = A1_2
  L13_2 = A2_2
  L14_2 = 0 < L7_2
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  if not L10_2 then
    L11_2 = log
    L11_2 = L11_2.info
    L12_2 = A2_2._def
    L12_2 = L12_2.action_name
    L13_2 = "not found container"
    L12_2 = L12_2 .. L13_2
    L11_2(L12_2)
    return
  end
  L11_2 = A2_2.localized_price
  L13_2 = L10_2
  L12_2 = L10_2.findWidget
  L14_2 = "buy"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L12_2
  L12_2 = L12_2.findSkinWidget
  L14_2 = "purchase_bnt_lb"
  L12_2 = L12_2(L13_2, L14_2)
  L12_2.caption = L11_2
  L12_2 = L7_1.int_to_string
  L13_2 = L8_2.vip_points
  if not L13_2 then
    L13_2 = L8_2.gems
  end
  L12_2 = L12_2(L13_2)
  L14_2 = L10_2
  L13_2 = L10_2.findWidget
  L15_2 = "vip_points_tb"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L0_1.format
  L15_2 = {}
  L16_2 = TRSTR
  L16_2 = L16_2["vip_shop.base_gems_format"]
  L15_2.points = L12_2
  L15_2[1] = L16_2
  L14_2 = L14_2(L15_2)
  L13_2.caption = L14_2
  if 0 < L7_2 then
    L14_2 = L10_2
    L13_2 = L10_2.findWidget
    L15_2 = "buy"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L13_2
    L13_2 = L13_2.eventMouseButtonClick
    
    function L15_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_purchase_click
      L2_3 = A2_2
      L3_3 = A1_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L13_2(L14_2, L15_2)
    L14_2 = L10_2
    L13_2 = L10_2.findWidget
    L15_2 = "buy"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = true
    L14_2 = L10_2
    L13_2 = L10_2.findWidget
    L15_2 = "bought_caption"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
  else
    L14_2 = L10_2
    L13_2 = L10_2.findWidget
    L15_2 = "buy"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
    L14_2 = L10_2
    L13_2 = L10_2.findWidget
    L15_2 = "bought_caption"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = true
  end
end

L9_1.update_item_widget = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.converter_stones
  if L3_2 then
    L3_2 = A1_2.converter_stones
    if 0 < L3_2 then
      L3_2 = L3_1.instance
      L4_2 = L3_2.model
      L4_2 = L4_2.actions
      L5_2 = L4_2
      L4_2 = L4_2.get
      L6_2 = "quantum_converter"
      L8_2 = L3_2
      L7_2 = L3_2.server_time
      L7_2, L8_2 = L7_2(L8_2)
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      L5_2 = L4_2.active
      if L5_2 then
        L5_2 = table
        L5_2 = L5_2.insert
        L6_2 = A2_2
        L7_2 = {}
        L8_2 = L6_1.reward_type
        L8_2 = L8_2.converter_stone
        L7_2.type = L8_2
        L8_2 = A1_2.converter_stones
        L7_2.amount = L8_2
        L5_2(L6_2, L7_2)
      end
    end
  end
end

L9_1.add_converter_stones = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = 1
  return L1_2
end

L9_1.get_sub_items_count = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = "nx_offer_shop_one_item_list"
  return L1_2
end

L9_1.get_list_skin = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = "ui/offers_shop/daily_cell.layout"
  return L1_2
end

L9_1.get_element_layout = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.get_sub_items_size
  L2_2 = A0_2
  return L1_2(L2_2)
end

L9_1.get_sub_items_size = L10_1
return L9_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_fill"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.offers_shop.content_offer_pack"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L7_1
L8_1 = L8_1(L9_1)
L8_1.name = "red_envelope"

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A2_2.def
  L3_2 = L3_2.type
  A0_2.pack_type = L3_2
end

L8_1._init = L9_1
L9_1 = L7_1.fill_rewards
L8_1.fill_rewards = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.activate
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.activate = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.deactivate
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.deactivate = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = A0_2._pack_def
  L1_2 = L1_2.name
  L2_2 = pairs
  L3_2 = L1_1.offer_pack_items
  L3_2 = L3_2.by_action_name_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L1_2 and L5_2 == L1_2 then
      L7_2 = ipairs
      L8_2 = L6_2
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = {}
        L12_2._num = L10_2
        L12_2._def = L11_2
        L13_2 = L11_2.id
        L12_2.id = L13_2
        L13_2 = L1_1.donate
        L13_2 = L13_2.by_id
        L14_2 = L12_2.id
        L13_2 = L13_2[L14_2]
        L12_2.donate_def = L13_2
        L14_2 = L5_1
        L15_2 = L14_2
        L14_2 = L14_2.get_localized_price
        L16_2 = L13_2
        L14_2 = L14_2(L15_2, L16_2)
        L12_2.localized_price = L14_2
        L14_2 = L3_1.red_envelope_type
        L14_2 = L14_2._tostring
        L15_2 = A0_2.pack_type
        L14_2 = L14_2[L15_2]
        L12_2.action_type = L14_2
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = A0_2.items
        L16_2 = L12_2
        L14_2(L15_2, L16_2)
      end
    end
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

L8_1.fill_items = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L1_1.red_envelope
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.chest_id
  if L3_2 then
    L3_2 = L2_2.chest_id
    if L3_2 ~= 0 then
      L3_2 = L2_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.pair_chests
      L4_2 = L2_2.chest_id
      L3_2 = L3_2[L4_2]
      L4_2 = L3_2
      L3_2 = L3_2.get_quantums_configuration
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      L6_2 = L3_2 * L4_2
      L7_2 = L2_2.count
      L6_2 = L6_2 * L7_2
      return L6_2
  end
  else
    L3_2 = nil
    L4_2 = ipairs
    L5_2 = L2_2.rewards
    if not L5_2 then
      L5_2 = {}
    end
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L3_2 = L8_2.amount
    end
    L4_2 = L2_2.count
    L4_2 = L3_2 * L4_2
    return L4_2
  end
end

L8_1.collect_reward = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A0_2
  L3_2 = A0_2.set_bg_art
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.set_hot
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = {}
  L4_2 = L2_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L1_1.red_envelope_all_rewards
  L6_2 = L6_2.by_name
  L7_2 = A2_2.action_type
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.rewards
  L7_2 = nil
  L8_2 = ipairs
  L9_2 = L6_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.product_id
    L14_2 = A2_2.id
    if L13_2 == L14_2 then
      L14_2 = A0_2
      L13_2 = A0_2.collect_reward
      L15_2 = L12_2.envelope_id
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = {}
      L15_2 = {}
      L16_2 = L3_1.extra_reward_type
      L16_2 = L16_2.pair_chest
      L15_2.type = L16_2
      L16_2 = L12_2.chest_id
      L15_2.id = L16_2
      L16_2 = L12_2.chest_amount
      L15_2.amount = L16_2
      L16_2 = {}
      L16_2.x = 4
      L16_2.y = 0
      L15_2.offset = L16_2
      L14_2[1] = L15_2
      L7_2 = L14_2
      L14_2 = {}
      L15_2 = {}
      L15_2.type = "red_envelope"
      L16_2 = L12_2.envelope_id
      L15_2.id = L16_2
      L16_2 = A0_2.pack_type
      L15_2.reward_type = L16_2
      L15_2.amount = L13_2
      L16_2 = {}
      L16_2.x = 0
      L16_2.y = 2
      L15_2.offset = L16_2
      L14_2[1] = L15_2
      L3_2 = L14_2
      break
    end
  end
  L8_2 = A2_2.donate_def
  L9_2 = table
  L9_2 = L9_2.insert
  L10_2 = L3_2
  L11_2 = {}
  L12_2 = L3_1.reward_type
  L12_2 = L12_2.gems
  L11_2.type = L12_2
  L12_2 = L2_1.instance
  L12_2 = L12_2.model
  L12_2 = L12_2.donate
  L13_2 = L8_2.id
  L12_2 = L12_2[L13_2]
  L13_2 = L12_2
  L12_2 = L12_2.gems_all
  L12_2 = L12_2(L13_2)
  L11_2.amount = L12_2
  L9_2(L10_2, L11_2)
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "rewards_container"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.destroyAllChilds
  L10_2(L11_2)
  L10_2 = L6_1.fill_mixed
  L11_2 = L9_2
  L12_2 = L3_2
  L13_2 = {}
  L13_2.scale = 1.25
  L13_2.step = 38
  L14_2 = A0_2._window
  L14_2 = L14_2.item_popup
  L13_2.popup = L14_2
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "big_reward_container"
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 and L7_2 then
    L12_2 = L10_2
    L11_2 = L10_2.destroyAllChilds
    L11_2(L12_2)
    L11_2 = L6_1.fill_mixed
    L12_2 = L10_2
    L13_2 = L7_2
    L14_2 = {}
    L14_2.scale = 1.7
    L15_2 = A0_2._window
    L15_2 = L15_2.item_popup
    L14_2.popup = L15_2
    L11_2(L12_2, L13_2, L14_2)
  end
  L11_2 = L4_2.model
  L11_2 = L11_2.offer_shop
  L12_2 = A2_2.id
  L11_2 = L11_2[L12_2]
  L12_2 = L11_2
  L11_2 = L11_2.get_curr_taken
  L13_2 = L5_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A2_2._def
  L12_2 = L12_2.available_purchase_count
  L12_2 = L12_2 - L11_2
  L14_2 = A0_2
  L13_2 = A0_2.get_buy_info_container
  L15_2 = A1_2
  L16_2 = A2_2
  L17_2 = 0 < L12_2
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
  if not L13_2 then
    L14_2 = log
    L14_2 = L14_2.info
    L15_2 = A2_2._def
    L15_2 = L15_2.action_name
    L16_2 = "not found container"
    L15_2 = L15_2 .. L16_2
    L14_2(L15_2)
    return
  end
  L14_2 = A2_2.localized_price
  L16_2 = L13_2
  L15_2 = L13_2.findWidget
  L17_2 = "buy"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L15_2
  L15_2 = L15_2.findSkinWidget
  L17_2 = "purchase_bnt_lb"
  L15_2 = L15_2(L16_2, L17_2)
  L15_2.caption = L14_2
  L16_2 = L13_2
  L15_2 = L13_2.findWidget
  L17_2 = "vip_points_tb"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L0_1.format
  L17_2 = {}
  L18_2 = TRSTR
  L18_2 = L18_2["vip_shop.base_gems_format"]
  L19_2 = L4_1.int_to_string
  L20_2 = L8_2.gems
  L19_2 = L19_2(L20_2)
  L17_2.points = L19_2
  L17_2[1] = L18_2
  L16_2 = L16_2(L17_2)
  L15_2.caption = L16_2
  if 0 < L12_2 then
    L16_2 = L13_2
    L15_2 = L13_2.findWidget
    L17_2 = "buy"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = L15_2
    L15_2 = L15_2.eventMouseButtonClick
    
    function L17_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_purchase_click
      L2_3 = A2_2
      L3_3 = A1_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L15_2(L16_2, L17_2)
    L16_2 = L13_2
    L15_2 = L13_2.findWidget
    L17_2 = "buy"
    L15_2 = L15_2(L16_2, L17_2)
    L15_2.visible = true
    L16_2 = L13_2
    L15_2 = L13_2.findWidget
    L17_2 = "bought_caption"
    L15_2 = L15_2(L16_2, L17_2)
    L15_2.visible = false
  else
    L16_2 = L13_2
    L15_2 = L13_2.findWidget
    L17_2 = "buy"
    L15_2 = L15_2(L16_2, L17_2)
    L15_2.visible = false
    L16_2 = L13_2
    L15_2 = L13_2.findWidget
    L17_2 = "bought_caption"
    L15_2 = L15_2(L16_2, L17_2)
    L15_2.visible = true
  end
  L16_2 = A0_2
  L15_2 = A0_2.add_converter_stones
  L17_2 = A1_2
  L18_2 = A2_2._def
  L15_2(L16_2, L17_2, L18_2)
end

L8_1.update_item_widget = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2._window
  L4_2 = L3_2
  L3_2 = L3_2.on_purchase_item
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L8_1.on_purchase_click = L9_1
return L8_1

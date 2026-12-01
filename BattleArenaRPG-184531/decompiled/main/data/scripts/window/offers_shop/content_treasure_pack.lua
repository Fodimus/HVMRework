local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.offers_shop.content_offer_pack"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_info_popup"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L5_1
L7_1 = L7_1(L8_1)
L7_1.name = "treasure"

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.order = 1
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = "ui/offers_shop/guild_boss_item_cell.layout"
  return L1_2
end

L7_1.get_element_layout = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A0_2
  L3_2 = A0_2.set_bg_art
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.set_hot
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = {}
  L4_2 = L1_1.instance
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
  L8_2 = nil
  L9_2 = ipairs
  L10_2 = A2_2._def
  L10_2 = L10_2.rewards
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.type
    L15_2 = L2_1.extra_reward_type
    L15_2 = L15_2.treasure_attempts
    if L14_2 == L15_2 then
      L14_2 = {}
      L15_2 = L13_2.type
      L14_2.type = L15_2
      L15_2 = L13_2.amount
      L14_2.amount = L15_2
      L8_2 = L14_2
    else
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L3_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
  L9_2 = A2_2.donate_def
  L10_2 = table
  L10_2 = L10_2.insert
  L11_2 = L3_2
  L12_2 = {}
  L13_2 = L2_1.reward_type
  L13_2 = L13_2.gems
  L12_2.type = L13_2
  L13_2 = L1_1.instance
  L13_2 = L13_2.model
  L13_2 = L13_2.donate
  L14_2 = L9_2.id
  L13_2 = L13_2[L14_2]
  L14_2 = L13_2
  L13_2 = L13_2.gems_all
  L13_2 = L13_2(L14_2)
  L12_2.amount = L13_2
  L10_2(L11_2, L12_2)
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "rewards_container"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L10_2
  L11_2 = L10_2.destroyAllChilds
  L11_2(L12_2)
  L11_2 = L4_1.fill_mixed
  L12_2 = L10_2
  L13_2 = L3_2
  L14_2 = {}
  L14_2.scale = 1.5
  L14_2.step = 38
  L15_2 = A0_2._window
  L15_2 = L15_2.item_popup
  L14_2.popup = L15_2
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "big_reward_container"
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 and L8_2 then
    L12_2 = L4_2.model
    L12_2 = L12_2.treasure
    L13_2 = L12_2
    L12_2 = L12_2.get_season_def
    L12_2 = L12_2(L13_2)
    L14_2 = L11_2
    L13_2 = L11_2.destroyAllChilds
    L13_2(L14_2)
    L13_2 = L4_1.fill_treasure_attempts
    L14_2 = L11_2
    L15_2 = L8_2
    L16_2 = {}
    L16_2.scale = 1.3
    L17_2 = A0_2._window
    L17_2 = L17_2.item_popup
    L16_2.popup = L17_2
    if L12_2 then
      L17_2 = L12_2.reskin_icon
      if L17_2 then
        goto lbl_106
      end
    end
    L17_2 = nil
    ::lbl_106::
    L16_2.reskin = L17_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L15_2 = L13_2
    L14_2 = L13_2.setUserString
    L16_2 = "drop_to"
    L17_2 = "treasure"
    L14_2(L15_2, L16_2, L17_2)
    L15_2 = L13_2
    L14_2 = L13_2.setUserString
    L16_2 = "hidden_drop_action"
    L17_2 = "treasure"
    L14_2(L15_2, L16_2, L17_2)
    L15_2 = L13_2
    L14_2 = L13_2.setUserString
    L16_2 = "hidden_drop_to"
    L17_2 = "treasure"
    L14_2(L15_2, L16_2, L17_2)
    L15_2 = L13_2
    L14_2 = L13_2.setUserString
    L16_2 = "image_scale"
    L17_2 = 1
    L14_2(L15_2, L16_2, L17_2)
    L13_2.inheritsPick = false
    L14_2 = L6_1.get_reward_info
    L15_2 = L8_2
    L14_2 = L14_2(L15_2)
    L16_2 = L13_2
    L15_2 = L13_2.eventMouseButtonPressed
    
    function L17_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2._window
      L1_3 = L1_3.item_popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L4_3 = L14_2.title
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L15_2(L16_2, L17_2)
  end
  L13_2 = A0_2
  L12_2 = A0_2.get_buy_info_container
  L14_2 = A1_2
  L15_2 = A2_2
  L16_2 = 0 < L7_2
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  if not L12_2 then
    L13_2 = log
    L13_2 = L13_2.info
    L14_2 = A2_2._def
    L14_2 = L14_2.action_name
    L15_2 = "not found container"
    L14_2 = L14_2 .. L15_2
    L13_2(L14_2)
    return
  end
  L13_2 = A2_2.localized_price
  L15_2 = L12_2
  L14_2 = L12_2.findWidget
  L16_2 = "buy"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L14_2
  L14_2 = L14_2.findSkinWidget
  L16_2 = "purchase_bnt_lb"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2.caption = L13_2
  L14_2 = L3_1.int_to_string
  L15_2 = L9_2.vip_points
  if not L15_2 then
    L15_2 = L9_2.gems
  end
  L14_2 = L14_2(L15_2)
  L16_2 = L12_2
  L15_2 = L12_2.findWidget
  L17_2 = "vip_points_tb"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L0_1.format
  L17_2 = {}
  L18_2 = TRSTR
  L18_2 = L18_2["vip_shop.base_gems_format"]
  L17_2.points = L14_2
  L17_2[1] = L18_2
  L16_2 = L16_2(L17_2)
  L15_2.caption = L16_2
  if 0 < L7_2 then
    L16_2 = L12_2
    L15_2 = L12_2.findWidget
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
    L16_2 = L12_2
    L15_2 = L12_2.findWidget
    L17_2 = "buy"
    L15_2 = L15_2(L16_2, L17_2)
    L15_2.visible = true
    L16_2 = L12_2
    L15_2 = L12_2.findWidget
    L17_2 = "bought_caption"
    L15_2 = L15_2(L16_2, L17_2)
    L15_2.visible = false
  else
    L16_2 = L12_2
    L15_2 = L12_2.findWidget
    L17_2 = "buy"
    L15_2 = L15_2(L16_2, L17_2)
    L15_2.visible = false
    L16_2 = L12_2
    L15_2 = L12_2.findWidget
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

L7_1.update_item_widget = L8_1
return L7_1

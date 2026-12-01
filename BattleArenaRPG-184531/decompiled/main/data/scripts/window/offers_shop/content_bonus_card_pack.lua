local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L4_1 = "ui.rewards_fill"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.iap"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = require
L10_1 = "window.offers_shop.content_offer_pack"
L9_1, L10_1 = L9_1(L10_1)
L8_1 = L8_1(L9_1, L10_1)
L8_1.name = "bonus_card_pack"
L9_1 = 80

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = {}
  A0_2._widgets = L3_2
  A0_2.order = 20
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.baseclass
  L3_2 = L3_2.get_sub_items_size
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  A0_2._base_item_size = L3_2
  A0_2._add_size = 0
end

L8_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = L2_1.instance
  L2_2 = L1_1.bonus_cards
  L2_2 = L2_2.by_id_sorted
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.is_pack_enabled
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = {}
      L8_2._def = L7_2
      L9_2 = L7_2.id
      L8_2.id = L9_2
      L9_2 = L1_1.donate
      L9_2 = L9_2.by_id
      L10_2 = L8_2._def
      L10_2 = L10_2.donate_id
      L9_2 = L9_2[L10_2]
      L8_2.donate_def = L9_2
      L10_2 = L5_1
      L11_2 = L10_2
      L10_2 = L10_2.get_localized_price
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      L8_2.localized_price = L10_2
      L10_2 = L1_2.model
      L10_2 = L10_2.bonus_cards
      L11_2 = L10_2
      L10_2 = L10_2.get_update
      L12_2 = L7_2.id
      L14_2 = L1_2
      L13_2 = L1_2.server_time
      L13_2, L14_2 = L13_2(L14_2)
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
      L8_2.update_card = L10_2
      L10_2 = L1_2.model
      L10_2 = L10_2.bonus_cards
      L11_2 = L10_2
      L10_2 = L10_2.get_used_update
      L12_2 = L7_2.id
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L10_2[1]
      L11_2 = L10_2 or L11_2
      if not L11_2 or not L10_2 then
        L11_2 = nil
      end
      L8_2.used_update = L11_2
      L11_2 = L7_2.show_id
      if not L11_2 then
        L11_2 = 0
      end
      L8_2.show_id = L11_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2.items
      L13_2 = L8_2
      L11_2(L12_2, L13_2)
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = A0_2.items
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.show_id
    L3_3 = A1_3.show_id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
end

L8_1.fill_items = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L2_1.instance
  L3_2 = L1_1.settings
  L3_2 = L3_2.starter_bonus_card_id
  if L3_2 then
    L4_2 = A1_2.id
    if L4_2 == L3_2 then
      L4_2 = L2_2.model
      L4_2 = L4_2.bonus_cards
      L6_2 = L4_2
      L5_2 = L4_2.get
      L7_2 = "ads_skip"
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L6_2 = L5_2.starter_bonus
        if L6_2 == 1 then
          L6_2 = false
          return L6_2
        end
      end
    end
  end
  L4_2 = L2_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L5_2 = A1_2.level
  if L4_2 < L5_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L2_2.model
  L4_2 = L4_2.donate
  L5_2 = A1_2.donate_id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.last_purchased_at
  L5_2 = A1_2.length
  L4_2 = L4_2 + L5_2
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 >= L5_2
  L5_2 = A1_2.disabled
  if L5_2 and not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = true
  return L5_2
end

L8_1.is_pack_enabled = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2._select_widget
  if L3_2 then
    L3_2 = pairs
    L4_2 = A0_2._widgets
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = A0_2
      L8_2 = A0_2.update_item_timers
      L10_2 = L7_2.widget
      L11_2 = L7_2.data
      L8_2(L9_2, L10_2, L11_2)
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_donate
  L3_2(L4_2)
end

L8_1.process_update = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L3_2 = A0_2._widgets
  L4_2 = A2_2._def
  L4_2 = L4_2.id
  L5_2 = {}
  L5_2.widget = A1_2
  L5_2.data = A2_2
  L3_2[L4_2] = L5_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "rewards_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.destroyAllChilds
  L4_2(L5_2)
  L4_2 = {}
  L5_2 = A2_2.donate_def
  L6_2 = L2_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.get_vip_bonus_gems
  L8_2 = L5_2.gems
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = table
  L7_2 = L7_2.insert
  L8_2 = L4_2
  L9_2 = {}
  L9_2.type = "card_perk"
  L10_2 = A2_2._def
  L10_2 = L10_2.id
  L9_2.id = L10_2
  L7_2(L8_2, L9_2)
  if L6_2 and 0 < L6_2 then
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L4_2
    L9_2 = {}
    L10_2 = L7_1.reward_type
    L10_2 = L10_2.gems
    L9_2.type = L10_2
    L9_2.amount = L6_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = L3_1.fill_mixed
  L8_2 = L3_2
  L9_2 = L4_2
  L7_2(L8_2, L9_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "perk_name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L11_2 = "bonus_cards."
  L12_2 = A2_2._def
  L12_2 = L12_2.id
  L13_2 = ".name"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L10_2 = L10_2[L11_2]
  L11_2 = A2_2._def
  L11_2 = L11_2.days
  L9_2.days = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "perks"
  L7_2 = L7_2(L8_2, L9_2)
  while true do
    L9_2 = L7_2
    L8_2 = L7_2.getChildCount
    L8_2 = L8_2(L9_2)
    if not (0 < L8_2) then
      break
    end
    L8_2 = MyGUI
    L8_2 = L8_2.Gui
    L8_2 = L8_2.getInstancePtr
    L8_2 = L8_2()
    L9_2 = L8_2
    L8_2 = L8_2.destroyWidget
    L11_2 = L7_2
    L10_2 = L7_2.getChildAt
    L12_2 = 0
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2 = L10_2(L11_2, L12_2)
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
  end
  L8_2 = -4
  L9_2 = A2_2._def
  L9_2 = L9_2.items
  L9_2 = #L9_2
  if L9_2 == 1 then
    L9_2 = 33
    if L9_2 then
      goto lbl_92
    end
  end
  L9_2 = 12
  ::lbl_92::
  L10_2 = ipairs
  L11_2 = A2_2._def
  L11_2 = L11_2.items
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L1_1.bonus_card_items
    L15_2 = L15_2.by_id
    L15_2 = L15_2[L14_2]
    L17_2 = L7_2
    L16_2 = L7_2.createWidget
    L18_2 = "TextWidget"
    L19_2 = "ng_label_autosize"
    L20_2 = MyGUI
    L20_2 = L20_2.IntCoord
    L21_2 = 0
    L22_2 = L8_2
    L23_2 = L7_2.size
    L23_2 = L23_2.width
    L24_2 = L9_2
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
    L21_2 = MyGUI
    L21_2 = L21_2.Align
    L21_2 = L21_2.parse
    L22_2 = "Left Top"
    L21_2 = L21_2(L22_2)
    L22_2 = ""
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    L18_2 = A0_2
    L17_2 = A0_2.get_perk_formatted_value
    L19_2 = L15_2
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = A2_2.used_update
    if L18_2 then
      L18_2 = ipairs
      L19_2 = A2_2.used_update
      L18_2, L19_2, L20_2 = L18_2(L19_2)
      for L21_2, L22_2 in L18_2, L19_2, L20_2 do
        L23_2 = ipairs
        L24_2 = L22_2.bonus_items
        L23_2, L24_2, L25_2 = L23_2(L24_2)
        for L26_2, L27_2 in L23_2, L24_2, L25_2 do
          L28_2 = L1_1.bonus_card_items
          L28_2 = L28_2.by_id
          L28_2 = L28_2[L27_2]
          L29_2 = L15_2.perk_name
          L30_2 = L28_2.perk_name
          if L29_2 == L30_2 then
            L29_2 = L28_2.modifier
            L17_2 = L17_2 + L29_2
          end
        end
      end
    end
    L18_2 = MyGUI
    L18_2 = L18_2.Align
    L18_2 = L18_2.parse
    L19_2 = "Left VCenter"
    L18_2 = L18_2(L19_2)
    L16_2.textAlign = L18_2
    L16_2.wordWrap = true
    L18_2 = L0_1.format
    L19_2 = {}
    L20_2 = TRSTR
    L21_2 = "bonus_perk."
    L22_2 = L14_2
    L23_2 = ".value"
    L21_2 = L21_2 .. L22_2 .. L23_2
    L20_2 = L20_2[L21_2]
    L21_2 = L6_1.int_to_string
    L22_2 = L17_2
    L21_2 = L21_2(L22_2)
    L19_2.value = L21_2
    L21_2 = A2_2._def
    L21_2 = L21_2.days
    L19_2.days = L21_2
    L21_2 = L2_1.instance
    L21_2 = L21_2.model
    L21_2 = L21_2.donate
    L22_2 = L5_2.id
    L21_2 = L21_2[L22_2]
    L22_2 = L21_2
    L21_2 = L21_2.gems_all
    L21_2 = L21_2(L22_2)
    L19_2.gems = L21_2
    L19_2[1] = L20_2
    L18_2 = L18_2(L19_2)
    L16_2.caption = L18_2
    L18_2 = L8_2 + L9_2
    L8_2 = L18_2 - 1
  end
  L10_2 = L7_2.size
  L10_2.height = L8_2
  L7_2.size = L10_2
  L11_2 = A2_2.localized_price
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "buy"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L12_2
  L12_2 = L12_2.findSkinWidget
  L14_2 = "purchase_bnt_lb"
  L12_2 = L12_2(L13_2, L14_2)
  L12_2.caption = L11_2
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "vip_points_tb"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L0_1.format
  L14_2 = {}
  L15_2 = TRSTR
  L15_2 = L15_2["vip_shop.base_gems_format"]
  L16_2 = L6_1.int_to_string
  L17_2 = L5_2.vip_points
  if not L17_2 then
    L17_2 = L5_2.gems
  end
  L16_2 = L16_2(L17_2)
  L14_2.points = L16_2
  L14_2[1] = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.caption = L13_2
  L13_2 = A1_2
  L12_2 = A1_2.findWidget
  L14_2 = "buy"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L12_2
  L12_2 = L12_2.eventMouseButtonClick
  
  function L14_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A2_2
    L3_3 = A1_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L12_2(L13_2, L14_2)
  L13_2 = A0_2
  L12_2 = A0_2.update_item_timers
  L14_2 = A1_2
  L15_2 = A2_2
  L12_2(L13_2, L14_2, L15_2)
  L13_2 = A0_2
  L12_2 = A0_2.update_update_card
  L14_2 = A1_2
  L15_2 = A2_2
  L12_2(L13_2, L14_2, L15_2)
end

L8_1.update_item_widget = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "update_container"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L4_2 = A2_2.update_card
  if not L4_2 then
    return
  end
  L3_2.visible = true
  L4_2 = A2_2.update_card
  L4_2 = L4_2.def
  L4_2 = L4_2.donate
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "card_update"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "vip_points_update"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["vip_shop.base_gems_format"]
  L10_2 = L6_1.int_to_string
  L11_2 = L4_2.vip_points
  if not L11_2 then
    L11_2 = L4_2.gems
  end
  L10_2 = L10_2(L11_2)
  L8_2.points = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.findSkinWidget
  L9_2 = "purchase_bnt_lb"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_1
  L9_2 = L8_2
  L8_2 = L8_2.get_localized_price
  L10_2 = L4_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.caption = L8_2
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "up_benefits"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = nil
  L9_2 = A2_2.update_card
  L9_2 = L9_2.bonus
  if L9_2 then
    L9_2 = A2_2.update_card
    L9_2 = L9_2.bonus
    L9_2 = L9_2[1]
    if L9_2 then
      goto lbl_55
    end
  end
  L9_2 = nil
  ::lbl_55::
  L10_2 = ipairs
  L11_2 = A2_2.update_card
  L11_2 = L11_2.def
  L11_2 = L11_2.items
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L1_1.bonus_card_items
    L15_2 = L15_2.by_id
    L15_2 = L15_2[L14_2]
    L17_2 = A0_2
    L16_2 = A0_2.get_perk_formatted_value
    L18_2 = L15_2
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = "#ffffff"
    if L9_2 then
      L18_2 = L15_2.perk_name
      L19_2 = L9_2.name
      if L18_2 == L19_2 then
        L17_2 = "#91ff1c"
        L16_2 = L9_2.bonus
      end
    end
    L18_2 = L0_1.format
    L19_2 = {}
    L20_2 = TRSTR
    L21_2 = "bonus_perk."
    L22_2 = L14_2
    L23_2 = ".value"
    L21_2 = L21_2 .. L22_2 .. L23_2
    L20_2 = L20_2[L21_2]
    L21_2 = L17_2
    L22_2 = L6_1.int_to_string
    L23_2 = L16_2
    L22_2 = L22_2(L23_2)
    L23_2 = "#ffffff"
    L21_2 = L21_2 .. L22_2 .. L23_2
    L19_2.value = L21_2
    L19_2[1] = L20_2
    L18_2 = L18_2(L19_2)
    if not L8_2 then
      L8_2 = L18_2
    else
      L19_2 = L8_2
      L20_2 = "\n"
      L21_2 = L18_2
      L8_2 = L19_2 .. L20_2 .. L21_2
    end
  end
  L11_2 = L7_2
  L10_2 = L7_2.findWidget
  L12_2 = "up_descr"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2.caption = L8_2
  L11_2 = L3_2
  L10_2 = L3_2.findWidget
  L12_2 = "momentum_bonus"
  L10_2 = L10_2(L11_2, L12_2)
  if L9_2 then
    L11_2 = L9_2.value
    if 0 < L11_2 then
      L11_2 = MyGUI
      L11_2 = L11_2.IntPoint
      L12_2 = 90
      L13_2 = L7_2.top
      L11_2 = L11_2(L12_2, L13_2)
      L7_2.position = L11_2
      L10_2.visible = true
      L12_2 = L3_2
      L11_2 = L3_2.findWidget
      L13_2 = "plus"
      L11_2 = L11_2(L12_2, L13_2)
      L11_2.visible = true
      L12_2 = L10_2
      L11_2 = L10_2.findWidget
      L13_2 = "momentum_title"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L0_1.format
      L13_2 = {}
      L14_2 = TRSTR
      L14_2 = L14_2["bonus_cards.momentum_bonus"]
      L15_2 = L6_1.int_to_string
      L16_2 = L9_2.value
      L15_2 = L15_2(L16_2)
      L13_2.count = L15_2
      L13_2[1] = L14_2
      L12_2 = L12_2(L13_2)
      L11_2.caption = L12_2
      L12_2 = L10_2
      L11_2 = L10_2.findWidget
      L13_2 = "perk_img"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = application
      L12_2 = L12_2.resources
      L13_2 = L12_2
      L12_2 = L12_2.GetDelayedImage
      L14_2 = "gamedata/art/offer_packs/"
      L15_2 = L9_2.name
      L16_2 = ".nxi"
      L14_2 = L14_2 .. L15_2 .. L16_2
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.image = L12_2
  end
  else
    L12_2 = L3_2
    L11_2 = L3_2.findWidget
    L13_2 = "plus"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = false
    L10_2.visible = false
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = 68
    L13_2 = L7_2.top
    L11_2 = L11_2(L12_2, L13_2)
    L7_2.position = L11_2
  end
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "card_update"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L11_2
  L11_2 = L11_2.eventMouseButtonClick
  
  function L13_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_purchase_click
    L2_3 = A2_2
    L3_3 = A1_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L11_2(L12_2, L13_2)
end

L8_1.update_update_card = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.action
  if L2_2 == "multiply" then
    L2_2 = A1_2.is_factor
    if L2_2 then
      L2_2 = A1_2.modifier
      L2_2 = L2_2 / 100
      if L2_2 then
        goto lbl_16
      end
    end
    L2_2 = A1_2.modifier
    L2_2 = L2_2 - 100
    if L2_2 then
      goto lbl_16
    end
  end
  L2_2 = A1_2.modifier
  ::lbl_16::
  L3_2 = A1_2.reward_type
  if L3_2 then
    L3_2 = A1_2.reward_amount
    if L3_2 then
      goto lbl_23
    end
  end
  L3_2 = L2_2
  ::lbl_23::
  return L3_2
end

L8_1.get_perk_formatted_value = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = A2_2._def
  L5_2 = L5_2.donate_id
  L6_2 = L3_2.model
  L6_2 = L6_2.offer_shop
  L6_2 = L6_2[L5_2]
  L7_2 = L6_2
  L6_2 = L6_2.is_available_to_get
  L8_2 = L4_2
  L9_2 = nil
  L10_2 = A2_2._def
  L10_2 = L10_2.length
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  if L6_2 then
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "buy"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "vip_points_tb"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "bought_caption"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
  else
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "buy"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "vip_points_tb"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "bought_caption"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L7_2 = L3_2.model
    L7_2 = L7_2.donate
    L7_2 = L7_2[L5_2]
    L7_2 = L7_2.last_purchased_at
    L8_2 = A2_2._def
    L8_2 = L8_2.length
    L7_2 = L7_2 + L8_2
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "bought_caption"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["vip_shop.card_bonus_active"]
    L12_2 = L4_1.timediff_tostring
    L13_2 = L7_2 - L4_2
    L12_2 = L12_2(L13_2)
    L10_2.time = L12_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2.caption = L9_2
  end
end

L8_1.update_item_timers = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = 1
  return L1_2
end

L8_1.get_sub_items_count = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2._base_item_size
  return L1_2
end

L8_1.get_sub_items_size = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = "nx_offer_shop_one_item_list"
  return L1_2
end

L8_1.get_list_skin = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = "ui/offers_shop/card_cell.layout"
  return L1_2
end

L8_1.get_element_layout = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.offer_shop
  L5_2 = A1_2._def
  L5_2 = L5_2.donate_id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2
  L4_2 = L4_2.is_available_to_get
  L6_2 = L3_2
  L7_2 = nil
  L8_2 = A1_2._def
  L8_2 = L8_2.length
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    L5_2 = A1_2.update_card
    if L5_2 then
      L5_2 = L2_2.model
      L5_2 = L5_2.offer_shop
      L6_2 = A1_2._def
      L6_2 = L6_2.donate_id
      L5_2 = L5_2[L6_2]
      L6_2 = L5_2
      L5_2 = L5_2.is_available_to_update
      L7_2 = L3_2
      L8_2 = A1_2.update_card
      L8_2 = L8_2.def
      L8_2 = L8_2.donate_id
      L9_2 = A1_2._def
      L9_2 = L9_2.length
      L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
      L4_2 = L5_2
    end
  end
  return L4_2
end

L8_1.check_avalible = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "update_container"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.findWidget
    L5_2 = "bonus_glow"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = application
    L4_2 = L4_2.resources
    L5_2 = L4_2
    L4_2 = L4_2.GetDelayedImage
    L6_2 = "gamedata/art/offer_packs/bonus_glow.nxi"
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.image = L4_2
    L4_2 = L2_2
    L3_2 = L2_2.findWidget
    L5_2 = "bonus_separator"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = application
    L4_2 = L4_2.resources
    L5_2 = L4_2
    L4_2 = L4_2.GetDelayedImage
    L6_2 = "gamedata/art/offer_packs/bonus_separator.nxi"
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.image = L4_2
  end
end

L8_1.on_widget_create = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.update_content
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  A1_2 = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.realign_items
  L2_2(L3_2)
  return A1_2
end

L8_1.update_content = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 0
  L2_2 = ipairs
  L3_2 = A0_2.items
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.update_card
    if L7_2 then
      L7_2 = L9_1
      L1_2 = L1_2 + L7_2
    end
  end
  L2_2 = A0_2.items
  L2_2 = #L2_2
  if 0 < L2_2 then
    L2_2 = math
    L2_2 = L2_2.ceil
    L3_2 = A0_2.items
    L3_2 = #L3_2
    L3_2 = L1_2 / L3_2
    L2_2 = L2_2(L3_2)
    A0_2._add_size = L2_2
  else
    A0_2._add_size = 0
  end
  return L1_2
end

L8_1.get_size_path = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = 2
  L2_2 = ipairs
  L3_2 = A0_2.items
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._widgets
    L8_2 = L6_2._def
    L8_2 = L8_2.id
    L7_2 = L7_2[L8_2]
    if L7_2 then
      L8_2 = L7_2.widget
      if L8_2 then
        L8_2 = L7_2.widget
        L9_2 = MyGUI
        L9_2 = L9_2.IntPoint
        L10_2 = L8_2.left
        L11_2 = L1_2
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.position = L9_2
        L9_2 = L6_2.update_card
        if L9_2 then
          L9_2 = A0_2._base_item_size
          L10_2 = L9_1
          L9_2 = L9_2 + L10_2
          if L9_2 then
            goto lbl_34
          end
        end
        L9_2 = A0_2._base_item_size
        ::lbl_34::
        L10_2 = MyGUI
        L10_2 = L10_2.IntSize
        L11_2 = L8_2.size
        L11_2 = L11_2.width
        L12_2 = L9_2
        L10_2 = L10_2(L11_2, L12_2)
        L8_2.size = L10_2
        L1_2 = L1_2 + L9_2
      end
    end
  end
  L2_2 = A0_2._root
  L3_2 = L2_2
  L2_2 = L2_2.setProperty
  L4_2 = "ItemSize"
  L5_2 = A0_2._base_item_size
  L6_2 = A0_2._add_size
  L5_2 = L5_2 + L6_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2._root
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = A0_2._container
  L4_2 = L4_2.width
  L5_2 = A0_2._root
  L5_2 = L5_2.size
  L5_2 = L5_2.height
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.canvasSize = L3_2
end

L8_1.realign_items = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L3_2 = A0_2.check_avalible
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.offer_shop
  L6_2 = A1_2._def
  L6_2 = L6_2.donate_id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2
  L5_2 = L5_2.is_available_to_get
  L7_2 = L4_2
  L8_2 = nil
  L9_2 = A1_2._def
  L9_2 = L9_2.length
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = A1_2.donate_def
  if not L5_2 then
    L7_2 = A1_2.update_card
    L7_2 = L7_2.def
    L6_2 = L7_2.donate
  end
  L7_2 = A0_2._window
  L8_2 = L7_2
  L7_2 = L7_2.on_purchase_item
  L9_2 = A0_2
  L10_2 = L6_2
  L11_2 = A2_2
  L12_2 = A1_2
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
end

L8_1.on_purchase_click = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._window
  L2_2 = L1_2
  L1_2 = L1_2.setup_window_content
  L1_2(L2_2)
end

L8_1.on_purcased = L10_1
return L8_1

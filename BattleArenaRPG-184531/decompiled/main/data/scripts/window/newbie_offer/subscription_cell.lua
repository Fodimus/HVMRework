local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.item_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.context"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.time"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L9_1 = L9_1()

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = assert
  L2_2 = tonumber
  L4_2 = A0_2
  L3_2 = A0_2.getUserString
  L5_2 = "MaxHeight"
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2)
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2.textSize
  L3_2 = A0_2.size
  L4_2 = false
  while true do
    L5_2 = L2_2.width
    L6_2 = L3_2.width
    if not (L5_2 > L6_2) then
      L5_2 = L2_2.height
      L6_2 = L3_2.height
    end
    if not (L5_2 > L6_2) or L4_2 then
      break
    end
    L5_2 = L3_2.height
    L5_2 = L5_2 + 10
    L3_2.height = L5_2
    L5_2 = L3_2.height
    if L1_2 <= L5_2 then
      L3_2.height = L1_2
      L4_2 = true
    end
    A0_2.size = L3_2
    L2_2 = A0_2.textSize
  end
  L5_2 = L2_2.width
  L6_2 = L3_2.width
  if L5_2 <= L6_2 then
    L5_2 = L2_2.height
    L6_2 = L3_2.height
    if L5_2 < L6_2 then
      L5_2 = L2_2.height
      L3_2.height = L5_2
      A0_2.size = L3_2
    end
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.layout = "ui/newbie_offer/subscription_cell.layout"
  L3_2 = A0_2
  L2_2 = A0_2.update_layout
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  if not L2_2 then
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = assert
    L5_2 = A0_2.layout
    L6_2 = "need layout"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = ""
    L6_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    A0_2.root = L2_2
    L2_2 = A0_2.root
    L2_2 = L2_2.width
    A0_2.width = L2_2
    L2_2 = A0_2.root
    L3_2 = {}
    L4_2 = A0_2.width
    L5_2 = A0_2.root
    L5_2 = L5_2.height
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.size = L3_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.width
  A0_2.width = L2_2
end

L9_1.update_layout = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = L4_1.newbie_subscription
  L2_2 = L2_2.by_id
  L3_2 = A1_2.offer_id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.day_count
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "caption"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["newbie_offer.future_reward"]
  L5_2.amount = L2_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "vip_points"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["vip_shop.base_gems_format"]
  L7_2 = A1_2.donate
  L7_2 = L7_2.vip_points
  L5_2.points = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = A1_2.donate
  L3_2 = L3_2.localized_price
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "buy_btn"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.caption = L3_2
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "card_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/purchase_icons/"
  L8_2 = A1_2.card_icon
  L9_2 = ".nxi"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.image = L5_2
  L5_2 = A1_2.daily_rewards
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.findWidget
    L7_2 = "buy_rewards_panel"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A1_2.item
    L7_2 = A1_2.daily_rewards
    L8_2 = L3_1.newbie_offer_reward
    L8_2 = L8_2.action_quantum
    L7_2 = L7_2[L8_2]
    L7_2 = L7_2.amount
    L7_2 = L7_2 * L2_2
    L6_2.amount = L7_2
    L7_2 = A0_2
    L6_2 = A0_2.findWidget
    L8_2 = "hero_container"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L2_1.fill_layout
    L8_2 = L6_2
    L9_2 = A1_2.item
    L7_2(L8_2, L9_2)
    L7_2 = 1
    L8_2 = A1_2.daily_rewards
    L9_2 = L3_1.newbie_offer_reward
    L9_2 = L9_2.resource
    L8_2 = L8_2[L9_2]
    L8_2 = L8_2.amount
    L8_2 = L8_2 * L2_2
    L10_2 = A0_2
    L9_2 = A0_2.findWidget
    L11_2 = "gems_all_tb"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L1_1.int_to_string
    L11_2 = L8_2
    L10_2 = L10_2(L11_2)
    L11_2 = TRSTR
    L11_2 = L11_2.icon_gems
    L10_2 = L10_2 .. L11_2
    L9_2.caption = L10_2
    L10_2 = L5_2
    L9_2 = L5_2.createWidget
    L11_2 = "ImageWidget"
    L12_2 = "ng_common_icon"
    L13_2 = MyGUI
    L13_2 = L13_2.IntCoord
    L14_2 = 19
    L15_2 = 110
    L16_2 = 51
    L17_2 = 46
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = MyGUI
    L14_2 = L14_2.Align
    L14_2 = L14_2()
    L15_2 = "item_container"
    L16_2 = L7_2
    L15_2 = L15_2 .. L16_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L10_2 = L4_1.chest_types
    L10_2 = L10_2.by_type
    L11_2 = A1_2.daily_rewards
    L12_2 = L3_1.newbie_offer_reward
    L12_2 = L12_2.chest
    L11_2 = L11_2[L12_2]
    L11_2 = L11_2.subtype
    L10_2 = L10_2[L11_2]
    L11_2 = "icon_chest_"
    L12_2 = L10_2.drop_line
    L11_2 = L11_2 .. L12_2
    L12_2 = images
    L12_2 = L12_2.icons
    L12_2 = L12_2[L11_2]
    L9_2.image = L12_2
    L14_2 = A0_2
    L13_2 = A0_2.findWidget
    L15_2 = "item_lable"
    L16_2 = L7_2
    L15_2 = L15_2 .. L16_2
    L13_2 = L13_2(L14_2, L15_2)
    if not L13_2 then
      L15_2 = L5_2
      L14_2 = L5_2.createWidget
      L16_2 = "TextWidget"
      L17_2 = "ng_label_14"
      L18_2 = MyGUI
      L18_2 = L18_2.IntCoord
      L19_2 = 56
      L20_2 = 140
      L21_2 = 15
      L22_2 = 15
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L19_2 = MyGUI
      L19_2 = L19_2.Align
      L19_2 = L19_2()
      L20_2 = "item_lable"
      L21_2 = L7_2
      L20_2 = L20_2 .. L21_2
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L13_2 = L14_2
    end
    L14_2 = "x"
    L15_2 = A1_2.daily_rewards
    L16_2 = L3_1.newbie_offer_reward
    L16_2 = L16_2.chest
    L15_2 = L15_2[L16_2]
    L15_2 = L15_2.amount
    L15_2 = L15_2 * L2_2
    L14_2 = L14_2 .. L15_2
    L13_2.caption = L14_2
    L15_2 = L13_2
    L14_2 = L13_2.setProperty
    L16_2 = "FontName"
    L17_2 = "ng_main_14_ol"
    L14_2(L15_2, L16_2, L17_2)
    L15_2 = L13_2
    L14_2 = L13_2.setProperty
    L16_2 = "TextOutlineColour"
    L17_2 = "#000000"
    L14_2(L15_2, L16_2, L17_2)
  end
  L5_2 = L9_1.fill_stars
  L6_2 = A0_2
  L7_2 = A1_2.offer_id
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "rewards_container"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "rewards_container"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.enabled = false
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "buy_container"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = true
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "buy_container"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.enabled = true
end

L9_1.fill_layout_buy = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L4_1.newbie_subscription
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.rewards
  L4_2 = L3_1.newbie_offer_reward
  L4_2 = L4_2.action_quantum
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.count
  L4_2 = L2_2.day_count
  L3_2 = L3_2 * L4_2
  L4_2 = 1
  L5_2 = L4_1.evolve_levels
  L5_2 = L5_2.by_id
  L5_2 = L5_2[1]
  L5_2 = L5_2.summon_fragments
  L3_2 = L3_2 - L5_2
  L5_2 = 2
  L6_2 = L4_1.evolve_levels
  L6_2 = L6_2.by_id_sorted
  L6_2 = #L6_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L4_1.evolve_levels
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L8_2]
    L9_2 = L9_2.upgrade_fragments
    L3_2 = L3_2 - L9_2
    if L3_2 < 0 then
      break
    end
    L4_2 = L8_2
  end
  L5_2 = 1
  L6_2 = 5
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = A0_2
    L9_2 = A0_2.findWidget
    L11_2 = "star_"
    L12_2 = tostring
    L13_2 = L8_2
    L12_2 = L12_2(L13_2)
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L8_2 <= L4_2
    L9_2.enabled = L10_2
  end
end

L9_1.fill_stars = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  L2_2 = L7_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.newbie_subscriptions
  L3_2 = A1_2.offer_id
  L2_2 = L2_2[L3_2]
  L3_2 = L7_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  A1_2.status = "tomorrow"
  L4_2 = L2_2.reward_taken
  L5_2 = L4_1.newbie_subscription
  L5_2 = L5_2.by_id
  L6_2 = A1_2.offer_id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.day_count
  if L4_2 >= L5_2 then
    A1_2.status = "recieved"
  else
    L5_2 = L2_2
    L4_2 = L2_2.daily_reward_available
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      A1_2.status = "available"
    end
  end
  L4_2 = A1_2.status
  L5_2 = L4_2 == "recieved"
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "card_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/purchase_icons/"
  L10_2 = A1_2.card_icon
  L11_2 = ".nxi"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.image = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "caption"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L11_2 = "newbie_subscription.reward_"
  L12_2 = L4_2
  L11_2 = L11_2 .. L12_2
  L10_2 = L10_2[L11_2]
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L7_2 = A1_2.daily_rewards
  if L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.findWidget
    L9_2 = "rewards_panel"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = 35
    L9_2 = math
    L9_2 = L9_2.max
    L10_2 = L7_2.size
    L10_2 = L10_2.width
    L11_2 = A1_2.rewards
    L11_2 = #L11_2
    L11_2 = L8_2 * L11_2
    L10_2 = L10_2 - L11_2
    L10_2 = L10_2 / 2
    L11_2 = 1
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = 6
    L11_2 = 1
    L12_2 = ipairs
    L13_2 = A1_2.daily_rewards
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L16_2.type
      L18_2 = L3_1.newbie_offer_reward
      L18_2 = L18_2.action_quantum
      if L17_2 == L18_2 then
        L17_2 = MyGUI
        L17_2 = L17_2.LayoutManager
        L17_2 = L17_2.getInstancePtr
        L17_2 = L17_2()
        L18_2 = L17_2
        L17_2 = L17_2.loadLayout
        L19_2 = "ui/newbie_offer/newbie_hero_cell.layout"
        L20_2 = ""
        L21_2 = L7_2
        L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
        L17_2 = L17_2[1]
        L18_2 = MyGUI
        L18_2 = L18_2.IntPoint
        L19_2 = L9_2
        L20_2 = L10_2
        L21_2 = 51
        L22_2 = 46
        L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
        L17_2.position = L18_2
        L18_2 = L16_2.amount
        L16_2.amount = 0
        L19_2 = L2_1.fill_layout
        L20_2 = L17_2
        L21_2 = L16_2
        L22_2 = L5_2
        L19_2(L20_2, L21_2, L22_2)
        L17_2.inheritsPick = true
        L20_2 = L17_2
        L19_2 = L17_2.findWidget
        L21_2 = "amount"
        L19_2 = L19_2(L20_2, L21_2)
        L20_2 = "x"
        L21_2 = L18_2
        L20_2 = L20_2 .. L21_2
        L19_2.caption = L20_2
        L16_2.amount = L18_2
        L19_2 = math
        L19_2 = L19_2.max
        L20_2 = L9_2 + L8_2
        L21_2 = 0
        L19_2 = L19_2(L20_2, L21_2)
        L9_2 = L9_2 + L19_2
      else
        L17_2 = L16_2.type
        L18_2 = L3_1.newbie_offer_reward
        L18_2 = L18_2.resource
        if L17_2 == L18_2 then
          L17_2 = MyGUI
          L17_2 = L17_2.LayoutManager
          L17_2 = L17_2.getInstancePtr
          L17_2 = L17_2()
          L18_2 = L17_2
          L17_2 = L17_2.loadLayout
          L19_2 = "ui/newbie_offer/newbie_item_cell.layout"
          L20_2 = ""
          L21_2 = L7_2
          L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
          L17_2 = L17_2[1]
          L18_2 = MyGUI
          L18_2 = L18_2.IntPoint
          L19_2 = L9_2
          L20_2 = L10_2
          L21_2 = 45
          L22_2 = 30
          L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
          L17_2.position = L18_2
          L17_2.inheritsPick = true
          L18_2 = L2_1.resource_cell
          L19_2 = L17_2
          L20_2 = {}
          L21_2 = L16_2.amount
          L20_2.amount = L21_2
          L21_2 = L16_2.subtype
          L20_2.resource_name = L21_2
          L20_2.disabled = L5_2
          L18_2(L19_2, L20_2)
          L18_2 = math
          L18_2 = L18_2.max
          L19_2 = L9_2 + L8_2
          L20_2 = 0
          L18_2 = L18_2(L19_2, L20_2)
          L9_2 = L9_2 + L18_2
        else
          L17_2 = L16_2.type
          L18_2 = L3_1.newbie_offer_reward
          L18_2 = L18_2.chest
          if L17_2 == L18_2 then
            L17_2 = 18
            L19_2 = L7_2
            L18_2 = L7_2.createWidget
            L20_2 = "ImageWidget"
            L21_2 = "ng_common_image_keep_aspect"
            L22_2 = MyGUI
            L22_2 = L22_2.IntCoord
            L23_2 = L9_2 + L17_2
            L24_2 = L10_2
            L25_2 = 51
            L26_2 = 46
            L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
            L23_2 = MyGUI
            L23_2 = L23_2.Align
            L23_2 = L23_2()
            L24_2 = "item_container"
            L25_2 = L15_2
            L24_2 = L24_2 .. L25_2
            L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
            L19_2 = L4_1.chest_types
            L19_2 = L19_2.by_type
            L20_2 = L16_2.subtype
            L19_2 = L19_2[L20_2]
            L20_2 = "icon_chest_"
            L21_2 = L19_2.drop_line
            L20_2 = L20_2 .. L21_2
            L21_2 = images
            L21_2 = L21_2.icons
            L21_2 = L21_2[L20_2]
            L18_2.image = L21_2
            L18_2.inheritsPick = true
            L22_2 = L0_1.iif
            L23_2 = L5_2
            L24_2 = "#777777"
            L25_2 = "#ffffff"
            L22_2 = L22_2(L23_2, L24_2, L25_2)
            L18_2.colour = L22_2
            L23_2 = A0_2
            L22_2 = A0_2.findWidget
            L24_2 = "item_lable"
            L25_2 = L15_2
            L24_2 = L24_2 .. L25_2
            L22_2 = L22_2(L23_2, L24_2)
            if not L22_2 then
              L24_2 = L7_2
              L23_2 = L7_2.createWidget
              L25_2 = "TextWidget"
              L26_2 = "ng_label_14"
              L27_2 = MyGUI
              L27_2 = L27_2.IntCoord
              L28_2 = L9_2 + 37
              L28_2 = L28_2 + L17_2
              L29_2 = L10_2 + 30
              L30_2 = 15
              L31_2 = 15
              L27_2 = L27_2(L28_2, L29_2, L30_2, L31_2)
              L28_2 = MyGUI
              L28_2 = L28_2.Align
              L28_2 = L28_2()
              L29_2 = "item_lable"
              L30_2 = L15_2
              L29_2 = L29_2 .. L30_2
              L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
              L22_2 = L23_2
            end
            L23_2 = "x"
            L24_2 = L16_2.amount
            L23_2 = L23_2 .. L24_2
            L22_2.caption = L23_2
            L24_2 = L22_2
            L23_2 = L22_2.setProperty
            L25_2 = "FontName"
            L26_2 = "ng_main_14_ol"
            L23_2(L24_2, L25_2, L26_2)
            if not L5_2 then
              L24_2 = L22_2
              L23_2 = L22_2.setProperty
              L25_2 = "TextOutlineColour"
              L26_2 = "#000000"
              L23_2(L24_2, L25_2, L26_2)
            else
              L24_2 = L22_2
              L23_2 = L22_2.setProperty
              L25_2 = "TextOutlineColour"
              L26_2 = "#38270a"
              L23_2(L24_2, L25_2, L26_2)
            end
            L23_2 = math
            L23_2 = L23_2.max
            L24_2 = L9_2 + L8_2
            L25_2 = L9_2 + L17_2
            L26_2 = L18_2.width
            L25_2 = L25_2 + L26_2
            L23_2 = L23_2(L24_2, L25_2)
            L9_2 = L9_2 + L23_2
          end
        end
      end
      L17_2 = L9_2 + L8_2
      L18_2 = L7_2.size
      L18_2 = L18_2.width
      if L17_2 >= L18_2 then
        L10_2 = L10_2 + 52
        L17_2 = math
        L17_2 = L17_2.max
        L18_2 = L7_2.size
        L18_2 = L18_2.width
        L19_2 = A1_2.daily_rewards
        L19_2 = #L19_2
        L19_2 = L8_2 * L19_2
        L18_2 = L18_2 - L19_2
        L18_2 = L18_2 / 2
        L19_2 = 1
        L17_2 = L17_2(L18_2, L19_2)
        L9_2 = L17_2
      end
      L11_2 = L11_2 + 1
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "rewards_left"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = TRSTR
  L8_2 = L8_2["newbie_subscription.all_got_desc"]
  L7_2.caption = L8_2
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "rewards_left"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2 == "recieved"
  L7_2.visible = L8_2
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "text"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = TRSTR
  L8_2 = L8_2["vip_shop.next_reward_after"]
  L7_2.caption = L8_2
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "progress_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2 == "tomorrow"
  L7_2.visible = L8_2
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "description"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["newbie_subscription.days_left"]
  L11_2 = A1_2.rewards_left
  L9_2.amount = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "get_reward"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = TRSTR
  L8_2 = L8_2["spaceport.complete_button"]
  L7_2.caption = L8_2
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "get_reward"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2 == "available"
  L7_2.visible = L8_2
  L7_2 = L4_2 == "available"
  L6_2.visible = L7_2
  L7_2 = L9_1.update
  L8_2 = A0_2
  L9_2 = A1_2
  L7_2(L8_2, L9_2)
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "rewards_container"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = true
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "rewards_container"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.enabled = true
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "buy_container"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = false
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "buy_container"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.enabled = false
end

L9_1.fill_layout_reward = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L7_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.newbie_subscriptions
  L3_2 = A1_2.offer_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.was_bought
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L7_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = "tomorrow"
  L5_2 = L2_2.reward_taken
  L6_2 = L4_1.newbie_subscription
  L6_2 = L6_2.by_id
  L7_2 = A1_2.offer_id
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.day_count
  if L5_2 >= L6_2 then
    L4_2 = "recieved"
  else
    L6_2 = L2_2
    L5_2 = L2_2.daily_reward_available
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L4_2 = "available"
    end
  end
  L5_2 = A1_2.status
  if L4_2 ~= L5_2 then
    L5_2 = L9_1.fill_layout_reward
    L6_2 = A0_2
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
  else
    L5_2 = A1_2.status
    if L5_2 == "tomorrow" then
      L6_2 = A0_2
      L5_2 = A0_2.findWidget
      L7_2 = "progress_container"
      L5_2 = L5_2(L6_2, L7_2)
      L7_2 = L5_2
      L6_2 = L5_2.findWidget
      L8_2 = "progress"
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = L2_2
      L7_2 = L2_2.daily_reward_available_in
      L9_2 = L3_2
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.progressRange = 86400
      L8_2 = 86400 - L7_2
      L6_2.progressPosition = L8_2
      L9_2 = L5_2
      L8_2 = L5_2.findWidget
      L10_2 = "label"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L8_1.timediff_tostring
      L10_2 = L7_2
      L9_2 = L9_2(L10_2)
      L8_2.caption = L9_2
    end
  end
end

L9_1.update = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A2_2
  L5_2 = L3_2
  L4_2 = L3_2.get_baloon_pos
  L6_2 = A0_2.absoluteRect
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "name"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "descr"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "gift_descr"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = false
  L8_2 = A1_2.type
  L9_2 = L3_1.newbie_offer_reward
  L9_2 = L9_2.action_quantum
  if L8_2 == L9_2 then
    L8_2 = L6_1.get_item_name
    L9_2 = A1_2.id
    L8_2 = L8_2(L9_2)
    L5_2.caption = L8_2
    L8_2 = L6_1.get_item_descr
    L9_2 = A1_2.id
    L8_2 = L8_2(L9_2)
    L6_2.caption = L8_2
  else
    L8_2 = A1_2.type
    L9_2 = L3_1.newbie_offer_reward
    L9_2 = L9_2.chest
    if L8_2 == L9_2 then
      L8_2 = TRSTR
      L8_2 = L8_2["newbie_offer.chest"]
      L5_2.caption = L8_2
      L8_2 = TRSTR
      L9_2 = "chest."
      L10_2 = A1_2.subtype
      L11_2 = ".name"
      L9_2 = L9_2 .. L10_2 .. L11_2
      L8_2 = L8_2[L9_2]
      L6_2.caption = L8_2
    else
      L8_2 = A1_2.type
      L9_2 = L3_1.newbie_offer_reward
      L9_2 = L9_2.resource
      if L8_2 == L9_2 then
        L8_2 = TRSTR
        L9_2 = A1_2.subtype
        L8_2 = L8_2[L9_2]
        L5_2.caption = L8_2
        L8_2 = TRSTR
        L9_2 = A1_2.subtype
        L10_2 = ".descr"
        L9_2 = L9_2 .. L10_2
        L8_2 = L8_2[L9_2]
        L6_2.caption = L8_2
      end
    end
  end
  L8_2 = L10_1
  L9_2 = L6_2
  L8_2(L9_2)
  L8_2 = L6_2.top
  L9_2 = L6_2.height
  L8_2 = L8_2 + L9_2
  L8_2 = L8_2 + 10
  L10_2 = L3_2
  L9_2 = L3_2.show
  L12_2 = L3_2
  L11_2 = L3_2.resize
  L13_2 = 0
  L15_2 = L3_2
  L14_2 = L3_2.findWidget
  L16_2 = "content"
  L14_2 = L14_2(L15_2, L16_2)
  L14_2 = L14_2.height
  L14_2 = L8_2 - L14_2
  L15_2 = L4_2
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
end

L9_1.show_info_popup = L11_1
return L9_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.actions.hero_scene_class"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.time"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.item_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.vip.vip_shop_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.iap"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.anim.icon"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.anim.money_get"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.actions.special_actions"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "model.commands"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.campaign.chest_opening_modal"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.newbie_offer.newbie_subscription_chest_opening_modal"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "ui.scene_manager"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.newbie_offer.subscriptions_panel"
L19_1 = L19_1(L20_1)
L20_1 = L0_1.class
L21_1 = L1_1
L20_1 = L20_1(L21_1)
L20_1.parent_visible = false
L20_1.name = "subscriptions_window"
L20_1.hero_scene_class = L2_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "action_name"
  L1_2(L2_2, L3_2)
  L1_2 = L5_1.settings
  L1_2 = L1_2.newbie_calendar_new_layout
  A0_2.new_layout = L1_2
  L1_2 = A0_2.new_layout
  if L1_2 then
    L1_2 = require
    L2_2 = "window.newbie_offer.subscription_cell_v2"
    L1_2 = L1_2(L2_2)
    A0_2.cell_common = L1_2
    A0_2.layout = "ui/newbie_offer/subscriptions_window_v2.layout"
  else
    L1_2 = require
    L2_2 = "window.newbie_offer.subscription_cell"
    L1_2 = L1_2(L2_2)
    A0_2.cell_common = L1_2
    A0_2.layout = "ui/newbie_offer/subscriptions_window.layout"
  end
  L1_2 = L14_1.newbie_offer
  L2_2 = L1_2
  L1_2 = L1_2.get
  L1_2 = L1_2(L2_2)
  A0_2.action = L1_2
end

L20_1._init = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L19_1
  L2_2 = A0_2
  L3_2 = A0_2.root
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_open_subscriptions_chest
    L0_3(L1_3)
  end
  
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._subscription_panel = L1_2
  L1_2 = L11_1
  L2_2 = L1_2
  L1_2 = L1_2.load_all_products
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L1_2 = A0_2.new_layout
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "x_label_place"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = application
    L2_2 = L2_2.resources
    L3_2 = L2_2
    L2_2 = L2_2.GetDelayedImage
    L4_2 = "gamedata/art/actions/big_sale_badge.nxi"
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.image = L2_2
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "caption_decr"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2.elements
    L3_2 = L3_2[1]
    L4_2 = L5_1.newbie_subscription
    L4_2 = L4_2.by_id
    L5_2 = L3_2.offer_id
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.day_count
    if not L4_2 then
      L4_2 = 0
    end
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["newbie_offer.caption_descrp"]
    L6_2.days = L4_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L2_2.caption = L5_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.load_hero
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_benefit
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.send_open_stat
  L1_2(L2_2)
end

L20_1.on_show = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.get_benefit
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "benefit"
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L1_2 = A0_2.new_layout
      if L1_2 then
        L1_2 = A0_2.root
        L2_2 = L1_2
        L1_2 = L1_2.findWidget
        L3_2 = "count"
        L1_2 = L1_2(L2_2, L3_2)
        L3_2 = A0_2
        L2_2 = A0_2.get_benefit
        L2_2 = L2_2(L3_2)
        L3_2 = "%"
        L2_2 = L2_2 .. L3_2
        L1_2.caption = L2_2
      else
        L1_2 = A0_2.root
        L2_2 = L1_2
        L1_2 = L1_2.findWidget
        L3_2 = "benefit"
        L1_2 = L1_2(L2_2, L3_2)
        L2_2 = L0_1.format
        L3_2 = {}
        L4_2 = TRSTR
        L4_2 = L4_2["newbie_offer.benefit"]
        L6_2 = A0_2
        L5_2 = A0_2.get_benefit
        L5_2 = L5_2(L6_2)
        L3_2.count = L5_2
        L3_2[1] = L4_2
        L2_2 = L2_2(L3_2)
        L1_2.caption = L2_2
        L1_2 = A0_2.root
        L2_2 = L1_2
        L1_2 = L1_2.findWidget
        L3_2 = "x_label"
        L1_2 = L1_2(L2_2, L3_2)
        L2_2 = "x"
        L4_2 = A0_2
        L3_2 = A0_2.get_benefit
        L3_2 = L3_2(L4_2)
        L3_2 = L3_2 / 100
        L2_2 = L2_2 .. L3_2
        L1_2.caption = L2_2
      end
    end
  end
end

L20_1.update_benefit = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = "window_show"
  L2_2.k1 = "gems_purchase"
  L4_2 = A0_2.action
  L4_2 = L4_2.name
  L2_2.k2 = L4_2
  L4_2 = L1_2.level
  L2_2.type = L4_2
  L4_2 = A0_2.action
  L4_2 = L4_2.unit_id
  L2_2.item = L4_2
  L2_2[1] = L3_2
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "window"
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L20_1.send_open_stat = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = A0_2.new_layout
  if L1_2 then
    L1_2 = 1.21
    return L1_2
  end
  L1_2 = 1.1
  return L1_2
end

L20_1.get_hero_scale = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.units
  L1_2 = L1_2.by_id
  L2_2 = A0_2.action
  L2_2 = L2_2.unit_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L20_1.get_hero_def = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_scene_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = nil
  L3_2 = A0_2.new_layout
  if L3_2 then
    L3_2 = {}
    L3_2.scene_layout = "ui/newbie_offer/subscriptions_hero_scene_v2.layout"
    L3_2.hero_platform_image = "gamedata/art/season_battle/season_battle_platform.nxi"
    L2_2 = L3_2
  end
  L3_2 = A0_2.hero_scene_class
  L4_2 = L1_2
  L5_2 = A0_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.hero_scene = L3_2
  L4_2 = A0_2.hero_scene
  L5_2 = L4_2
  L4_2 = L4_2.set_hero_def
  L7_2 = A0_2
  L6_2 = A0_2.get_hero_def
  L6_2, L7_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.hero_scene
  L5_2 = L4_2
  L4_2 = L4_2.set_scale
  L7_2 = A0_2
  L6_2 = A0_2.get_hero_scale
  L6_2, L7_2 = L6_2(L7_2)
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.hero_scene
  L5_2 = L4_2
  L4_2 = L4_2.setup_hero
  L4_2(L5_2)
end

L20_1.load_hero = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.new_layout
  if not L1_2 then
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_state"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = A0_2.action
  L3_2 = L3_2.unit_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.is_unlocked
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = TRSTR
    L4_2 = L4_2["newbie_offer.hero_status"]
    L1_2.caption = L4_2
  else
    L5_2 = A0_2
    L4_2 = A0_2.get_hero_def
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2.get_level
    if not L5_2 then
      L5_2 = 1
    end
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["newbie_offer.hero_desc"]
    L7_2.arena = L5_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L1_2.caption = L6_2
    L7_2 = L1_2
    L6_2 = L1_2.setProperty
    L8_2 = "TextColour"
    L9_2 = "#FFD837"
    L6_2(L7_2, L8_2, L9_2)
  end
end

L20_1.update_hero_state = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "products_scroll"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L1_2
    L1_2 = L1_2.redrawAllItems
    L1_2(L2_2)
  end
end

L20_1.on_show_modal = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._subscription_panel
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
  L1_2 = A0_2.hero_scene
  L2_2 = L1_2
  L1_2 = L1_2.on_window_close
  L1_2(L2_2)
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L20_1.on_close = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = A0_2.cell_common
  L2_2 = {}
  A0_2.elements = L2_2
  L2_2 = L5_1.actions
  L2_2 = L2_2.by_name
  L2_2 = L2_2.newbie_offer
  if not L2_2 then
    return
  end
  L3_2 = L5_1.newbie_subscription
  L3_2 = L3_2.by_id_sorted
  L4_2 = L3_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.enable
    if L10_2 then
      L10_2 = {}
      L11_2 = L9_2.id
      L10_2.offer_id = L11_2
      L11_2 = L10_2.offer_id
      L11_2 = L3_2[L11_2]
      L12_2 = L5_1.donate
      L12_2 = L12_2.by_id
      L13_2 = L11_2.product_id
      L12_2 = L12_2[L13_2]
      L13_2 = L3_1.instance
      L13_2 = L13_2.model
      L13_2 = L13_2.donate
      L14_2 = L11_2.product_id
      L13_2 = L13_2[L14_2]
      L14_2 = L13_2
      L13_2 = L13_2.state
      L15_2 = L4_2
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = L6_1.donate_state
      L14_2 = L14_2.disabled
      if L13_2 ~= L14_2 then
        L13_2 = A0_2.action
        L13_2 = L13_2.unit_id
        L14_2 = {}
        L15_2 = L12_2.id
        L14_2.id = L15_2
        L14_2.def = L12_2
        L15_2 = L11_1
        L16_2 = L15_2
        L15_2 = L15_2.get_localized_price
        L17_2 = L12_2
        L15_2 = L15_2(L16_2, L17_2)
        L14_2.localized_price = L15_2
        L15_2 = L12_2.vip_points
        if not L15_2 then
          L15_2 = L12_2.gems
        end
        L14_2.vip_points = L15_2
        L10_2.donate = L14_2
        L14_2 = L11_2.benefit
        L10_2.benefit = L14_2
        L14_2 = {}
        L15_2 = L5_1.units
        L15_2 = L15_2.by_id
        L15_2 = L15_2[L13_2]
        L15_2 = L15_2.soul_stone_id
        L14_2.id = L15_2
        L14_2.soul_id = L13_2
        L15_2 = L11_2.quantum_count
        L14_2.amount = L15_2
        L15_2 = L6_1.reward_type
        L15_2 = L15_2.item
        L14_2.type = L15_2
        L10_2.item = L14_2
        L14_2 = L9_2.day_count
        L15_2 = L3_1.instance
        L15_2 = L15_2.model
        L15_2 = L15_2.newbie_subscriptions
        L16_2 = L9_2.id
        L15_2 = L15_2[L16_2]
        L15_2 = L15_2.reward_taken
        L14_2 = L14_2 - L15_2
        L10_2.rewards_left = L14_2
        L14_2 = L10_2.offer_id
        L14_2 = L3_2[L14_2]
        L14_2 = L14_2.rewards
        L15_2 = L10_2.offer_id
        L15_2 = L3_2[L15_2]
        L15_2 = L15_2.rewards
        L10_2.rewards = L15_2
        L15_2 = {}
        L16_2 = ipairs
        L17_2 = L14_2
        L16_2, L17_2, L18_2 = L16_2(L17_2)
        for L19_2, L20_2 in L16_2, L17_2, L18_2 do
          L21_2 = table
          L21_2 = L21_2.insert
          L22_2 = L15_2
          L23_2 = {}
          L24_2 = L20_2.type
          L23_2.type = L24_2
          L24_2 = L20_2.subtype
          L23_2.subtype = L24_2
          L24_2 = L20_2.count
          L23_2.amount = L24_2
          L21_2(L22_2, L23_2)
          L21_2 = L20_2.type
          L22_2 = L6_1.newbie_offer_reward
          L22_2 = L22_2.action_quantum
          if L21_2 == L22_2 then
            L21_2 = L15_2[L19_2]
            L22_2 = L5_1.units
            L22_2 = L22_2.by_id
            L22_2 = L22_2[L13_2]
            L22_2 = L22_2.soul_stone_id
            L21_2.id = L22_2
          end
        end
        L10_2.daily_rewards = L15_2
        L16_2 = L3_1.instance
        L16_2 = L16_2.model
        L16_2 = L16_2.donate
        L17_2 = L11_2.product_id
        L16_2 = L16_2[L17_2]
        L17_2 = L16_2
        L16_2 = L16_2.state
        L18_2 = L4_2
        L16_2 = L16_2(L17_2, L18_2)
        L17_2 = L6_1.donate_state
        L17_2 = L17_2.active
        if L16_2 == L17_2 then
          L16_2 = L1_2.fill_layout_reward
          L10_2.fill_layout = L16_2
        else
          L16_2 = L1_2.fill_layout_buy
          L10_2.fill_layout = L16_2
        end
        L16_2 = L10_2.offer_id
        L16_2 = L3_2[L16_2]
        L16_2 = L16_2.order
        L10_2.priority = L16_2
        L16_2 = L10_2.offer_id
        L16_2 = L3_2[L16_2]
        L16_2 = L16_2.card_icon
        L10_2.card_icon = L16_2
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = A0_2.elements
        L18_2 = L10_2
        L16_2(L17_2, L18_2)
      end
    end
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = A0_2.elements
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "products_scroll"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = A0_2.elements
  L6_2.elements_list = L7_2
  L6_2.window = A0_2
  
  function L7_2(A0_3)
    local L1_3
    L1_3 = A0_3.elements_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L6_2.getItemsCount = L7_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.elements_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L6_2.getItemData = L7_2
  
  function L7_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = L1_2
    L4_3 = A1_3
    L3_3 = L3_3(L4_3)
    L4_3 = L3_3.root
    L5_3 = L4_3
    L4_3 = L4_3.findWidget
    L6_3 = "buy_btn"
    L4_3 = L4_3(L5_3, L6_3)
    if L4_3 then
      L6_3 = L4_3
      L5_3 = L4_3.eventMouseButtonClick
      
      function L7_3()
        local L0_4, L1_4, L2_4
        L0_4 = A0_3
        L1_4 = L0_4
        L0_4 = L0_4.on_buy_clicked
        L2_4 = A1_3
        L0_4(L1_4, L2_4)
      end
      
      L5_3(L6_3, L7_3)
    end
    L5_3 = L3_3.root
    L6_3 = L5_3
    L5_3 = L5_3.findWidget
    L7_3 = "get_reward"
    L5_3 = L5_3(L6_3, L7_3)
    if L5_3 then
      L7_3 = L5_3
      L6_3 = L5_3.eventMouseButtonClick
      
      function L8_3()
        local L0_4, L1_4, L2_4
        L0_4 = A0_3
        L1_4 = L0_4
        L0_4 = L0_4.on_reward_clicked
        L2_4 = A1_3
        L0_4(L1_4, L2_4)
      end
      
      L6_3(L7_3, L8_3)
    end
    L6_3 = L3_3.root
    L7_3 = L6_3
    L6_3 = L6_3.eventMouseButtonClick
    
    function L8_3()
      local L0_4, L1_4, L2_4, L3_4, L4_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.getItemData
      L2_4 = L5_2
      L3_4 = L2_4
      L2_4 = L2_4.getIndexByWidget
      L4_4 = A1_3
      L2_4, L3_4, L4_4 = L2_4(L3_4, L4_4)
      L0_4 = L0_4(L1_4, L2_4, L3_4, L4_4)
      L1_4 = L3_1.instance
      L1_4 = L1_4.model
      L1_4 = L1_4.newbie_subscriptions
      L2_4 = L0_4.offer_id
      L1_4 = L1_4[L2_4]
      L3_4 = L1_4
      L2_4 = L1_4.was_bought
      L2_4 = L2_4(L3_4)
      if not L2_4 then
        L2_4 = A0_3
        L3_4 = L2_4
        L2_4 = L2_4.on_buy_clicked
        L4_4 = A1_3
        L2_4(L3_4, L4_4)
      else
        L2_4 = A0_3
        L3_4 = L2_4
        L2_4 = L2_4.on_reward_clicked
        L4_4 = A1_3
        L2_4(L3_4, L4_4)
      end
    end
    
    L6_3(L7_3, L8_3)
    return L3_3
  end
  
  L6_2.createWidget = L7_2
  
  function L7_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A3_3.update
    if L4_3 then
      L4_3 = A0_3.window
      L5_3 = L4_3
      L4_3 = L4_3.update_cell
      L6_3 = A1_3
      L7_3 = A2_3
      L4_3(L5_3, L6_3, L7_3)
    end
  end
  
  L6_2.updateWidget = L7_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L5_2
    L3_3 = L2_3
    L2_3 = L2_3.scrollToWidget
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    L3_3 = A0_3
    L2_3 = A0_3.getItemData
    L4_3 = L5_2
    L5_3 = L4_3
    L4_3 = L4_3.getIndexByWidget
    L6_3 = A1_3
    L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3)
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L3_3 = A0_3.window
    L4_3 = L3_3
    L3_3 = L3_3.on_purchase_item
    L5_3 = L2_3
    L6_3 = A1_3
    L3_3(L4_3, L5_3, L6_3)
  end
  
  L6_2.on_buy_clicked = L7_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L5_2
    L3_3 = L2_3
    L2_3 = L2_3.scrollToWidget
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    L3_3 = A0_3
    L2_3 = A0_3.getItemData
    L4_3 = L5_2
    L5_3 = L4_3
    L4_3 = L4_3.getIndexByWidget
    L6_3 = A1_3
    L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3)
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L3_3 = A0_3.window
    L4_3 = L3_3
    L3_3 = L3_3.on_get_reward
    L5_3 = L2_3
    L6_3 = A1_3
    L3_3(L4_3, L5_3, L6_3)
  end
  
  L6_2.on_reward_clicked = L7_2
  L5_2.delegate = L6_2
  L8_2 = A0_2
  L7_2 = A0_2.update_hero_state
  L7_2(L8_2)
end

L20_1.fill_data = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A2_2.fill_layout
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L20_1.update_cell = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = false
  L2_2 = ipairs
  L3_2 = A0_2.elements
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L11_1
    L8_2 = L7_2
    L7_2 = L7_2.get_localized_price
    L9_2 = L6_2.donate
    L9_2 = L9_2.def
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2.donate
    L8_2 = L8_2.localized_price
    if L8_2 ~= L7_2 then
      L8_2 = L6_2.donate
      L8_2.localized_price = L7_2
      L8_2 = log
      L8_2 = L8_2.info
      L9_2 = "update price"
      L10_2 = L6_2.donate
      L10_2 = L10_2.localized_price
      L8_2(L9_2, L10_2)
      L1_2 = true
    end
  end
  if L1_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "products_scroll"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2
    L2_2 = L2_2.redrawAllItems
    L2_2(L3_2)
  end
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "newbie_offer"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.newbie_subscriptions
  L6_2 = L4_2
  L5_2 = L4_2.daily_rewards_period
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_chest_available
    L5_2 = L5_2(L6_2)
  end
  L6_2 = L3_2.active
  if not L6_2 and not L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.close
    L6_2(L7_2)
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "timer"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L7_1.timediff_tostring
  L8_2 = L3_2.end_at
  if not L8_2 then
    L8_2 = 0
  end
  L8_2 = L8_2 - L2_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "timer_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = not L5_2
  L6_2.visible = L7_2
  L6_2 = pairs
  L7_2 = A0_2.elements
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = A0_2.cell_common
    L11_2 = L11_2.update
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "products_scroll"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L12_2
    L12_2 = L12_2.getWidgetByIndex
    L14_2 = L9_2 - 1
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
end

L20_1.update = L21_1

function L21_1(A0_2)
  local L1_2
end

L20_1.update_progress = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_benefit
  L1_2(L2_2)
  L1_2 = A0_2._subscription_panel
  L2_2 = L1_2
  L1_2 = L1_2.update
  L1_2(L2_2)
end

L20_1.update_data = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L9_1.drop_rewards
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L20_1.drop_rewards = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L5_1.newbie_subscription
  L3_2 = L3_2.by_id
  L4_2 = A1_2.offer_id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.product_id
  L4_2 = L3_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.actions
  L6_2 = L5_2
  L5_2 = L5_2.get
  L7_2 = "newbie_offer"
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L3_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.newbie_subscriptions
  L7_2 = L5_2.active
  if not L7_2 then
    L8_2 = L6_2
    L7_2 = L6_2.is_active
    L9_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L7_2 = log
      L7_2 = L7_2.debug
      L8_2 = "action not active"
      L7_2(L8_2)
      return
    end
  end
  L7_2 = L5_1.donate
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L3_2]
  L9_2 = A0_2
  L8_2 = A0_2.start_thread
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L9_1.purchas_item_select
    L1_3 = L7_2
    L2_3 = A0_2
    L3_3 = A2_2
    L4_3 = true
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fill_data
      L0_3(L1_3)
      L0_3 = A0_2.root
      L1_3 = L0_3
      L0_3 = L0_3.findWidget
      L2_3 = "products_scroll"
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = L0_3
      L0_3 = L0_3.updateData
      L0_3(L1_3)
    end
  end
  
  L8_2(L9_2, L10_2)
end

L20_1.on_purchase_item = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.newbie_subscriptions
  L4_2 = A1_2.offer_id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.daily_reward_available
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  L5_2 = L15_1.get_newbie_subscription_reward
  L6_2 = {}
  L7_2 = A1_2.offer_id
  L6_2.offer_id = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = L3_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.execute_drop
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  L7_2 = {}
  L8_2 = L11_1
  L9_2 = L8_2
  L8_2 = L8_2.get_product_id
  L10_2 = A1_2.donate
  L10_2 = L10_2.def
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.k1 = L8_2
  L8_2 = L6_1.donate_type
  L8_2 = L8_2._tostring
  L9_2 = A1_2.donate
  L9_2 = L9_2.def
  L9_2 = L9_2.type
  L8_2 = L8_2[L9_2]
  L7_2.k2 = L8_2
  L8_2 = L3_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.user
  L9_2 = L8_2
  L8_2 = L8_2.get_vip_level
  L8_2 = L8_2(L9_2)
  L7_2.k3 = L8_2
  L8_2 = ipairs
  L9_2 = A1_2.rewards
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.type
    L14_2 = L6_1.newbie_offer_reward
    L14_2 = L14_2.chest
    if L13_2 == L14_2 then
      L13_2 = A0_2.thread
      L14_2 = L13_2
      L13_2 = L13_2.AddThread
      
      function L15_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
        L0_3 = L17_1.send_stat
        L1_3 = L5_2
        L2_3 = L7_2
        L0_3(L1_3, L2_3)
        L0_3 = {}
        L0_3.scale = 1
        L1_3 = {}
        L2_3 = 0
        L3_3 = 0
        L1_3[1] = L2_3
        L1_3[2] = L3_3
        L0_3.chest_pos = L1_3
        L1_3 = L12_2.subtype
        L0_3.type = L1_3
        L1_3 = L5_2.chest
        L1_3 = L1_3.level
        L0_3.league = L1_3
        L1_3 = L17_1
        L2_3 = L0_3
        L3_3 = {}
        L4_3 = L5_2.rewards
        L3_3[1] = L4_3
        L4_3 = L6_2
        L1_3 = L1_3(L2_3, L3_3, L4_3)
        L3_3 = L1_3
        L2_3 = L1_3.show
        L2_3(L3_3)
        L3_3 = L1_3
        L2_3 = L1_3.wait_close
        L2_3(L3_3)
        A1_2.status = "recieved"
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.fill_data
        L2_3(L3_3)
        L2_3 = A0_2.root
        L3_3 = L2_3
        L2_3 = L2_3.findWidget
        L4_3 = "products_scroll"
        L2_3 = L2_3(L3_3, L4_3)
        L3_3 = L2_3
        L2_3 = L2_3.getWidgetByIndex
        L4_3 = A1_2.priority
        L4_3 = L4_3 - 1
        L2_3 = L2_3(L3_3, L4_3)
        L3_3 = L2_3
        L2_3 = L2_3.findWidget
        L4_3 = "card_icon"
        L2_3 = L2_3(L3_3, L4_3)
        L3_3 = A0_2._subscription_panel
        L4_3 = L3_3
        L3_3 = L3_3.get_widget_by_subscription_id
        L5_3 = A1_2.offer_id
        L3_3 = L3_3(L4_3, L5_3)
        L4_3 = L2_3.image
        L5_3 = L13_1.play
        L6_3 = {}
        L7_3 = A0_2
        L6_3.modal = L7_3
        L6_3.icon = L4_3
        L7_3 = {}
        L8_3 = L2_3.absolutePosition
        L8_3 = L8_3.left
        L9_3 = L2_3.absolutePosition
        L9_3 = L9_3.top
        L7_3[1] = L8_3
        L7_3[2] = L9_3
        L6_3.start_pos = L7_3
        L7_3 = {}
        L8_3 = L3_3.absolutePosition
        L8_3 = L8_3.left
        L9_3 = L3_3.absolutePosition
        L9_3 = L9_3.top
        L7_3[1] = L8_3
        L7_3[2] = L9_3
        L6_3.end_pos = L7_3
        L6_3.time = 0.8
        L6_3.hide_time = 0.05
        L6_3.start_scale = 0.3
        L6_3.end_scale = 0.3
        L7_3 = {}
        L8_3 = 0
        L9_3 = -50
        L7_3[1] = L8_3
        L7_3[2] = L9_3
        L6_3.delta = L7_3
        
        function L7_3()
          local L0_4, L1_4
          L0_4 = L12_1.animate_widget
          L1_4 = L3_3
          L0_4(L1_4)
          L0_4 = A0_2._subscription_panel
          L1_4 = L0_4
          L0_4 = L0_4.update
          L0_4(L1_4)
        end
        
        L6_3.on_end = L7_3
        L5_3(L6_3)
      end
      
      L13_2(L14_2, L15_2)
      return
    end
  end
  L8_2 = L5_2.rewards
  L9_2 = L4_1.stat_rewards
  L10_2 = L8_2
  L11_2 = {}
  L12_2 = "newbie_subscription"
  L13_2 = A0_2.has_reward
  L11_2.k1 = L13_2
  L11_2[1] = L12_2
  L9_2(L10_2, L11_2)
  L10_2 = A0_2
  L9_2 = A0_2.animate_drop
  L11_2 = A2_2
  L12_2 = A1_2
  L13_2 = L6_2
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = ui_event_sound
  L10_2 = "tap_gui"
  L9_2(L10_2)
  A1_2.status = "recieved"
  L10_2 = A0_2
  L9_2 = A0_2.fill_data
  L9_2(L10_2)
  L9_2 = A0_2._subscription_panel
  L10_2 = L9_2
  L9_2 = L9_2.update
  L9_2(L10_2)
end

L20_1.on_get_reward = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = ipairs
  L5_2 = A2_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L6_1.newbie_offer_reward
    L10_2 = L10_2.resource
    if L9_2 == L10_2 then
      L9_2 = L18_1.current_scene
      L10_2 = L9_2
      L9_2 = L9_2.drop_resource
      L11_2 = {}
      L12_2 = L10_1.absolute_center
      L14_2 = A1_2
      L13_2 = A1_2.findWidget
      L15_2 = "item_container"
      L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L11_2.start_pos = L12_2
      L12_2 = L8_2.count
      L11_2.count = L12_2
      L13_2 = A3_2
      L12_2 = A3_2.get_locker
      L14_2 = L8_2.subtype
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.locker = L12_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = L8_2.type
      L10_2 = L6_1.newbie_offer_reward
      L10_2 = L10_2.action_quantum
      if L9_2 == L10_2 then
        L9_2 = Sandbox
        L9_2 = L9_2.mygui
        L9_2 = L9_2.RenderManager
        L9_2 = L9_2.getInstancePtr
        L9_2 = L9_2()
        L10_2 = L9_2
        L9_2 = L9_2.renderLayout
        L11_2 = {}
        L12_2 = 51
        L13_2 = 44
        L11_2[1] = L12_2
        L11_2[2] = L13_2
        L12_2 = "ui/items/item_medium.layout"
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L10_2 = L8_1.fill_layout
        L11_2 = L9_2
        L12_2 = L5_1.units
        L12_2 = L12_2.by_id
        L13_2 = L3_1.instance
        L13_2 = L13_2.model
        L13_2 = L13_2.actions
        L13_2 = L13_2.newbie_offer
        L13_2 = L13_2.unit_id
        L12_2 = L12_2[L13_2]
        L12_2 = L12_2.soul_stone_id
        L10_2(L11_2, L12_2)
        L11_2 = L9_2
        L10_2 = L9_2.render
        L10_2(L11_2)
        L10_2 = L9_2.image
        L11_2 = {}
        L12_2 = L9_2.width
        L12_2 = L12_2 / 2
        L13_2 = L9_2.height
        L13_2 = L13_2 / 2
        L11_2[1] = L12_2
        L11_2[2] = L13_2
        L10_2.Hotspot = L11_2
        L12_2 = A1_2
        L11_2 = A1_2.findWidget
        L13_2 = "item_container"
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = L10_1.drop_item
        L13_2 = {}
        L14_2 = L10_1.absolute_center
        L15_2 = L11_2
        L14_2 = L14_2(L15_2)
        L13_2.from = L14_2
        L13_2.image = L10_2
        L13_2.drop_to = "heroes"
        L14_2 = L18_1.current_scene
        L12_2(L13_2, L14_2)
      end
    end
  end
end

L20_1.animate_drop = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.newbie_subscriptions
  L2_2 = L1_2
  L1_2 = L1_2.is_chest_available
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L15_1.open_newbie_subscription_chest
    L2_2 = {}
    L1_2 = L1_2(L2_2)
    L2_2 = L3_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.execute_drop
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      return
    end
    L3_2 = {}
    L3_2.mechanics = "newbie_subscription_bonus_chest"
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.send_event
    L6_2 = "chest_open"
    L7_2 = L0_1.merge
    L8_2 = L3_2
    L9_2 = {}
    L10_2 = L1_2.chest
    L10_2 = L10_2.type
    L9_2.k1 = L10_2
    L10_2 = L1_2.chest
    L10_2 = L10_2.level
    L9_2.k2 = L10_2
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L4_2 = L4_1.stat_rewards
    L5_2 = L1_2.rewards
    L6_2 = L0_1.merge
    L7_2 = L3_2
    L8_2 = {}
    L9_2 = L3_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.newbie_subscriptions
    L10_2 = L9_2
    L9_2 = L9_2.chest_taken
    L9_2 = L9_2(L10_2)
    L8_2.k1 = L9_2
    L9_2 = L3_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.user
    L10_2 = L9_2
    L9_2 = L9_2.get_vip_level
    L9_2 = L9_2(L10_2)
    L8_2.k3 = L9_2
    L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2, L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L4_2 = A0_2._subscription_panel
    L4_2 = L4_2._chest
    L5_2 = A0_2.thread
    L6_2 = L5_2
    L5_2 = L5_2.AddThread
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = {}
      L1_3 = L4_2
      L2_3 = L1_3
      L1_3 = L1_3.get_scale
      L1_3 = L1_3(L2_3)
      L0_3.scale = L1_3
      L1_3 = L4_2
      L2_3 = L1_3
      L1_3 = L1_3.get_absolute_position
      L1_3 = L1_3(L2_3)
      L0_3.chest_pos = L1_3
      L1_3 = L5_1.settings
      L1_3 = L1_3.newbie_subscriptions_reward_chest
      L0_3.type = L1_3
      L1_3 = L1_2.chest
      L1_3 = L1_3.level
      L0_3.league = L1_3
      L1_3 = L3_1.instance
      L1_3 = L1_3.model
      L1_3 = L1_3.newbie_subscriptions
      L2_3 = L1_3
      L1_3 = L1_3.is_chest_available
      L1_3 = L1_3(L2_3)
      if not L1_3 then
        L1_3 = L4_2
        L2_3 = L1_3
        L1_3 = L1_3.play
        L3_3 = "disable"
        L1_3(L2_3, L3_3)
      end
      L1_3 = L16_1
      L2_3 = L0_3
      L3_3 = {}
      L4_3 = L1_2.rewards
      L3_3[1] = L4_3
      L4_3 = L2_2
      L1_3 = L1_3(L2_3, L3_3, L4_3)
      L3_3 = L1_3
      L2_3 = L1_3.show
      L2_3(L3_3)
      L3_3 = L1_3
      L2_3 = L1_3.wait_close
      L2_3(L3_3)
    end
    
    L5_2(L6_2, L7_2)
  end
end

L20_1.on_open_subscriptions_chest = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L20_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.world_change
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_data
    L2_2(L3_2)
  end
end

L20_1.process_events = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.elements
  if L1_2 then
    L1_2 = next
    L2_2 = A0_2.elements
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = A0_2.elements
      L1_2 = L1_2[1]
      L1_2 = L1_2.benefit
      return L1_2
    end
  end
  L1_2 = nil
  return L1_2
end

L20_1.get_benefit = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L20_1.on_close_MouseButtonClick = L21_1
return L20_1

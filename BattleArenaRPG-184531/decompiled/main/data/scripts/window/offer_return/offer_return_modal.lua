local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.iap"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.vip.vip_shop_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.animation"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.item_cell"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.time"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.notification_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.season_battle.reward_popup"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.hero_cell"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "utils.unit_utils"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "ui.string"
L17_1 = L17_1(L18_1)
L18_1 = L0_1.class
L19_1 = L1_1
L18_1 = L18_1(L19_1)
L18_1.name = "offer_return_modal"

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2._time = 0
  A0_2.layout = "ui/offer_return/offer_return_window.layout"
end

L18_1._init = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  A0_2.rewards = L1_2
  L1_2 = L14_1
  L2_2 = A0_2.root
  L3_2 = "none"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.reward_popup = L1_2
  L1_2 = L13_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.item_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.create_items
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.create_widgets
  L1_2(L2_2)
end

L18_1.on_show = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_widgets
  L1_2(L2_2)
end

L18_1.on_show_modal = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.offer_return
  L3_2 = L1_2
  L2_2 = L1_2.get_rewards
  L4_2 = L3_1.instance
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2, L4_2)
  A0_2.subscribe_id = L5_2
  A0_2.donate_ids = L4_2
  A0_2.heroes_id_list = L3_2
  A0_2.rewards = L2_2
end

L18_1.create_items = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "benefit_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "x_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L6_1.donate
  L3_2 = L3_2.by_id
  L4_2 = A0_2.donate_ids
  L4_2 = L4_2[1]
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.sale
  L4_2 = "x"
  L5_2 = L3_2
  L4_2 = L4_2 .. L5_2
  L2_2.caption = L4_2
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "benefit"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["legend_hero_offer.rewards_text"]
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 0
  L6_2 = 10
  L7_2 = 150
  L8_2 = {}
  A0_2.widgets = L8_2
  L8_2 = ipairs
  L9_2 = A0_2.heroes_id_list
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = MyGUI
    L13_2 = L13_2.LayoutManager
    L13_2 = L13_2.getInstancePtr
    L13_2 = L13_2()
    L14_2 = L13_2
    L13_2 = L13_2.loadLayout
    L15_2 = "ui/offer_return/hero_cell.layout"
    L16_2 = ""
    L17_2 = L4_2
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L13_2 = L13_2[1]
    L14_2 = {}
    L15_2 = L5_2
    L16_2 = 0
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L13_2.position = L14_2
    L14_2 = L5_2 + L7_2
    L5_2 = L14_2 + L6_2
    L15_2 = A0_2
    L14_2 = A0_2.fill_widget
    L16_2 = L13_2
    L17_2 = L12_2
    L18_2 = L11_2
    L14_2(L15_2, L16_2, L17_2, L18_2)
    L14_2 = A0_2.widgets
    L14_2[L11_2] = L13_2
  end
end

L18_1.create_widgets = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = L3_1.instance
  L5_2 = L6_1
  L6_2 = L5_2
  L5_2 = L5_2.get_hero_with_stone
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.model
  L6_2 = L6_2.heroes
  L7_2 = L5_2.id
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2 or L7_2
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.is_unlocked
    L7_2 = L7_2(L8_2)
  end
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "hero_name"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L8_1.get_hero_name
  L10_2 = L5_2.id
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "hero_have"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L7_2 or L9_2
  if L7_2 then
    L9_2 = TRSTR
    L9_2 = L9_2["hero_deal.wnd.had_skin"]
  end
  L8_2.caption = L9_2
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "hero_platform"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = application
  L9_2 = L9_2.resources
  L10_2 = L9_2
  L9_2 = L9_2.GetDelayedImage
  L11_2 = "gamedata/art/season_battle/season_battle_platform.nxi"
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.image = L9_2
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "anim_scene"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A0_2
  L10_2 = A0_2.load_animation
  L12_2 = 1.2
  L13_2 = L5_2
  L14_2 = L9_2
  L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = A0_2
  L10_2 = A0_2.create_rewards
  L12_2 = A1_2
  L13_2 = A2_2
  L14_2 = L6_2
  L15_2 = A3_2
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L11_2 = A0_2
  L10_2 = A0_2.create_info_popup
  L12_2 = A1_2
  L13_2 = A2_2
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = A0_2
  L10_2 = A0_2.setup_buy_btn
  L12_2 = A1_2
  L13_2 = A2_2
  L14_2 = A3_2
  L10_2(L11_2, L12_2, L13_2, L14_2)
end

L18_1.fill_widget = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "rewards_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ipairs
  L7_2 = A0_2.rewards
  L7_2 = L7_2[A4_2]
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.fill_reward_widget
    L13_2 = L5_2
    L14_2 = L10_2
    L15_2 = A4_2
    L11_2(L12_2, L13_2, L14_2, L15_2)
  end
end

L18_1.create_rewards = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "item_cell"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_cell"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "subsc_cell"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = "#969696"
  L8_2 = L3_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.actions
  L8_2 = L8_2.offer_return
  L10_2 = L8_2
  L9_2 = L8_2.is_taken
  L11_2 = A3_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A2_2.type
  L11_2 = L5_1.reward_type
  L11_2 = L11_2.hero
  if L10_2 == L11_2 then
    L5_2.visible = true
    L4_2.visible = false
    L10_2 = L15_1.fill_reward
    L11_2 = L5_2
    L12_2 = A2_2.id
    L13_2 = 3
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L7_1.setup_button_click
    L11_2 = L5_2
    
    function L12_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_hero_popup
      L2_3 = L5_2
      L3_3 = A2_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L10_2(L11_2, L12_2)
    if L9_2 then
      L5_2.colour = L7_2
    end
    L11_2 = L5_2
    L10_2 = L5_2.findWidget
    L12_2 = "tick"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.visible = L9_2
  else
    L10_2 = A2_2.type
    L11_2 = L5_1.reward_type
    L11_2 = L11_2.item
    if L10_2 == L11_2 then
      L5_2.visible = false
      L4_2.visible = true
      L10_2 = L11_1.fill_layout
      L11_2 = L4_2
      L12_2 = A2_2
      L10_2(L11_2, L12_2)
      L10_2 = L7_1.setup_button_click
      L11_2 = L4_2
      
      function L12_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = A0_2.item_popup
        L1_3 = L0_3
        L0_3 = L0_3.show_on_widget
        L2_3 = L4_2
        L3_3 = L8_1.get_item_name
        L4_3 = A2_2.id
        L3_3, L4_3 = L3_3(L4_3)
        L0_3(L1_3, L2_3, L3_3, L4_3)
      end
      
      L10_2(L11_2, L12_2)
      if L9_2 then
        L10_2 = shaders
        L10_2 = L10_2.grayscaled
        L4_2.shader = L10_2
      end
      L11_2 = L4_2
      L10_2 = L4_2.findWidget
      L12_2 = "tick"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.visible = L9_2
    else
      L10_2 = A2_2.type
      L11_2 = L5_1.reward_type
      L11_2 = L11_2.none
      if L10_2 == L11_2 then
        L10_2 = A2_2.tag
        if L10_2 == "subscribe" then
          L10_2 = L6_1.donate
          L10_2 = L10_2.by_id
          L11_2 = A2_2.id
          L10_2 = L10_2[L11_2]
          if L10_2 then
            L11_2 = application
            L11_2 = L11_2.resources
            L12_2 = L11_2
            L11_2 = L11_2.GetDelayedImage
            L13_2 = "gamedata/art/purchase_icons/"
            L14_2 = L10_2.icon
            L15_2 = ".nxi"
            L13_2 = L13_2 .. L14_2 .. L15_2
            L11_2 = L11_2(L12_2, L13_2)
            L6_2.image = L11_2
          end
          L11_2 = L7_1.setup_button_click
          L12_2 = L6_2
          
          function L13_2()
            local L0_3, L1_3, L2_3
            L0_3 = A0_2
            L1_3 = L0_3
            L0_3 = L0_3.show_subscribe_card_popup
            L2_3 = L6_2
            L0_3(L1_3, L2_3)
          end
          
          L11_2(L12_2, L13_2)
          if L9_2 then
            L6_2.colour = L7_2
          end
          L12_2 = L6_2
          L11_2 = L6_2.findWidget
          L13_2 = "tick"
          L11_2 = L11_2(L12_2, L13_2)
          L11_2.visible = L9_2
        end
      end
    end
  end
end

L18_1.fill_reward_widget = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L2_2.color = "#ffffff"
  L3_2 = TRSTR
  L4_2 = "purchase."
  L5_2 = A0_2.subscribe_id
  L6_2 = ".name"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L2_2.title = L3_2
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.donate
  L4_2 = A0_2.subscribe_id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2
  L3_2 = L3_2.gems_by_categories
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  L6_2 = L5_2 * L4_2
  L3_2 = L3_2 + L6_2
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["offer_return.subscribe_popup"]
  L9_2 = L17_1.int_to_string
  L10_2 = L3_2
  L9_2 = L9_2(L10_2)
  L7_2.all_gems = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2
  L8_2 = "\n"
  L9_2 = L8_1.get_vip_shop_subscribe_descr
  L10_2 = A0_2.subscribe_id
  L9_2 = L9_2(L10_2)
  L7_2 = L7_2 .. L8_2 .. L9_2
  L2_2.description = L7_2
  L7_2 = A0_2.reward_popup
  L8_2 = L7_2
  L7_2 = L7_2.update_info
  L9_2 = L2_2
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.reward_popup
  L7_2 = L7_2.root
  L8_2 = L7_2
  L7_2 = L7_2.show_on_widget
  L9_2 = A1_2
  L7_2(L8_2, L9_2)
end

L18_1.show_subscribe_card_popup = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = {}
  L4_2 = L16_1.is_premium
  L5_2 = A2_2.id
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L8_1.get_legend_hero_color
    L5_2 = L5_2()
    if L5_2 then
      goto lbl_12
    end
  end
  L5_2 = "#ffffff"
  ::lbl_12::
  L3_2.color = L5_2
  L5_2 = L8_1.get_hero_name
  L6_2 = A2_2.id
  L5_2 = L5_2(L6_2)
  L3_2.title = L5_2
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["high_hero_packs.caption"]
  L8_2 = A2_2.stars
  L9_2 = TRSTR
  L9_2 = L9_2.icon_star
  L8_2 = L8_2 .. L9_2
  L6_2.stars_count = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L3_2.description = L5_2
  L5_2 = A0_2.reward_popup
  L6_2 = L5_2
  L5_2 = L5_2.update_info
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.reward_popup
  L5_2 = L5_2.root
  L6_2 = L5_2
  L5_2 = L5_2.show_on_widget
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
end

L18_1.show_hero_popup = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.offer_return
  L6_2 = L4_2
  L5_2 = L4_2.is_taken
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "buy"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_1.donate
  L7_2 = L7_2.by_id
  L8_2 = A0_2.donate_ids
  L8_2 = L8_2[A3_2]
  L7_2 = L7_2[L8_2]
  L8_2 = not L5_2
  L6_2.stateSelected = L8_2
  L8_2 = L2_1
  L9_2 = L8_2
  L8_2 = L8_2.get_localized_price
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L6_2.caption = L8_2
  L9_2 = not L5_2
  L6_2.visible = L9_2
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "taken"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = L5_2
  L10_2 = L6_2
  L9_2 = L6_2.eventMouseButtonClick
  
  function L11_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_buy_click
    L2_3 = A1_2
    L3_3 = A2_2
    L4_3 = L7_2
    L5_3 = A3_2
    L0_3(L1_3, L2_3, L3_3, L4_3, L5_3)
  end
  
  L9_2(L10_2, L11_2)
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "vip_points"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = not L5_2
  L9_2.visible = L10_2
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["vip_shop.base_gems_format"]
  L13_2 = L7_2.vip_points
  L11_2.points = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L9_2.caption = L10_2
end

L18_1.setup_buy_btn = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = L3_1.instance
  L7_2 = L5_2
  L6_2 = L5_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.model
  L7_2 = L7_2.actions
  L8_2 = L7_2
  L7_2 = L7_2.get
  L9_2 = "offer_return"
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L7_2.active
  if not L8_2 then
    return
  end
  L9_2 = A0_2
  L8_2 = A0_2.start_thread
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    A0_2._lock_to_close = true
    L0_3 = L4_1.offer_return_set_reward_idx
    L1_3 = {}
    L2_3 = A4_2
    L1_3.reward_id = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = L5_2
    L2_3 = L1_3
    L1_3 = L1_3.execute
    L3_3 = L0_3
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 then
      L1_3 = L9_1.purchas_item_select
      L2_3 = A3_2
      L3_3 = A0_2
      L4_3 = A1_2
      L5_3 = L4_3
      L4_3 = L4_3.findWidget
      L6_3 = "rewards_container"
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = true
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
    A0_2._lock_to_close = nil
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.update_widgets
    L1_3(L2_3)
  end
  
  L8_2(L9_2, L10_2)
end

L18_1.on_buy_click = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = L7_1.drop_rewards
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L5_2 = A2_2
  L4_2 = A2_2.free
  L4_2(L5_2)
end

L18_1.drop_rewards = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "info_btn"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L14_1
    L5_2 = L3_2
    L6_2 = "offer_return"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = {}
    L6_2 = L5_1.reward_type
    L6_2 = L6_2.item
    L5_2.reward_type = L6_2
    L5_2.reward_id = A2_2
    L6_2 = L7_1.setup_button_click
    L7_2 = L3_2
    
    function L8_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = L4_2
      L1_3 = L0_3
      L0_3 = L0_3.show
      L2_3 = L3_2
      L3_3 = L5_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L6_2(L7_2, L8_2)
  end
end

L18_1.create_info_popup = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = L7_1.create_delayed_container
  L5_2 = {}
  L6_2 = {}
  L7_2 = 0
  L8_2 = -50
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.pos = L6_2
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = A3_2.width
  L7_2 = A3_2.height
  L8_2 = L8_1.get_skelet_fly_tr
  L9_2 = A2_2.skelet
  L8_2 = L8_2(L9_2)
  L9_2 = Sandbox
  L9_2 = L9_2.Vector2f
  L10_2 = L6_2 * 0.5
  L11_2 = L7_2 * 0.85
  L12_2 = L8_2 * L7_2
  L11_2 = L11_2 + L12_2
  L9_2 = L9_2(L10_2, L11_2)
  L5_2.Translate = L9_2
  L9_2 = L6_1
  L10_2 = L9_2
  L9_2 = L9_2.get_animations_info
  L11_2 = A2_2.skelet
  L9_2 = L9_2(L10_2, L11_2)
  L9_2 = L9_2.scale
  L10_2 = L10_1.load_skeleton_animation
  L11_2 = {}
  L12_2 = A2_2.skelet
  L11_2.skelet = L12_2
  L11_2.shared = true
  L12_2 = L9_2 * A1_2
  L11_2.scale = L12_2
  L10_2 = L10_2(L11_2)
  L11_2 = A0_2.thread
  L12_2 = L11_2
  L11_2 = L11_2.AddThread
  L13_2 = L10_2.controller
  L11_2(L12_2, L13_2)
  L11_2 = L10_2.controller
  L12_2 = L11_2
  L11_2 = L11_2.StartAnimation
  L13_2 = "Idle"
  L14_2 = 0
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = L4_2
  L11_2 = L4_2.AddObject
  L13_2 = L10_2.container
  L11_2(L12_2, L13_2)
  A3_2.object = L4_2
  L11_2 = L7_1.setup_button_click
  L12_2 = A3_2
  
  function L13_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_click_hero_scene_w
    L2_3 = L10_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L11_2(L12_2, L13_2)
end

L18_1.load_animation = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.tap_preview_anim
  if L3_2 == "" then
    L3_2 = "Cheer"
    if L3_2 then
      goto lbl_8
    end
  end
  L3_2 = A2_2.tap_preview_anim
  ::lbl_8::
  L4_2 = A1_2.controller
  L5_2 = L4_2
  L4_2 = L4_2.StartAnimation
  L6_2 = L3_2
  L7_2 = 1
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.controller
  L5_2 = L4_2
  L4_2 = L4_2.AddAnimation
  L6_2 = "Idle"
  L7_2 = 0
  L4_2(L5_2, L6_2, L7_2)
end

L18_1.on_click_hero_scene_w = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._lock_to_close
  if not L1_2 then
    L1_2 = A0_2.reward_popup
    if L1_2 then
      L1_2 = A0_2.reward_popup
      L2_2 = L1_2
      L1_2 = L1_2.close
      L1_2(L2_2)
    end
    L1_2 = A0_2.item_popup
    if L1_2 then
      L1_2 = A0_2.item_popup
      L2_2 = L1_2
      L1_2 = L1_2.close
      L1_2(L2_2)
    end
    L1_2 = L18_1.baseclass
    L1_2 = L1_2.on_close
    L2_2 = A0_2
    L3_2 = ...
    L1_2(L2_2, L3_2)
  end
end

L18_1.on_close = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L18_1.on_close_MouseButtonClick = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 <= 0 then
    A0_2._time = 1
    L2_2 = L3_1.instance
    L4_2 = L2_2
    L3_2 = L2_2.server_time
    L3_2 = L3_2(L4_2)
    L4_2 = L2_2.model
    L4_2 = L4_2.actions
    L5_2 = L4_2
    L4_2 = L4_2.get
    L6_2 = "offer_return"
    L7_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = L4_2.active
    if not L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.close
      L5_2(L6_2)
    end
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "timer"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L12_1.timediff_tostring
    L7_2 = L4_2.end_at
    if not L7_2 then
      L7_2 = 0
    end
    L7_2 = L7_2 - L3_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
  end
end

L18_1.update = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.offer_return
  L3_2 = L1_2
  L2_2 = L1_2.get_rewards
  L4_2 = L3_1.instance
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.rewards = L2_2
  L2_2 = ipairs
  L3_2 = A0_2.rewards
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.fill_widget
    L9_2 = A0_2.widgets
    L9_2 = L9_2[L5_2]
    L10_2 = A0_2.heroes_id_list
    L10_2 = L10_2[L5_2]
    L11_2 = L5_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
end

L18_1.update_widgets = L19_1
return L18_1

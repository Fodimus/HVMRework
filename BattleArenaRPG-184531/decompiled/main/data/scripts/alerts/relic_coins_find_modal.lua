local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.scene_manager"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.item_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.actions"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.actions"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.message_box"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "utils.time"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L2_1
L14_1 = L14_1(L15_1)
L14_1.name = "relic_coins_find_modal"
L14_1.parent_visible = true

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/alerts/relic_coins_find_modal.layout"
end

L14_1._init = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.price = A1_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.show
  L3_2 = A0_2
  L2_2(L3_2)
end

L14_1.show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.price
  if L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "_Main"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L0_1.format
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["relic.shop.get_currency.need_relic_coins"]
    L5_2 = A0_2.price
    L3_2.cost = L5_2
    L3_2[1] = L4_2
    L2_2 = L2_2(L3_2)
    L1_2.caption = L2_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_resources
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_relic_coins_amount
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_payment_layout
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L13_1.day_start_time
  L3_2 = L1_2 + 86400
  L2_2 = L2_2(L3_2)
  A0_2.next_day_start_at = L2_2
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_relic_coins_amount
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_payment_layout
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L13_1.day_start_time
  L3_2 = L1_2 + 86400
  L2_2 = L2_2(L3_2)
  A0_2.next_day_start_at = L2_2
end

L14_1.on_show_modal = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_vip_level
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "payment_layout"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "paid_retries"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["spaceport.paid_retries_format"]
  L9_2 = L10_1.format_vip
  L10_2 = L3_2
  L9_2 = L9_2(L10_2)
  L7_2.vip_level = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = L1_2.model
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.get_relic_coins_info
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.info = L6_2
  L6_2 = A0_2.info
  L6_2 = L6_2.amount
  A0_2.relic_coins_amount = L6_2
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "paid_progress"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "progress_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.info
  L8_2 = L8_2.purchase_max
  L6_2.progressRange = L8_2
  L8_2 = A0_2.info
  L8_2 = L8_2.purchase_cnt
  L6_2.progressPosition = L8_2
  L8_2 = L1_1.int_to_string
  L9_2 = A0_2.info
  L9_2 = L9_2.purchase_cnt
  L8_2 = L8_2(L9_2)
  L9_2 = "/"
  L10_2 = L1_1.int_to_string
  L11_2 = A0_2.info
  L11_2 = L11_2.purchase_max
  L10_2 = L10_2(L11_2)
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2.caption = L8_2
  L8_2 = L1_2.model
  L8_2 = L8_2.user
  L8_2 = L8_2.resources
  L8_2 = L8_2.gems
  L9_2 = A0_2.info
  L9_2 = L9_2.cost
  if L8_2 >= L9_2 then
    L9_2 = ""
    if L9_2 then
      goto lbl_71
    end
  end
  L9_2 = L9_1.colors
  L9_2 = L9_2.insufficient
  ::lbl_71::
  L11_2 = L4_2
  L10_2 = L4_2.findWidget
  L12_2 = "buy_button"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2.info
  L11_2 = L11_2.purchase_cnt
  L12_2 = A0_2.info
  L12_2 = L12_2.purchase_max
  if L11_2 < L12_2 then
    L11_2 = L0_1.format
    L12_2 = {}
    L13_2 = TRSTR
    L13_2 = L13_2["alert.buy_relic_coins.button_text"]
    L14_2 = A0_2.relic_coins_amount
    L12_2.amount = L14_2
    L14_2 = L9_2
    L15_2 = A0_2.info
    L15_2 = L15_2.cost
    L16_2 = "#ffffff"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L12_2.price = L14_2
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L10_2.caption = L11_2
  else
    L11_2 = TRSTR
    L11_2 = L11_2["vip_info.upgrade_vip"]
    L10_2.caption = L11_2
    L11_2 = L3_1.instance
    L11_2 = L11_2.model
    L11_2 = L11_2.user
    L12_2 = L11_2
    L11_2 = L11_2.get_vip_level_settings
    L11_2 = L11_2(L12_2)
    L11_2 = L11_2.is_last
    if L11_2 then
      L10_2.enabled = false
    end
  end
end

L14_1.fill_payment_layout = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2 = L2_2.gems
  L3_2 = A0_2.info
  L3_2 = L3_2.purchase_cnt
  L4_2 = A0_2.info
  L4_2 = L4_2.purchase_max
  if L3_2 < L4_2 then
    L3_2 = A0_2.info
    L3_2 = L3_2.cost
    if L2_2 < L3_2 then
      L3_2 = L11_1.need_more_gems
      L4_2 = {}
      L4_2.text_format = "actions.not_enough_gems_for_buy_relic_coins_format"
      L5_2 = A0_2.info
      L5_2 = L5_2.cost
      L4_2.cost = L5_2
      
      function L5_2()
        local L0_3, L1_3, L2_3
        L0_3 = L1_2.model
        L0_3 = L0_3.user
        L0_3 = L0_3.resources
        L0_3 = L0_3.gems
        L1_3 = A0_2.info
        L1_3 = L1_3.cost
        if L0_3 >= L1_3 then
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.on_purchase_relic_coins
          L1_3(L2_3)
        end
      end
      
      L4_2.wait_callback = L5_2
      L3_2(L4_2)
    else
      L4_2 = A0_2
      L3_2 = A0_2.on_purchase_relic_coins
      L3_2(L4_2)
    end
  else
    L3_2 = L1_2.model
    L3_2 = L3_2.user
    L4_2 = L3_2
    L3_2 = L3_2.get_vip_level_settings
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2.is_last
    if not L4_2 then
      L4_2 = L3_2.level
      L5_2 = L12_1.show
      L6_2 = {}
      L7_2 = TRSTR
      L7_2 = L7_2["actions.cannot_purchase_relic_coins_today"]
      L8_2 = "\n"
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L11_2 = L11_2["actions.purchase_energy_format"]
      L12_2 = L3_2.buy_relic_coins_max
      L10_2.count = L12_2
      L10_2.level = L4_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L10_2 = "\n"
      L11_2 = TRSTR
      L11_2 = L11_2["actions.want_upgrade_vip_level"]
      L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
      L6_2.text = L7_2
      L7_2 = {}
      
      function L8_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = require
        L1_3 = "window.vip.vip_shop_modal"
        L0_3 = L0_3(L1_3)
        L0_3 = L0_3()
        L2_3 = L0_3
        L1_3 = L0_3.show
        L1_3(L2_3)
        L1_3 = application
        L1_3 = L1_3.thread
        L2_3 = L1_3
        L1_3 = L1_3.AddThread
        
        function L3_3()
          local L0_4, L1_4, L2_4
          L0_4 = L0_3
          L1_4 = L0_4
          L0_4 = L0_4.wait_close
          L0_4(L1_4)
          L0_4 = L1_2.model
          L0_4 = L0_4.user
          L1_4 = L0_4
          L0_4 = L0_4.get_vip_level_settings
          L0_4 = L0_4(L1_4)
          L1_4 = L4_2
          L2_4 = L0_4.level
          if L1_4 < L2_4 then
            L1_4 = A0_2
            L2_4 = L1_4
            L1_4 = L1_4.on_purchase_relic_coins
            L1_4(L2_4)
          end
        end
        
        L1_3(L2_3, L3_3)
      end
      
      L7_2.on = L8_2
      L6_2.ok = L7_2
      L7_2 = {}
      L7_2.red = true
      L6_2.cancel = L7_2
      L5_2(L6_2)
    else
      L4_2 = L12_1.show
      L5_2 = {}
      L6_2 = TRSTR
      L6_2 = L6_2["actions.cannot_purchase_relic_coins_today"]
      L5_2.text = L6_2
      L4_2(L5_2)
    end
  end
end

L14_1.on_buy_button_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L8_1.reset_cooldown
  L2_2 = {}
  L2_2.type = "point"
  L2_2.category = "relic_coins"
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute_drop
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    A0_2.accepted = true
    L3_2 = application
    L3_2 = L3_2.stat
    L4_2 = L3_2
    L3_2 = L3_2.spent
    L5_2 = {}
    L5_2.currency = "gems"
    L6_2 = A0_2.info
    L6_2 = L6_2.cost
    L5_2.amount = L6_2
    L5_2.mechanics = "purchase_relic_coins"
    L6_2 = L3_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.user
    L6_2 = L6_2.resources
    L6_2 = L6_2.gems
    L5_2.value = L6_2
    L3_2(L4_2, L5_2)
    L3_2 = application
    L3_2 = L3_2.stat
    L4_2 = L3_2
    L3_2 = L3_2.receive
    L5_2 = {}
    L5_2.currency = "relic_coins"
    L6_2 = A0_2.relic_coins_amount
    L5_2.amount = L6_2
    L5_2.mechanics = "purchase_relic_coins"
    L6_2 = L3_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.user
    L6_2 = L6_2.resources
    L6_2 = L6_2.relic_coins
    L5_2.value = L6_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "buy_button"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L4_1.current_scene
    L5_2 = L4_2
    L4_2 = L4_2.drop_resource
    L6_2 = {}
    L8_2 = L2_2
    L7_2 = L2_2.get_locker
    L9_2 = "relic_coins"
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.locker = L7_2
    L7_2 = L10_1.absolute_center
    L8_2 = L3_2
    L7_2 = L7_2(L8_2)
    L6_2.start_pos = L7_2
    L7_2 = A0_2.relic_coins_amount
    L6_2.count = L7_2
    L6_2.cmd = L1_2
    L4_2(L5_2, L6_2)
    L4_2 = ui_event_sound
    L5_2 = "tap_gui"
    L4_2(L5_2)
  end
end

L14_1.add_relic_coins = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L3_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L4_2 = L4_2.tz
  L5_2 = A0_2.next_day_start_at
  L5_2 = L5_2 - L4_2
  if L3_2 >= L5_2 then
    L5_2 = A0_2.next_day_start_at
    L5_2 = L5_2 + 86400
    A0_2.next_day_start_at = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.fill_relic_coins_amount
    L5_2(L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.fill_payment_layout
    L5_2(L6_2)
  end
end

L14_1.update = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "relic_coins_cell"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L5_1.resource_cell
  L3_2 = L1_2
  L4_2 = {}
  L5_2 = L7_1.currency
  L5_2 = L5_2._tostring
  L6_2 = L7_1.currency
  L6_2 = L6_2.relic_coins
  L5_2 = L5_2[L6_2]
  L4_2.resource_name = L5_2
  L2_2(L3_2, L4_2)
end

L14_1.setup_resources = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L3_1.instance
  L2_2 = L7_1.currency
  L2_2 = L2_2.relic_coins
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_resource
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "resource_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = L3_2
  L8_2 = TRSTR
  L8_2 = L8_2.icon_relic_coins
  L7_2 = L7_2 .. L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
end

L14_1.fill_relic_coins_amount = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = L4_1
  L2_2 = L1_2
  L1_2 = L1_2.present
  L3_2 = "CampaignScene"
  L1_2(L2_2, L3_2)
end

L14_1.on_button_boss_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = require
  L2_2 = "window.quests.quests_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L14_1.on_button_daily_quest_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = L6_1.add_gold
  L2_2 = nil
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L14_1.on_button_buy_chests_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "pvp"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L4_1
    L3_2 = L2_2
    L2_2 = L2_2.present
    L4_2 = "ArenaScene"
    L2_2(L3_2, L4_2)
    L2_2 = L4_1.current_scene
    L3_2 = L2_2
    L2_2 = L2_2.get_fight_rect
    L2_2 = L2_2(L3_2)
    L3_2 = L3_1.instance
    L3_2 = L3_2.advisor
    L4_2 = L3_2
    L3_2 = L3_2.show_advise
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L14_1.on_button_pvp_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "spaceport"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L4_1
    L3_2 = L2_2
    L2_2 = L2_2.present
    L4_2 = "SpaceportScene"
    L2_2(L3_2, L4_2)
  end
end

L14_1.on_button_spaceport_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.check_area_unlock
  L4_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "button_"
  L8_2 = A1_2
  L7_2 = L7_2 .. L8_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L2_2 then
    L6_2 = A0_2.notification_popup
    L7_2 = L6_2
    L6_2 = L6_2.show_on_widget
    L8_2 = L5_2
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["stageselect.available_on_level"]
    L10_2.level = L4_2
    L10_2[1] = L11_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  end
end

L14_1.show_locked_popup = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.show_locked_popup
  L3_2 = "pvp"
  L1_2(L2_2, L3_2)
end

L14_1.on_button_arena_block_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.show_locked_popup
  L3_2 = "spaceport"
  L1_2(L2_2, L3_2)
end

L14_1.on_button_spaceport_block_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.add_relic_coins
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_relic_coins_amount
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_payment_layout
  L1_2(L2_2)
end

L14_1.on_purchase_relic_coins = L15_1
return L14_1

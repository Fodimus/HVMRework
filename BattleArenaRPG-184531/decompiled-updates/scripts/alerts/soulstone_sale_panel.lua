local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.iap"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.season_battle.reward_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.vip.vip_shop_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.time"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.actions.special_actions"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L11_1 = L11_1()

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.modal = A1_2
  L2_2 = A1_2.hero
  L2_2 = L2_2.id
  A0_2.hero_id = L2_2
  A0_2._time = 1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/alerts/soulstone_sale_panel.layout"
  L5_2 = ""
  L6_2 = A1_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "client_bg_right"
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = L2_2[1]
  A0_2.root = L2_2
  L2_2 = L6_1
  L3_2 = A1_2.root
  L4_2 = "soulstone_sale"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.popup = L2_2
  L2_2 = L4_1.setup_button_click
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "soulstone_sale_buy"
  L3_2 = L3_2(L4_2, L5_2)
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.purchase
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_visible
  L4_2 = true
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.refresh
  L2_2(L3_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.soulstone_sale
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "soulstone_sale_show"
  L6_2 = {}
  L6_2.mechanics = "soulstone_sale"
  L7_2 = L2_2.tier_id
  L6_2.k1 = L7_2
  L8_2 = L2_2
  L7_2 = L2_2.get_hero_class
  L9_2 = A0_2.hero_id
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.k2 = L7_2
  L7_2 = A0_2.hero_id
  L6_2.k3 = L7_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.soulstone_sale
  L4_2 = L2_2
  L3_2 = L2_2.get_donate_def
  L5_2 = A0_2.hero_id
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L10_1.soulstone_sale
  L5_2 = L4_2
  L4_2 = L4_2.get
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.end_at
  A0_2.end_at = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "bg_art"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/"
  L9_2 = L4_2.current_season
  L9_2 = L9_2.bg_art
  L10_2 = ".nxi"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "title"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.override_title
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "soulstone_sale_buy"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_1
  L7_2 = L6_2
  L6_2 = L6_2.get_localized_price
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "vip_points"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["vip_shop.base_gems_format"]
  L9_2 = L3_2.vip_points
  if not L9_2 then
    L9_2 = L3_2.gems
  end
  L7_2.points = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = A0_2.popup
  L5_2 = L5_2.root
  L6_2 = L5_2
  L5_2 = L5_2.hide
  L5_2(L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "rewards_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.destroyAllChilds
  L6_2(L7_2)
  L6_2 = {}
  L7_2 = ipairs
  L9_2 = L2_2
  L8_2 = L2_2.get_rewards
  L10_2 = A0_2.hero_id
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L8_2(L9_2, L10_2)
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = MyGUI
    L12_2 = L12_2.LayoutManager
    L12_2 = L12_2.getInstancePtr
    L12_2 = L12_2()
    L13_2 = L12_2
    L12_2 = L12_2.loadLayout
    L14_2 = "ui/treasure/reward_empty.layout"
    L15_2 = ""
    L16_2 = L5_2
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = L12_2[1]
    L13_2 = L5_1.fill_event_reward
    L14_2 = L12_2
    L15_2 = L5_1.prepear_reward_data
    L16_2 = L11_2
    L15_2 = L15_2(L16_2)
    L16_2 = {}
    L16_2.is_small = true
    L16_2.hide_tick = true
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L6_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = L4_1.setup_button_click
    L14_2 = L12_2
    
    function L15_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = L6_1.get_reward_info
      L1_3 = {}
      L2_3 = L11_2.type
      L1_3.reward_type = L2_3
      L2_3 = L11_2.id
      L1_3.reward_id = L2_3
      L2_3 = L11_2.amount
      L1_3.reward_amount = L2_3
      L0_3 = L0_3(L1_3)
      if not L0_3 then
        L0_3 = L5_1.get_popup_reward_info
        L1_3 = L11_2
        L0_3 = L0_3(L1_3)
      end
      L0_3.hero_id = nil
      L1_3 = A0_2.popup
      L2_3 = L1_3
      L1_3 = L1_3.update_info
      L3_3 = L0_3
      L1_3(L2_3, L3_3)
      L1_3 = A0_2.popup
      L1_3 = L1_3.root
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = L12_2
      L1_3(L2_3, L3_3)
    end
    
    L13_2(L14_2, L15_2)
  end
  L7_2 = L5_2.width
  L8_2 = #L6_2
  L8_2 = 40 * L8_2
  L7_2 = L7_2 - L8_2
  L8_2 = math
  L8_2 = L8_2.floor
  L9_2 = math
  L9_2 = L9_2.max
  L10_2 = 1
  L11_2 = #L6_2
  L11_2 = L11_2 - 1
  L9_2 = L9_2(L10_2, L11_2)
  L9_2 = L7_2 / L9_2
  L8_2 = L8_2(L9_2)
  L9_2 = L4_1.center_widgets_in_container_h
  L10_2 = L5_2
  L11_2 = L6_2
  L12_2 = math
  L12_2 = L12_2.min
  L13_2 = L8_2
  L14_2 = 8
  L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2, L14_2)
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
end

L11_1.refresh = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.soulstone_sale
  L3_2 = A0_2.modal
  L3_2 = L3_2._block_close
  if not L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.can_buy_hero
    L5_2 = A0_2.hero_id
    L7_2 = L1_2
    L6_2 = L1_2.server_time
    L6_2, L7_2 = L6_2(L7_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    if L3_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L3_2 = A0_2.modal
  L4_2 = L3_2
  L3_2 = L3_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = A0_2.modal
    L0_3._block_close = true
    L0_3 = L8_1.show
    L1_3 = {}
    L2_3 = TRSTR
    L2_3 = L2_3["guild.applying_command"]
    L1_3.text = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = {}
    L1_3.action = "soulstone_sale"
    L2_3 = A0_2.hero_id
    L1_3.pack_id = L2_3
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.exec_sync_command
    L4_3 = L2_1.action_set_pack
    L5_3 = L1_3
    L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3 = L4_3(L5_3)
    L2_3, L3_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
    L5_3 = L0_3
    L4_3 = L0_3.close
    L4_3(L5_3)
    L4_3 = nil
    if L2_3 and L3_3 then
      L5_3 = L2_2
      L6_3 = L5_3
      L5_3 = L5_3.get_donate_def
      L7_3 = A0_2.hero_id
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = A0_2.root
      L7_3 = L6_3
      L6_3 = L6_3.findWidget
      L8_3 = "soulstone_sale_buy"
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = L7_1.purchas_item_select
      L8_3 = L5_3
      L9_3 = A0_2.modal
      L10_3 = L6_3
      L11_3 = true
      L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3)
      L4_3 = L7_3
    end
    L5_3 = A0_2.modal
    L5_3._block_close = nil
    if L4_3 then
      L5_3 = L1_2.model
      L5_3 = L5_3.heroes
      L6_3 = A0_2.hero_id
      L5_3 = L5_3[L6_3]
      L6_3 = L5_3
      L5_3 = L5_3.get_stones_for_evolve
      L5_3 = L5_3(L6_3)
      L6_3 = L2_2
      L7_3 = L6_3
      L6_3 = L6_3.get_info
      L8_3 = L2_2.started_at
      L6_3 = L6_3(L7_3, L8_3)
      L6_3 = L6_3.current_season
      L7_3 = L6_3 or L7_3
      if L6_3 then
        L7_3 = L2_2
        L8_3 = L7_3
        L7_3 = L7_3.get_purchases
        L7_3 = L7_3(L8_3)
        L8_3 = A0_2.hero_id
        L7_3 = L7_3[L8_3]
        if not L7_3 then
          L7_3 = 0
        end
        L8_3 = L6_3.purchase_limit
        L7_3 = L7_3 >= L8_3
      end
      if not L7_3 then
        if not L5_3 then
          goto lbl_86
        end
        L8_3 = L1_2.model
        L8_3 = L8_3.inventory
        L9_3 = L8_3
        L8_3 = L8_3.get_hero_stones
        L10_3 = A0_2.hero_id
        L8_3 = L8_3(L9_3, L10_3)
        if not (L5_3 <= L8_3) then
          goto lbl_86
        end
      end
      L8_3 = A0_2.modal
      L9_3 = L8_3
      L8_3 = L8_3.close
      L8_3(L9_3)
      return
    end
    ::lbl_86::
    L5_3 = A0_2
    L6_3 = L5_3
    L5_3 = L5_3.set_visible
    L7_3 = L2_2
    L8_3 = L7_3
    L7_3 = L7_3.can_buy_hero
    L9_3 = A0_2.hero_id
    L10_3 = L1_2
    L11_3 = L10_3
    L10_3 = L10_3.server_time
    L10_3, L11_3 = L10_3(L11_3)
    L7_3, L8_3, L9_3, L10_3, L11_3 = L7_3(L8_3, L9_3, L10_3, L11_3)
    L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
    L5_3 = A0_2.root
    L5_3 = L5_3.visible
    if L5_3 then
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.refresh
      L5_3(L6_3)
    end
  end
  
  L3_2(L4_2, L5_2)
end

L11_1.purchase = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.drop_rewards
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "rewards_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L2_2 = A1_2.free
  L2_2(L3_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = A0_2.hero_id
  L2_2 = L2_2[L3_2]
  L3_2 = A0_2.modal
  L4_2 = L3_2
  L3_2 = L3_2.setup_stone
  L3_2(L4_2)
  L3_2 = A0_2.modal
  L4_2 = L3_2
  L3_2 = L3_2.fill_progress
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L11_1.drop_rewards = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L11_1.close = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.visible
  if L2_2 == A1_2 then
    return
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.height
  L2_2 = L2_2 + 4
  if A1_2 then
    L3_2 = 1
    if L3_2 then
      goto lbl_15
    end
  end
  L3_2 = -1
  ::lbl_15::
  L2_2 = L2_2 * L3_2
  L3_2 = A0_2.modal
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "advice_panel"
  L3_2 = L3_2(L4_2, L5_2)
  if A1_2 then
    L4_2 = A0_2.root
    L5_2 = MyGUI
    L5_2 = L5_2.IntPoint
    L6_2 = L3_2.left
    L7_2 = L3_2.top
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.position = L5_2
  end
  L4_2 = A0_2.modal
  L5_2 = L4_2
  L4_2 = L4_2.resize_widget
  L6_2 = A0_2.modal
  L6_2 = L6_2.root
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.modal
  L5_2 = L4_2
  L4_2 = L4_2.resize_widget
  L6_2 = A0_2.modal
  L6_2 = L6_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "client_bg_right"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L3_2.left
  L6_2 = L3_2.top
  L6_2 = L6_2 + L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  L4_2 = A0_2.modal
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "advice_bg"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = MyGUI
    L5_2 = L5_2.IntPoint
    L6_2 = L4_2.left
    L7_2 = L4_2.top
    L7_2 = L7_2 + L2_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.position = L5_2
  end
  L5_2 = A0_2.root
  L5_2.visible = A1_2
  L5_2 = A0_2.modal
  L6_2 = L5_2
  L5_2 = L5_2.setup_soulstone_sale_scroll
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.popup
  L5_2 = L5_2.root
  L6_2 = L5_2
  L5_2 = L5_2.hide
  L5_2(L6_2)
  L5_2 = A0_2.modal
  L6_2 = L5_2
  L5_2 = L5_2.center_root
  L5_2(L6_2)
end

L11_1.set_visible = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L2_2 = L2_2.visible
  if not L2_2 then
    return
  end
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 <= L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L2_2 = A0_2.end_at
    L3_2 = L1_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 - L3_2
    if L2_2 <= 0 then
      L4_2 = A0_2
      L3_2 = A0_2.set_visible
      L5_2 = false
      L3_2(L4_2, L5_2)
      return
    end
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "timer"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L9_1.timediff_tostring
    L5_2 = L2_2
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
  end
end

L11_1.update = L12_1
return L11_1

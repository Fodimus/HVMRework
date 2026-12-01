local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.iap"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.bastion.trophy_road"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = require
L12_1 = "ui.tab_page_base"
L11_1, L12_1 = L11_1(L12_1)
L10_1 = L10_1(L11_1, L12_1)
L10_1.name = "bastion_donate_shop"

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/bastion/donate_shop_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = {}
  A0_2._packs = L2_2
  L2_2 = {}
  A0_2._packs_wigets = L2_2
end

L10_1._init = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_content"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  A0_2.thread = L1_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L1_2 = A0_2.popup
  if not L1_2 then
    L1_2 = L8_1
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
    A0_2.popup = L1_2
  end
  L1_2 = L1_1.instance
  L1_2 = L1_2.bastion
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_current_season_id
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.bastion_seasons
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  A0_2.season = L4_2
  L4_2 = A0_2.season
  L4_2 = L4_2.reskin
  if not L4_2 then
    L4_2 = ""
  end
  A0_2.reskin = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.fill_data
  L4_2(L5_2)
  L4_2 = A0_2.trophy_road
  L5_2 = L4_2
  L4_2 = L4_2.update_visual
  L4_2(L5_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L7_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.trophy_road = L1_2
end

L10_1.create_ui_elements = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.trophy_road
  if L1_2 then
    L1_2 = A0_2.trophy_road
    L2_2 = L1_2
    L1_2 = L1_2.need_notification
    return L1_2(L2_2)
  else
    L1_2 = L1_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = L1_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.bastion_road
    L4_2 = L2_2
    L3_2 = L2_2.has_avail_trophy_reward
    L5_2 = L1_2
    return L3_2(L4_2, L5_2)
  end
end

L10_1.get_need_notification = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_packs
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_packs
  L1_2(L2_2)
end

L10_1.fill_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_packs
  L1_2(L2_2)
end

L10_1.update_data = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.bastion
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "pass_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/bastion/icon_pass.nxi"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.image = L5_2
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "title"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["bastion.pass_name"]
  L4_2.caption = L5_2
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "activate"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.has_champion_pass
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.changeWidgetSkin
    L7_2 = "nx_common_green_button"
    L5_2(L6_2, L7_2)
    L5_2 = TRSTR
    L5_2 = L5_2["collection.rewards"]
    L4_2.caption = L5_2
  else
    L6_2 = L3_2
    L5_2 = L3_2.has_pass
    L7_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.changeWidgetSkin
      L7_2 = "nx_common_gold_button"
      L5_2(L6_2, L7_2)
      L5_2 = TRSTR
      L5_2 = L5_2["subscribe.upgrade"]
      L4_2.caption = L5_2
    else
      L6_2 = L4_2
      L5_2 = L4_2.changeWidgetSkin
      L7_2 = "nx_common_gold_button"
      L5_2(L6_2, L7_2)
      L5_2 = TRSTR
      L5_2 = L5_2.ACTIVATE
      L4_2.caption = L5_2
    end
  end
  L5_2 = L3_1.setup_button_click
  L6_2 = L4_2
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.pass_click
    L0_3(L1_3)
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = L3_1.setup_button_click
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "pass"
  L6_2 = L6_2(L7_2, L8_2)
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.pass_click
    L0_3(L1_3)
  end
  
  L5_2(L6_2, L7_2)
end

L10_1.fill_pass = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_pass_window
  L1_2(L2_2)
end

L10_1.pass_click = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.trophy_road
  if L1_2 then
    L1_2 = A0_2.trophy_road
    L2_2 = L1_2
    L1_2 = L1_2.on_show_modal
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
end

L10_1.on_show_modal = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.show_popup = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = ipairs
  L2_2 = L2_1.bastion_packs
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L2_1.donate
    L6_2 = L6_2.by_id
    L7_2 = L5_2.id
    L6_2 = L6_2[L7_2]
    L7_2 = L6_2.type
    L8_2 = L4_1.donate_type
    L8_2 = L8_2.bastion_offer
    if L7_2 == L8_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2._packs
      L9_2 = L5_2
      L7_2(L8_2, L9_2)
    end
  end
end

L10_1.fill_packs = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = {}
  L5_2 = nil
  L6_2 = ipairs
  L7_2 = A2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L4_1.extra_reward_type
    L12_2 = L12_2.bastion_tickets
    if L11_2 == L12_2 then
      L11_2 = {}
      L12_2 = L10_2
      L11_2[1] = L12_2
      L5_2 = L11_2
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = L4_2
  L8_2 = {}
  L9_2 = L4_1.reward_type
  L9_2 = L9_2.gems
  L8_2.type = L9_2
  L9_2 = L1_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.donate
  L10_2 = A3_2.id
  L9_2 = L9_2[L10_2]
  L10_2 = L9_2
  L9_2 = L9_2.gems_all
  L9_2 = L9_2(L10_2)
  L8_2.amount = L9_2
  L6_2(L7_2, L8_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rewards_container"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.destroyAllChilds
  L7_2(L8_2)
  L7_2 = L5_1.fill_mixed
  L8_2 = L6_2
  L9_2 = L4_2
  L10_2 = {}
  L10_2.x = 0
  L10_2.y = 0
  L10_2.scale = 1.5
  L10_2.step = 51
  L11_2 = A0_2.popup
  L10_2.popup = L11_2
  L10_2.dnt_destroy = true
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "big_reward_container"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 and L5_2 then
    L9_2 = A0_2
    L8_2 = A0_2.fill_big_rewards
    L10_2 = L7_2
    L11_2 = L5_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L10_1.create_rewards = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2
  L3_2 = A1_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = L5_1.fill_mixed
  L4_2 = A1_2
  L5_2 = A2_2
  L6_2 = {}
  L6_2.scale = 1.5
  L7_2 = A0_2.popup
  L6_2.popup = L7_2
  L6_2.dnt_destroy = true
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.fill_big_rewards = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = 1
  L2_2 = A0_2._packs
  L2_2 = #L2_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "pack_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = MyGUI
      L6_2 = L6_2.LayoutManager
      L6_2 = L6_2.getInstancePtr
      L6_2 = L6_2()
      L7_2 = L6_2
      L6_2 = L6_2.loadLayout
      L8_2 = "ui/bastion/pack_item.layout"
      L9_2 = ""
      L10_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      L6_2 = L6_2[1]
      L7_2 = A0_2._packs
      L7_2 = L7_2[L4_2]
      L8_2 = L2_1.donate
      L8_2 = L8_2.by_id
      L9_2 = L7_2.id
      L8_2 = L8_2[L9_2]
      L10_2 = A0_2
      L9_2 = A0_2.create_rewards
      L11_2 = L6_2
      L12_2 = L7_2.rewards
      L13_2 = L8_2
      L9_2(L10_2, L11_2, L12_2, L13_2)
      L9_2 = L6_1
      L10_2 = L9_2
      L9_2 = L9_2.get_localized_price
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      L11_2 = L6_2
      L10_2 = L6_2.findWidget
      L12_2 = "pack_btn"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.caption = L9_2
      L12_2 = L6_2
      L11_2 = L6_2.findWidget
      L13_2 = "vip_text"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L0_1.format
      L13_2 = {}
      L14_2 = TRSTR
      L14_2 = L14_2["vip_shop.base_gems_format"]
      L15_2 = L9_1.int_to_string
      L16_2 = L8_2.vip_points
      L15_2 = L15_2(L16_2)
      L13_2.points = L15_2
      L13_2[1] = L14_2
      L12_2 = L12_2(L13_2)
      L11_2.caption = L12_2
      L12_2 = L3_1.setup_button_click
      L13_2 = L10_2
      
      function L14_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3
        L1_3 = A0_3.stateSelected
        if L1_3 then
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.buy_pack
          L3_3 = L7_2
          L4_3 = L6_2
          L1_3(L2_3, L3_3, L4_3)
        else
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.show_popup
          L3_3 = A0_3
          L4_3 = TRSTR
          L4_3 = L4_3["pair_chest.bought"]
          L1_3(L2_3, L3_3, L4_3)
        end
      end
      
      L12_2(L13_2, L14_2)
      L13_2 = L6_2
      L12_2 = L6_2.findWidget
      L14_2 = "block_bg"
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L12_2
      L12_2 = L12_2.eventMouseButtonPressed
      
      function L14_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L1_3 = TRSTR
        L1_3 = L1_3["bastion.donate_shop.shop_hint"]
        L3_3 = A0_3
        L2_3 = A0_3.findWidget
        L4_3 = "big_reward_container"
        L2_3 = L2_3(L3_3, L4_3)
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.show_popup
        L5_3 = L2_3
        L6_3 = L1_3
        L3_3(L4_3, L5_3, L6_3)
      end
      
      L12_2(L13_2, L14_2)
      L12_2 = L1_1.instance
      L12_2 = L12_2.model
      L12_2 = L12_2.bastion_offers
      L13_2 = L7_2.id
      L12_2 = L12_2[L13_2]
      L14_2 = L12_2
      L13_2 = L12_2.get_available_count
      L13_2 = L13_2(L14_2)
      L14_2 = 0 < L13_2
      L10_2.stateSelected = L14_2
      L14_2 = A0_2._packs_wigets
      L15_2 = L7_2.id
      L14_2[L15_2] = L6_2
      L15_2 = L6_2
      L14_2 = L6_2.findWidget
      L16_2 = "item_name"
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = TRSTR
      L16_2 = "bastion.pack_name."
      L17_2 = L7_2.id
      L16_2 = L16_2 .. L17_2
      L15_2 = L15_2[L16_2]
      L14_2.caption = L15_2
      L16_2 = L6_2
      L15_2 = L6_2.findWidget
      L17_2 = "x_label"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = "x"
      L17_2 = L8_2.sale
      L16_2 = L16_2 .. L17_2
      L15_2.caption = L16_2
    end
  end
end

L10_1.load_packs = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = 1
  L2_2 = L2_1.bastion_packs
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "pack_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = A0_2._packs
      L6_2 = L6_2[L4_2]
      L7_2 = A0_2._packs_wigets
      L8_2 = L6_2.id
      L7_2 = L7_2[L8_2]
      L8_2 = L2_1.donate
      L8_2 = L8_2.by_id
      L9_2 = L6_2.id
      L8_2 = L8_2[L9_2]
      L9_2 = L6_1
      L10_2 = L9_2
      L9_2 = L9_2.get_localized_price
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "pack_btn"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.caption = L9_2
      L11_2 = L1_1.instance
      L11_2 = L11_2.model
      L11_2 = L11_2.bastion_offers
      L12_2 = L6_2.id
      L11_2 = L11_2[L12_2]
      L13_2 = L11_2
      L12_2 = L11_2.get_available_count
      L12_2 = L12_2(L13_2)
      L13_2 = 0 < L12_2
      L10_2.stateSelected = L13_2
      L14_2 = L7_2
      L13_2 = L7_2.findWidget
      L15_2 = "item_name"
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = TRSTR
      L15_2 = "bastion.pack_name."
      L16_2 = L6_2.id
      L15_2 = L15_2 .. L16_2
      L14_2 = L14_2[L15_2]
      L13_2.caption = L14_2
      L15_2 = L7_2
      L14_2 = L7_2.findWidget
      L16_2 = "x_label"
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = "x"
      L16_2 = L8_2.sale
      L15_2 = L15_2 .. L16_2
      L14_2.caption = L15_2
    end
  end
end

L10_1.update_packs = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L1_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.bastion_offers
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.is_available
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.start_thread
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = L2_1.donate
      L0_3 = L0_3.by_id
      L1_3 = A1_2.id
      L0_3 = L0_3[L1_3]
      L1_3 = A0_2.window
      L2_3 = L1_3
      L1_3 = L1_3.purchase_pack
      L3_3 = L0_3
      L4_3 = A2_2
      L1_3 = L1_3(L2_3, L3_3, L4_3)
      if L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.update_pack
        L3_3 = A2_2
        L4_3 = A1_2
        L1_3(L2_3, L3_3, L4_3)
      end
    end
    
    L4_2(L5_2, L6_2)
  end
end

L10_1.buy_pack = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "pack_btn"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.bastion_offers
  L5_2 = A2_2.id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_available_count
  L5_2 = L5_2(L6_2)
  L6_2 = 0 < L5_2
  L3_2.stateSelected = L6_2
end

L10_1.update_pack = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.trophy_road
  if L1_2 then
    L1_2 = A0_2.trophy_road
    L2_2 = L1_2
    L1_2 = L1_2.on_close
    L1_2(L2_2)
  end
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
  end
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_hide = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.trophy_road
  if L1_2 then
    L1_2 = A0_2.trophy_road
    L2_2 = L1_2
    L1_2 = L1_2.on_close
    L1_2(L2_2)
  end
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L10_1.on_close = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.update_dots
    if L1_2 then
      L1_2 = A0_2.window
      L2_2 = L1_2
      L1_2 = L1_2.update_dots
      L1_2(L2_2)
    end
  end
end

L10_1.update_dots = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_pass_window
  L1_2(L2_2)
end

L10_1.on_pass_bnt_MouseButtonClick = L11_1
return L10_1

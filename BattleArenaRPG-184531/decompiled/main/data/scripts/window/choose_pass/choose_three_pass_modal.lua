local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.choose_pass.choose_pass_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.iap"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.vip.vip_shop_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.rewards_fill"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "choose_three_pass_modal"

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_buy_all_ui
  L1_2(L2_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "pass_rewards_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "reward_header"
  L4_2 = L4_2(L5_2, L6_2)
  if L2_2 then
    L6_2 = L2_2
    L5_2 = L2_2.has_all_passes
    L7_2 = L1_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.set_widget_visible
      L7_2 = "rewards_plus"
      L8_2 = false
      L5_2(L6_2, L7_2, L8_2)
      L6_2 = A0_2
      L5_2 = A0_2.set_widget_visible
      L7_2 = "buy_all_pass_text"
      L8_2 = false
      L5_2(L6_2, L7_2, L8_2)
      L6_2 = A0_2
      L5_2 = A0_2.set_widget_visible
      L7_2 = "vip_text_buy_all"
      L8_2 = false
      L5_2(L6_2, L7_2, L8_2)
      L6_2 = A0_2
      L5_2 = A0_2.set_widget_visible
      L7_2 = "buy_all"
      L8_2 = false
      L5_2(L6_2, L7_2, L8_2)
      L6_2 = A0_2
      L5_2 = A0_2.set_widget_visible
      L7_2 = "all_rewards_button"
      L8_2 = false
      L5_2(L6_2, L7_2, L8_2)
      if L3_2 then
        L5_2 = MyGUI
        L5_2 = L5_2.IntPoint
        L6_2 = 36
        L7_2 = 250
        L5_2 = L5_2(L6_2, L7_2)
        L3_2.position = L5_2
      end
      if L4_2 then
        L5_2 = MyGUI
        L5_2 = L5_2.IntPoint
        L6_2 = 150
        L7_2 = 230
        L5_2 = L5_2(L6_2, L7_2)
        L4_2.position = L5_2
      end
  end
  else
    L6_2 = A0_2
    L5_2 = A0_2.get_full_reward_id
    L7_2 = L1_2
    L8_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.get_pass_rewards
    L9_2 = A0_2
    L8_2 = A0_2.all_pass_donate_id_full
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2(L9_2)
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    if L5_2 then
      L7_2 = L3_1.donate
      L7_2 = L7_2.by_id
      L7_2 = L7_2[L5_2]
      L8_2 = A0_2.root
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "buy_all"
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L9_2 = L4_1
        L10_2 = L9_2
        L9_2 = L9_2.get_localized_price
        L11_2 = L7_2
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.caption = L9_2
      end
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "buy_all_pass_text"
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L10_2 = TRSTR
        L10_2 = L10_2["shop.purchase_all"]
        L9_2.caption = L10_2
      end
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "vip_text_buy_all"
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L11_2 = L0_1.format
        L12_2 = {}
        L13_2 = TRSTR
        L13_2 = L13_2["vip_shop.base_gems_format"]
        L14_2 = L5_1.int_to_string
        L15_2 = L7_2.vip_points
        L14_2 = L14_2(L15_2)
        L12_2.points = L14_2
        L12_2[1] = L13_2
        L11_2 = L11_2(L12_2)
        L10_2.caption = L11_2
      end
      if L6_2 then
        L11_2 = L6_2[1]
        L11_2 = not L11_2
        L11_2 = not L11_2
        L13_2 = A0_2
        L12_2 = A0_2.set_widget_visible
        L14_2 = "rewards_plus"
        L15_2 = L11_2
        L12_2(L13_2, L14_2, L15_2)
      end
    else
      L8_2 = A0_2
      L7_2 = A0_2.set_widget_visible
      L9_2 = "rewards_plus"
      L10_2 = false
      L7_2(L8_2, L9_2, L10_2)
      L8_2 = A0_2
      L7_2 = A0_2.set_widget_visible
      L9_2 = "buy_all_pass_text"
      L10_2 = false
      L7_2(L8_2, L9_2, L10_2)
      L8_2 = A0_2
      L7_2 = A0_2.set_widget_visible
      L9_2 = "vip_text_buy_all"
      L10_2 = false
      L7_2(L8_2, L9_2, L10_2)
      L8_2 = A0_2
      L7_2 = A0_2.set_widget_visible
      L9_2 = "buy_all"
      L10_2 = false
      L7_2(L8_2, L9_2, L10_2)
      if L6_2 then
        L8_2 = A0_2
        L7_2 = A0_2.set_widget_visible
        L9_2 = "buy_last_pass_text"
        L10_2 = L6_2[1]
        L10_2 = not L10_2
        L10_2 = not L10_2
        L7_2(L8_2, L9_2, L10_2)
        L7_2 = L6_2[1]
        if not L7_2 then
          if L3_2 then
            L7_2 = MyGUI
            L7_2 = L7_2.IntPoint
            L8_2 = 36
            L9_2 = 250
            L7_2 = L7_2(L8_2, L9_2)
            L3_2.position = L7_2
          end
          if L4_2 then
            L7_2 = MyGUI
            L7_2 = L7_2.IntPoint
            L8_2 = 150
            L9_2 = 230
            L7_2 = L7_2(L8_2, L9_2)
            L4_2.position = L7_2
          end
        end
      end
    end
  end
end

L10_1.setup_buy_all_ui = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = A2_2
  end
end

L10_1.set_widget_visible = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "common_pass"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.pass_donate_id
  L4_2 = L4_2(L5_2)
  L5_2 = "#ffffff"
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "advance_pass"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.advance_pass_donate_id
  L4_2 = L4_2(L5_2)
  L5_2 = "#ffffff"
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "legend_pass"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.legend_pass_donate_id
  L4_2 = L4_2(L5_2)
  L5_2 = "#ffea70"
  L6_2 = true
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass_rewards
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "skin_reward"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.pass_rewards
    L5_2 = A0_2
    L4_2 = A0_2.all_pass_donate_id_full
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L3_2 = L2_2.rewards
    if L3_2 then
      L4_2 = L3_2[1]
      if L4_2 then
        L4_2 = L3_2[1]
        L4_2 = L4_2.type
        L5_2 = L6_1.extra_reward_type
        L5_2 = L5_2.skin
        if L4_2 == L5_2 then
          L5_2 = A0_2
          L4_2 = A0_2.get_model
          L4_2 = L4_2(L5_2)
          L5_2 = L4_2
          L4_2 = L4_2.has_all_passes
          L6_2 = L2_1.instance
          L7_2 = L6_2
          L6_2 = L6_2.server_time
          L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
          L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
          if not L4_2 then
            L4_2 = L3_2[1]
            L5_2 = L3_1.skins
            L5_2 = L5_2.by_id
            L6_2 = L4_2.id
            L5_2 = L5_2[L6_2]
            L7_2 = L1_2
            L6_2 = L1_2.destroyAllChilds
            L6_2(L7_2)
            L6_2 = L9_1.create_skin_item
            L7_2 = L1_2
            L8_2 = L5_2.id
            L9_2 = "ui/player_cell/skin_small_reward.layout"
            L6_2(L7_2, L8_2, L9_2)
            L6_2 = L8_1.setup_button_click
            L7_2 = L1_2
            
            function L8_2()
              local L0_3, L1_3, L2_3, L3_3, L4_3
              L0_3 = {}
              L1_3 = L4_2.id
              L0_3.id = L1_3
              L1_3 = L6_1.extra_reward_type
              L1_3 = L1_3._tostring
              L2_3 = L4_2.type
              L1_3 = L1_3[L2_3]
              L0_3.type = L1_3
              L1_3 = L4_2.amount
              L0_3.amount = L1_3
              L1_3 = L6_1.extra_reward_type
              L1_3 = L1_3._tostring
              L2_3 = L4_2.type
              L1_3 = L1_3[L2_3]
              L0_3.string_type = L1_3
              L1_3 = A0_2
              L2_3 = L1_3
              L1_3 = L1_3.on_reward_click
              L3_3 = L1_2
              L4_3 = L0_3
              L1_3(L2_3, L3_3, L4_3)
            end
            
            L6_2(L7_2, L8_2)
            L1_2.visible = true
        end
        else
          L4_2 = L3_2[1]
          L4_2 = L4_2.type
          L5_2 = L6_1.extra_reward_type
          L5_2 = L5_2.titans_skin
          if L4_2 == L5_2 then
            L4_2 = L3_2[1]
            L5_2 = L3_1.titans_skins
            L5_2 = L5_2.by_id
            L6_2 = L4_2.id
            L5_2 = L5_2[L6_2]
            L7_2 = L1_2
            L6_2 = L1_2.destroyAllChilds
            L6_2(L7_2)
            L6_2 = L9_1.create_skin_item
            L7_2 = L1_2
            L8_2 = L5_2.id
            L9_2 = "ui/player_cell/titans_skin_small_reward.layout"
            L10_2 = false
            L11_2 = true
            L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
            L6_2 = L8_1.setup_button_click
            L7_2 = L1_2
            
            function L8_2()
              local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
              L0_3 = L9_1.prepear_reward_data
              L1_3 = L4_2
              L0_3 = L0_3(L1_3)
              L1_3 = A0_2
              L2_3 = L1_3
              L1_3 = L1_3.on_reward_click
              L3_3 = true
              L4_3 = L1_2
              L5_3 = L0_3
              L1_3(L2_3, L3_3, L4_3, L5_3)
            end
            
            L6_2(L7_2, L8_2)
            L1_2.visible = true
            L7_2 = A0_2
            L6_2 = A0_2.get_model
            L6_2 = L6_2(L7_2)
            L7_2 = L6_2
            L6_2 = L6_2.has_all_passes
            L8_2 = L2_1.instance
            L9_2 = L8_2
            L8_2 = L8_2.server_time
            L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
            L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
            if not L6_2 then
              L6_2 = L8_1.create_legend_animation
              L7_2 = A0_2.root
              L8_2 = L7_2
              L7_2 = L7_2.findWidget
              L9_2 = "bottom_reward"
              L7_2 = L7_2(L8_2, L9_2)
              L8_2 = A0_2.thread
              L9_2 = {}
              L9_2.scale = 0.3
              L6_2(L7_2, L8_2, L9_2)
            else
              L6_2 = A0_2.root
              L7_2 = L6_2
              L6_2 = L6_2.findWidget
              L8_2 = "completed_tick"
              L6_2 = L6_2(L7_2, L8_2)
              L6_2.visible = true
            end
          else
            L4_2 = L3_2[1]
            L4_2 = L4_2.type
            L5_2 = L6_1.extra_reward_type
            L5_2 = L5_2.titans_relic
            if L4_2 == L5_2 then
              L5_2 = L1_2
              L4_2 = L1_2.destroyAllChilds
              L4_2(L5_2)
              L4_2 = L3_2[1]
              L5_2 = {}
              L6_2 = L4_2.id
              L5_2.id = L6_2
              L6_2 = L4_2.type
              L5_2.type = L6_2
              L6_2 = L6_1.extra_reward_type
              L6_2 = L6_2._tostring
              L7_2 = L4_2.type
              L6_2 = L6_2[L7_2]
              L5_2.string_type = L6_2
              L6_2 = L9_1.fill_event_reward
              L7_2 = L1_2
              L8_2 = L5_2
              L9_2 = {}
              L9_2.TextAlign = "HCenter Bottom"
              L9_2.hide_tick = true
              L9_2.is_small = true
              L6_2(L7_2, L8_2, L9_2)
              L1_2.visible = true
              L6_2 = L8_1.setup_button_click
              L7_2 = L1_2
              
              function L8_2()
                local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
                L0_3 = {}
                L1_3 = L4_2.id
                L0_3.id = L1_3
                L1_3 = L6_1.extra_reward_type
                L1_3 = L1_3._tostring
                L2_3 = L4_2.type
                L1_3 = L1_3[L2_3]
                L0_3.type = L1_3
                L1_3 = L4_2.tag
                L0_3.tag = L1_3
                L1_3 = L4_2.amount
                L0_3.amount = L1_3
                L1_3 = L6_1.extra_reward_type
                L1_3 = L1_3._tostring
                L2_3 = L4_2.type
                L1_3 = L1_3[L2_3]
                L0_3.string_type = L1_3
                L1_3 = A0_2
                L2_3 = L1_3
                L1_3 = L1_3.on_reward_click
                L3_3 = true
                L4_3 = L1_2
                L5_3 = L0_3
                L1_3(L2_3, L3_3, L4_3, L5_3)
              end
              
              L6_2(L7_2, L8_2)
              L7_2 = A0_2
              L6_2 = A0_2.get_model
              L6_2 = L6_2(L7_2)
              L7_2 = L6_2
              L6_2 = L6_2.has_all_passes
              L8_2 = L2_1.instance
              L9_2 = L8_2
              L8_2 = L8_2.server_time
              L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
              L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
              if not L6_2 then
                L6_2 = L8_1.create_legend_animation
                L7_2 = A0_2.root
                L8_2 = L7_2
                L7_2 = L7_2.findWidget
                L9_2 = "bottom_reward"
                L7_2 = L7_2(L8_2, L9_2)
                L8_2 = A0_2.thread
                L9_2 = {}
                L9_2.scale = 0.3
                L6_2(L7_2, L8_2, L9_2)
              else
                L6_2 = A0_2.root
                L7_2 = L6_2
                L6_2 = L6_2.findWidget
                L8_2 = "completed_tick"
                L6_2 = L6_2(L7_2, L8_2)
                L6_2.visible = true
              end
            end
          end
        end
    end
    else
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "buy_all_pass_text"
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 then
        L4_2.visible = true
        L5_2 = TRSTR
        L5_2 = L5_2["shop.purchase_all"]
        L4_2.caption = L5_2
      end
      L6_2 = A0_2
      L5_2 = A0_2.set_widget_visible
      L7_2 = "buy_last_pass_text"
      L8_2 = false
      L5_2(L6_2, L7_2, L8_2)
      L6_2 = A0_2
      L5_2 = A0_2.set_widget_visible
      L7_2 = "special_reward_text"
      L8_2 = false
      L5_2(L6_2, L7_2, L8_2)
      L6_2 = A0_2
      L5_2 = A0_2.set_widget_visible
      L7_2 = "get_three_passes"
      L8_2 = false
      L5_2(L6_2, L7_2, L8_2)
      L6_2 = A0_2
      L5_2 = A0_2.set_widget_visible
      L7_2 = "text_counter"
      L8_2 = false
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

L10_1.fill_data = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.is_buy_available
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "activate"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "activate_text"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "vip_text"
  L6_2 = L6_2(L7_2, L8_2)
  if L4_2 then
    L4_2.visible = L3_2
  end
  if L5_2 then
    L7_2 = not L3_2
    L5_2.visible = L7_2
  end
  if L6_2 then
    L6_2.visible = L3_2
  end
  L7_2 = L10_1.baseclass
  L7_2 = L7_2.setup_buy_button
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A2_2
  L7_2(L8_2, L9_2, L10_2)
end

L10_1.setup_buy_button = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.is_buy_available
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.start_thread
    
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      A0_2._lock_close = true
      L0_3 = L3_1.donate
      L0_3 = L0_3.by_id
      L1_3 = A2_2
      L0_3 = L0_3[L1_3]
      L1_3 = L7_1.purchas_item_select
      L2_3 = L0_3
      L3_3 = A0_2
      L4_3 = A1_2
      L5_3 = true
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
      if L1_3 then
        A0_2.accepted = true
      end
      A0_2._lock_close = nil
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.close
      L1_3(L2_3)
    end
    
    L3_2(L4_2, L5_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
  end
end

L10_1.buy_pass = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_full_reward_id
  L5_2 = L2_2
  L7_2 = A0_2
  L6_2 = A0_2.get_model
  L6_2, L7_2 = L6_2(L7_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.is_buy_available
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.start_thread
      
      function L6_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        A0_2._lock_close = true
        L0_3 = L3_1.donate
        L0_3 = L0_3.by_id
        L1_3 = L3_2
        L0_3 = L0_3[L1_3]
        L1_3 = A0_2.root
        L2_3 = L1_3
        L1_3 = L1_3.findWidget
        L3_3 = "_Main"
        L1_3 = L1_3(L2_3, L3_3)
        if not L1_3 then
          L1_3 = A0_2.root
        end
        L2_3 = L7_1.purchas_item_select
        L3_3 = L0_3
        L4_3 = A0_2
        L5_3 = L1_3
        L6_3 = true
        L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
        if L2_3 then
          A0_2.accepted = true
        end
        A0_2._lock_close = nil
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.close
        L2_3(L3_3)
      end
      
      L4_2(L5_2, L6_2)
  end
  else
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
  end
end

L10_1.on_buy_all_MouseButtonClick = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rewards_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.resources_for_drop
  if not L7_2 then
    L7_2 = {}
    L8_2 = "gems"
    L7_2[1] = L8_2
  end
  if A2_2 then
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L14_2 = A2_2
      L13_2 = A2_2.get_locker
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      if L13_2 then
        L14_2 = {}
        L14_2.locker = L13_2
        L15_2 = L8_1.absolute_center
        L16_2 = L6_2
        L15_2 = L15_2(L16_2)
        L14_2.start_pos = L15_2
        L16_2 = L13_2
        L15_2 = L13_2.get_diff
        L15_2 = L15_2(L16_2)
        L14_2.count = L15_2
        L15_2 = A0_2.scene
        L16_2 = L15_2
        L15_2 = L15_2.drop_resource
        L17_2 = L14_2
        L15_2(L16_2, L17_2)
        L16_2 = A2_2
        L15_2 = A2_2.remove_locker
        L17_2 = L13_2
        L15_2(L16_2, L17_2)
      end
    end
  end
  L8_2 = ipairs
  L9_2 = A5_2.rewards
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L6_1.extra_reward_type
    L13_2 = L13_2._tostring
    L14_2 = L12_2.type
    L13_2 = L13_2[L14_2]
    if L13_2 == "item" then
      L15_2 = A1_2
      L14_2 = A1_2.findWidget
      L16_2 = "item_cell"
      L14_2 = L14_2(L15_2, L16_2)
      if L14_2 then
        L15_2 = L8_1.drop_rewards_widget
        L16_2 = L14_2
        L17_2 = A2_2
        L15_2(L16_2, L17_2)
      end
    end
  end
end

L10_1.drop_for_one_pass = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = #A2_2
  if 0 < L3_2 then
    L3_2 = table
    L3_2 = L3_2.sort
    L4_2 = A2_2
    
    function L5_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.order
      L3_3 = A1_3.order
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L3_2(L4_2, L5_2)
    L3_2 = 0
    L4_2 = #A2_2
    if L4_2 == 3 then
      L3_2 = -4
    end
    L4_2 = 0
    L5_2 = ipairs
    L6_2 = A2_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.w
      L10_2 = L10_2.width
      L4_2 = L4_2 + L10_2
    end
    L5_2 = #A2_2
    L5_2 = L5_2 - 1
    L5_2 = L5_2 * L3_2
    L4_2 = L4_2 + L5_2
    L5_2 = A1_2.width
    L5_2 = L5_2 - L4_2
    L5_2 = L5_2 / 2
    L6_2 = ipairs
    L7_2 = A2_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.w
      L12_2 = {}
      L13_2 = L5_2
      L14_2 = L10_2.w
      L14_2 = L14_2.top
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L11_2.position = L12_2
      L11_2 = L10_2.text_w
      if L11_2 then
        L11_2 = L10_2.text_margin
        if not L11_2 then
          L11_2 = 0
        end
        L12_2 = L10_2.text_w
        L13_2 = {}
        L14_2 = L5_2 + L11_2
        L15_2 = L10_2.text_w
        L15_2 = L15_2.top
        L13_2[1] = L14_2
        L13_2[2] = L15_2
        L12_2.position = L13_2
      end
      L11_2 = L10_2.w
      L11_2 = L11_2.width
      L11_2 = L5_2 + L11_2
      L5_2 = L11_2 + L3_2
    end
  end
end

L10_1.layout_active_cells = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.priority
  L3_2 = A1_2.priority
  if L2_2 == L3_2 then
    L2_2 = A0_2.amount
    L3_2 = A1_2.amount
    L2_2 = L2_2 > L3_2
    return L2_2
  end
  L2_2 = A0_2.priority
  L3_2 = A1_2.priority
  L2_2 = L2_2 > L3_2
  return L2_2
end

L10_1.sort_items = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2.drop_rune_rnd
  if L4_2 then
    L4_2 = {}
    L5_2 = {}
    L6_2 = ipairs
    L7_2 = A1_2.drop_rune_rnd
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.type
      L12_2 = L6_1.reward_type
      L12_2 = L12_2.titans_rune
      if L11_2 == L12_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L5_2
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      else
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L4_2
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
    L6_2 = #L4_2
    if 0 < L6_2 then
      L6_2 = require
      L7_2 = "window.rune.random_rune_modal"
      L6_2 = L6_2(L7_2)
      L7_2 = L6_2
      L8_2 = L4_2
      L9_2 = A2_2
      L7_2 = L7_2(L8_2, L9_2)
      L9_2 = L7_2
      L8_2 = L7_2.show
      L8_2(L9_2)
      L9_2 = L7_2
      L8_2 = L7_2.wait_close
      L8_2(L9_2)
    end
    L6_2 = #L5_2
    if 0 < L6_2 then
      L6_2 = require
      L7_2 = "window.titans.rune.random_rune_modal"
      L6_2 = L6_2(L7_2)
      L7_2 = L6_2
      L8_2 = L5_2
      L9_2 = A2_2
      L7_2 = L7_2(L8_2, L9_2)
      L9_2 = L7_2
      L8_2 = L7_2.show
      L8_2(L9_2)
      L9_2 = L7_2
      L8_2 = L7_2.wait_close
      L8_2(L9_2)
    end
  end
  L4_2 = A1_2.cards
  if L4_2 then
    L4_2 = require
    L5_2 = "window.collection.card_opening_modal"
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2
    L6_2 = A1_2.cards
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.show
    L6_2(L7_2)
    L7_2 = L5_2
    L6_2 = L5_2.wait_close
    L6_2(L7_2)
  end
  L4_2 = A1_2.festive_items
  if L4_2 then
    L4_2 = A1_2.festive_items
    L4_2 = L4_2[1]
    if L4_2 then
      L4_2 = require
      L5_2 = "window.guild.festive_event.elements_opening_modal"
      L4_2 = L4_2(L5_2)
      L5_2 = L4_2
      L6_2 = A1_2.festive_items
      L7_2 = A2_2
      L8_2 = false
      L9_2 = A3_2
      L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
      L7_2 = L5_2
      L6_2 = L5_2.show
      L6_2(L7_2)
    end
  end
  L4_2 = A1_2.chests
  if L4_2 then
    L4_2 = {}
    L5_2 = {}
    L6_2 = ipairs
    L7_2 = A1_2.chests
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.rewards
      L12_2 = {}
      L12_2.scale = 0.18
      L13_2 = L10_2.type
      L12_2.type = L13_2
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L4_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L5_2
      L15_2 = L11_2
      L13_2(L14_2, L15_2)
    end
    L7_2 = A0_2
    L6_2 = A0_2.multi_animate_open
    L8_2 = L5_2
    L9_2 = A2_2
    L10_2 = L4_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
  L5_2 = A2_2
  L4_2 = A2_2.free
  L4_2(L5_2)
end

L10_1.drop_rewards = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.get_model = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.get_full_reward_price_id
  L5_2 = A1_2
  return L3_2(L4_2, L5_2)
end

L10_1.get_full_reward_id = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.pass_donate_id = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.advance_pass_donate_id = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.legend_pass_donate_id = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.all_pass_donate_id_full = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.fill_pass_rewards = L11_1
return L10_1

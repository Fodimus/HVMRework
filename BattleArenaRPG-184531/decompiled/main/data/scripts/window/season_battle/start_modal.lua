local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.animation"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.unit_utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.iap"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.vip.vip_shop_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.season_battle.reward_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.season_battle.rewards_list_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.string"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.rewards_fill"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.season_battle.perk_item"
L17_1 = L17_1(L18_1)
L18_1 = L0_1.class
L19_1 = L1_1
L18_1 = L18_1(L19_1)
L18_1.name = "season_battle_start"

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/season_battle/start_modal.layout"
  A0_2.animation = nil
  A0_2._pass_level = "golden"
  A0_2.time = 0
end

L18_1._init = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L13_1
  L2_2 = A0_2.root
  L1_2 = L1_2(L2_2)
  A0_2.reward_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.battle_season_need_start
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_timer
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_hero
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
end

L18_1.on_show = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.get_need_week
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = L5_1.season_battle_seasons
  L4_2 = L4_2.by_id
  L5_2 = L3_2.season_id
  L5_2 = L5_2 + 1
  L4_2 = L4_2[L5_2]
  if L4_2 then
    L5_2 = L4_2.first_week
    if L5_2 then
      goto lbl_23
    end
  end
  do return end
  ::lbl_23::
  L5_2 = L4_2.first_week
  L5_2 = L5_2.start_at
  if L2_2 >= L5_2 then
    return
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "timer_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.timediff_tostring
  L8_2 = L5_2 - L2_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  A0_2.time = 1
  L7_2 = true
  return L7_2
end

L18_1.update_timer = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 < 0 then
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
  end
end

L18_1.update = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_buy_available
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.start_thread
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      L0_3 = A0_2.root
      L1_3 = L0_3
      L0_3 = L0_3.findWidget
      L2_3 = "buy_btn"
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = L12_1.purchas_item_select
      L2_3 = A1_2
      L3_3 = A0_2
      L4_3 = L0_3
      L5_3 = true
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
      if L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.close
        L1_3(L2_3)
      end
    end
    
    L2_2(L3_2, L4_2)
  end
end

L18_1.on_buy_btn_click = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.battle_season_need_start
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.get_next_pass_level
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2._pass_level
  if L1_2 ~= L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.season_rewards
  L3_2 = L2_2
  L2_2 = L2_2.can_buy_pass
  L4_2 = A0_2._pass_level
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L18_1.is_buy_available = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "buy_btn"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_pass_config
  L2_2 = L2_2(L3_2)
  L3_2 = L11_1
  L4_2 = L3_2
  L3_2 = L3_2.get_localized_price
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L1_2.caption = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "vip_text"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["vip_shop.base_gems_format"]
  L7_2 = L15_1.int_to_string
  L8_2 = L2_2.vip_points
  L7_2 = L7_2(L8_2)
  L5_2.points = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "background"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/season_battle/season_battle_background.nxi"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "platform_glow"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/season_battle/pass_purple_back.nxi"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.image = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "header_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "item_animation"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L6_2.object
    if not L7_2 then
      L7_2 = L7_1.create_legend_animation
      L8_2 = L5_2
      L9_2 = A0_2.thread
      L10_2 = {}
      L10_2.scale = 0.3
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L7_2 = L7_1.setup_button_click
  L8_2 = L1_2
  
  function L9_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_buy_btn_click
    L2_3 = L2_2
    L0_3(L1_3, L2_3)
  end
  
  L7_2(L8_2, L9_2)
end

L18_1.setup_ui = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  A0_2.items = L1_2
  A0_2.legendary_stone_id = nil
  L1_2 = L14_1.get_processed_rewards_by_level
  L2_2 = A0_2._pass_level
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.reward_type
    L8_2 = L6_1.extra_reward_type
    L8_2 = L8_2.battle_pass_unlock
    if L7_2 ~= L8_2 then
      L7_2 = A0_2.items
      L7_2 = #L7_2
      L7_2 = L7_2 + 1
      L6_2._sort_idx = L7_2
      L7_2 = A0_2.legendary_stone_id
      if not L7_2 then
        L7_2 = L6_2.reward_type
        L8_2 = L6_1.reward_type
        L8_2 = L8_2.item
        if L7_2 == L8_2 then
          L7_2 = L5_1.items
          L7_2 = L7_2.by_id
          L8_2 = L6_2.reward_id
          L7_2 = L7_2[L8_2]
          if L7_2 then
            L8_2 = L7_2.category
            L9_2 = L6_1.item_category_types
            L9_2 = L9_2.soul_stone
            if L8_2 == L9_2 then
              L8_2 = L5_1
              L9_2 = L8_2
              L8_2 = L8_2.get_hero_with_stone
              L10_2 = L6_2.reward_id
              L8_2 = L8_2(L9_2, L10_2)
              if L8_2 then
                L9_2 = L9_1.is_premium
                L10_2 = L8_2.id
                L9_2 = L9_2(L10_2)
                if L9_2 then
                  L9_2 = L6_2.reward_id
                  A0_2.legendary_stone_id = L9_2
                end
              end
            end
          end
        end
      end
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2.items
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = A0_2.items
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.get_sort_priority
    L4_3 = A0_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.get_sort_priority
    L5_3 = A1_3
    L3_3 = L3_3(L4_3, L5_3)
    if L2_3 ~= L3_3 then
      L4_3 = L2_3 < L3_3
      return L4_3
    end
    L4_3 = A0_3._sort_idx
    L5_3 = A1_3._sort_idx
    L4_3 = L4_3 < L5_3
    return L4_3
  end
  
  L2_2(L3_2, L4_2)
end

L18_1.fill_data = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.reward_type
  L3_2 = 99
  L4_2 = L6_1.reward_type
  L4_2 = L4_2.item
  if L2_2 == L4_2 then
    L4_2 = A1_2.reward_id
    if L4_2 then
      L4_2 = L5_1.items
      L4_2 = L4_2.by_id
      L5_2 = A1_2.reward_id
      L4_2 = L4_2[L5_2]
      if L4_2 then
        L5_2 = L4_2.category
        L6_2 = L6_1.item_category_types
        L6_2 = L6_2.pet_soul_stone
        if L5_2 == L6_2 then
          L5_2 = 2
          return L5_2
        end
        L5_2 = L4_2.category
        L6_2 = L6_1.item_category_types
        L6_2 = L6_2.soul_stone
        if L5_2 == L6_2 then
          L5_2 = 3
          return L5_2
        end
        L5_2 = L4_2.category
        L6_2 = L6_1.item_category_types
        L6_2 = L6_2.rune_spark
        if L5_2 == L6_2 then
          L5_2 = 17
          return L5_2
        end
        L5_2 = L4_2.category
        L6_2 = L6_1.item_category_types
        L6_2 = L6_2.enchanting
        if L5_2 == L6_2 then
          L5_2 = 18
          return L5_2
        end
      end
    end
  end
  L4_2 = {}
  L5_2 = L6_1.reward_type
  L5_2 = L5_2.avatar
  L4_2[L5_2] = 1
  L5_2 = L6_1.reward_type
  L5_2 = L5_2.relic_socket_coins
  L4_2[L5_2] = 3.5
  L5_2 = L6_1.extra_reward_type
  L5_2 = L5_2.pair_chest
  L4_2[L5_2] = 5
  L5_2 = L6_1.extra_reward_type
  L5_2 = L5_2.perk
  L4_2[L5_2] = 4
  L5_2 = L6_1.reward_type
  L5_2 = L5_2.pet_coins
  L4_2[L5_2] = 6.1
  L5_2 = L6_1.extra_reward_type
  L5_2 = L5_2.pet_coins
  L4_2[L5_2] = 6.1
  L5_2 = L6_1.reward_type
  L5_2 = L5_2.pet_fragments
  L4_2[L5_2] = 6.2
  L5_2 = L6_1.extra_reward_type
  L5_2 = L5_2.pet_fragments
  L4_2[L5_2] = 6.2
  L5_2 = L6_1.reward_type
  L5_2 = L5_2.energy
  L4_2[L5_2] = 8
  L5_2 = L6_1.reward_type
  L5_2 = L5_2.relic_coins
  L4_2[L5_2] = 9
  L5_2 = L6_1.reward_type
  L5_2 = L5_2.elixir
  L4_2[L5_2] = 10
  L5_2 = L6_1.extra_reward_type
  L5_2 = L5_2.skin_chest
  L4_2[L5_2] = 11
  L5_2 = L6_1.reward_type
  L5_2 = L5_2.sign_chaos
  L4_2[L5_2] = 12.1
  L5_2 = L6_1.reward_type
  L5_2 = L5_2.sign_order
  L4_2[L5_2] = 12.2
  L5_2 = L6_1.reward_type
  L5_2 = L5_2.sign_nature
  L4_2[L5_2] = 12.3
  L5_2 = L6_1.reward_type
  L5_2 = L5_2.sign_darkness
  L4_2[L5_2] = 12.4
  L5_2 = L6_1.reward_type
  L5_2 = L5_2.sign_soul
  L4_2[L5_2] = 12.5
  L5_2 = L6_1.extra_reward_type
  L5_2 = L5_2.rune_rnd
  L4_2[L5_2] = 16
  L5_2 = L4_2[L2_2]
  if not L5_2 then
    L5_2 = L3_2
  end
  return L5_2
end

L18_1.get_sort_priority = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_list"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "scroll_content"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = 0
  L4_2 = 48
  L5_2 = L1_2.height
  L6_2 = ipairs
  L7_2 = A0_2.items
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = math
    L11_2 = L11_2.floor
    L12_2 = L5_2 - L4_2
    L12_2 = L12_2 / 2
    L11_2 = L11_2(L12_2)
    L13_2 = L2_2
    L12_2 = L2_2.createWidget
    L14_2 = "Widget"
    L15_2 = "PanelEmpty"
    L16_2 = MyGUI
    L16_2 = L16_2.IntCoord
    L17_2 = L3_2
    L18_2 = L11_2
    L19_2 = L4_2
    L20_2 = L4_2
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L17_2 = MyGUI
    L17_2 = L17_2.Align
    L18_2 = "Left Top"
    L17_2 = L17_2(L18_2)
    L18_2 = "reward_container"
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L13_2 = {}
    L13_2.template = "mini"
    L14_2 = L10_2.amount
    if not L14_2 then
      L14_2 = 1
    end
    L13_2.amount = L14_2
    L13_2.scale = 0.94
    L14_2 = L10_2.reward_type
    L15_2 = L6_1.reward_type
    L15_2 = L15_2.avatar
    if L14_2 == L15_2 then
      L13_2.multistate = 1
      L13_2.y_offset = 1
      L13_2.x_offset = 3
    end
    L14_2 = L10_2.reward_type
    L15_2 = L6_1.extra_reward_type
    L15_2 = L15_2.perk
    if L14_2 == L15_2 then
      L14_2 = L10_2.reward_id
      if L14_2 then
        L14_2 = L5_1.perks
        L14_2 = L14_2.by_id
        L15_2 = L10_2.reward_id
        L14_2 = L14_2[L15_2]
        if L14_2 then
          L15_2 = L14_2.name
          if L15_2 ~= "bank_capacity" then
            L15_2 = L4_1.instance
            L15_2 = L15_2.model
            L15_2 = L15_2.perks
            L16_2 = L15_2
            L15_2 = L15_2.get_max_level
            L17_2 = L14_2.name
            L15_2 = L15_2(L16_2, L17_2)
            L16_2 = L17_1.format_modifier
            L17_2 = L14_2
            L18_2 = math
            L18_2 = L18_2.min
            L19_2 = L15_2
            L20_2 = L10_2.level
            if not L20_2 then
              L20_2 = 1
            end
            L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L18_2(L19_2, L20_2)
            L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
            L13_2.modifier = L16_2
          end
        end
      end
    end
    L14_2 = L10_2.reward_type
    L15_2 = L6_1.reward_type
    L15_2 = L15_2.item
    if L14_2 == L15_2 then
      L14_2 = L5_1.items
      L14_2 = L14_2.by_id
      L15_2 = L10_2.reward_id
      L14_2 = L14_2[L15_2]
      L15_2 = L14_2.category
      L16_2 = L6_1.item_category_types
      L16_2 = L16_2.soul_stone
      if L15_2 == L16_2 then
        L16_2 = L12_2
        L15_2 = L12_2.createWidget
        L17_2 = "SceneObjectWidget"
        L18_2 = "ng_common_object"
        L19_2 = MyGUI
        L19_2 = L19_2.IntCoord
        L20_2 = 3
        L21_2 = 0
        L22_2 = L4_2
        L23_2 = L4_2
        L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
        L20_2 = MyGUI
        L20_2 = L20_2.Align
        L21_2 = "Stretch"
        L20_2 = L20_2(L21_2)
        L21_2 = "item_animation"
        L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
        L15_2.needMouse = false
        L15_2.inheritsPick = false
        L16_2 = L7_1.create_legend_animation
        L17_2 = L12_2
        L18_2 = A0_2.thread
        L19_2 = {}
        L19_2.scale = 0.35
        L16_2(L17_2, L18_2, L19_2)
      end
    end
    L14_2 = L16_1.fill_season_reward
    L15_2 = L12_2
    L16_2 = L10_2
    L17_2 = L13_2
    L14_2(L15_2, L16_2, L17_2)
    L3_2 = L3_2 + L4_2
    L14_2 = L7_1.setup_button_click
    L15_2 = L12_2
    
    function L16_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2.reward_popup
      if L1_3 then
        L1_3 = A0_2.reward_popup
        L2_3 = L1_3
        L1_3 = L1_3.show
        L3_3 = L12_2
        L4_3 = L10_2
        L1_3(L2_3, L3_3, L4_3)
      end
    end
    
    L14_2(L15_2, L16_2)
    L12_2.needMouse = true
  end
  L6_2 = L1_2.width
  if L3_2 < L6_2 then
    L7_2 = math
    L7_2 = L7_2.floor
    L8_2 = L6_2 - L3_2
    L8_2 = L8_2 * 0.5
    L7_2 = L7_2(L8_2)
    L9_2 = L2_2
    L8_2 = L2_2.getChildCount
    L8_2 = L8_2(L9_2)
    L9_2 = 0
    L10_2 = L8_2 - 1
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L14_2 = L2_2
      L13_2 = L2_2.getChildAt
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = MyGUI
      L14_2 = L14_2.IntPoint
      L15_2 = L13_2.left
      L15_2 = L15_2 + L7_2
      L16_2 = L13_2.top
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.position = L14_2
    end
    L3_2 = L6_2
  end
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L3_2
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L2_2.size = L7_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L3_2
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L1_2.canvasSize = L7_2
end

L18_1.fill_list = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.legendary_stone_id
  if not L1_2 then
    return
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_container"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_platform"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/season_battle/season_battle_platform.nxi"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "item_animation"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L4_2.object
    if not L5_2 then
      L5_2 = L7_1.create_legend_animation
      L6_2 = L2_2
      L7_2 = A0_2.thread
      L8_2 = {}
      L8_2.scale = 0.7
      L5_2(L6_2, L7_2, L8_2)
    end
  end
  L5_2 = L5_1
  L6_2 = L5_2
  L5_2 = L5_2.get_hero_with_stone
  L7_2 = L1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero_name"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L10_1.get_hero_name
  L8_2 = L5_2.id
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero_scene"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "tap_hero"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.eventMouseButtonClick
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2.animation
    if L0_3 then
      L0_3 = L5_2.tap_preview_anim
      if L0_3 == "" then
        L0_3 = "Cheer"
        if L0_3 then
          goto lbl_11
        end
      end
      L0_3 = L5_2.tap_preview_anim
      ::lbl_11::
      L1_3 = A0_2.animation
      L1_3 = L1_3.controller
      L2_3 = L1_3
      L1_3 = L1_3.StartAnimation
      L3_3 = L0_3
      L4_3 = 1.6
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = A0_2.animation
      L1_3 = L1_3.controller
      L2_3 = L1_3
      L1_3 = L1_3.AddAnimation
      L3_3 = "Idle"
      L4_3 = 0
      L1_3(L2_3, L3_3, L4_3)
    end
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = L7_1.create_delayed_container
  L9_2 = {}
  L10_2 = {}
  L11_2 = 0
  L12_2 = -50
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.pos = L10_2
  L8_2 = L8_2(L9_2)
  L10_2 = L8_2
  L9_2 = L8_2.GetTransformModificator
  L9_2 = L9_2(L10_2)
  L10_2 = L10_1.get_skelet_fly_tr
  L11_2 = L5_2.skelet
  L10_2 = L10_2(L11_2)
  L11_2 = L6_2.height
  L11_2 = L10_2 * L11_2
  L12_2 = Sandbox
  L12_2 = L12_2.Vector2f
  L13_2 = L6_2.width
  L13_2 = L13_2 * 0.5
  L14_2 = L6_2.height
  L14_2 = L14_2 * 0.75
  L14_2 = L14_2 + L11_2
  L12_2 = L12_2(L13_2, L14_2)
  L9_2.Translate = L12_2
  L12_2 = L8_1.load_skeleton_animation
  L13_2 = {}
  L14_2 = L5_2.skelet
  L13_2.skelet = L14_2
  L14_2 = L5_1
  L15_2 = L14_2
  L14_2 = L14_2.get_animations_info
  L16_2 = L5_2.skelet
  L14_2 = L14_2(L15_2, L16_2)
  L14_2 = L14_2.scale
  L14_2 = L14_2 * 1.17
  L13_2.scale = L14_2
  L13_2.shared = true
  L12_2 = L12_2(L13_2)
  L13_2 = A0_2.thread
  L14_2 = L13_2
  L13_2 = L13_2.AddThread
  L15_2 = L12_2.controller
  L13_2(L14_2, L15_2)
  L13_2 = L12_2.controller
  L14_2 = L13_2
  L13_2 = L13_2.StartAnimation
  L15_2 = "Idle"
  L16_2 = 0
  L13_2(L14_2, L15_2, L16_2)
  A0_2.animation = L12_2
  L6_2.object = L8_2
  L14_2 = L8_2
  L13_2 = L8_2.AddObject
  L15_2 = L12_2.container
  L13_2(L14_2, L15_2)
end

L18_1.fill_hero = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L18_1.on_close_MouseButtonClick = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = require
  L2_2 = "window.season_battle.season_battle_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
  L3_2 = L18_1.baseclass
  L3_2 = L3_2.on_close
  L4_2 = A0_2
  L3_2(L4_2)
end

L18_1.on_close = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L3_2 = L1_2
  L2_2 = L1_2.get_battle_pass_donate_def
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.by_level
    if L3_2 then
      L3_2 = L2_2.by_level
      L4_2 = A0_2._pass_level
      L3_2 = L3_2[L4_2]
      if L3_2 then
        L4_2 = L3_2.donate_id
        if L4_2 then
          L4_2 = L3_2.donate
          return L4_2
        end
      end
    end
  end
  L3_2 = nil
  return L3_2
end

L18_1.get_pass_config = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.need_start_season
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L2_1.start_season
    L4_2 = {}
    L3_2 = L3_2(L4_2)
    L4_2 = L4_1.instance
    L6_2 = L4_2
    L5_2 = L4_2.execute
    L7_2 = L3_2
    L5_2(L6_2, L7_2)
    L5_2 = true
    return L5_2
  end
  L3_2 = false
  return L3_2
end

L18_1.battle_season_need_start = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
end

L18_1.drop_rewards = L19_1
return L18_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.season_battle.reward_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.iap"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "choose_cyber_pass_modal"
L11_1 = {}
L11_1.rune_rnd = 1
L11_1.concrete_item = 1
L11_1.skin_coins = 2
L11_1.skin_coins_rnd3 = 2
L11_1.cyber_item = 3
L11_1.paragon_mana = 4
L11_1.legend_soul_stone_rnd = 5
L11_1.pets_chest = 6
L11_1.pet_coins = 7
L11_1.rune_rnd_high = 7.5
L11_1.item = 8
L11_1.relic = 9
L11_1.skin = 10
L12_1 = {}
L12_1.skin = 1
L12_1.relic = 1
L12_1.pet_coins = 1
L12_1.pets_chest = 1
L12_1.paragon_mana = 1
L12_1.legend_soul_stone_rnd = 1
L12_1.item = 1
L12_1.rune_rnd_high = 1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.reward_tag
  if L2_2 then
    L2_2 = A0_2.drop_type
    L3_2 = L3_1.drop_type
    L3_2 = L3_2.unknown
    if L2_2 == L3_2 then
      A1_2 = A0_2.reward_tag
  end
  else
    L2_2 = A0_2.reward_tag
    if L2_2 then
      L2_2 = A0_2.reward_type
      L3_2 = L3_1.extra_reward_type
      L3_2 = L3_2.none
      if L2_2 == L3_2 then
        A1_2 = A0_2.reward_tag
    end
    else
      L2_2 = A0_2.reward_type
      L3_2 = L3_1.extra_reward_type
      L3_2 = L3_2.rune_rnd
      if L2_2 ~= L3_2 then
        L2_2 = A0_2.drop_type
        L3_2 = L3_1.drop_type
        L3_2 = L3_2.rune_rnd
        if L2_2 ~= L3_2 then
          goto lbl_42
        end
      end
      L2_2 = A0_2.reward_tag
      if L2_2 then
        L2_2 = tonumber
        L3_2 = A0_2.reward_tag
        L2_2 = L2_2(L3_2)
        if 5 <= L2_2 then
          L2_2 = A1_2
          L3_2 = "_high"
          A1_2 = L2_2 .. L3_2
        end
      end
    end
  end
  ::lbl_42::
  return A1_2
end

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/choose_pass/choose_pass_window_cyber.layout"
end

L10_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1
  L3_2 = L2_2
  L2_2 = L2_2.get_cyber_season
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L4_1.collection_seasons
    L3_2 = L3_2.by_id
    L3_2 = L3_2[L2_2]
    A0_2.season = L3_2
  end
  L3_2 = L10_1.baseclass
  L3_2 = L3_2.on_show
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = L7_1
  L4_2 = A0_2.root
  L5_2 = "cyber"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.reward_popup = L3_2
end

L10_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.season
  L1_2 = L1_2.card_reskin
  if L1_2 then
    L2_2 = "_"
    L3_2 = L1_2
    L1_2 = L2_2 .. L3_2
  else
    L1_2 = ""
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "reward_subheader"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "cyber.rewards_window_text"
  L5_2 = L1_2
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.buyed_pass_id
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "common_pass_shadow"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "advance_pass_shadow"
  L4_2 = L4_2(L5_2, L6_2)
  if L2_2 then
    L6_2 = A0_2
    L5_2 = A0_2.advance_pass_donate_id
    L5_2 = L5_2(L6_2)
    if L2_2 == L5_2 then
      L3_2.visible = true
      L4_2.visible = false
    else
      L3_2.visible = false
      L4_2.visible = false
    end
  else
    L3_2.visible = false
    L4_2.visible = false
  end
  L6_2 = A0_2
  L5_2 = A0_2.fill_pass_rewards
  L5_2(L6_2)
end

L10_1.fill_data = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.cyber
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.end_at
    if not L3_2 then
      L3_2 = 0
    end
    A0_2._action_end_time = L3_2
  end
end

L10_1.set_action_time = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = L4_1.cyber_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L10_1.pass_donate_id = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = L4_1.cyber_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L10_1.advance_pass_donate_id = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = {}
  L2_2.rewards = L3_2
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.cyber
  L5_2 = L3_2
  L4_2 = L3_2.get_pass_rewards
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L4_2.rewards
    if L5_2 then
      L5_2 = ipairs
      L6_2 = L4_2.rewards
      if not L6_2 then
        L6_2 = {}
      end
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L2_2.rewards
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  return L2_2
end

L10_1.pass_rewards = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.season
  if L1_2 then
    L1_2 = A0_2.season
    L1_2 = L1_2.pass_reskin
    if not L1_2 then
      L1_2 = ""
    end
    L2_2 = L6_1.get_cyber_reskin_image
    L3_2 = "icon_cyber_pass"
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = true
    return L2_2, L3_2
  end
end

L10_1.pass_icon = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.cyber
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.cyber
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.get_pass
    L6_2 = L1_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L6_2 = A0_2
      L5_2 = A0_2.advance_pass_donate_id
      L5_2 = L5_2(L6_2)
      if L4_2 == L5_2 then
        L5_2 = false
        return L5_2
      end
    end
    L5_2 = true
    return L5_2
  end
  L4_2 = false
  return L4_2
end

L10_1.is_buy_available = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.cyber
  L3_2 = L2_2
  L2_2 = L2_2.get_pass
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L10_1.buyed_pass_id = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_rewards"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.cyber
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.current_season
    if L4_2 then
      L4_2 = L3_2.current_season
      L6_2 = L1_2
      L5_2 = L1_2.destroyAllChilds
      L5_2(L6_2)
      L5_2 = {}
      L6_2 = {}
      L7_2 = L4_2.chest
      if L7_2 then
        L7_2 = ipairs
        L8_2 = L4_2.chest
        L8_2 = L8_2.list
        L8_2 = L8_2.by_id_sorted
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = L11_2.is_donate
          if L12_2 then
            L12_2 = L3_1.drop_type
            L12_2 = L12_2._tostring
            L13_2 = L11_2.drop_type
            L12_2 = L12_2[L13_2]
            L13_2 = L13_1
            L14_2 = L11_2
            L15_2 = L12_2
            L13_2 = L13_2(L14_2, L15_2)
            L14_2 = L11_1[L13_2]
            if not L14_2 then
              L14_2 = 0
            end
            L15_2 = {}
            L15_2.type = L12_2
            L16_2 = L11_2.drop_type
            L15_2.drop_type = L16_2
            L16_2 = L11_2.reward_id
            L15_2.id = L16_2
            L15_2.priority = L14_2
            L16_2 = L11_2.reward_amount
            L15_2.amount = L16_2
            L16_2 = L11_2.reward_variants
            L15_2.variants = L16_2
            L16_2 = L11_2.reward_tag
            L15_2.tag = L16_2
            L16_2 = L12_1[L13_2]
            if L16_2 then
              L16_2 = table
              L16_2 = L16_2.insert
              L17_2 = L5_2
              L18_2 = L15_2
              L16_2(L17_2, L18_2)
            else
              L16_2 = table
              L16_2 = L16_2.insert
              L17_2 = L6_2
              L18_2 = L15_2
              L16_2(L17_2, L18_2)
            end
          end
        end
      end
      L7_2 = L4_2.road
      if L7_2 then
        L7_2 = ipairs
        L8_2 = L4_2.road
        L8_2 = L8_2.list
        L8_2 = L8_2.by_id_sorted
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = L11_2.is_donate
          if L12_2 then
            L12_2 = L3_1.extra_reward_type
            L12_2 = L12_2._tostring
            L13_2 = L11_2.reward_type
            L12_2 = L12_2[L13_2]
            L13_2 = L13_1
            L14_2 = L11_2
            L15_2 = L12_2
            L13_2 = L13_2(L14_2, L15_2)
            L14_2 = L11_1[L13_2]
            if not L14_2 then
              L14_2 = 0
            end
            L15_2 = {}
            L15_2.type = L12_2
            L16_2 = L11_2.reward_type
            L15_2.reward_type = L16_2
            L16_2 = L11_2.reward_id
            L15_2.id = L16_2
            L16_2 = L11_2.reward_amount
            L15_2.amount = L16_2
            L16_2 = L11_2.reward_tag
            L15_2.tag = L16_2
            L15_2.priority = L14_2
            L16_2 = L11_2.reward_variants
            L15_2.variants = L16_2
            L16_2 = L12_1[L13_2]
            if L16_2 then
              L16_2 = table
              L16_2 = L16_2.insert
              L17_2 = L5_2
              L18_2 = L15_2
              L16_2(L17_2, L18_2)
            else
              L16_2 = table
              L16_2 = L16_2.insert
              L17_2 = L6_2
              L18_2 = L15_2
              L16_2(L17_2, L18_2)
            end
          end
        end
      end
      L7_2 = table
      L7_2 = L7_2.sort
      L8_2 = L5_2
      L9_2 = A0_2.sort_items
      L7_2(L8_2, L9_2)
      L7_2 = 0
      L8_2 = 3
      L9_2 = 0
      L10_2 = 2
      L11_2 = ipairs
      L12_2 = L5_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = L5_1.fill_collection_reward
        L17_2 = L1_2
        L18_2 = L15_2
        L19_2 = {}
        L20_2 = L4_2.reskin
        L19_2.reskin = L20_2
        L20_2 = L4_2.card_reskin
        L19_2.card_reskin = L20_2
        L19_2.is_small = true
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L17_2 = {}
          L18_2 = L7_2
          L19_2 = L8_2
          L17_2[1] = L18_2
          L17_2[2] = L19_2
          L16_2.position = L17_2
          L17_2 = L6_1.setup_button_click
          L19_2 = L16_2
          L18_2 = L16_2.findWidget
          L20_2 = "reward"
          L18_2 = L18_2(L19_2, L20_2)
          
          function L19_2()
            local L0_3, L1_3, L2_3, L3_3, L4_3
            L0_3 = A0_2
            L1_3 = L0_3
            L0_3 = L0_3.on_reward_click
            L2_3 = L16_2
            L3_3 = L2_3
            L2_3 = L2_3.findWidget
            L4_3 = "reward"
            L2_3 = L2_3(L3_3, L4_3)
            L3_3 = L15_2
            L4_3 = L4_2.card_reskin
            L0_3(L1_3, L2_3, L3_3, L4_3)
          end
          
          L17_2(L18_2, L19_2)
        end
        L7_2 = L7_2 + 119
        L9_2 = L9_2 + 1
        if L9_2 == L10_2 then
          L7_2 = 0
          L8_2 = L8_2 + 37
          L9_2 = 0
        end
      end
      L11_2 = #L6_2
      if 0 < L11_2 then
        L11_2 = A0_2.root
        L12_2 = L11_2
        L11_2 = L11_2.findWidget
        L13_2 = "reward_other"
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = A0_2.root
        L13_2 = L12_2
        L12_2 = L12_2.findWidget
        L14_2 = "pass_rewards_container"
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.visible = true
        L12_2.visible = true
        L13_2 = table
        L13_2 = L13_2.sort
        L14_2 = L6_2
        L15_2 = A0_2.sort_items
        L13_2(L14_2, L15_2)
        L13_2 = 40
        L14_2 = L12_2.width
        L15_2 = #L6_2
        L15_2 = L15_2 * L13_2
        L14_2 = L14_2 - L15_2
        L14_2 = L14_2 / 2
        L15_2 = ipairs
        L16_2 = L6_2
        L15_2, L16_2, L17_2 = L15_2(L16_2)
        for L18_2, L19_2 in L15_2, L16_2, L17_2 do
          L20_2 = L5_1.fill_collection_reward
          L21_2 = L12_2
          L22_2 = L19_2
          L23_2 = {}
          L24_2 = L4_2.reskin
          L23_2.reskin = L24_2
          L24_2 = L4_2.reskin
          L23_2.card_reskin = L24_2
          L23_2.is_small = true
          L23_2.no_text = true
          L20_2 = L20_2(L21_2, L22_2, L23_2)
          if L20_2 then
            L21_2 = {}
            L22_2 = L14_2
            L23_2 = 0
            L21_2[1] = L22_2
            L21_2[2] = L23_2
            L20_2.position = L21_2
            L21_2 = L6_1.setup_button_click
            L23_2 = L20_2
            L22_2 = L20_2.findWidget
            L24_2 = "reward"
            L22_2 = L22_2(L23_2, L24_2)
            
            function L23_2()
              local L0_3, L1_3, L2_3, L3_3, L4_3
              L0_3 = A0_2
              L1_3 = L0_3
              L0_3 = L0_3.on_reward_click
              L2_3 = L20_2
              L3_3 = L2_3
              L2_3 = L2_3.findWidget
              L4_3 = "reward"
              L2_3 = L2_3(L3_3, L4_3)
              L3_3 = L19_2
              L4_3 = L4_2.reskin
              L0_3(L1_3, L2_3, L3_3, L4_3)
            end
            
            L21_2(L22_2, L23_2)
          end
          L14_2 = L14_2 + L13_2
        end
      end
    end
  end
end

L10_1.fill_pass_rewards = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = L5_1.get_collection_reward_info
  L5_2 = A2_2
  L6_2 = nil
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = L4_2.title
    if L5_2 then
      if A3_2 then
        L5_2 = "_"
        L6_2 = A3_2
        L5_2 = L5_2 .. L6_2
        if L5_2 then
          goto lbl_19
        end
      end
      L5_2 = ""
      ::lbl_19::
      L6_2 = A0_2.reward_popup
      L7_2 = L6_2
      L6_2 = L6_2.update_info
      L8_2 = L4_2
      L9_2 = {}
      L10_2 = TRSTR
      L11_2 = "hero_skin.cyber_reward_header"
      L12_2 = L5_2
      L11_2 = L11_2 .. L12_2
      L10_2 = L10_2[L11_2]
      L9_2.header = L10_2
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = A0_2.reward_popup
      L6_2 = L6_2.root
      L7_2 = L6_2
      L6_2 = L6_2.show_on_widget
      L8_2 = A1_2
      L6_2(L7_2, L8_2)
    end
  end
end

L10_1.on_reward_click = L14_1

function L14_1(A0_2, A1_2)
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

L10_1.sort_items = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L5_2 = A0_2
  L4_2 = A0_2.pass_icon
  L4_2, L5_2 = L4_2(L5_2)
  if L4_2 then
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "delayed_pass_icon"
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "pass_icon"
    L7_2 = L7_2(L8_2, L9_2)
    if L5_2 and L6_2 then
      L6_2.image = L4_2
    else
      L7_2.image = L4_2
    end
  end
  L6_2 = ""
  L7_2 = {}
  L9_2 = A0_2
  L8_2 = A0_2.get_pass_rewards
  L10_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.type
    L15_2 = L3_1.extra_reward_type
    L15_2 = L15_2.gems
    if L14_2 == L15_2 then
      L14_2 = L13_2.amount
      if 0 < L14_2 then
        L14_2 = L2_1.instance
        L14_2 = L14_2.model
        L14_2 = L14_2.cyber
        L15_2 = L14_2
        L14_2 = L14_2.get_vip_bonus_gems
        L16_2 = L13_2.amount
        L14_2 = L14_2(L15_2, L16_2)
        L15_2 = TRSTR
        L15_2 = L15_2.icon_gems
        L16_2 = "x"
        L17_2 = L8_1.int_to_string
        L18_2 = L14_2
        L17_2 = L17_2(L18_2)
        L6_2 = L15_2 .. L16_2 .. L17_2
    end
    else
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L7_2
      L16_2 = {}
      L17_2 = L13_2.type
      L16_2.reward_type = L17_2
      L17_2 = L3_1.extra_reward_type
      L17_2 = L17_2._tostring
      L18_2 = L13_2.type
      L17_2 = L17_2[L18_2]
      L16_2.type = L17_2
      L17_2 = L13_2.amount
      L16_2.amount = L17_2
      L17_2 = L13_2.id
      L16_2.id = L17_2
      L14_2(L15_2, L16_2)
    end
  end
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "rewards_container"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = #L7_2
  L11_2 = 38
  L12_2 = 3
  L13_2 = math
  L13_2 = L13_2.floor
  L14_2 = L9_2.width
  L15_2 = L11_2 * L10_2
  L14_2 = L14_2 - L15_2
  L15_2 = L10_2 - 1
  L15_2 = L12_2 * L15_2
  L14_2 = L14_2 - L15_2
  L14_2 = L14_2 / 2
  L13_2 = L13_2(L14_2)
  L14_2 = ""
  L15_2 = ""
  L16_2 = A0_2.season
  if L16_2 then
    L16_2 = A0_2.season
    L16_2 = L16_2.card_reskin
    L14_2 = L16_2 or L14_2
    if not L16_2 then
      L14_2 = ""
    end
    L16_2 = A0_2.season
    L16_2 = L16_2.pass_reskin
    if L16_2 then
      L16_2 = "_"
      L17_2 = A0_2.season
      L17_2 = L17_2.pass_reskin
      L16_2 = L16_2 .. L17_2
      if L16_2 then
        goto lbl_104
        L15_2 = L16_2 or L15_2
      end
    end
    L15_2 = ""
  end
  ::lbl_104::
  L16_2 = ipairs
  L17_2 = L7_2
  L16_2, L17_2, L18_2 = L16_2(L17_2)
  for L19_2, L20_2 in L16_2, L17_2, L18_2 do
    L21_2 = nil
    L22_2 = L20_2.reward_type
    L23_2 = L3_1.extra_reward_type
    L23_2 = L23_2.cyber_item
    if L22_2 == L23_2 then
      L22_2 = MyGUI
      L22_2 = L22_2.LayoutManager
      L22_2 = L22_2.getInstancePtr
      L22_2 = L22_2()
      L23_2 = L22_2
      L22_2 = L22_2.loadLayout
      L24_2 = "ui/cyber/cyber_item_medium.layout"
      L25_2 = ""
      L26_2 = L9_2
      L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
      L21_2 = L22_2[1]
      L22_2 = L5_1.fill_random_cyber_chip
      L23_2 = L21_2
      L24_2 = L20_2
      L25_2 = {}
      L25_2.reskin = L14_2
      L25_2.size = 38
      L22_2(L23_2, L24_2, L25_2)
      L22_2 = L6_1.setup_button_click
      L23_2 = L21_2
      
      function L24_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_reward_click
        L2_3 = L21_2
        L3_3 = L20_2
        L4_3 = A0_2.season
        L4_3 = L4_3.reskin
        L0_3(L1_3, L2_3, L3_3, L4_3)
      end
      
      L22_2(L23_2, L24_2)
    else
      L22_2 = L5_1.fill_collection_reward
      L23_2 = L9_2
      L24_2 = L20_2
      L25_2 = {}
      L25_2.reskin = L14_2
      L25_2.is_small = true
      L25_2.no_text = true
      L22_2 = L22_2(L23_2, L24_2, L25_2)
      L21_2 = L22_2
      L23_2 = L21_2
      L22_2 = L21_2.setUserString
      L24_2 = "drop_enabled"
      L25_2 = "true"
      L22_2(L23_2, L24_2, L25_2)
      L23_2 = L21_2
      L22_2 = L21_2.findWidget
      L24_2 = "reward"
      L22_2 = L22_2(L23_2, L24_2)
      if L22_2 then
        L24_2 = L22_2
        L23_2 = L22_2.setUserString
        L25_2 = "drop_to"
        L26_2 = "items"
        L23_2(L24_2, L25_2, L26_2)
        L24_2 = L22_2
        L23_2 = L22_2.setUserString
        L25_2 = "dnt_destroy"
        L26_2 = "true"
        L23_2(L24_2, L25_2, L26_2)
        L23_2 = L6_1.setup_button_click
        L24_2 = L22_2
        
        function L25_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.on_reward_click
          L2_3 = L22_2
          L3_3 = L20_2
          L4_3 = A0_2.season
          L4_3 = L4_3.reskin
          L0_3(L1_3, L2_3, L3_3, L4_3)
        end
        
        L23_2(L24_2, L25_2)
      end
    end
    L22_2 = {}
    L23_2 = L13_2
    L24_2 = L21_2.top
    L22_2[1] = L23_2
    L22_2[2] = L24_2
    L21_2.position = L22_2
    L22_2 = L13_2 + L11_2
    L13_2 = L22_2 + L12_2
  end
  L17_2 = A1_2
  L16_2 = A1_2.findWidget
  L18_2 = "rewards_text"
  L16_2 = L16_2(L17_2, L18_2)
  L16_2.caption = L6_2
  L18_2 = A1_2
  L17_2 = A1_2.findWidget
  L19_2 = "title"
  L17_2 = L17_2(L18_2, L19_2)
  L19_2 = A0_2
  L18_2 = A0_2.advance_pass_donate_id
  L18_2 = L18_2(L19_2)
  L18_2 = A2_2 == L18_2
  if L18_2 then
    L19_2 = TRSTR
    L20_2 = "cyber.pass_name_advanced"
    L21_2 = L15_2
    L20_2 = L20_2 .. L21_2
    L19_2 = L19_2[L20_2]
    if L19_2 then
      goto lbl_205
    end
  end
  L19_2 = TRSTR
  L20_2 = "cyber.pass_name"
  L21_2 = L15_2
  L20_2 = L20_2 .. L21_2
  L19_2 = L19_2[L20_2]
  ::lbl_205::
  L17_2.caption = L19_2
  L20_2 = A0_2
  L19_2 = A0_2.setup_buy_button
  L21_2 = A1_2
  L22_2 = A2_2
  L19_2(L20_2, L21_2, L22_2)
end

L10_1.fill_pass = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = L4_1.donate
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L5_2 = A0_2
  L4_2 = A0_2.buyed_pass_id
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "activate"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "activate_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = not L4_2
  L5_2.enabled = L7_2
  L5_2.visible = true
  if not L4_2 then
    L5_2.enabled = true
  elseif L4_2 and L4_2 == A2_2 then
    L5_2.visible = false
    L6_2.visible = true
  else
    L8_2 = A0_2
    L7_2 = A0_2.advance_pass_donate_id
    L7_2 = L7_2(L8_2)
    if L4_2 == L7_2 then
      L5_2.enabled = false
      L7_2 = L2_1.instance
      L8_2 = L7_2
      L7_2 = L7_2.server_time
      L7_2 = L7_2(L8_2)
      L8_2 = L2_1.instance
      L8_2 = L8_2.model
      L8_2 = L8_2.cyber
      L10_2 = L8_2
      L9_2 = L8_2.have_common_pass
      L11_2 = L7_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L5_2.visible = false
        L6_2.visible = true
        L9_2 = TRSTR
        L9_2 = L9_2["hammer.pass.bough"]
        L6_2.caption = L9_2
      else
        L5_2.visible = true
      end
    else
      L5_2.enabled = true
    end
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "vip_text"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_2.visible
  L7_2.visible = L8_2
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "vip_text"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["vip_shop.base_gems_format"]
  L12_2 = L8_1.int_to_string
  L13_2 = L3_2.vip_points
  L12_2 = L12_2(L13_2)
  L10_2.points = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L8_2 = L9_1
  L9_2 = L8_2
  L8_2 = L8_2.get_localized_price
  L10_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  L5_2.caption = L8_2
  L8_2 = L6_1.setup_button_click
  L9_2 = L5_2
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.buy_pass
    L2_3 = A1_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L8_2(L9_2, L10_2)
end

L10_1.setup_buy_button = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rewards_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = "gems"
  L7_2[1] = L8_2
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
        L15_2 = L6_1.absolute_center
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
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "rewards_container"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.getChildCount
  L9_2 = L9_2(L10_2)
  L10_2 = {}
  L11_2 = 1
  L12_2 = L9_2
  L13_2 = 1
  for L14_2 = L11_2, L12_2, L13_2 do
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L10_2
    L18_2 = L8_2
    L17_2 = L8_2.getChildAt
    L19_2 = L14_2 - 1
    L17_2, L18_2, L19_2 = L17_2(L18_2, L19_2)
    L15_2(L16_2, L17_2, L18_2, L19_2)
  end
  L11_2 = ipairs
  L12_2 = L10_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    if L15_2 then
      L17_2 = L15_2
      L16_2 = L15_2.isUserString
      L18_2 = "drop_enabled"
      L16_2 = L16_2(L17_2, L18_2)
      if L16_2 then
        L17_2 = L15_2
        L16_2 = L15_2.findWidget
        L18_2 = "reward"
        L16_2 = L16_2(L17_2, L18_2)
        if L16_2 then
          L18_2 = L16_2
          L17_2 = L16_2.isUserString
          L19_2 = "drop_to"
          L17_2 = L17_2(L18_2, L19_2)
          if L17_2 then
            L17_2 = L6_1.drop_rewards_widget
            L18_2 = L16_2
            L19_2 = A2_2
            L17_2(L18_2, L19_2)
          end
        end
      end
    end
  end
  if A5_2 then
    L11_2 = A5_2.chips
    if L11_2 then
      L11_2 = require
      L12_2 = "window.cyber.chip_opening_modal"
      L11_2 = L11_2(L12_2)
      L12_2 = L11_2
      L13_2 = A5_2.chips
      L14_2 = A2_2
      L12_2 = L12_2(L13_2, L14_2)
      L14_2 = L12_2
      L13_2 = L12_2.show
      L13_2(L14_2)
      L14_2 = L12_2
      L13_2 = L12_2.wait_close
      L13_2(L14_2)
    end
  end
  L12_2 = A2_2
  L11_2 = A2_2.free
  L11_2(L12_2)
end

L10_1.drop_rewards = L14_1
return L10_1

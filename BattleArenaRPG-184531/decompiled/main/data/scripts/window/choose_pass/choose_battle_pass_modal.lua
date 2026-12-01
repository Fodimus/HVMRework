local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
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
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.animation"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.unit_utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.item_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.relic_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.season_battle.reward_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.rune_cell"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L1_1
L13_1 = L13_1(L14_1)
L13_1.name = "choose_battle_pass_modal"

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2._pass_level = A1_2
  A0_2._legend_stone = nil
  A0_2._unic_stone = nil
  A0_2._pet_stone = nil
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_rewards_data
  L1_2(L2_2)
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L11_1
  L2_2 = A0_2.root
  L1_2 = L1_2(L2_2)
  A0_2.reward_popup = L1_2
end

L13_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1
  L2_2 = L1_2
  L1_2 = L1_2.get_hero_with_stone
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L7_1.is_legend
    L3_2 = L1_2.id
    L2_2 = L2_2(L3_2)
  end
  return L2_2
end

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.reward_type
  L2_2 = L3_1.reward_type
  L2_2 = L2_2.item
  if L1_2 == L2_2 then
    L1_2 = L4_1.items
    L1_2 = L1_2.by_id
    L2_2 = A0_2.reward_id
    L1_2 = L1_2[L2_2]
    if L1_2 then
      L2_2 = L1_2.category
      L3_2 = L3_1.item_category_types
      L3_2 = L3_2.soul_stone
      if L2_2 == L3_2 then
        L2_2 = L14_1
        L3_2 = A0_2.reward_id
        return L2_2(L3_2)
      end
    end
  end
  L1_2 = false
  return L1_2
end

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.reward_type
  L2_2 = L3_1.reward_type
  L2_2 = L2_2.item
  if L1_2 == L2_2 then
    L1_2 = L4_1.items
    L1_2 = L1_2.by_id
    L2_2 = A0_2.reward_id
    L1_2 = L1_2[L2_2]
    if L1_2 then
      L2_2 = L1_2.category
      L3_2 = L3_1.item_category_types
      L3_2 = L3_2.soul_stone
      if L2_2 == L3_2 then
        L2_2 = L4_1
        L3_2 = L2_2
        L2_2 = L2_2.get_hero_with_stone
        L4_2 = A0_2.reward_id
        L2_2 = L2_2(L3_2, L4_2)
        L3_2 = L2_2 or L3_2
        if L2_2 then
          L3_2 = L7_1.is_unic
          L4_2 = L2_2.id
          L3_2 = L3_2(L4_2)
        end
        return L3_2
      end
    end
  end
  L1_2 = false
  return L1_2
end

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.reward_type
  L2_2 = L3_1.reward_type
  L2_2 = L2_2.item
  if L1_2 == L2_2 then
    L1_2 = L4_1.items
    L1_2 = L1_2.by_id
    L2_2 = A0_2.reward_id
    L1_2 = L1_2[L2_2]
    if L1_2 then
      L2_2 = L1_2.category
      L3_2 = L3_1.item_category_types
      L3_2 = L3_2.pet_soul_stone
      if L2_2 == L3_2 then
        L2_2 = true
        return L2_2
      end
    end
  end
  L1_2 = false
  return L1_2
end

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  A0_2._pass_rewards = L1_2
  L1_2 = {}
  L2_2 = L3_1.extra_reward_type
  L2_2 = L2_2.avatar
  L3_2 = L3_1.extra_reward_type
  L3_2 = L3_2.relic
  L4_2 = L3_1.extra_reward_type
  L4_2 = L4_2.skin
  L5_2 = L3_1.reward_type
  L5_2 = L5_2.relic_socket_coins
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  A0_2._legend_amount = 0
  A0_2._unic_amount = 0
  A0_2._pet_amount = 0
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.get_season_def
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L2_2.rewards
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.level_name
    L9_2 = A0_2._pass_level
    if L8_2 == L9_2 then
      L8_2 = L0_1.is_element_in_table
      L9_2 = L1_2
      L10_2 = L7_2.reward_type
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = A0_2._pass_rewards
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
      else
        L8_2 = L7_2.reward_type
        L9_2 = L3_1.extra_reward_type
        L9_2 = L9_2.rune_rnd
        if L8_2 == L9_2 then
          L8_2 = L7_2.reward_tag
          if L8_2 then
            L8_2 = tonumber
            L9_2 = L7_2.reward_tag
            L8_2 = L8_2(L9_2)
            if 5 <= L8_2 then
              L8_2 = table
              L8_2 = L8_2.insert
              L9_2 = A0_2._pass_rewards
              L10_2 = L7_2
              L8_2(L9_2, L10_2)
            end
          end
        end
      end
      L8_2 = L16_1
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = L7_2.reward_id
        A0_2._unic_stone = L8_2
        L8_2 = A0_2._unic_amount
        L9_2 = L7_2.reward_amount
        L8_2 = L8_2 + L9_2
        A0_2._unic_amount = L8_2
      else
        L8_2 = L15_1
        L9_2 = L7_2
        L8_2 = L8_2(L9_2)
        if L8_2 then
          L8_2 = L7_2.reward_id
          A0_2._legend_stone = L8_2
          L8_2 = A0_2._legend_amount
          L9_2 = L7_2.reward_amount
          L8_2 = L8_2 + L9_2
          A0_2._legend_amount = L8_2
        else
          L8_2 = L17_1
          L9_2 = L7_2
          L8_2 = L8_2(L9_2)
          if L8_2 then
            L8_2 = L7_2.reward_id
            A0_2._pet_stone = L8_2
            L8_2 = A0_2._pet_amount
            L9_2 = L7_2.reward_amount
            L8_2 = L8_2 + L9_2
            A0_2._pet_amount = L8_2
          end
        end
      end
    end
  end
end

L13_1.fill_rewards_data = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.get_season_info
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    A0_2._action_end_time = 0
  else
    L3_2 = L2_2.end_at
    if not L3_2 then
      L3_2 = 0
    end
    A0_2._action_end_time = L3_2
  end
end

L13_1.set_action_time = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.get_battle_pass_donate_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.by_level
  L3_2 = A0_2._pass_level
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.donate_id
  return L2_2
end

L13_1.pass_donate_id = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.get_battle_pass_donate_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.by_level
  L3_2 = A0_2._pass_level
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.advanced_donate_id
  return L2_2
end

L13_1.advance_pass_donate_id = L18_1

function L18_1(A0_2, A1_2)
  local L2_2
  L2_2 = L4_1.battle_pass_rewards
  L2_2 = L2_2.by_donate_id
  L2_2 = L2_2[A1_2]
  return L2_2
end

L13_1.pass_rewards = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = images
  L1_2 = L1_2.icons
  L1_2 = L1_2.season_battle
  L2_2 = A0_2._pass_level
  L3_2 = "_pass"
  L2_2 = L2_2 .. L3_2
  L1_2 = L1_2[L2_2]
  L2_2 = nil
  return L1_2, L2_2
end

L13_1.pass_icon = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = images
  L2_2 = L2_2.icons
  L2_2 = L2_2.season_battle
  L3_2 = A1_2
  L4_2 = "_pass"
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = 0.6
    L4_2 = L2_2.Width
    L5_2 = A0_2.width
    L6_2 = L5_2 / L4_2
    if L3_2 < L6_2 then
      L7_2 = L6_2 - L3_2
      L7_2 = L5_2 * L7_2
      L5_2 = L5_2 - L7_2
      L8_2 = {}
      L9_2 = L5_2
      L10_2 = A0_2.height
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      A0_2.size = L8_2
      L8_2 = {}
      L9_2 = A0_2.left
      L10_2 = L7_2 * 0.5
      L9_2 = L9_2 + L10_2
      L10_2 = A0_2.top
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      A0_2.position = L8_2
    elseif L3_2 > L6_2 then
      L7_2 = L3_2 - L6_2
      L7_2 = L5_2 * L7_2
      L5_2 = L5_2 + L7_2
      L8_2 = {}
      L9_2 = L5_2
      L10_2 = A0_2.height
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      A0_2.size = L8_2
      L8_2 = {}
      L9_2 = A0_2.left
      L10_2 = L7_2 * 0.5
      L9_2 = L9_2 - L10_2
      L10_2 = A0_2.top
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      A0_2.position = L8_2
    end
  end
end

L13_1.resize_pass_icon = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "pass_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L13_1.resize_pass_icon
  L6_2 = L4_2
  L7_2 = A0_2._pass_level
  L5_2(L6_2, L7_2)
  L5_2 = L13_1.baseclass
  L5_2 = L5_2.fill_pass
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = TRSTR
  L6_2 = "season_battle."
  L7_2 = A0_2._pass_level
  L6_2 = L6_2 .. L7_2
  L5_2 = L5_2[L6_2]
  L7_2 = A0_2
  L6_2 = A0_2.advance_pass_donate_id
  L6_2 = L6_2(L7_2)
  if A2_2 == L6_2 then
    L6_2 = TRSTR
    L7_2 = "season_battle.advance_"
    L8_2 = A0_2._pass_level
    L7_2 = L7_2 .. L8_2
    L5_2 = L6_2[L7_2]
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "title"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.caption = L5_2
end

L13_1.fill_pass = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.extra_reward_type
  L2_2 = L2_2.season_battle_progress
  if A1_2 == L2_2 then
    L2_2 = TRSTR
    L2_2 = L2_2.icon_season_progress
    return L2_2
  end
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.get_reward_icon
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L13_1.get_reward_icon = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.get_next_pass_level
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._pass_level
  if not L2_2 or not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2._pass_level
  if L1_2 ~= L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L2_1.instance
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

L13_1.is_buy_available = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "common_pass"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "advance_pass"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "vs_text"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "header"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["season_battle.pass.header"]
  L4_2.caption = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "reward_header"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = true
  L7_2 = L5_2
  L6_2 = L5_2.setProperty
  L8_2 = "TextColour"
  L9_2 = "#ffea70"
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = TRSTR
  L6_2 = L6_2["season_battle.pass.reward_header"]
  L5_2.caption = L6_2
  L6_2 = {}
  L7_2 = 220
  L8_2 = L1_2.position
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L1_2.position = L6_2
  L6_2 = {}
  L7_2 = 350
  L8_2 = L2_2.position
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L2_2.position = L6_2
  L6_2 = {}
  L7_2 = 317
  L8_2 = 152
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L3_2.position = L6_2
  L6_2 = {}
  L7_2 = 255
  L8_2 = L4_2.size
  L8_2 = L8_2.height
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2.size = L6_2
  L6_2 = {}
  L7_2 = 220
  L8_2 = 20
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2.position = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.fill_hero
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.fill_pass_rewards
  L6_2(L7_2)
end

L13_1.fill_data = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2._legend_stone
  if not L1_2 then
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_container"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["fortune.popup.legend_soul_stone"]
  L1_2.caption = L2_2
  L1_2 = L4_1
  L2_2 = L1_2
  L1_2 = L1_2.get_hero_with_stone
  L3_2 = A0_2._legend_stone
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "skin_type"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L5_1.get_hero_name
  L4_2 = L1_2.id
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "hero_scene"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.skelet
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "tap_hero"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.eventMouseButtonClick
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_hero_click
    L2_3 = L1_2
    L0_3(L1_3, L2_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = L8_1.create_delayed_container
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
  L6_2 = L5_1.get_skelet_fly_tr
  L7_2 = L3_2
  L6_2 = L6_2(L7_2)
  L7_2 = L2_2.height
  L7_2 = L6_2 * L7_2
  L8_2 = Sandbox
  L8_2 = L8_2.Vector2f
  L9_2 = L2_2.width
  L9_2 = L9_2 * 0.5
  L10_2 = L2_2.height
  L10_2 = L10_2 * 0.75
  L10_2 = L10_2 + L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L5_2.Translate = L8_2
  L8_2 = L6_1.load_skeleton_animation
  L9_2 = {}
  L9_2.skelet = L3_2
  L10_2 = L4_1
  L11_2 = L10_2
  L10_2 = L10_2.get_animations_info
  L12_2 = L3_2
  L10_2 = L10_2(L11_2, L12_2)
  L10_2 = L10_2.scale
  L10_2 = L10_2 * 1.3
  L9_2.scale = L10_2
  L9_2.shared = true
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2.thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  L11_2 = L8_2.controller
  L9_2(L10_2, L11_2)
  L9_2 = L8_2.controller
  L10_2 = L9_2
  L9_2 = L9_2.StartAnimation
  L11_2 = "Idle"
  L12_2 = 0
  L9_2(L10_2, L11_2, L12_2)
  A0_2.animation = L8_2
  L2_2.object = L4_2
  L10_2 = L4_2
  L9_2 = L4_2.AddObject
  L11_2 = L8_2.container
  L9_2(L10_2, L11_2)
end

L13_1.fill_hero = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.animation
  if L1_2 then
    L1_2 = A0_2.animation
    L2_2 = L4_1
    L3_2 = L2_2
    L2_2 = L2_2.get_hero_with_stone
    L4_2 = A0_2._legend_stone
    L2_2 = L2_2(L3_2, L4_2)
    if L1_2 and L2_2 then
      L3_2 = L2_2.tap_preview_anim
      if L3_2 == "" then
        L3_2 = "Cheer"
        if L3_2 then
          goto lbl_20
        end
      end
      L3_2 = L2_2.tap_preview_anim
      ::lbl_20::
      L4_2 = L1_2.controller
      L5_2 = L4_2
      L4_2 = L4_2.StartAnimation
      L6_2 = L3_2
      L7_2 = 1
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = L1_2.controller
      L5_2 = L4_2
      L4_2 = L4_2.AddAnimation
      L6_2 = "Idle"
      L7_2 = 0
      L4_2(L5_2, L6_2, L7_2)
    end
  end
end

L13_1.on_hero_click = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if A1_2 and 0 < A2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.createWidget
    L5_2 = "ItemWidget"
    L6_2 = "nx_item_38x33_text"
    L7_2 = MyGUI
    L7_2 = L7_2.IntCoord
    L8_2 = 0
    L9_2 = 0
    L10_2 = 38
    L11_2 = 33
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = MyGUI
    L8_2 = L8_2.Align
    L9_2 = "Center"
    L8_2 = L8_2(L9_2)
    L9_2 = ""
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L4_2 = L9_1.fill_layout
    L5_2 = L3_2
    L6_2 = {}
    L6_2.id = A1_2
    L6_2.amount = A2_2
    L4_2(L5_2, L6_2)
    L3_2.inheritsPick = false
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = 0
    L6_2 = 4
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.position = L4_2
    L4_2 = L3_2
    L5_2 = {}
    L6_2 = L3_1.extra_reward_type
    L6_2 = L6_2.item
    L5_2.reward_type = L6_2
    L5_2.reward_id = A1_2
    L5_2.reward_amount = A2_2
    return L4_2, L5_2
  end
end

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_rewards_container"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = {}
  L3_2 = 214
  L4_2 = L1_2.size
  L4_2 = L4_2.height
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.size = L2_2
  L2_2 = {}
  L3_2 = -2
  L4_2 = L1_2.position
  L4_2 = L4_2.top
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.position = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "reward_other"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L3_2 = 1
  L4_2 = {}
  L5_2 = {}
  L6_2 = L18_1
  L7_2 = L1_2
  L8_2 = A0_2._unic_stone
  L9_2 = A0_2._unic_amount
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L4_2
    L10_2 = L6_2
    L8_2(L9_2, L10_2)
    L5_2[L6_2] = L7_2
  end
  L8_2 = L18_1
  L9_2 = L1_2
  L10_2 = A0_2._legend_stone
  L11_2 = A0_2._legend_amount
  L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
  if L8_2 then
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
    L5_2[L8_2] = L9_2
  end
  L10_2 = L18_1
  L11_2 = L1_2
  L12_2 = A0_2._pet_stone
  L13_2 = A0_2._pet_amount
  L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2)
  if L10_2 then
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L4_2
    L14_2 = L10_2
    L12_2(L13_2, L14_2)
    L5_2[L10_2] = L11_2
  end
  L12_2 = ipairs
  L13_2 = A0_2._pass_rewards
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = nil
    L18_2 = L16_2.reward_type
    L19_2 = L3_1.extra_reward_type
    L19_2 = L19_2.skin
    if L18_2 == L19_2 then
      L18_2 = MyGUI
      L18_2 = L18_2.LayoutManager
      L18_2 = L18_2.getInstancePtr
      L18_2 = L18_2()
      L19_2 = L18_2
      L18_2 = L18_2.loadLayout
      L20_2 = "ui/player_cell/skin_small_reward.layout"
      L21_2 = ""
      L22_2 = L1_2
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L17_2 = L18_2[1]
      L18_2 = L4_1.skins
      L18_2 = L18_2.by_id
      L19_2 = L16_2.reward_id
      L18_2 = L18_2[L19_2]
      L20_2 = L17_2
      L19_2 = L17_2.findSkinWidget
      L21_2 = "hero_icon"
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = L8_1.get_avatar_image
      L21_2 = L18_2.icon
      L20_2 = L20_2(L21_2)
      L19_2.image = L20_2
      L20_2 = L17_2
      L19_2 = L17_2.findSkinWidget
      L21_2 = "hero_frame"
      L19_2 = L19_2(L20_2, L21_2)
      if L19_2 then
        L20_2 = L5_1.skin_type_to_color
        L21_2 = L18_2.type
        L20_2 = L20_2(L21_2)
        L19_2.colour = L20_2
      end
    else
      L18_2 = L16_2.reward_type
      L19_2 = L3_1.extra_reward_type
      L19_2 = L19_2.avatar
      if L18_2 == L19_2 then
        L18_2 = MyGUI
        L18_2 = L18_2.LayoutManager
        L18_2 = L18_2.getInstancePtr
        L18_2 = L18_2()
        L19_2 = L18_2
        L18_2 = L18_2.loadLayout
        L20_2 = "ui/collection/avatar_mini_reward.layout"
        L21_2 = ""
        L22_2 = L1_2
        L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
        L17_2 = L18_2[1]
        L19_2 = L17_2
        L18_2 = L17_2.findWidget
        L20_2 = "icon"
        L18_2 = L18_2(L19_2, L20_2)
        L19_2 = L8_1.get_avatar_image
        L20_2 = L16_2.reward_tag
        L19_2 = L19_2(L20_2)
        L18_2.image = L19_2
        L20_2 = L17_2
        L19_2 = L17_2.findWidget
        L21_2 = "frame"
        L19_2 = L19_2(L20_2, L21_2)
        L19_2.multistate = 1
        L19_2 = MyGUI
        L19_2 = L19_2.IntPoint
        L20_2 = 0
        L21_2 = 4
        L19_2 = L19_2(L20_2, L21_2)
        L17_2.position = L19_2
      else
        L18_2 = L16_2.reward_type
        L19_2 = L3_1.extra_reward_type
        L19_2 = L19_2.relic
        if L18_2 == L19_2 then
          L18_2 = MyGUI
          L18_2 = L18_2.LayoutManager
          L18_2 = L18_2.getInstancePtr
          L18_2 = L18_2()
          L19_2 = L18_2
          L18_2 = L18_2.loadLayout
          L20_2 = "ui/relic/item_small_reward.layout"
          L21_2 = ""
          L22_2 = L1_2
          L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
          L17_2 = L18_2[1]
          L18_2 = L10_1.fill_layout
          L19_2 = L17_2
          L20_2 = {}
          L21_2 = L16_2.reward_id
          L20_2.id = L21_2
          L21_2 = L16_2.reward_type
          L20_2.type = L21_2
          L21_2 = L16_2.reward_amount
          L20_2.amount = L21_2
          L21_2 = nil
          L18_2(L19_2, L20_2, L21_2)
          L18_2 = MyGUI
          L18_2 = L18_2.IntPoint
          L19_2 = 0
          L20_2 = 2
          L18_2 = L18_2(L19_2, L20_2)
          L17_2.position = L18_2
        else
          L18_2 = L16_2.reward_type
          L19_2 = L3_1.extra_reward_type
          L19_2 = L19_2.rune_rnd
          if L18_2 == L19_2 then
            L19_2 = L1_2
            L18_2 = L1_2.createWidget
            L20_2 = "Widget"
            L21_2 = "nx_rune_51"
            L22_2 = MyGUI
            L22_2 = L22_2.IntCoord
            L23_2 = 0
            L24_2 = 0
            L25_2 = 38
            L26_2 = 38
            L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
            L23_2 = MyGUI
            L23_2 = L23_2.Align
            L24_2 = "Center"
            L23_2 = L23_2(L24_2)
            L24_2 = ""
            L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
            L17_2 = L18_2
            L18_2 = L12_1.fill_rnd_rune
            L19_2 = L17_2
            L20_2 = {}
            L21_2 = L3_1.extra_reward_type
            L21_2 = L21_2.rune_rnd
            L20_2.type = L21_2
            L21_2 = L16_2.reward_amount
            L20_2.amount = L21_2
            L21_2 = tonumber
            L22_2 = L16_2.reward_tag
            L21_2 = L21_2(L22_2)
            L20_2.quality = L21_2
            L18_2(L19_2, L20_2)
            L18_2 = MyGUI
            L18_2 = L18_2.IntPoint
            L19_2 = 0
            L20_2 = 2
            L18_2 = L18_2(L19_2, L20_2)
            L17_2.position = L18_2
          else
            L18_2 = L16_2.reward_type
            L19_2 = L3_1.reward_type
            L19_2 = L19_2.relic_socket_coins
            if L18_2 == L19_2 then
              L19_2 = L1_2
              L18_2 = L1_2.createWidget
              L20_2 = "ItemWidget"
              L21_2 = "nx_item_38x33_text"
              L22_2 = MyGUI
              L22_2 = L22_2.IntCoord
              L23_2 = 0
              L24_2 = 0
              L25_2 = 38
              L26_2 = 33
              L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
              L23_2 = MyGUI
              L23_2 = L23_2.Align
              L24_2 = "Center"
              L23_2 = L23_2(L24_2)
              L24_2 = ""
              L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
              L17_2 = L18_2
              L18_2 = L9_1.resource_cell
              L19_2 = L17_2
              L20_2 = {}
              L21_2 = L16_2.reward_amount
              L20_2.amount = L21_2
              L20_2.resource_name = "relic_socket_coins"
              L18_2(L19_2, L20_2)
              L18_2 = MyGUI
              L18_2 = L18_2.IntPoint
              L19_2 = 0
              L20_2 = 4
              L18_2 = L18_2(L19_2, L20_2)
              L17_2.position = L18_2
            end
          end
        end
      end
    end
    if L17_2 then
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L4_2
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
      L17_2.inheritsPick = false
      L18_2 = {}
      L19_2 = L16_2.reward_type
      L18_2.reward_type = L19_2
      L19_2 = L16_2.reward_id
      L18_2.reward_id = L19_2
      L19_2 = L16_2.reward_amount
      L18_2.reward_amount = L19_2
      L19_2 = L16_2.reward_tag
      L18_2.reward_tag = L19_2
      L5_2[L17_2] = L18_2
    end
  end
  L12_2 = 0
  L13_2 = ipairs
  L14_2 = L4_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L17_2.width
    L18_2 = L12_2 + L18_2
    L12_2 = L18_2 + L3_2
  end
  L12_2 = L12_2 - L3_2
  L13_2 = math
  L13_2 = L13_2.ceil
  L14_2 = L1_2.width
  L14_2 = L14_2 - L12_2
  L14_2 = L14_2 * 0.5
  L13_2 = L13_2(L14_2)
  if L13_2 < 0 then
    L13_2 = 0
  end
  L14_2 = ipairs
  L15_2 = L4_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = MyGUI
    L19_2 = L19_2.IntPoint
    L20_2 = L13_2
    L21_2 = L18_2.top
    L19_2 = L19_2(L20_2, L21_2)
    L18_2.position = L19_2
    L19_2 = L18_2.width
    L19_2 = L13_2 + L19_2
    L13_2 = L19_2 + L3_2
    L20_2 = L18_2
    L19_2 = L18_2.eventMouseButtonClick
    
    function L21_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = L18_2
      L1_3 = L5_2[L1_3]
      if L1_3 then
        L2_3 = A0_2.reward_popup
        L3_3 = L2_3
        L2_3 = L2_3.show
        L4_3 = A0_3
        L5_3 = L1_3
        L6_3 = {}
        L6_3.skip_bnt = true
        L2_3(L3_3, L4_3, L5_3, L6_3)
      end
    end
    
    L19_2(L20_2, L21_2)
  end
end

L13_1.fill_pass_rewards = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L13_1.on_close = L19_1
return L13_1

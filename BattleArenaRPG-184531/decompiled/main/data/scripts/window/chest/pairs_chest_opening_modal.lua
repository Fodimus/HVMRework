local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.actions"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.chest.chest_opening_base_modal"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L7_1
L8_1 = L8_1(L9_1)
L8_1.name = "pairs_chest_opening"
L9_1 = {}
L9_1.battle_pass = "battle_pass"
L9_1.vip = "monthly_hero_chest"
L9_1.vip_bonus = "subscribe_bonus_chest"
L9_1.month_bonus = "monthly_hero_bonus_chest"
L9_1.rewards_road = "rewards_road"
L9_1.cyber = "cyber"

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = {}
  L6_2 = {}
  L7_2 = 300
  L8_2 = 300
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.chest_pos = L6_2
  L5_2.scale = 0.5
  L6_2 = {}
  L7_2 = {}
  L8_2 = L8_1.baseclass
  L8_2 = L8_2._init
  L9_2 = A0_2
  L10_2 = L5_2
  L11_2 = L7_2
  L12_2 = L6_2
  L8_2(L9_2, L10_2, L11_2, L12_2)
  A0_2.chest_id = A2_2
  A0_2.pairs = A3_2
  A0_2.amount = A4_2
  A0_2.type = A1_2
  A0_2.current = 1
  A0_2.layout = "ui/chests/pairs_opening_window.layout"
  A0_2.mechanics = "pairs_chest"
  L8_2 = {}
  A0_2.selection = L8_2
  L8_2 = L2_1.pair_chests
  L8_2 = L8_2.by_id
  L9_2 = A0_2.chest_id
  L8_2 = L8_2[L9_2]
  A0_2.unit_type = "hero"
  if L8_2 then
    L9_2 = L8_2.pet
    if L9_2 then
      A0_2.unit_type = "pet"
  end
  elseif L8_2 then
    L9_2 = L8_2.titan
    if L9_2 then
      A0_2.unit_type = "titan"
    end
  end
  L10_2 = A0_2
  L9_2 = A0_2.build_rewards
  L9_2(L10_2)
end

L8_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.pairs
  L2_2 = A0_2.current
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2[1]
  L3_2 = L1_2[2]
  L2_2 = L2_2 == L3_2
  A0_2.one_hero = L2_2
  L2_2 = A0_2.one_hero
  if L2_2 then
    L2_2 = 1
    L3_2 = A0_2.current
    L3_2 = L3_2 + 1
    L4_2 = A0_2.pairs
    L4_2 = #L4_2
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L7_2 = A0_2.pairs
      L7_2 = L7_2[L6_2]
      L8_2 = L7_2[1]
      L9_2 = L1_2[1]
      if L8_2 ~= L9_2 then
        break
      end
      L8_2 = L7_2[1]
      L9_2 = L7_2[2]
      if L8_2 == L9_2 then
        L2_2 = L2_2 + 1
      else
        break
      end
    end
    A0_2.one_hero_multiplier = L2_2
    L3_2 = {}
    L4_2 = {}
    L5_2 = {}
    L6_2 = A0_2.amount
    L6_2 = L6_2 * L2_2
    L5_2.amount = L6_2
    L6_2 = L1_2[1]
    L5_2.id = L6_2
    L5_2.type = 1
    L4_2[1] = L5_2
    L3_2[1] = L4_2
    A0_2.rewards = L3_2
  else
    A0_2.one_hero_multiplier = nil
    L2_2 = {}
    L3_2 = {}
    L4_2 = {}
    L5_2 = A0_2.amount
    L4_2.amount = L5_2
    L5_2 = L1_2[1]
    L4_2.id = L5_2
    L4_2.type = 1
    L5_2 = {}
    L6_2 = A0_2.amount
    L5_2.amount = L6_2
    L6_2 = L1_2[2]
    L5_2.id = L6_2
    L5_2.type = 1
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2[1] = L3_2
    A0_2.rewards = L2_2
  end
end

L8_1.build_rewards = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.unit_type
  L1_2 = L1_2 == "pet"
  return L1_2
end

L8_1.is_pet_chest = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.unit_type
  L1_2 = L1_2 == "titan"
  return L1_2
end

L8_1.is_titan_chest = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["pair_chest.chooses_count"]
  L4_2 = A0_2.current
  L2_2.count = L4_2
  L4_2 = A0_2.pairs
  L4_2 = #L4_2
  L2_2.max = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L8_1.format_chest_name = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_pet_chest
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = TRSTR
    L1_2 = L1_2["pair_chest_pet.choose_title"]
    return L1_2
  else
    L2_2 = A0_2
    L1_2 = A0_2.is_titan_chest
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = TRSTR
      L1_2 = L1_2["pair_chest_titan.choose_title"]
      return L1_2
    end
  end
  L1_2 = TRSTR
  L1_2 = L1_2["pair_chest.choose_title"]
  return L1_2
end

L8_1.format_chest_league = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.get_chest_anim_data
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.pair_chests
  L2_2 = L2_2.by_id
  L3_2 = A0_2.chest_id
  L2_2 = L2_2[L3_2]
  L3_2 = A0_2.type
  if L3_2 == "month_bonus" then
    L1_2.animation_name = "/images/chests.nxa#pair_levels"
  else
    if L2_2 then
      L3_2 = L2_2.legend
      if L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.is_titan_chest
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L3_2 = "/images/chests.nxa#titan_legend_pairs"
          if L3_2 then
            goto lbl_27
          end
        end
        L3_2 = "/images/chests.nxa#legend_pairs"
        ::lbl_27::
        L1_2.animation_name = L3_2
    end
    else
      L4_2 = A0_2
      L3_2 = A0_2.is_pet_chest
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L1_2.animation_name = "/images/chests.nxa#pet_pairs"
      else
        L4_2 = A0_2
        L3_2 = A0_2.is_titan_chest
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L1_2.animation_name = "/images/chests.nxa#titan_pairs"
        else
          L1_2.animation_name = "/images/chests.nxa#pairs"
        end
      end
    end
  end
  return L1_2
end

L8_1.get_chest_anim_data = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = ""
  return L1_2
end

L8_1.format_multi_label = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "background"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = L1_2.absoluteRect
  L3_2 = L3_2.left
  L4_2 = L1_2.absoluteRect
  L4_2 = L4_2.width
  L3_2 = L3_2 + L4_2
  L3_2 = L3_2 - 60
  L4_2 = L1_2.absoluteRect
  L4_2 = L4_2.top
  L5_2 = L1_2.absoluteRect
  L5_2 = L5_2.height
  L4_2 = L4_2 + L5_2
  L4_2 = L4_2 - 30
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.chest_pos = L2_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.prepare_gui
  L3_2 = A0_2
  L4_2, L5_2 = ...
  L2_2(L3_2, L4_2, L5_2)
end

L8_1.prepare_gui = L10_1

function L10_1(A0_2)
  local L1_2
end

L8_1.update_price = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = pairs
  L2_2 = amount
  return L1_2, L2_2
end

L8_1.open_chest = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.is_pet_chest
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L2_1
    L4_2 = L3_2
    L3_2 = L3_2.get_pet_with_stone
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  else
    L4_2 = A0_2
    L3_2 = A0_2.is_titan_chest
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = L2_1
      L4_2 = L3_2
      L3_2 = L3_2.get_titan_with_stone
      L5_2 = A1_2
      L3_2 = L3_2(L4_2, L5_2)
      L2_2 = L3_2
    else
      L3_2 = L2_1
      L4_2 = L3_2
      L3_2 = L3_2.get_hero_with_stone
      L5_2 = A1_2
      L3_2 = L3_2(L4_2, L5_2)
      L2_2 = L3_2
    end
  end
  return L2_2
end

L8_1.get_unit_def = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L2_2 = {}
  A0_2.items_positions = L2_2
  L2_2 = {}
  L3_2 = "card1"
  L4_2 = "card2"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.pairs
  L5_2 = A0_2.current
  L4_2 = L4_2[L5_2]
  L5_2 = ipairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = A0_2.one_hero
    L11_2 = not L11_2
    L10_2.visible = L11_2
  end
  L5_2 = A0_2.one_hero
  if L5_2 then
    L5_2 = 75
    L6_2 = 32
    L7_2 = A0_2.items_positions
    L8_2 = {}
    L9_2 = math
    L9_2 = L9_2.floor
    L10_2 = L3_2.width
    L10_2 = L10_2 / 2
    L9_2 = L9_2(L10_2)
    L10_2 = math
    L10_2 = L10_2.floor
    L11_2 = L5_2 / 2
    L11_2 = L6_2 + L11_2
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2 = L10_2(L11_2)
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L8_2[3] = L11_2
    L8_2[4] = L12_2
    L8_2[5] = L13_2
    L8_2[6] = L14_2
    L8_2[7] = L15_2
    L8_2[8] = L16_2
    L8_2[9] = L17_2
    L8_2[10] = L18_2
    L8_2[11] = L19_2
    L8_2[12] = L20_2
    L8_2[13] = L21_2
    L8_2[14] = L22_2
    L8_2[15] = L23_2
    L8_2[16] = L24_2
    L8_2[17] = L25_2
    L8_2[18] = L26_2
    L7_2[1] = L8_2
    L7_2 = L4_2[1]
    L9_2 = A0_2
    L8_2 = A0_2.get_unit_def
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L8_2.id
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "league_label"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L4_1.get_unit_name
    L12_2 = L9_2
    L11_2 = L11_2(L12_2)
    L10_2.caption = L11_2
  else
    L5_2 = ipairs
    L6_2 = L2_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      L12_2 = L10_2
      L11_2 = L10_2.findWidget
      L13_2 = "placeholder"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L11_2.absoluteRect
      L13_2 = {}
      L14_2 = L12_2.left
      L15_2 = L12_2.width
      L15_2 = L15_2 / 2
      L14_2 = L14_2 + L15_2
      L15_2 = L3_2.absolutePosition
      L15_2 = L15_2.left
      L14_2 = L14_2 - L15_2
      L15_2 = L12_2.top
      L16_2 = L12_2.height
      L16_2 = L16_2 / 2
      L15_2 = L15_2 + L16_2
      L16_2 = L3_2.absolutePosition
      L16_2 = L16_2.top
      L15_2 = L15_2 - L16_2
      L13_2[1] = L14_2
      L13_2[2] = L15_2
      L14_2 = A0_2.items_positions
      L14_2[L8_2] = L13_2
      L14_2 = L4_2[L8_2]
      L16_2 = A0_2
      L15_2 = A0_2.get_unit_def
      L17_2 = L14_2
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = L15_2.id
      L18_2 = L10_2
      L17_2 = L10_2.findWidget
      L19_2 = "hero_name"
      L17_2 = L17_2(L18_2, L19_2)
      L18_2 = L4_1.get_unit_name
      L19_2 = L16_2
      L18_2 = L18_2(L19_2)
      L17_2.caption = L18_2
      L18_2 = nil
      L20_2 = A0_2
      L19_2 = A0_2.is_pet_chest
      L19_2 = L19_2(L20_2)
      if L19_2 then
        L19_2 = L3_1.instance
        L19_2 = L19_2.model
        L19_2 = L19_2.pets
        L18_2 = L19_2[L16_2]
      else
        L20_2 = A0_2
        L19_2 = A0_2.is_titan_chest
        L19_2 = L19_2(L20_2)
        if L19_2 then
          L19_2 = L3_1.instance
          L19_2 = L19_2.model
          L19_2 = L19_2.titans
          L18_2 = L19_2[L16_2]
        else
          L19_2 = L3_1.instance
          L19_2 = L19_2.model
          L19_2 = L19_2.heroes
          L18_2 = L19_2[L16_2]
        end
      end
      L19_2 = L3_1.instance
      L19_2 = L19_2.model
      L19_2 = L19_2.inventory
      L20_2 = L19_2
      L19_2 = L19_2.get_hero_stones
      L21_2 = L16_2
      L19_2 = L19_2(L20_2, L21_2)
      L21_2 = L18_2
      L20_2 = L18_2.get_required_soul_stones
      L20_2 = L20_2(L21_2)
      if not L20_2 then
        L20_2 = 0
      end
      L22_2 = L10_2
      L21_2 = L10_2.findWidget
      L23_2 = "progress_bar"
      L21_2 = L21_2(L22_2, L23_2)
      L23_2 = L10_2
      L22_2 = L10_2.findWidget
      L24_2 = "progress_bar_lable"
      L22_2 = L22_2(L23_2, L24_2)
      if not L20_2 or L20_2 == 0 then
        L21_2.progressRange = 1
        L21_2.progressPosition = 1
        L23_2 = TRSTR
        L23_2 = L23_2["inventory.MAXIMUM"]
        L22_2.caption = L23_2
      else
        L23_2 = L5_1.int_to_string
        L24_2 = L19_2
        L23_2 = L23_2(L24_2)
        L24_2 = "/"
        L25_2 = L5_1.int_to_string
        L26_2 = L20_2
        L25_2 = L25_2(L26_2)
        L23_2 = L23_2 .. L24_2 .. L25_2
        L22_2.caption = L23_2
        L21_2.progressRange = L20_2
        L21_2.progressPosition = L19_2
      end
      L21_2.visible = false
      L24_2 = L10_2
      L23_2 = L10_2.findWidget
      L25_2 = "progress_bar_img"
      L23_2 = L23_2(L24_2, L25_2)
      L23_2.visible = false
    end
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "league_label"
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.format_chest_league
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
  end
end

L8_1.build_positions = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "card1"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "progress_bar"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = A1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "card2"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "progress_bar"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = A1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "card1"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "progress_bar_img"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = A1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "card2"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "progress_bar_img"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = A1_2
end

L8_1.show_progress = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.fill_items_thread
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2.fill_items_thread
    L1_2(L2_2, L3_2)
    A0_2.fill_items_thread = nil
  end
  A0_2.state = "prepare"
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_progress
    L2_3 = false
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.drop_out_items
    L0_3(L1_3)
    L0_3 = A0_2.skeleton
    L0_3 = L0_3.controller
    L1_3 = L0_3
    L0_3 = L0_3.StartAnimation
    L2_3 = "chest_opened"
    L3_3 = 0
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.prepare_gui
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.prepare_data
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.fill_items
    L0_3(L1_3)
  end
  
  L1_2 = L1_2(L2_2)
  A0_2.fill_items_thread = L1_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2.fill_items_thread
  L1_2(L2_2, L3_2)
end

L8_1.reinit_gui = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.fill_items
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.show_progress
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L8_1.fill_items = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.check_available
  L2_2 = A0_2
  return L1_2(L2_2)
end

L8_1.check_available = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.type
  L1_2 = L9_1[L1_2]
  if not L1_2 then
    L1_2 = A0_2.type
    L2_2 = "_chest"
    L1_2 = L1_2 .. L2_2
  end
  return L1_2
end

L8_1.apply_mechanics_name_path = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.accept_pair_chest_reward
  L2_2 = {}
  L3_2 = A0_2.chest_id
  L2_2.chest_id = L3_2
  L3_2 = A0_2.selection
  L2_2.chosen_quantums = L3_2
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.apply_mechanics_name_path
  L2_2 = L2_2(L3_2)
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "chest_open"
  L6_2 = {}
  L6_2.mechanics = L2_2
  L7_2 = A0_2.mechanics
  L6_2.k1 = L7_2
  L7_2 = A0_2.level
  L6_2.k2 = L7_2
  L7_2 = A0_2.pairs
  L7_2 = #L7_2
  L6_2.k3 = L7_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.pairs = nil
  A0_2.chest_id = nil
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L4_1.stat_rewards
    L4_2 = L1_2.rewards
    L5_2 = {}
    L6_2 = L2_2
    L7_2 = A0_2.mechanics
    L5_2.k1 = L7_2
    L7_2 = L3_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L8_2 = L7_2
    L7_2 = L7_2.get_vip_level
    L7_2 = L7_2(L8_2)
    L5_2.k3 = L7_2
    L5_2[1] = L6_2
    L3_2(L4_2, L5_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.on_window_close_pressed
  L3_2(L4_2)
end

L8_1.apply_and_close = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.selection
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.current
  L2_2 = L2_2 + 1
  A0_2.current = L2_2
end

L8_1.update_progress_data = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.state
  if L2_2 == "finished" then
    L2_2 = A0_2.pairs
    L3_2 = A0_2.current
    L2_2 = L2_2[L3_2]
    L3_2 = L2_2[A1_2]
    L4_2 = A0_2.one_hero
    if not L4_2 then
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "container"
      L4_2 = L4_2(L5_2, L6_2)
      L6_2 = L4_2
      L5_2 = L4_2.getChildAt
      L7_2 = 2 - A1_2
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = MyGUI
      L6_2 = L6_2.Gui
      L7_2 = L6_2
      L6_2 = L6_2.getInstancePtr
      L6_2 = L6_2(L7_2)
      L7_2 = L6_2
      L6_2 = L6_2.destroyWidget
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
    L4_2 = table
    L4_2 = L4_2.remove
    L5_2 = A0_2.current_items
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.one_hero
    if L4_2 then
      L4_2 = A0_2.one_hero_multiplier
      if L4_2 then
        L4_2 = 1
        L5_2 = A0_2.one_hero_multiplier
        L6_2 = 1
        for L7_2 = L4_2, L5_2, L6_2 do
          L9_2 = A0_2
          L8_2 = A0_2.update_progress_data
          L10_2 = L3_2
          L8_2(L9_2, L10_2)
        end
    end
    else
      L5_2 = A0_2
      L4_2 = A0_2.update_progress_data
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
    L4_2 = A0_2.current
    L5_2 = A0_2.pairs
    L5_2 = #L5_2
    if L4_2 <= L5_2 then
      L5_2 = A0_2
      L4_2 = A0_2.reinit_gui
      L4_2(L5_2)
    else
      L5_2 = A0_2
      L4_2 = A0_2.apply_and_close
      L4_2(L5_2)
    end
  else
    L3_2 = A0_2
    L2_2 = A0_2.show_progress
    L4_2 = true
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.skip_animation
    L2_2(L3_2)
  end
end

L8_1.process_choose_and_continue = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.state
  if L1_2 == "finished" then
    L1_2 = A0_2.one_hero
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.process_choose_and_continue
      L3_2 = 1
      L1_2(L2_2, L3_2)
    end
  else
    L1_2 = A0_2.state
    if L1_2 ~= "prepare" then
      L2_2 = A0_2
      L1_2 = A0_2.show_progress
      L3_2 = true
      L1_2(L2_2, L3_2)
      L2_2 = A0_2
      L1_2 = A0_2.skip_animation
      L1_2(L2_2)
    end
  end
end

L8_1.on_background_MouseButtonPressed = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.state
  if L1_2 ~= "prepare" then
    L2_2 = A0_2
    L1_2 = A0_2.process_choose_and_continue
    L3_2 = 1
    L1_2(L2_2, L3_2)
  end
end

L8_1.on_choose1_MouseButtonClick = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.state
  if L1_2 ~= "prepare" then
    L2_2 = A0_2
    L1_2 = A0_2.process_choose_and_continue
    L3_2 = 2
    L1_2(L2_2, L3_2)
  end
end

L8_1.on_choose2_MouseButtonClick = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.state
  if L1_2 ~= "prepare" then
    L2_2 = A0_2
    L1_2 = A0_2.process_choose_and_continue
    L3_2 = 1
    L1_2(L2_2, L3_2)
  end
end

L8_1.on_card1_MouseButtonClick = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.state
  if L1_2 ~= "prepare" then
    L2_2 = A0_2
    L1_2 = A0_2.process_choose_and_continue
    L3_2 = 2
    L1_2(L2_2, L3_2)
  end
end

L8_1.on_card2_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.type
  if L1_2 == "team_level_up" then
    L1_2 = L6_1.mark_positive_review_case
    L2_2 = "open_team_level_up_chest"
    L1_2(L2_2)
  end
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.on_close = L10_1
return L8_1

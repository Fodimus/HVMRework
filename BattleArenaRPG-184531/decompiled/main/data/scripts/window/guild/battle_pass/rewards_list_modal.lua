local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.guild.battle_pass.rewards_list_item"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.guild.battle_pass.reward_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.guild.battle_pass.skin_rnd_reward_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.guild.battle_pass.relic_rnd_reward_popup"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L2_1
L11_1 = L11_1(L12_1)
L11_1.name = "battle_pass_alliance_rewards_list_modal"
L12_1 = {}
L13_1 = "awards"
L14_1 = "quants"
L15_1 = "res_and_items"
L12_1[1] = L13_1
L12_1[2] = L14_1
L12_1[3] = L15_1
L13_1 = {}
L14_1 = {}
L15_1 = "merge_relic"
L16_1 = "merge_skin"
L17_1 = "merge_relic_socket_coins"
L18_1 = "merge_legend_soul_stone_rnd"
L19_1 = "merge_skin_rnd"
L20_1 = "merge_relic_rnd"
L21_1 = "merge_spaceport_attepts"
L22_1 = "merge_red_envelope"
L23_1 = "merge_battle_pass_unlock"
L14_1[1] = L15_1
L14_1[2] = L16_1
L14_1[3] = L17_1
L14_1[4] = L18_1
L14_1[5] = L19_1
L14_1[6] = L20_1
L14_1[7] = L21_1
L14_1[8] = L22_1
L14_1[9] = L23_1
L13_1.awards = L14_1
L14_1 = {}
L15_1 = "merge_quantum_chests"
L16_1 = "merge_common_soul_stone"
L14_1[1] = L15_1
L14_1[2] = L16_1
L13_1.quants = L14_1
L14_1 = {}
L15_1 = "merge_pair_chests"
L16_1 = "merge_chests"
L17_1 = "merge_pet_coins"
L18_1 = "merge_pet_fragments"
L19_1 = "merge_rune_rnd"
L20_1 = "merge_rune_spark"
L21_1 = "merge_energy"
L22_1 = "merge_relic_coins"
L23_1 = "merge_elixir"
L24_1 = "merge_sign"
L25_1 = "merge_enchant_dust"
L26_1 = "merge_titans_rune_spark"
L14_1[1] = L15_1
L14_1[2] = L16_1
L14_1[3] = L17_1
L14_1[4] = L18_1
L14_1[5] = L19_1
L14_1[6] = L20_1
L14_1[7] = L21_1
L14_1[8] = L22_1
L14_1[9] = L23_1
L14_1[10] = L24_1
L14_1[11] = L25_1
L14_1[12] = L26_1
L13_1.resources = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/guild/battle_pass/rewards_list_modal.layout"
end

L11_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L8_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.reward_popup = L1_2
  L1_2 = L9_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.skin_rnd_reward_popup = L1_2
  L1_2 = L10_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L4_2 = "guild_bp"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.relic_rnd_reward_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
end

L11_1.on_show = L14_1
L14_1 = {}

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = ipairs
  L2_2 = L12_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.items
    L7_2 = {}
    L6_2[L5_2] = L7_2
  end
  L1_2 = L6_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.guild_battle_pass_rewards
  L2_2 = L1_2
  L1_2 = L1_2.get_defs_list
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L13_1.awards
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L14_1[L6_2]
    L8_2 = L14_1
    L9_2 = L1_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = pairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A0_2.items
      L14_2 = L14_2.awards
      L15_2 = L5_1
      L16_2 = A0_2
      L17_2 = L12_2
      L18_2 = L5_2
      L15_2, L16_2, L17_2, L18_2 = L15_2(L16_2, L17_2, L18_2)
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
    end
  end
  L2_2 = ipairs
  L3_2 = L13_1.quants
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L14_1[L6_2]
    L8_2 = L14_1
    L9_2 = L1_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = pairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A0_2.items
      L14_2 = L14_2.quants
      L15_2 = L5_1
      L16_2 = A0_2
      L17_2 = L12_2
      L18_2 = L5_2
      L15_2, L16_2, L17_2, L18_2 = L15_2(L16_2, L17_2, L18_2)
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
    end
  end
  L2_2 = ipairs
  L3_2 = L13_1.resources
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = nil
    L8_2 = L14_1[L6_2]
    if L8_2 then
      L8_2 = L14_1[L6_2]
      L9_2 = L14_1
      L10_2 = L1_2
      L8_2 = L8_2(L9_2, L10_2)
      L7_2 = L8_2
    else
      L8_2 = L14_1.merge_resources
      L9_2 = L14_1
      L10_2 = L1_2
      L11_2 = L6_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L7_2 = L8_2
    end
    L8_2 = pairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A0_2.items
      L14_2 = L14_2.res_and_items
      L15_2 = L5_1
      L16_2 = A0_2
      L17_2 = L12_2
      L18_2 = L5_2
      L15_2, L16_2, L17_2, L18_2 = L15_2(L16_2, L17_2, L18_2)
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.sort_items
  L2_2(L3_2)
end

L11_1.fill_data = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.reward_type
    L10_2 = A1_2.reward_type
    if L9_2 == L10_2 then
      L9_2 = L8_2.pass_level
      L10_2 = A1_2.pass_level
      if L9_2 == L10_2 then
        if A2_2 then
          L9_2 = L8_2.reward_id
          L10_2 = A1_2.reward_id
          if L9_2 ~= L10_2 then
            goto lbl_32
          end
        end
        L3_2 = true
        L9_2 = L8_2.amount
        if not L9_2 then
          L9_2 = 0
        end
        L10_2 = A1_2.amount
        if not L10_2 then
          L10_2 = 0
        end
        L9_2 = L9_2 + L10_2
        L8_2.amount = L9_2
        break
      end
    end
    ::lbl_32::
  end
  if not L3_2 then
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = A0_2
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L14_1.merge_rewards = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_chest
    L9_2 = A1_2.reward_chest
    if L8_2 == L9_2 then
      L8_2 = L7_2.pass_level
      L9_2 = A1_2.pass_level
      if L8_2 == L9_2 then
        L2_2 = true
        L8_2 = L7_2.amount
        if not L8_2 then
          L8_2 = 0
        end
        L9_2 = A1_2.amount
        if not L9_2 then
          L9_2 = 0
        end
        L8_2 = L8_2 + L9_2
        L7_2.amount = L8_2
        break
      end
    end
  end
  if not L2_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L14_1.merge_rewards_chests = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.extra_reward_type
    L9_2 = L9_2.rune_rnd
    if L8_2 == L9_2 then
      L8_2 = tonumber
      L9_2 = L7_2.reward_tag
      L8_2 = L8_2(L9_2)
      L9_2 = L2_2[L8_2]
      if not L9_2 then
        L9_2 = {}
      end
      L10_2 = L7_2
      L10_2.q = L8_2
      L11_2 = L10_2.amount
      if not L11_2 then
        L11_2 = 0
      end
      L12_2 = L7_2.reward_amount
      L11_2 = L11_2 + L12_2
      L10_2.amount = L11_2
      L10_2.priority = L8_2
      L11_2 = L14_1.merge_rewards
      L12_2 = L9_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
      L2_2[L8_2] = L9_2
    end
  end
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = ipairs
    L10_2 = L8_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L3_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
  return L3_2
end

L14_1.merge_rune_rnd = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.extra_reward_type
    L9_2 = L9_2.skin
    if L8_2 == L9_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  return L2_2
end

L14_1.merge_skin = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.extra_reward_type
    L9_2 = L9_2.relic
    if L8_2 == L9_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  return L2_2
end

L14_1.merge_relic = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.extra_reward_type
    L9_2 = L9_2.relic_rnd
    if L8_2 == L9_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  return L2_2
end

L14_1.merge_relic_rnd = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.extra_reward_type
    L9_2 = L9_2.legend_soul_stone_rnd
    if L8_2 == L9_2 then
      L8_2 = L7_2
      L9_2 = L8_2.reward_amount
      L10_2 = L8_2.reward_variants
      L9_2 = L9_2 * L10_2
      L8_2.amount = L9_2
      L8_2.reward_variants = 1
      L9_2 = L14_1.merge_rewards
      L10_2 = L2_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  return L2_2
end

L14_1.merge_legend_soul_stone_rnd = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.extra_reward_type
    L9_2 = L9_2.skin_rnd
    if L8_2 == L9_2 then
      L8_2 = L7_2
      L9_2 = L7_2.id
      L8_2.priority = L9_2
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    end
  end
  return L2_2
end

L14_1.merge_skin_rnd = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.extra_reward_type
    L9_2 = L9_2.perk
    if L8_2 == L9_2 then
      L8_2 = L1_1.guild_bp_perks
      L8_2 = L8_2.by_id
      L9_2 = L7_2.reward_id
      L8_2 = L8_2[L9_2]
      L9_2 = L8_2.name
      if L9_2 == "spaceport_attempts" then
        L9_2 = L7_2
        L9_2.amount = 1
        L10_2 = L14_1.merge_rewards
        L11_2 = L2_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  return L2_2
end

L14_1.merge_spaceport_attepts = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.extra_reward_type
    L9_2 = L9_2.red_envelope
    if L8_2 == L9_2 then
      L8_2 = L7_2
      L9_2 = L4_1.extra_reward_type
      L9_2 = L9_2.red_envelope
      L8_2.type = L9_2
      L8_2.amount = 1
      L9_2 = L14_1.merge_rewards
      L10_2 = L2_2
      L11_2 = L8_2
      L12_2 = true
      L9_2(L10_2, L11_2, L12_2)
    end
  end
  return L2_2
end

L14_1.merge_red_envelope = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.extra_reward_type
    L9_2 = L9_2.battle_pass_unlock
    if L8_2 == L9_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  return L2_2
end

L14_1.merge_battle_pass_unlock = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.extra_reward_type
    L9_2 = L9_2.none
    if L8_2 == L9_2 then
      L8_2 = L7_2.reward_chest
      if L8_2 then
        L8_2 = string
        L8_2 = L8_2.find
        L9_2 = L7_2.reward_chest
        L10_2 = "soul"
        L8_2 = L8_2(L9_2, L10_2)
        if L8_2 then
          L8_2 = L7_2
          L9_2 = L7_1.calc_chest_stone
          L10_2 = L7_2.chest_type
          L9_2 = L9_2(L10_2)
          if not L9_2 then
            L9_2 = 0
          end
          L8_2.amount = L9_2
          L9_2 = L14_1.merge_rewards
          L10_2 = L2_2
          L11_2 = L8_2
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
  return L2_2
end

L14_1.merge_quantum_chests = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.reward_type
    L9_2 = L9_2.item
    if L8_2 == L9_2 then
      L8_2 = L1_1.items
      L8_2 = L8_2.by_id
      L9_2 = L7_2.reward_id
      L8_2 = L8_2[L9_2]
      L9_2 = L8_2.category
      L10_2 = L4_1.item_category_types
      L10_2 = L10_2.common_soul_stone
      if L9_2 == L10_2 then
        L9_2 = L7_2
        L10_2 = L7_2.reward_amount
        L9_2.amount = L10_2
        L10_2 = L14_1.merge_rewards
        L11_2 = L2_2
        L12_2 = L9_2
        L13_2 = true
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
  return L2_2
end

L14_1.merge_common_soul_stone = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.extra_reward_type
    L9_2 = L9_2.pair_chest
    if L8_2 == L9_2 then
      L8_2 = L7_2
      L9_2 = L6_1.instance
      L9_2 = L9_2.model
      L9_2 = L9_2.pair_chests
      L10_2 = L7_2.reward_id
      L9_2 = L9_2[L10_2]
      L10_2 = L9_2
      L9_2 = L9_2.get_quantums_configuration
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      L12_2 = L9_2 * L10_2
      L8_2.amount = L12_2
      L12_2 = L14_1.merge_rewards
      L13_2 = L2_2
      L14_2 = L8_2
      L12_2(L13_2, L14_2)
    end
  end
  return L2_2
end

L14_1.merge_pair_chests = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = L4_1.reward_type
  L4_2 = L4_2.sign_chaos
  L5_2 = L4_1.reward_type
  L5_2 = L5_2.sign_order
  L6_2 = L4_1.reward_type
  L6_2 = L6_2.sign_nature
  L7_2 = L4_1.reward_type
  L7_2 = L7_2.sign_darkness
  L8_2 = L4_1.reward_type
  L8_2 = L8_2.sign_soul
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L0_1.is_element_in_table
    L10_2 = L3_2
    L11_2 = L8_2.reward_type
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L9_2 = L8_2
      L10_2 = L8_2.reward_amount
      L9_2.amount = L10_2
      L10_2 = L14_1.merge_rewards
      L11_2 = L2_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  return L2_2
end

L14_1.merge_sign = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  L4_2 = string
  L4_2 = L4_2.match
  L5_2 = A2_2
  L6_2 = "^merge_([%w_]+)"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_1.reward_type
  L5_2 = L5_2[L4_2]
  L6_2 = ipairs
  L7_2 = A1_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.reward_type
    if L11_2 == L5_2 then
      L11_2 = L10_2
      L12_2 = L10_2.reward_amount
      L11_2.amount = L12_2
      L12_2 = L14_1.merge_rewards
      L13_2 = L3_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  return L3_2
end

L14_1.merge_resources = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = {}
  L3_2.legend = 8
  L3_2.skin_royal_shop = 7
  L3_2.money_royal_shop = 6
  L3_2.relic = 5
  L3_2.skin_gold_shop = 4
  L3_2.money_gold_shop = 3
  L3_2.skin_silver_shop = 2
  L3_2.money_silver_shop = 1
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.reward_type
    L10_2 = L4_1.reward_type
    L10_2 = L10_2.none
    if L9_2 == L10_2 then
      L9_2 = L8_2.chest_type
      if L9_2 then
        L9_2 = string
        L9_2 = L9_2.find
        L10_2 = L8_2.reward_chest
        L11_2 = "common_soul_chest"
        L9_2 = L9_2(L10_2, L11_2)
        if not L9_2 then
          L9_2 = L8_2
          L10_2 = L8_2.reward_amount
          if not L10_2 then
            L10_2 = 1
          end
          L9_2.amount = L10_2
          L10_2 = L9_2.reward_chest
          L10_2 = L3_2[L10_2]
          if not L10_2 then
            L10_2 = 0
          end
          L9_2.priority = L10_2
          L10_2 = L14_1.merge_rewards_chests
          L11_2 = L2_2
          L12_2 = L9_2
          L10_2(L11_2, L12_2)
        end
      end
    end
  end
  return L2_2
end

L14_1.merge_chests = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.reward_type
    L9_2 = L9_2.item
    if L8_2 == L9_2 then
      L8_2 = L1_1.items
      L8_2 = L8_2.by_id
      L9_2 = L7_2.reward_id
      L8_2 = L8_2[L9_2]
      L9_2 = L8_2.category
      L10_2 = L4_1.item_category_types
      L10_2 = L10_2.rune_spark
      if L9_2 == L10_2 then
        L9_2 = L7_2
        L10_2 = L7_2.reward_amount
        L9_2.amount = L10_2
        L10_2 = L9_2.reward_id
        L9_2.priority = L10_2
        L10_2 = L14_1.merge_rewards
        L11_2 = L2_2
        L12_2 = L9_2
        L13_2 = true
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
  return L2_2
end

L14_1.merge_rune_spark = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.reward_type
    L9_2 = L9_2.item
    if L8_2 == L9_2 then
      L8_2 = L1_1.items
      L8_2 = L8_2.by_id
      L9_2 = L7_2.reward_id
      L8_2 = L8_2[L9_2]
      L9_2 = L8_2.category
      L10_2 = L4_1.item_category_types
      L10_2 = L10_2.titans_rune_spark
      if L9_2 == L10_2 then
        L9_2 = L7_2
        L10_2 = L7_2.reward_amount
        L9_2.amount = L10_2
        L10_2 = L9_2.reward_id
        L9_2.priority = L10_2
        L10_2 = L14_1.merge_rewards
        L11_2 = L2_2
        L12_2 = L9_2
        L13_2 = true
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
  return L2_2
end

L14_1.merge_titans_rune_spark = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.reward_type
    L9_2 = L9_2.item
    if L8_2 == L9_2 then
      L8_2 = L1_1.items
      L8_2 = L8_2.by_id
      L9_2 = L7_2.reward_id
      L8_2 = L8_2[L9_2]
      L9_2 = L8_2.category
      L10_2 = L4_1.item_category_types
      L10_2 = L10_2.enchanting
      if L9_2 == L10_2 then
        L9_2 = L7_2
        L10_2 = L7_2.reward_amount
        L9_2.amount = L10_2
        L10_2 = L14_1.merge_rewards
        L11_2 = L2_2
        L12_2 = L9_2
        L13_2 = true
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
  return L2_2
end

L14_1.merge_enchant_dust = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.reward_type
    L9_2 = L4_1.reward_type
    L9_2 = L9_2.relic_socket_coins
    if L8_2 == L9_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  return L2_2
end

L14_1.merge_relic_socket_coins = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.area = L1_2
  L1_2 = L0_1.class
  L2_2 = L3_1.scroll_list_with_popup_delegate
  L1_2 = L1_2(L2_2)
  L1_2.window = A0_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3
    L3_3 = L1_2.baseclass
    L3_3 = L3_3._init
    L4_3 = A0_3
    L5_3 = A2_3
    L3_3(L4_3, L5_3)
    A0_3.key = A1_3
  end
  
  L1_2._init = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.window
    L1_3 = L1_3.items
    L2_3 = A0_3.key
    L1_3 = L1_3[L2_3]
    L1_3 = #L1_3
    return L1_3
  end
  
  L1_2.getItemsCount = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.items
    L3_3 = A0_3.key
    L2_3 = L2_3[L3_3]
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L1_2.getItemData = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L3_3 = L1_2.baseclass
    L3_3 = L3_3.onItemClick
    L4_3 = A0_3
    L5_3 = A1_3
    L6_3 = A2_3
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = A0_3.window
    L3_3 = L3_3.items
    L4_3 = A0_3.key
    L3_3 = L3_3[L4_3]
    if L3_3 then
      L3_3 = A0_3.window
      L3_3 = L3_3.items
      L4_3 = A0_3.key
      L3_3 = L3_3[L4_3]
      L4_3 = A2_3 + 1
      L3_3 = L3_3[L4_3]
    end
    if L3_3 then
      L5_3 = L3_3
      L4_3 = L3_3.get_popup_info
      L4_3 = L4_3(L5_3)
      L5_3 = L3_3.widget
      L6_3 = L5_3
      L5_3 = L5_3.findWidget
      L7_3 = "reward_container"
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = L4_3.reward_type
      L7_3 = L4_1.reward_type
      L7_3 = L7_3.skin_rnd
      if L6_3 == L7_3 then
        L6_3 = A0_3.window
        L6_3 = L6_3.skin_rnd_reward_popup
        L7_3 = L6_3
        L6_3 = L6_3.show
        L8_3 = L5_3
        L9_3 = L4_3
        L10_3 = {}
        L6_3(L7_3, L8_3, L9_3, L10_3)
      else
        L6_3 = L4_3.reward_type
        L7_3 = L4_1.reward_type
        L7_3 = L7_3.relic_rnd
        if L6_3 == L7_3 then
          L6_3 = A0_3.window
          L6_3 = L6_3.relic_rnd_reward_popup
          L7_3 = L6_3
          L6_3 = L6_3.update_info
          L8_3 = L4_3
          L6_3(L7_3, L8_3)
          L6_3 = A0_3.window
          L6_3 = L6_3.relic_rnd_reward_popup
          L6_3 = L6_3.root
          L7_3 = L6_3
          L6_3 = L6_3.show_on_widget
          L8_3 = L5_3
          L6_3(L7_3, L8_3)
        else
          L6_3 = A0_3.window
          L6_3 = L6_3.reward_popup
          L7_3 = L6_3
          L6_3 = L6_3.show
          L8_3 = L3_3.widget
          L9_3 = L8_3
          L8_3 = L8_3.findWidget
          L10_3 = "reward_container"
          L8_3 = L8_3(L9_3, L10_3)
          L10_3 = L3_3
          L9_3 = L3_3.get_popup_info
          L9_3, L10_3 = L9_3(L10_3)
          L6_3(L7_3, L8_3, L9_3, L10_3)
        end
      end
    end
  end
  
  L1_2.onItemClick = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = A0_3.window
    L3_3 = L3_3.items
    L4_3 = A0_3.key
    L3_3 = L3_3[L4_3]
    if L3_3 then
      L3_3 = A0_3.window
      L3_3 = L3_3.items
      L4_3 = A0_3.key
      L3_3 = L3_3[L4_3]
      L4_3 = A2_3 + 1
      L3_3 = L3_3[L4_3]
    end
    L5_3 = L3_3
    L4_3 = L3_3.createWidget
    L6_3 = A1_3
    L7_3 = A2_3
    L8_3 = A0_3.key
    L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
    if not L4_3 then
      L5_3 = nil
      return L5_3
    end
    L6_3 = L4_3
    L5_3 = L4_3.findWidget
    L7_3 = "cell_area"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.onItemClick
      L2_4 = L3_3
      L3_4 = A2_3
      L0_4(L1_4, L2_4, L3_4)
    end
    
    L5_3(L6_3, L7_3)
    return L4_3
  end
  
  L1_2.createWidget = L2_2
  
  function L2_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3
    L5_3 = A2_3
    L4_3 = A2_3.updateWidget
    L6_3 = A1_3
    L4_3(L5_3, L6_3)
  end
  
  L1_2.updateWidget = L2_2
  L2_2 = {}
  A0_2.containers = L2_2
  L2_2 = ipairs
  L3_2 = L12_1
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L10_2 = "_container"
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.findWidget
    L10_2 = "list"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L3_1.setup_scroll_list_as_static_container
    L10_2 = L8_2
    L9_2(L10_2)
    L9_2 = L1_2
    L10_2 = L6_2
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.delegate = L9_2
    L8_2.inheritsPick = true
    L9_2 = A0_2.containers
    L9_2[L6_2] = L7_2
    L10_2 = L7_2
    L9_2 = L7_2.findWidget
    L11_2 = "title"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L7_2.width
    L11_2 = L9_2.textSize
    L11_2 = L11_2.width
    L12_2 = math
    L12_2 = L12_2.ceil
    L13_2 = L10_2 - L11_2
    L13_2 = L13_2 / 2
    L12_2 = L12_2(L13_2)
    L13_2 = MyGUI
    L13_2 = L13_2.IntPoint
    L14_2 = L12_2
    L15_2 = L9_2.top
    L13_2 = L13_2(L14_2, L15_2)
    L9_2.position = L13_2
  end
end

L11_1.setup_ui = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = 2
  L2_2 = 6
  L3_2 = 86
  L4_2 = 20
  L5_2 = ipairs
  L6_2 = L12_1
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.containers
    L10_2 = L10_2[L9_2]
    L11_2 = A0_2.items
    L11_2 = L11_2[L9_2]
    L11_2 = #L11_2
    if 0 < L11_2 then
      L12_2 = L10_2
      L11_2 = L10_2.findWidget
      L13_2 = "list"
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.visible = true
      L12_2 = math
      L12_2 = L12_2.floor
      L13_2 = A0_2.items
      L13_2 = L13_2[L9_2]
      L13_2 = #L13_2
      L13_2 = L13_2 + 4
      L13_2 = L13_2 / 5
      L12_2 = L12_2(L13_2)
      L12_2 = L12_2 * L3_2
      L12_2 = L12_2 + L2_2
      L13_2 = MyGUI
      L13_2 = L13_2.IntPoint
      L14_2 = L10_2.left
      L15_2 = L1_2
      L13_2 = L13_2(L14_2, L15_2)
      L10_2.position = L13_2
      L13_2 = MyGUI
      L13_2 = L13_2.IntSize
      L14_2 = A0_2.area
      L14_2 = L14_2.width
      L14_2 = L14_2 - 18
      L15_2 = L4_2 + L12_2
      L13_2 = L13_2(L14_2, L15_2)
      L10_2.size = L13_2
      L13_2 = MyGUI
      L13_2 = L13_2.IntPoint
      L14_2 = 4
      L15_2 = L4_2
      L13_2 = L13_2(L14_2, L15_2)
      L11_2.position = L13_2
      L13_2 = MyGUI
      L13_2 = L13_2.IntSize
      L14_2 = L10_2.width
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      L11_2.size = L13_2
      L13_2 = L11_2.size
      L11_2.canvasSize = L13_2
      L13_2 = L10_2.height
      L13_2 = L1_2 + L13_2
      L1_2 = L13_2 + L2_2
      L14_2 = L11_2
      L13_2 = L11_2.redrawAllItems
      L13_2(L14_2)
    else
      L10_2.visible = false
    end
  end
  L5_2 = A0_2.area
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = A0_2.area
  L7_2 = L7_2.canvasSize
  L7_2 = L7_2.width
  L8_2 = math
  L8_2 = L8_2.max
  L9_2 = 20
  L10_2 = L1_2 - L2_2
  L10_2 = L10_2 + 2
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2(L9_2, L10_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L5_2.canvasSize = L6_2
end

L11_1.update_content = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.skin_rnd_reward_popup
  if L1_2 then
    L1_2 = A0_2.skin_rnd_reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.relic_rnd_reward_popup
  if L1_2 then
    L1_2 = A0_2.relic_rnd_reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = A0_2.items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = table
    L6_2 = L6_2.sort
    L7_2 = L5_2
    
    function L8_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3
      L2_3 = A0_3.info
      L2_3 = L2_3.level
      L2_3 = L2_3.id
      L3_3 = A1_3.info
      L3_3 = L3_3.level
      L3_3 = L3_3.id
      if L2_3 == L3_3 then
        L4_3 = A0_3.priority
        L5_3 = A1_3.priority
        if L4_3 == L5_3 then
          L4_3 = A0_3.info
          L4_3 = L4_3.priority
          if not L4_3 then
            L4_3 = 0
          end
          L5_3 = A1_3.info
          L5_3 = L5_3.priority
          if not L5_3 then
            L5_3 = 0
          end
          L6_3 = L4_3 > L5_3
          return L6_3
        else
          L4_3 = A0_3.priority
          L5_3 = A1_3.priority
          L4_3 = L4_3 < L5_3
          return L4_3
        end
      else
        L4_3 = L2_3 < L3_3
        return L4_3
      end
    end
    
    L6_2(L7_2, L8_2)
  end
end

L11_1.sort_items = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.guild_battle_pass_rewards
  L2_2 = L1_2
  L1_2 = L1_2.get_defs_list
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = {}
  if A0_2 then
    L4_2 = ipairs
    L5_2 = L1_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.pass_level
      if L9_2 == A0_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L3_2
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      end
    end
  else
    L3_2 = L1_2
  end
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3
    L2_3 = ipairs
    L3_3 = A0_3
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L7_3 = L14_1[L6_3]
      L8_3 = {}
      if L7_3 then
        L9_3 = L7_3
        L10_3 = L14_1
        L11_3 = L3_2
        L9_3 = L9_3(L10_3, L11_3)
        L8_3 = L9_3
      elseif A1_3 then
        L9_3 = L14_1[A1_3]
        L10_3 = L14_1
        L11_3 = L3_2
        L12_3 = L6_3
        L9_3 = L9_3(L10_3, L11_3, L12_3)
        L8_3 = L9_3
      end
      L9_3 = table
      L9_3 = L9_3.sort
      L10_3 = L8_3
      
      function L11_3(A0_4, A1_4)
        local L2_4, L3_4, L4_4
        L2_4 = A0_4.priority
        if not L2_4 then
          L2_4 = A0_4.reward_id
          if not L2_4 then
            L2_4 = 0
          end
        end
        L3_4 = A1_4.priority
        if not L3_4 then
          L3_4 = A1_4.reward_id
          if not L3_4 then
            L3_4 = 0
          end
        end
        L4_4 = L2_4 > L3_4
        return L4_4
      end
      
      L9_3(L10_3, L11_3)
      L9_3 = pairs
      L10_3 = L8_3
      L9_3, L10_3, L11_3 = L9_3(L10_3)
      for L12_3, L13_3 in L9_3, L10_3, L11_3 do
        L14_3 = table
        L14_3 = L14_3.insert
        L15_3 = L2_2
        L16_3 = L13_3
        L14_3(L15_3, L16_3)
      end
    end
  end
  
  L5_2 = L4_2
  L6_2 = L13_1.awards
  L5_2(L6_2)
  L5_2 = L4_2
  L6_2 = L13_1.quants
  L5_2(L6_2)
  L5_2 = L4_2
  L6_2 = L13_1.resources
  L7_2 = "merge_resources"
  L5_2(L6_2, L7_2)
  return L2_2
end

L11_1.get_processed_rewards_by_level = L15_1
return L11_1

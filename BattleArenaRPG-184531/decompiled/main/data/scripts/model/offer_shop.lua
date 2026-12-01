local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.id
  L2_2 = A0_2[L2_2]
  return L2_2
end

L3_1.get_for_donate = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.start_at
  L4_2 = A1_2.end_at
  if L4_2 and A2_2 > L4_2 then
    L5_2 = A2_2 - L3_2
    L6_2 = A1_2.def
    L6_2 = L6_2["repeat"]
    if L6_2 and L6_2 ~= 0 then
      L5_2 = L5_2 % L6_2
      L7_2 = A2_2 - L5_2
      L8_2 = true
      return L7_2, L8_2
    end
  end
  return L3_2
end

L3_1.get_pack_last_started_at = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L5_2 = L3_2.level
  if L4_2 < L5_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.start_at
  if A2_2 < L5_2 then
    L5_2 = L4_2.start_at
    return L5_2
  end
  L5_2 = false
  return L5_2
end

L3_1.get_next_start = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_pack_last_started_at
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = L3_2
  L6_2 = A1_2.def
  L6_2 = L6_2.length
  if L6_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.length
    if 0 < L6_2 then
      L6_2 = A1_2.def
      L6_2 = L6_2.length
      L5_2 = L3_2 + L6_2
  end
  else
    L6_2 = A1_2.end_at
    if L6_2 then
      L5_2 = A1_2.end_at
    end
  end
  L6_2 = L5_2 - A2_2
  L7_2 = L6_2 or L7_2
  if not (0 < L6_2) or not L6_2 then
    L7_2 = 0
  end
  L8_2 = L4_2
  return L7_2, L8_2
end

L3_1.get_pack_time_left = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = pairs
  L4_2 = L2_1.offer_pack_items
  L4_2 = L4_2.by_action_name_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if A1_2 and L6_2 == A1_2 then
      L8_2 = ipairs
      L9_2 = L7_2
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = L12_2.id
        L13_2 = A0_2[L13_2]
        L14_2 = L13_2
        L13_2 = L13_2.need_regenerate_item
        L15_2 = A2_2
        L13_2 = L13_2(L14_2, L15_2)
        if L13_2 then
          L13_2 = true
          return L13_2
        end
      end
    end
  end
  L3_2 = false
  return L3_2
end

L3_1.need_generate_pack = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2.diamond_fund_levels_got
  L3_2[A1_2] = A2_2
end

L3_1.set_diamonds_fund_reward_got = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.diamond_fund_levels_got
  L2_2 = L2_2[A1_2]
  return L2_2
end

L3_1.diamonds_fund_reward_got_at = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = pairs
  L2_2 = A0_2.diamond_fund_levels_got
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.set_diamonds_fund_reward_got
    L8_2 = L4_2
    L9_2 = 0
    L6_2(L7_2, L8_2, L9_2)
  end
end

L3_1.on_diamonds_fund_purchase = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 0
  L2_2 = ipairs
  L3_2 = L2_1.diamond_fund_rewards
  L3_2 = L3_2.by_level_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.donate_id
    L7_2 = A0_2[L7_2]
    L9_2 = L7_2
    L8_2 = L7_2.get_taken
    L8_2 = L8_2(L9_2)
    if L8_2 == 0 then
      return L1_2
    end
    L1_2 = L6_2.level_id
  end
  L2_2 = L2_1.diamond_fund_rewards
  L2_2 = L2_2.by_level_id_sorted
  L2_2 = #L2_2
  return L2_2
end

L3_1.get_diamonds_fund_donate_level = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.diamond_fund_rewards
  L2_2 = L2_2.by_level_id
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L2_1.offer_pack_items
    L3_2 = L3_2.by_action_name
    L3_2 = L3_2.offer_shop_diamonds_fund
    L4_2 = L2_2.donate_id
    L5_2 = ipairs
    L6_2 = L3_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.id
      if L10_2 == L4_2 then
        return L9_2
      end
    end
  end
end

L3_1.get_diamonds_fund_offer_def = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = L2_1.diamond_fund_rewards
  L4_2 = L4_2.by_level_id
  L4_2 = L4_2[A1_2]
  if L4_2 then
    L5_2 = A0_2.root
    L5_2 = L5_2.user
    L5_2 = L5_2.team
    L5_2 = L5_2.level
    L6_2 = {}
    L7_2 = {}
    if not A2_2 then
      A2_2 = 2
    end
    L8_2 = ipairs
    L9_2 = L4_2.variants
    L9_2 = L9_2.by_n_sorted
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = {}
      L14_2 = L1_1.reward_type
      L14_2 = L14_2.gems
      L13_2.type = L14_2
      L14_2 = L12_2.gems
      L13_2.amount = L14_2
      L14_2 = L12_2.level
      L13_2.level = L14_2
      L14_2 = L12_2.level
      if L5_2 >= L14_2 then
        if not A3_2 then
          L15_2 = A0_2
          L14_2 = A0_2.diamonds_fund_reward_got_at
          L16_2 = L12_2.level
          L14_2 = L14_2(L15_2, L16_2)
        end
        if L14_2 == 0 then
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = L6_2
          L16_2 = L13_2
          L14_2(L15_2, L16_2)
        end
      else
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L7_2
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
      end
    end
    L8_2 = #L7_2
    if A2_2 > L8_2 then
      L8_2 = L0_1.at_index_or_last
      L9_2 = L4_2.variants
      L9_2 = L9_2.by_n_sorted
      L8_2 = L8_2(L9_2)
      L9_2 = 5
      L10_2 = L8_2.level
      L10_2 = L10_2 + L9_2
      L11_2 = math
      L11_2 = L11_2.huge
      L12_2 = L9_2
      for L13_2 = L10_2, L11_2, L12_2 do
        L14_2 = {}
        L15_2 = L8_2.gems
        L14_2.amount = L15_2
        L14_2.level = L13_2
        L15_2 = L1_1.reward_type
        L15_2 = L15_2.gems
        L14_2.type = L15_2
        if L5_2 >= L13_2 then
          if not A3_2 then
            L16_2 = A0_2
            L15_2 = A0_2.diamonds_fund_reward_got_at
            L17_2 = L13_2
            L15_2 = L15_2(L16_2, L17_2)
          end
          if L15_2 == 0 then
            L15_2 = table
            L15_2 = L15_2.insert
            L16_2 = L6_2
            L17_2 = L14_2
            L15_2(L16_2, L17_2)
          end
        else
          L15_2 = table
          L15_2 = L15_2.insert
          L16_2 = L7_2
          L17_2 = L14_2
          L15_2(L16_2, L17_2)
          L15_2 = #L7_2
          if L15_2 == A2_2 then
            break
          end
        end
      end
    end
    L8_2 = {}
    L8_2.available_rewards = L6_2
    L9_2 = L0_1.extend_list
    L10_2 = L0_1.copy
    L11_2 = L6_2
    L10_2 = L10_2(L11_2)
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.all_rewards = L9_2
    return L8_2
  end
end

L3_1.get_diamonds_fund_rewards = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  L3_2 = assert
  L4_2 = L2_1.actions
  L4_2 = L4_2.by_name
  L4_2 = L4_2.offer_shop_diamonds_fund
  L3_2 = L3_2(L4_2)
  L2_2.pack_def = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_diamonds_fund_donate_level
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.donate_level = L3_2
  L5_2 = A0_2
  L4_2 = A0_2.get_diamonds_fund_offer_def
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.offer_def = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_diamonds_fund_offer_def
  L6_2 = L3_2 + 1
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.next_offer_def = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_diamonds_fund_rewards
  L6_2 = L3_2
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L2_2.rewards = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_diamonds_fund_rewards
  L6_2 = L3_2 + 1
  L7_2 = A1_2
  L8_2 = true
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L2_2.next_rewards = L4_2
  return L2_2
end

L3_1.get_diamonds_fund_data = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A1_2
  L5_2 = "_fund_levels_got"
  L4_2 = L4_2 .. L5_2
  L4_2 = A0_2[L4_2]
  L4_2[A2_2] = A3_2
end

L3_1.set_res_fund_reward_got = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A1_2
  L4_2 = "_fund_levels_got"
  L3_2 = L3_2 .. L4_2
  L3_2 = A0_2[L3_2]
  L3_2 = L3_2[A2_2]
  return L3_2
end

L3_1.res_fund_reward_got_at = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2
  L3_2 = "_fund_levels_got"
  L2_2 = L2_2 .. L3_2
  L2_2 = A0_2[L2_2]
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.set_res_fund_reward_got
    L10_2 = A1_2
    L11_2 = L6_2
    L12_2 = 0
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
end

L3_1.on_res_fund_purchase = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = 0
  L3_2 = A1_2
  L4_2 = "_fund_rewards"
  L3_2 = L3_2 .. L4_2
  L3_2 = L2_1[L3_2]
  L3_2 = L3_2.by_level_id_sorted
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.donate_id
    L9_2 = A0_2[L9_2]
    L11_2 = L9_2
    L10_2 = L9_2.get_taken
    L10_2 = L10_2(L11_2)
    if L10_2 == 0 then
      return L2_2
    end
    L2_2 = L8_2.level_id
  end
  L4_2 = #L3_2
  return L4_2
end

L3_1.get_res_fund_donate_level = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2
  L4_2 = "_fund_rewards"
  L3_2 = L3_2 .. L4_2
  L3_2 = L2_1[L3_2]
  L3_2 = L3_2.by_level_id
  L3_2 = L3_2[A2_2]
  if L3_2 then
    L4_2 = L2_1.offer_pack_items
    L4_2 = L4_2.by_action_name
    L5_2 = "offer_shop_"
    L6_2 = A1_2
    L7_2 = "_fund"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L4_2 = L4_2[L5_2]
    L5_2 = L3_2.donate_id
    L6_2 = ipairs
    L7_2 = L4_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.id
      if L11_2 == L5_2 then
        return L10_2
      end
    end
  end
end

L3_1.get_res_fund_offer_def = L4_1
L4_1 = {}
L5_1 = L1_1.reward_type
L5_1 = L5_1.energy
L4_1.energy = L5_1
L5_1 = L1_1.reward_type
L5_1 = L5_1.paragon_mana
L4_1.mana = L5_1
L5_1 = L1_1.reward_type
L5_1 = L5_1.essence
L4_1.essence = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = assert
  L2_2 = L4_1[A0_2]
  return L1_2(L2_2)
end

L3_1.get_fund_reward_type = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L5_2 = A1_2
  L6_2 = "_fund_rewards"
  L5_2 = L5_2 .. L6_2
  L5_2 = L2_1[L5_2]
  L5_2 = L5_2.by_level_id
  L5_2 = L5_2[A2_2]
  if L5_2 then
    L6_2 = A0_2.root
    L6_2 = L6_2.user
    L6_2 = L6_2.team
    L6_2 = L6_2.level
    L7_2 = {}
    L8_2 = {}
    if not A3_2 then
      A3_2 = 2
    end
    L9_2 = L3_1.get_fund_reward_type
    L10_2 = A1_2
    L9_2 = L9_2(L10_2)
    L10_2 = ipairs
    L11_2 = L5_2.variants
    L11_2 = L11_2.by_n_sorted
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = {}
      L15_2.type = L9_2
      L16_2 = L14_2[A1_2]
      L15_2.amount = L16_2
      L16_2 = L14_2.level
      L15_2.level = L16_2
      L16_2 = L14_2.level
      if L6_2 >= L16_2 then
        if not A4_2 then
          L17_2 = A0_2
          L16_2 = A0_2.res_fund_reward_got_at
          L18_2 = A1_2
          L19_2 = L14_2.level
          L16_2 = L16_2(L17_2, L18_2, L19_2)
        end
        if L16_2 == 0 then
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L7_2
          L18_2 = L15_2
          L16_2(L17_2, L18_2)
        end
      else
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L8_2
        L18_2 = L15_2
        L16_2(L17_2, L18_2)
      end
    end
    L10_2 = #L8_2
    if A3_2 > L10_2 then
      L10_2 = L0_1.at_index_or_last
      L11_2 = L5_2.variants
      L11_2 = L11_2.by_n_sorted
      L10_2 = L10_2(L11_2)
      L11_2 = 5
      L12_2 = L10_2.level
      L12_2 = L12_2 + L11_2
      L13_2 = math
      L13_2 = L13_2.huge
      L14_2 = L11_2
      for L15_2 = L12_2, L13_2, L14_2 do
        L16_2 = {}
        L17_2 = L10_2[A1_2]
        L16_2.amount = L17_2
        L16_2.level = L15_2
        L16_2.type = L9_2
        if L6_2 >= L15_2 then
          if not A4_2 then
            L18_2 = A0_2
            L17_2 = A0_2.res_fund_reward_got_at
            L19_2 = A1_2
            L20_2 = L15_2
            L17_2 = L17_2(L18_2, L19_2, L20_2)
          end
          if L17_2 == 0 then
            L17_2 = table
            L17_2 = L17_2.insert
            L18_2 = L7_2
            L19_2 = L16_2
            L17_2(L18_2, L19_2)
          end
        else
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L8_2
          L19_2 = L16_2
          L17_2(L18_2, L19_2)
          L17_2 = #L8_2
          if L17_2 == A3_2 then
            break
          end
        end
      end
    end
    L10_2 = {}
    L10_2.available_rewards = L7_2
    L11_2 = L0_1.extend_list
    L12_2 = L0_1.copy
    L13_2 = L7_2
    L12_2 = L12_2(L13_2)
    L13_2 = L8_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.all_rewards = L11_2
    return L10_2
  end
end

L3_1.get_res_fund_rewards = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = {}
  L4_2 = assert
  L5_2 = L2_1.actions
  L5_2 = L5_2.by_name
  L6_2 = "offer_shop_"
  L7_2 = A1_2
  L8_2 = "_fund"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L3_2.pack_def = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_res_fund_donate_level
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = 0
  end
  L3_2.donate_level = L4_2
  L6_2 = A0_2
  L5_2 = A0_2.get_res_fund_offer_def
  L7_2 = A1_2
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L3_2.offer_def = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.get_res_fund_offer_def
  L7_2 = A1_2
  L8_2 = L4_2 + 1
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L3_2.next_offer_def = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.get_res_fund_rewards
  L7_2 = A1_2
  L8_2 = L4_2
  L9_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L3_2.rewards = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.get_res_fund_rewards
  L7_2 = A1_2
  L8_2 = L4_2 + 1
  L9_2 = A2_2
  L10_2 = true
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L3_2.next_rewards = L5_2
  return L3_2
end

L3_1.get_res_fund_data = L5_1
return L3_1

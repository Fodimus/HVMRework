local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = require
L5_1 = "model.waterfall_offer.offer_item"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.waterfall_offer_pet
  L1_2 = L1_2.by_id
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L3_1.get_offer_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.available
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.def
    L4_2 = A0_2
    L3_2 = A0_2.get_user_donate_type
    L5_2 = A1_2
    L6_2 = L2_2.donate_days
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = ipairs
    L5_2 = L2_1.waterfall_offer_pet
    L5_2 = L5_2.by_id_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.donate_activity
      if L9_2 == L3_2 then
        L9_2 = L8_2.id
        return L9_2
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L3_1.find_offer = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.exec_time
  L4_2 = A0_2.def
  L5_2 = L2_1.waterfall_offer_pet
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A2_2]
  if L5_2 then
    A0_2.id = A2_2
    A0_2.start_at = L3_2
    L6_2 = A0_2.start_count
    L6_2 = L6_2 + 1
    A0_2.start_count = L6_2
    A0_2.completed = 0
    A0_2.rewards_id = 0
    L6_2 = true
    return L6_2
  end
  L6_2 = false
  return L6_2
end

L3_1.start = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L5_2 = A0_2
  L4_2 = A0_2.get_rewards
  L4_2, L5_2 = L4_2(L5_2)
  L6_2 = tonumber
  L7_2 = A0_2.rewards_id
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2[L6_2]
  if not L7_2 then
    return
  end
  L8_2 = ipairs
  L9_2 = L4_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.category
    if L13_2 == "soul_stones" then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2.rewards
      L15_2 = {}
      L16_2 = L12_2.type
      L15_2.type = L16_2
      L16_2 = L12_2.amount
      L15_2.amount = L16_2
      L16_2 = L7_2.hero_stone
      L15_2.id = L16_2
      L13_2(L14_2, L15_2)
    else
      L13_2 = L12_2.category
      if L13_2 == "pet_soul_stones" then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A2_2.rewards
        L15_2 = {}
        L16_2 = L12_2.type
        L15_2.type = L16_2
        L16_2 = L12_2.amount
        L15_2.amount = L16_2
        L16_2 = L7_2.pet_stone
        L15_2.id = L16_2
        L13_2(L14_2, L15_2)
      else
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A2_2.rewards
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  A0_2.completed = 1
end

L3_1.do_purchase = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = L2_1.waterfall_offer_pet
  L3_2 = L3_2.by_id
  L4_2 = A0_2.id
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L1_2
    L6_2 = {}
    L7_2 = L0_1.reward_type
    L7_2 = L7_2.item
    L6_2.type = L7_2
    L7_2 = L3_2.soul_stones
    L6_2.amount = L7_2
    L6_2.category = "soul_stones"
    L4_2(L5_2, L6_2)
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L1_2
    L6_2 = {}
    L7_2 = L0_1.reward_type
    L7_2 = L7_2.item
    L6_2.type = L7_2
    L7_2 = L3_2.pet_soul_stones
    L6_2.amount = L7_2
    L6_2.category = "pet_soul_stones"
    L4_2(L5_2, L6_2)
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = L1_2
    L6_2 = {}
    L7_2 = L0_1.reward_type
    L7_2 = L7_2.pet_fragments
    L6_2.type = L7_2
    L7_2 = L3_2.pet_fragments
    L6_2.amount = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = 1
    L5_2 = L3_2.variants
    L5_2 = #L5_2
    L5_2 = L5_2 - 1
    L6_2 = 2
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = {}
      L11_2 = L3_2.variants
      L11_2 = L11_2[L7_2]
      L10_2.hero_stone = L11_2
      L11_2 = L3_2.variants
      L12_2 = L7_2 + 1
      L11_2 = L11_2[L12_2]
      L10_2.pet_stone = L11_2
      L8_2(L9_2, L10_2)
    end
  end
  L4_2 = L1_2
  L5_2 = L2_2
  return L4_2, L5_2
end

L3_1.get_rewards = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.reward_id
  A0_2.rewards_id = L2_2
end

L3_1.set_donate_info = L4_1
return L3_1

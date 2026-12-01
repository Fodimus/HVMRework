local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.actions.newbie_packs_offer"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L1_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)
L5_1 = 86400

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.settings
  L1_2 = L1_2.three_days_package_all
  if L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = A0_2.def
  L1_2 = L1_2.donate_unlock
  if L1_2 then
    L2_2 = A0_2.parent
    L2_2 = L2_2[L1_2]
    L4_2 = L2_2
    L3_2 = L2_2.is_solded
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = false
      return L3_2
    end
  end
  L2_2 = true
  return L2_2
end

L4_1.is_unlocked = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.def
  L1_2 = L1_2.id
  L2_2 = A0_2.root
  L2_2 = L2_2.donate
  L2_2 = L2_2[L1_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_last_purchased_at
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L4_2 = L4_2.actions
  L4_2 = L4_2.tree_days_offer
  L5_2 = L4_2
  L4_2 = L4_2.get_active_def
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L4_2.start_at
    L5_2 = L3_2 >= L5_2
    return L5_2
  end
  L5_2 = false
  return L5_2
end

L4_1.is_solded = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.root
  L1_2 = L1_2.actions
  L1_2 = L1_2.tree_days_offer
  L2_2 = L1_2
  L1_2 = L1_2.get_active_def
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = L1_2.packs_id
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.id
    if L8_2 == L9_2 then
      L3_2 = L7_2
    end
  end
  if L3_2 then
    L4_2 = ipairs
    L5_2 = A0_2.def
    L5_2 = L5_2.variants
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.extra_idx
      if not L9_2 then
        L9_2 = 1
      end
      L10_2 = L2_2[L9_2]
      if not L10_2 then
        L10_2 = {}
        L2_2[L9_2] = L10_2
      end
      L10_2 = {}
      L11_2 = L8_2.type
      L10_2.type = L11_2
      L11_2 = L8_2.id
      L10_2.id = L11_2
      L11_2 = L8_2.amount
      L10_2.amount = L11_2
      L11_2 = L8_2.tag
      L10_2.tag = L11_2
      L11_2 = L8_2.variants
      L10_2.variants = L11_2
      L11_2 = nil
      L12_2 = L10_2.type
      L13_2 = L0_1.reward_type
      L13_2 = L13_2.item
      if L12_2 == L13_2 then
        L12_2 = L10_2.id
        if not L12_2 then
          L12_2 = L8_2.tag
          if L12_2 then
            L12_2 = L8_2.tag
            if L12_2 ~= "" then
              L12_2 = L1_2.units_id
              L12_2 = L12_2[L3_2]
              L10_2.id = L12_2
            end
          end
        end
      else
        L12_2 = L10_2.type
        L13_2 = L0_1.reward_type
        L13_2 = L13_2.skin
        if L12_2 == L13_2 then
          L12_2 = L10_2.id
          if not L12_2 then
            L12_2 = L8_2.tag
            if L12_2 then
              L12_2 = L8_2.tag
              if L12_2 ~= "" then
                L12_2 = L1_2.skins_id
                L12_2 = L12_2[L3_2]
                L10_2.id = L12_2
              end
            end
          end
          L12_2 = L3_1.skins
          L12_2 = L12_2.by_id
          L13_2 = L10_2.id
          L12_2 = L12_2[L13_2]
          L13_2 = L12_2 or L13_2
          if L12_2 then
            L13_2 = A0_2.root
            L13_2 = L13_2.heroes
            L14_2 = L12_2.hero_id
            L13_2 = L13_2[L14_2]
          end
          L14_2 = L13_2 or L14_2
          if L13_2 then
            L15_2 = L13_2
            L14_2 = L13_2.is_unlocked
            L14_2 = L14_2(L15_2)
          end
          if L14_2 then
            L15_2 = {}
            L16_2 = L0_1.reward_type
            L16_2 = L16_2.item
            L15_2.type = L16_2
            L17_2 = L13_2
            L16_2 = L13_2.get_stones_for_open
            L16_2 = L16_2(L17_2)
            L15_2.amount = L16_2
            L16_2 = L3_1.units
            L16_2 = L16_2.by_id
            L17_2 = L12_2.hero_id
            L16_2 = L16_2[L17_2]
            L16_2 = L16_2.soul_stone_id
            L15_2.id = L16_2
            L11_2 = L15_2
          else
            L15_2 = {}
            L16_2 = L0_1.reward_type
            L16_2 = L16_2.hero
            L15_2.type = L16_2
            L16_2 = L12_2.hero_id
            L15_2.id = L16_2
            L11_2 = L15_2
          end
        end
      end
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L2_2[L9_2]
      L14_2 = L10_2
      L12_2(L13_2, L14_2)
      if L11_2 then
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L2_2[L9_2]
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
      end
    end
  end
  return L2_2
end

L4_1.get_days_rewards = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.tree_days_offer
  L3_2 = L2_2.local_started_at
  if 1 < A1_2 and L3_2 == 0 then
    L4_2 = math
    L3_2 = L4_2.huge
  end
  L4_2 = 1
  L5_2 = A1_2 - 1
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L5_1
    L3_2 = L3_2 + L8_2
  end
  return L3_2
end

L4_1.get_unlock_time = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.tree_days_offer
  L6_2 = L4_2
  L5_2 = L4_2.is_active
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "tree_days_offer is not active now: "
    L7_2 = A3_2
    L5_2(L6_2, L7_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.is_available
  L5_2, L6_2 = L5_2(L6_2)
  if not L5_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "tree_days_pack is not available for purchase: "
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    return
  end
  L8_2 = L4_2
  L7_2 = L4_2.do_purchase
  L9_2 = A1_2
  L10_2 = A3_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_days_rewards
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L9_2 = pairs
  L10_2 = L7_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L8_2
    L16_2 = {}
    L16_2.day = L12_2
    L16_2.rewards = L13_2
    L14_2(L15_2, L16_2)
  end
  L9_2 = table
  L9_2 = L9_2.sort
  L10_2 = L8_2
  
  function L11_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.day
    L3_3 = A1_3.day
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = A0_2
    L14_2 = A0_2.day_available
    L16_2 = L13_2.day
    L17_2 = A3_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    if L14_2 then
      L15_2 = A0_2
      L14_2 = A0_2.is_taken
      L16_2 = L13_2.day
      L14_2 = L14_2(L15_2, L16_2)
      if not L14_2 then
        L15_2 = A0_2
        L14_2 = A0_2.on_take_reward
        L16_2 = L13_2.day
        L14_2(L15_2, L16_2)
        L14_2 = ipairs
        L15_2 = L13_2.rewards
        if not L15_2 then
          L15_2 = {}
        end
        L14_2, L15_2, L16_2 = L14_2(L15_2)
        for L17_2, L18_2 in L14_2, L15_2, L16_2 do
          L20_2 = A0_2
          L19_2 = A0_2.do_take_reward
          L21_2 = A1_2
          L22_2 = A2_2
          L23_2 = L18_2
          L19_2(L20_2, L21_2, L22_2, L23_2)
        end
      end
    else
      break
    end
  end
end

L4_1.do_purchase = L6_1
return L4_1

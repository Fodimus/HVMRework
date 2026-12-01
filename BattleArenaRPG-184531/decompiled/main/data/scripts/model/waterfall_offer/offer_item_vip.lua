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
  L1_2 = L2_1.waterfall_offer_vip_levels
  L1_2 = L1_2.by_vip_level
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L3_1.get_offer_def = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2
  L4_2 = A0_2.available
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = L2_1.waterfall_offer_vip_levels
    L4_2 = L4_2.by_vip_level_sorted
    L4_2 = #L4_2
    L5_2 = 1
    L6_2 = -1
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = L2_1.waterfall_offer_vip_levels
      L8_2 = L8_2.by_vip_level_sorted
      L8_2 = L8_2[L7_2]
      L9_2 = L8_2.vip_level
      if A2_2 >= L9_2 then
        L9_2 = L8_2.vip_level
        L10_2 = A0_2.id
        if L9_2 > L10_2 then
          L9_2 = L8_2.vip_level
          L10_2 = A3_2 or L10_2
          if not A3_2 then
            L10_2 = 0
          end
          if L9_2 > L10_2 then
            L9_2 = L8_2.vip_level
            if L9_2 then
              goto lbl_31
            end
          end
        end
        L9_2 = nil
        ::lbl_31::
        return L9_2
      end
    end
  end
  L4_2 = nil
  return L4_2
end

L3_1.find_offer = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.stats
  L1_2 = L1_2.vip_level
  L2_2 = L2_1.waterfall_offer_vip_levels
  L2_2 = L2_2.by_vip_level_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L2_1.waterfall_offer_vip_levels
    L6_2 = L6_2.by_vip_level_sorted
    L6_2 = L6_2[L5_2]
    L7_2 = L6_2.vip_level
    if L1_2 >= L7_2 then
      L7_2 = L6_2.vip_level
      return L7_2
    end
  end
end

L3_1.find_offer_by_level = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.available
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.id
    if L1_2 == 0 then
      L2_2 = A0_2
      L1_2 = A0_2.find_offer_by_level
      return L1_2(L2_2)
    end
  end
end

L3_1.find_retro_offer = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.def
  if L2_2 then
    L3_2 = L2_2.disabled
    if not L3_2 then
      goto lbl_9
    end
  end
  L3_2 = nil
  do return L3_2 end
  ::lbl_9::
  L3_2 = L2_1.waterfall_offer_vip_seasons
  if not L3_2 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = L3_2.by_id_sorted
  L4_2 = #L4_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2.by_id_sorted
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.start_at
    if A1_2 > L9_2 then
      L9_2 = L8_2.start_at
      L10_2 = L8_2.length
      L9_2 = L9_2 + L10_2
      if A1_2 < L9_2 then
        L9_2 = L8_2.id
        L10_2 = A0_2.season_id
        if L9_2 > L10_2 then
          L10_2 = A0_2
          L9_2 = A0_2.find_offer_by_level
          L9_2 = L9_2(L10_2)
          L10_2 = L8_2.id
          return L9_2, L10_2
        end
      end
    end
  end
  L4_2 = nil
  return L4_2
end

L3_1.find_season_offer = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.exec_time
  L5_2 = A0_2.def
  L6_2 = L2_1.waterfall_offer_vip_levels
  L6_2 = L6_2.by_vip_level
  L6_2 = L6_2[A2_2]
  if L6_2 then
    A0_2.id = A2_2
    A0_2.start_at = L4_2
    if A3_2 then
      A0_2.season_id = A3_2
    else
      L7_2 = A0_2.start_count
      L7_2 = L7_2 + 1
      A0_2.start_count = L7_2
    end
    A0_2.completed = 0
    L7_2 = true
    return L7_2
  end
  L7_2 = false
  return L7_2
end

L3_1.start = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A0_2
  L4_2 = A0_2.get_rewards
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A2_2.rewards
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  A0_2.completed = 1
end

L3_1.do_purchase = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = L2_1.waterfall_offer_vip_levels
  L2_2 = L2_2.by_vip_level
  L3_2 = A0_2.id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = L1_2
    L5_2 = {}
    L6_2 = L0_1.reward_type
    L6_2 = L6_2.gems
    L5_2.type = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.get_vip_bonus_gems
    L8_2 = L2_2.gems
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.amount = L6_2
    L3_2(L4_2, L5_2)
  end
  return L1_2
end

L3_1.get_rewards = L4_1
return L3_1

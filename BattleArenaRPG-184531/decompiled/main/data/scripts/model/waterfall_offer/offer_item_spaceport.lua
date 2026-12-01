local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = 1672444800
L4_1 = 1672531200
L5_1 = L1_1.class
L6_1 = require
L7_1 = "model.waterfall_offer.offer_item"
L6_1, L7_1 = L6_1(L7_1)
L5_1 = L5_1(L6_1, L7_1)

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.waterfall_offer_spaceport
  L1_2 = L1_2.by_id
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L5_1.get_offer_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.def
  L4_2 = A0_2
  L3_2 = A0_2.get_user_donate_type
  L5_2 = A1_2
  L6_2 = L2_2.donate_days
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L2_1.waterfall_offer_spaceport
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

L5_1.find_offer_by_donate_type = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.available
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.start_count
    if 1 <= L2_2 then
      L2_2 = L3_1
      if not (A1_2 < L2_2) then
        L2_2 = L4_1
        if not (A1_2 > L2_2) then
          goto lbl_16
        end
      end
      L2_2 = nil
      return L2_2
    end
    ::lbl_16::
    L3_2 = A0_2
    L2_2 = A0_2.find_offer_by_donate_type
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end
  L2_2 = nil
  return L2_2
end

L5_1.find_offer = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.check_area_unlock
  L4_2 = "spaceport"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = A0_2.def
  if L2_2 then
    L3_2 = L2_2.disabled
    if not L3_2 then
      goto lbl_18
    end
  end
  L3_2 = nil
  do return L3_2 end
  ::lbl_18::
  L3_2 = L2_1.waterfall_offer_spaceport_seasons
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
          L9_2 = A0_2.find_offer_by_donate_type
          L11_2 = A1_2
          L9_2 = L9_2(L10_2, L11_2)
          L10_2 = L8_2.id
          return L9_2, L10_2
        end
      end
    end
  end
  L4_2 = nil
  return L4_2
end

L5_1.find_season_offer = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.exec_time
  L5_2 = A0_2.def
  L6_2 = L2_1.waterfall_offer_spaceport
  L6_2 = L6_2.by_id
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

L5_1.start = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A0_2
  L4_2 = A0_2.get_rewards
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L0_1.extra_reward_type
    L11_2 = L11_2.spaceport_attempts
    if L10_2 == L11_2 then
      L10_2 = A1_2.ds
      L10_2 = L10_2.user
      L10_2 = L10_2.spaceport
      L12_2 = L10_2
      L11_2 = L10_2.add_bonus_resets
      L13_2 = L9_2.amount
      L11_2(L12_2, L13_2)
      L11_2 = L9_2.amount
      A2_2.waterfall_spaceport_attempts = L11_2
    else
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A2_2.rewards
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  A0_2.completed = 1
end

L5_1.do_purchase = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = L2_1.waterfall_offer_spaceport
  L2_2 = L2_2.by_id
  L3_2 = A0_2.id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = L1_2
    L5_2 = {}
    L6_2 = L0_1.extra_reward_type
    L6_2 = L6_2.spaceport_attempts
    L5_2.type = L6_2
    L6_2 = L2_2.spaceport_attempts
    L5_2.amount = L6_2
    L3_2(L4_2, L5_2)
    L3_2 = L2_2.gems
    if L3_2 then
      L3_2 = L2_2.gems
      if 0 < L3_2 then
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
    end
  end
  return L1_2
end

L5_1.get_rewards = L6_1
return L5_1

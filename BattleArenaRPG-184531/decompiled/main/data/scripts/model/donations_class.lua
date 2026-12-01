local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1()
  local L0_2, L1_2
  L0_2 = L2_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L3_1.day_reset_time = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_begin_of_local_day
  L5_2 = A0_2.day_reset_time
  L5_2 = L5_2()
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_begin_of_local_day
  L6_2 = A0_2.day_reset_time
  L6_2 = L6_2()
  L7_2 = A0_2.info
  L7_2 = L7_2.last_subscr_chest_taken_at
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L3_2 <= L4_2 then
    L5_2 = L0_1.subscription_chest_state
    L5_2 = L5_2.taken
    L6_2 = false
    return L5_2, L6_2
  end
  L5_2 = true
  L6_2 = {}
  L7_2 = pairs
  L8_2 = L2_1.donate
  L8_2 = L8_2.by_id
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.type
    L13_2 = L0_1.donate_type
    L13_2 = L13_2.energy_subscribe
    if L12_2 ~= L13_2 then
      L12_2 = L11_2.type
      L13_2 = L0_1.donate_type
      L13_2 = L13_2.legend_subscribe
      if L12_2 ~= L13_2 then
        goto lbl_68
      end
    end
    L12_2 = L11_2.disabled
    if not L12_2 then
      L12_2 = A0_2[L10_2]
      L13_2 = L12_2
      L12_2 = L12_2.state
      L14_2 = A1_2
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L0_1.donate_state
      L13_2 = L13_2.disabled
      if L12_2 ~= L13_2 then
        L13_2 = L11_2.length
        L14_2 = L11_2.length
        L14_2 = L6_2[L14_2]
        if not L14_2 then
          L14_2 = {}
        end
        L6_2[L13_2] = L14_2
        L13_2 = L11_2.type
        L14_2 = L0_1.donate_type
        L14_2 = L14_2.legend_subscribe
        if L13_2 == L14_2 then
          L13_2 = L11_2.length
          L13_2 = L6_2[L13_2]
          L13_2.legend_id = L10_2
        else
          L13_2 = L11_2.length
          L13_2 = L6_2[L13_2]
          L13_2.energy_id = L10_2
        end
      end
    end
    ::lbl_68::
    L12_2 = L11_2.type
    L13_2 = L0_1.donate_type
    L13_2 = L13_2.subscribe
    if L12_2 == L13_2 then
      L12_2 = L11_2.disabled
      if not L12_2 then
        L12_2 = true
        L13_2 = L2_1.subscription_upgrade
        L13_2 = L13_2.by_base_id
        L14_2 = L11_2.id
        L13_2 = L13_2[L14_2]
        if L13_2 then
          L14_2 = L13_2.upgrade_id
          L14_2 = A0_2[L14_2]
          L15_2 = L14_2
          L14_2 = L14_2.state
          L16_2 = A1_2
          L14_2 = L14_2(L15_2, L16_2)
          L15_2 = L0_1.donate_state
          L15_2 = L15_2.active
          L12_2 = L14_2 ~= L15_2
        end
        L14_2 = L2_1.subscription_upgrade
        L14_2 = L14_2.by_upgrade_id
        L15_2 = L11_2.id
        L13_2 = L14_2[L15_2]
        if L13_2 then
          L14_2 = A0_2[L10_2]
          L15_2 = L14_2
          L14_2 = L14_2.state
          L16_2 = A1_2
          L14_2 = L14_2(L15_2, L16_2)
          L15_2 = L0_1.donate_state
          L15_2 = L15_2.active
          L12_2 = L14_2 == L15_2
        end
        if L12_2 then
          L14_2 = A0_2[L10_2]
          L15_2 = L14_2
          L14_2 = L14_2.state
          L16_2 = A1_2
          L14_2 = L14_2(L15_2, L16_2)
          L15_2 = L0_1.donate_state
          L15_2 = L15_2.disabled
          L12_2 = L14_2 ~= L15_2
        end
        if L12_2 then
          L14_2 = L11_2.length
          L15_2 = L11_2.length
          L15_2 = L6_2[L15_2]
          if not L15_2 then
            L15_2 = {}
          end
          L6_2[L14_2] = L15_2
          L14_2 = L11_2.length
          L14_2 = L6_2[L14_2]
          L14_2.gems_id = L10_2
        end
      end
    end
  end
  L7_2 = pairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A0_2
    L12_2 = A0_2.donation_subscribe_active
    L14_2 = A1_2
    L15_2 = L11_2.gems_id
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    if not L12_2 then
      L13_2 = A0_2
      L12_2 = A0_2.donation_subscribe_active
      L14_2 = A1_2
      L15_2 = L11_2.energy_id
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      if not L12_2 then
        L13_2 = A0_2
        L12_2 = A0_2.donation_subscribe_active
        L14_2 = A1_2
        L15_2 = L11_2.legend_id
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        if not L12_2 then
          L12_2 = L0_1.subscription_chest_state
          L12_2 = L12_2.disabled
          L13_2 = false
          return L12_2, L13_2
        end
      end
    end
    L13_2 = A0_2
    L12_2 = A0_2.donation_quest_taken
    L14_2 = L11_2.gems_id
    L12_2 = L12_2(L13_2, L14_2)
    if not L12_2 then
      L13_2 = A0_2
      L12_2 = A0_2.donation_quest_taken
      L14_2 = L11_2.energy_id
      L12_2 = L12_2(L13_2, L14_2)
      if not L12_2 then
        L13_2 = A0_2
        L12_2 = A0_2.donation_quest_taken
        L14_2 = L11_2.legend_id
        L12_2 = L12_2(L13_2, L14_2)
        if not L12_2 then
          L5_2 = false
        end
      end
    end
  end
  L7_2 = L0_1.subscription_chest_state
  L7_2 = L7_2.available
  L8_2 = L5_2
  return L7_2, L8_2
end

L3_1.get_subscriptions_chest_state = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  if A2_2 then
    L3_2 = A0_2[A2_2]
    L4_2 = L3_2
    L3_2 = L3_2.state
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L0_1.donate_state
    L4_2 = L4_2.active
    L4_2 = L3_2 == L4_2
    return L4_2
  end
  L3_2 = false
  return L3_2
end

L3_1.donation_subscribe_active = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A0_2.root
    L2_2 = L2_2.quests_daily
    L3_2 = L2_2
    L2_2 = L2_2.is_donation_quest_taken
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end
  L2_2 = false
  return L2_2
end

L3_1.donation_quest_taken = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = L2_1.donate
  L2_2 = L2_2.by_id
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2[L4_2]
    L6_2 = L6_2.last_purchased_at
    if L6_2 ~= 0 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L3_1.any_donated = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 0
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.last_purchased_at
    if L1_2 < L7_2 then
      L1_2 = L6_2.last_purchased_at
    end
  end
  return L1_2
end

L3_1.last_donate_at = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  if not A2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = nil
  L4_2 = {}
  L5_2 = pairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.last_purchased_at
    L11_2 = A1_2 - A2_2
    if L10_2 > L11_2 then
      L10_2 = L2_1.donate
      L10_2 = L10_2.by_id
      L11_2 = L9_2.id
      L10_2 = L10_2[L11_2]
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = {}
      L14_2 = L10_2.price
      L13_2.price = L14_2
      L11_2(L12_2, L13_2)
    end
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.price
    L3_3 = A1_3.price
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = L4_2[1]
  if L5_2 then
    L5_2 = L4_2[1]
    L3_2 = L5_2.price
  end
  return L3_2
end

L3_1.get_period_price = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = pairs
  L4_2 = L2_1.donate
  L4_2 = L4_2.by_id
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.donate_bonus_stages_def
    L9_2 = A0_2[L6_2]
    L10_2 = L9_2
    L9_2 = L9_2.state
    L11_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2)
    if L8_2 then
      L10_2 = L0_1.donate_state
      L10_2 = L10_2.disabled
      if L9_2 ~= L10_2 then
        L10_2 = A2_2.model
        L10_2 = L10_2.donate_bonuses
        L11_2 = L8_2.id
        L10_2 = L10_2[L11_2]
        L11_2 = L10_2.last_purchased_at
        if L11_2 ~= 0 then
          L12_2 = L10_2
          L11_2 = L10_2.check_is_updated
          L13_2 = L7_2
          L14_2 = A2_2
          L15_2 = A1_2
          L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
          if L11_2 then
            L11_2 = true
            return L11_2
          end
        end
      end
    end
  end
  L3_2 = false
  return L3_2
end

L3_1.check_donate_benefit = L4_1
return L3_1

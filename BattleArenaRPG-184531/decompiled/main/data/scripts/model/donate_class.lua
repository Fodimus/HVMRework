local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.donate_geo_info"
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = 86400
L7_1 = {}

function L8_1(A0_2)
  local L1_2
  L1_2 = L7_1[A0_2]
  return L1_2
end

L5_1.is_t1_region = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L5_1.can_change_t1 = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_region
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_platform
  L4_2 = L4_2(L5_2)
  L5_2 = L4_1
  L6_2 = L2_2
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.update
  L8_2 = A1_2
  L9_2 = L4_2
  L10_2 = L3_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
  return L5_2
end

L5_1.get_geo_info = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_geo_info
  L3_2 = A0_2.def
  L3_2 = L3_2.id
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_last_purchased_at
  return L2_2(L3_2)
end

L5_1.get_last_purchased_at = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.def
  L3_2 = L2_2.disabled
  if L3_2 then
    L3_2 = L0_1.donate_state
    L3_2 = L3_2.disabled
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_geo_info
  L5_2 = L2_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2.type
  L5_2 = L0_1.donate_type
  L5_2 = L5_2.onetime
  if L4_2 == L5_2 then
    L5_2 = L3_2
    L4_2 = L3_2.any_purchased
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = L0_1.donate_state
      L4_2 = L4_2.disabled
      return L4_2
    end
  end
  L4_2 = L2_2.req_to_open
  if L4_2 then
    L4_2 = L2_2.req_to_open
    if L4_2 ~= 0 then
      L5_2 = A0_2
      L4_2 = A0_2.get_geo_info
      L6_2 = L2_2.req_to_open
      L4_2 = L4_2(L5_2, L6_2)
      L6_2 = L4_2
      L5_2 = L4_2.any_purchased
      L5_2 = L5_2(L6_2)
      if not L5_2 then
        L5_2 = L0_1.donate_state
        L5_2 = L5_2.disabled
        return L5_2
      end
    end
  end
  L4_2 = L2_2.type
  L5_2 = L0_1.donate_type
  L5_2 = L5_2.subscribe
  if L4_2 ~= L5_2 then
    L4_2 = L2_2.type
    L5_2 = L0_1.donate_type
    L5_2 = L5_2.energy_subscribe
    if L4_2 ~= L5_2 then
      L4_2 = L2_2.type
      L5_2 = L0_1.donate_type
      L5_2 = L5_2.legend_subscribe
      if L4_2 ~= L5_2 then
        goto lbl_96
      end
    end
  end
  L4_2 = L2_1.subscription_upgrade
  L4_2 = L4_2.by_base_id
  L5_2 = L2_2.id
  L4_2 = L4_2[L5_2]
  if L4_2 then
    L5_2 = A0_2.parent
    L6_2 = L4_2.upgrade_id
    L5_2 = L5_2[L6_2]
    L6_2 = L5_2
    L5_2 = L5_2.state
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L0_1.donate_state
    L6_2 = L6_2.active
    if L5_2 == L6_2 then
      L6_2 = L0_1.donate_state
      L6_2 = L6_2.disabled
      return L6_2
    end
  end
  L6_2 = L3_2
  L5_2 = L3_2.get_last_purchased_at
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if A1_2 < L5_2 then
    L5_2 = L0_1.donate_state
    L5_2 = L5_2.disabled
    return L5_2
  end
  L6_2 = L3_2
  L5_2 = L3_2.get_active_subscription
  L7_2 = A1_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = L2_2.id
    if L5_2 == L7_2 then
      L7_2 = L0_1.donate_state
      L7_2 = L7_2.active
      L8_2 = L6_2
      return L7_2, L8_2
    end
    L7_2 = L0_1.donate_state
    L7_2 = L7_2.disabled
    return L7_2
  end
  ::lbl_96::
  L4_2 = L2_2.type
  L5_2 = L0_1.donate_type
  L5_2 = L5_2.autoprolongation_subscribe
  if L4_2 == L5_2 then
    L5_2 = L3_2
    L4_2 = L3_2.get_active_subscription
    L6_2 = A1_2
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L6_2 = L2_2.id
      if L4_2 == L6_2 then
        L6_2 = L0_1.donate_state
        L6_2 = L6_2.active
        L7_2 = L5_2
        return L6_2, L7_2
      end
      L6_2 = L0_1.donate_state
      L6_2 = L6_2.disabled
      return L6_2
    end
  end
  L4_2 = L2_2.type
  L5_2 = L0_1.donate_type
  L5_2 = L5_2.newbie
  if L4_2 == L5_2 then
    L5_2 = L3_2
    L4_2 = L3_2.any_purchased
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.get_last_purchased_donate
      L6_2 = A1_2
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L2_2.id
      if L4_2 == L5_2 then
        L5_2 = L0_1.donate_state
        L5_2 = L5_2.active
        return L5_2
      else
        L5_2 = L0_1.donate_state
        L5_2 = L5_2.disabled
        return L5_2
      end
    end
  end
  L4_2 = L3_2.enabled
  L5_2 = L2_2.id
  if L4_2 ~= L5_2 then
    L4_2 = L0_1.donate_state
    L4_2 = L4_2.disabled
    return L4_2
  end
  L4_2 = L0_1.donate_state
  L4_2 = L4_2.available
  return L4_2
end

L5_1.state = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.def
  L3_2 = L2_2.subscription
  if L3_2 and A1_2 then
    L3_2 = L5_1.length_to_period
    L4_2 = L2_2.length
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L4_2 = L3_2
      L5_2 = A1_2
      return L4_2(L5_2)
    end
  end
  L3_2 = L2_2.length
  return L3_2
end

L5_1.get_length = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.gems_by_categories
  L4_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  if L3_2 and L4_2 then
    L5_2 = L3_2 * L4_2
    L5_2 = L2_2 + L5_2
    return L5_2
  end
  return L2_2
end

L5_1.gems_all = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.ifind
  L2_2 = L2_1.quests_daily
  L2_2 = L2_2.by_id_sorted
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = ipairs
    L2_3 = A0_3.triggers
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L5_3.type
      L7_3 = L0_1.quest_trigger_type
      L7_3 = L7_3.payment_active
      if L6_3 == L7_3 then
        L6_3 = L5_3.value
        L7_3 = A0_2
        if L6_3 == L7_3 then
          L6_3 = true
          return L6_3
        end
      end
    end
  end
  
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if L2_2 then
    L3_2 = L2_2.rewards
    if L3_2 then
      goto lbl_12
    end
  end
  L3_2 = {}
  ::lbl_12::
  L4_2 = L1_1.ifind
  L5_2 = L3_2
  
  function L6_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.type
    L2_3 = L0_1.extra_reward_type
    L2_3 = L2_3.legend_soul_stone_rnd
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L5_2 then
    L6_2 = L5_2.amount
    if L6_2 then
      goto lbl_22
    end
  end
  L6_2 = 0
  ::lbl_22::
  return L6_2
end

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.ifind
  L2_2 = L2_1.quests_daily
  L2_2 = L2_2.by_id_sorted
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = ipairs
    L2_3 = A0_3.triggers
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L5_3.type
      L7_3 = L0_1.quest_trigger_type
      L7_3 = L7_3.payment_active
      if L6_3 == L7_3 then
        L6_3 = L5_3.value
        L7_3 = A0_2
        if L6_3 == L7_3 then
          L6_3 = true
          return L6_3
        end
      end
    end
  end
  
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if L2_2 then
    L3_2 = L2_2.rewards
    if L3_2 then
      goto lbl_12
    end
  end
  L3_2 = {}
  ::lbl_12::
  L4_2 = L1_1.ifind
  L5_2 = L3_2
  
  function L6_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.type
    L2_3 = L0_1.reward_type
    L2_3 = L2_3.energy
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L5_2 then
    L6_2 = L5_2.amount
    if L6_2 then
      goto lbl_22
    end
  end
  L6_2 = 0
  ::lbl_22::
  return L6_2
end

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.ifind
  L2_2 = L2_1.quests_daily
  L2_2 = L2_2.by_id_sorted
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = ipairs
    L2_3 = A0_3.triggers
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L5_3.type
      L7_3 = L0_1.quest_trigger_type
      L7_3 = L7_3.payment_active
      if L6_3 == L7_3 then
        L6_3 = L5_3.value
        L7_3 = A0_2
        if L6_3 == L7_3 then
          L6_3 = true
          return L6_3
        end
      end
    end
  end
  
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if L2_2 then
    L3_2 = L2_2.rewards
    if L3_2 then
      goto lbl_12
    end
  end
  L3_2 = {}
  ::lbl_12::
  L4_2 = L1_1.ifind
  L5_2 = L3_2
  
  function L6_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.type
    L2_3 = L0_1.reward_type
    L2_3 = L2_3.gems
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L5_2 then
    L6_2 = L5_2.amount
    if L6_2 then
      goto lbl_22
    end
  end
  L6_2 = 0
  ::lbl_22::
  return L6_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.def
  L3_2 = L2_2.variants
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = L2_2.quantums
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L4_2 * L3_2
  L5_2 = L2_2.type
  L6_2 = L0_1.donate_type
  L6_2 = L6_2.legend_subscribe
  if L5_2 == L6_2 then
    L5_2 = L8_1
    L6_2 = L2_2.id
    L5_2 = L5_2(L6_2)
    L7_2 = A0_2
    L6_2 = A0_2.get_length
    L8_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L4_2
    L8_2 = L5_2
    L9_2 = L6_2
    return L7_2, L8_2, L9_2
  end
  return L4_2
end

L5_1.quantum_by_categories = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.def
  L3_2 = L2_2.energy
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L2_2.type
  L5_2 = L0_1.donate_type
  L5_2 = L5_2.energy_subscribe
  if L4_2 == L5_2 then
    L4_2 = L9_1
    L5_2 = L2_2.id
    L4_2 = L4_2(L5_2)
    L6_2 = A0_2
    L5_2 = A0_2.get_length
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L3_2
    L7_2 = L4_2
    L8_2 = L5_2
    return L6_2, L7_2, L8_2
  end
  return L3_2
end

L5_1.energy_by_categories = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.def
  L4_2 = A0_2
  L3_2 = A0_2.get_gems_for_purchase
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.type
  L5_2 = L0_1.donate_type
  L5_2 = L5_2.subscribe
  if L4_2 ~= L5_2 then
    L4_2 = L2_2.type
    L5_2 = L0_1.donate_type
    L5_2 = L5_2.autoprolongation_subscribe
    if L4_2 ~= L5_2 then
      goto lbl_24
    end
  end
  L4_2 = L10_1
  L5_2 = L2_2.id
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_length
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L7_2 = L4_2
  L8_2 = L5_2
  do return L6_2, L7_2, L8_2 end
  ::lbl_24::
  return L3_2
end

L5_1.gems_by_categories = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.def
  L3_2 = L2_1.vip_levels
  L3_2 = L3_2.by_level
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L4_2 = L4_2.vip_level
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.get_context
  L5_2 = L5_2(L6_2)
  L6_2 = 0
  L7_2 = L2_2.donate_bonus_stages_def
  if L7_2 then
    L7_2 = L5_2.ds
    L7_2 = L7_2.donate_bonuses
    L8_2 = L2_2.donate_bonus_stages_def
    L8_2 = L8_2.id
    L7_2 = L7_2[L8_2]
    L9_2 = L7_2
    L8_2 = L7_2.get_bonus
    L10_2 = L2_2
    L11_2 = L5_2
    L12_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L6_2 = L8_2
  end
  L7_2 = L2_2.gems
  L8_2 = L2_2.bonus
  L7_2 = L7_2 + L8_2
  L7_2 = L7_2 + L6_2
  L8_2 = math
  L8_2 = L8_2.floor
  L9_2 = L3_2[L4_2]
  L9_2 = L9_2.level_bonus
  L9_2 = 10 * L9_2
  L9_2 = L9_2 + 0.5
  L8_2 = L8_2(L9_2)
  L8_2 = 1000 + L8_2
  L9_2 = math
  L9_2 = L9_2.ceil
  L10_2 = L7_2 * L8_2
  L10_2 = L10_2 / 1000
  return L9_2(L10_2)
end

L5_1.get_gems_for_purchase = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.def
  L3_2 = A0_2.last_purchased_at
  if 0 < L3_2 then
    L3_2 = 86400
    L5_2 = A0_2
    L4_2 = A0_2.get_period
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.last_purchased_at
    L5_2 = A1_2 - L5_2
    if L4_2 > L5_2 then
      L6_2 = math
      L6_2 = L6_2.ceil
      L7_2 = L4_2 - L5_2
      L7_2 = L7_2 / L3_2
      return L6_2(L7_2)
    end
  end
  L3_2 = 0
  return L3_2
end

L5_1.get_left_days = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.timestamp_to_time
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.month
  L2_2 = L2_2 + 1
  L1_2.month = L2_2
  L2_2 = L1_2.month
  if 12 < L2_2 then
    L1_2.month = 1
    L2_2 = L1_2.year
    L2_2 = L2_2 + 1
    L1_2.year = L2_2
  end
  L2_2 = L3_1.time_to_timestamp
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = L2_2 - A0_2
  L5_2 = L6_1
  L4_2 = L4_2 / L5_2
  return L3_2(L4_2)
end

L5_1.get_month_days = L11_1
L11_1 = {}
L12_1 = L5_1.get_month_days
L11_1[30] = L12_1
L5_1.length_to_period = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.def
  L3_2 = L2_2.type
  L4_2 = L0_1.donate_type
  L4_2 = L4_2.subscribe
  if L3_2 ~= L4_2 then
    L3_2 = L2_2.type
    L4_2 = L0_1.donate_type
    L4_2 = L4_2.autoprolongation_subscribe
    if L3_2 ~= L4_2 then
      L3_2 = 0
      return L3_2
    end
  end
  L3_2 = L10_1
  L4_2 = L2_2.id
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_left_days
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L3_2 * L4_2
  return L4_2
end

L5_1.get_left_gems = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.last_purchased_at
  if A1_2 > L2_2 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = A0_2.purchase_count
  return L2_2
end

L5_1.get_purchases_from = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.def
  L3_2 = L2_2.type
  L4_2 = L0_1.donate_type
  L4_2 = L4_2.subscribe
  if L3_2 ~= L4_2 then
    L3_2 = L2_2.type
    L4_2 = L0_1.donate_type
    L4_2 = L4_2.autoprolongation_subscribe
    if L3_2 ~= L4_2 then
      L3_2 = L2_2.type
      L4_2 = L0_1.donate_type
      L4_2 = L4_2.energy_subscribe
      if L3_2 ~= L4_2 then
        L3_2 = L2_2.type
        L4_2 = L0_1.donate_type
        L4_2 = L4_2.legend_subscribe
        if L3_2 ~= L4_2 then
          return
        end
      end
    end
  end
  L3_2 = L2_1.subscription_upgrade
  L3_2 = L3_2.by_upgrade_id
  L4_2 = L2_2.id
  L3_2 = L3_2[L4_2]
  if L3_2 then
    return
  end
  L3_2 = A1_2.exec_time
  L5_2 = A0_2
  L4_2 = A0_2.state
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2.last_purchased_at
  L7_2 = A0_2.last_mail_at
  L8_2 = 0
  L9_2 = L2_2.id
  L10_2 = L2_2.length
  if L10_2 then
    L11_2 = A0_2
    L10_2 = A0_2.get_period
    L10_2 = L10_2(L11_2)
    L8_2 = L10_2
  end
  L10_2 = L0_1.donate_state
  L10_2 = L10_2.active
  if L4_2 == L10_2 and L5_2 == 1 then
    if L6_2 > L7_2 then
      L10_2 = A1_2.ds
      L10_2 = L10_2.inbox
      L11_2 = L10_2
      L10_2 = L10_2.add_mail
      L12_2 = {}
      L13_2 = L0_1.mail_type
      L13_2 = L13_2.default
      L12_2.type = L13_2
      L12_2.accept_action = "subscribe_force"
      L13_2 = {}
      L14_2 = "subscribe_"
      L15_2 = L9_2
      L16_2 = "_last_day"
      L14_2 = L14_2 .. L15_2 .. L16_2
      L13_2.subscribe = L14_2
      L13_2.button = "subscribe.mail.bnt_text"
      L13_2.subscribe_id = L9_2
      L14_2 = "#{purchase."
      L15_2 = L9_2
      L16_2 = ".name}"
      L14_2 = L14_2 .. L15_2 .. L16_2
      L13_2.subscribe_name = L14_2
      L12_2.text_params = L13_2
      L12_2.title = "subscribe.mail.last_day_force.title"
      L12_2.text = "subscribe.mail.last_day_force.text"
      L13_2 = A0_2.last_purchased_at
      L13_2 = L13_2 + L8_2
      L12_2.remove_at = L13_2
      L10_2(L11_2, L12_2)
      A0_2.last_mail_at = L3_2
    end
  else
    L10_2 = L0_1.donate_state
    L10_2 = L10_2.available
    if L4_2 == L10_2 and L6_2 ~= 0 then
      L10_2 = L6_2 + L8_2
      if L3_2 > L10_2 and L7_2 < L10_2 then
        L11_2 = L3_2 - L10_2
        if L11_2 < 86400 then
          L11_2 = ""
          L12_2 = L2_2.type
          L13_2 = L0_1.donate_type
          L13_2 = L13_2.energy_subscribe
          if L12_2 == L13_2 then
            L11_2 = "_energy"
          else
            L12_2 = L2_2.type
            L13_2 = L0_1.donate_type
            L13_2 = L13_2.legend_subscribe
            if L12_2 == L13_2 then
              L11_2 = "_legend"
            end
          end
          L12_2 = A1_2.ds
          L12_2 = L12_2.inbox
          L13_2 = L12_2
          L12_2 = L12_2.add_mail
          L14_2 = {}
          L15_2 = L0_1.mail_type
          L15_2 = L15_2.default
          L14_2.type = L15_2
          L15_2 = {}
          L16_2 = "subscribe_"
          L17_2 = L9_2
          L18_2 = "_end"
          L16_2 = L16_2 .. L17_2 .. L18_2
          L15_2.subscribe = L16_2
          L15_2.button = "subscribe.mail.end.button"
          L14_2.text_params = L15_2
          L14_2.title = "subscribe.mail.end.title"
          L15_2 = "subscribe"
          L16_2 = L11_2
          L17_2 = ".mail.end.text"
          L15_2 = L15_2 .. L16_2 .. L17_2
          L14_2.text = L15_2
          L14_2.accept_action = "view_vip_shop"
          L15_2 = L3_2 + 86400
          L14_2.remove_at = L15_2
          L12_2(L13_2, L14_2)
          A0_2.last_mail_at = L3_2
        end
      end
    end
  end
end

L5_1.process_login = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_length
  L3_2 = A0_2.last_purchased_at
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L6_1
  L1_2 = L1_2 * L2_2
  L2_2 = A0_2.expires_at
  if L2_2 then
    L2_2 = A0_2.expires_at
    L3_2 = A0_2.last_purchased_at
    if L2_2 > L3_2 then
      L2_2 = A0_2.expires_at
      L3_2 = A0_2.last_purchased_at
      L1_2 = L2_2 - L3_2
    end
  end
  return L1_2
end

L5_1.get_period = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_length
  L4_2 = A0_2.last_purchased_at
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L6_1
  L2_2 = L2_2 * L3_2
  L3_2 = A0_2.expires_at
  L4_2 = A0_2.last_purchased_at
  if L3_2 > L4_2 then
    L3_2 = A0_2.expires_at
    if A1_2 < L3_2 then
      L3_2 = A0_2.expires_at
      L3_2 = L3_2 + L2_2
      return L3_2
  end
  else
    L3_2 = A0_2.expires_at
    if L3_2 == 0 then
      L3_2 = A0_2.last_purchased_at
      L3_2 = L3_2 + L2_2
      if A1_2 < L3_2 then
        L3_2 = A0_2.last_purchased_at
        L4_2 = 2 * L2_2
        L3_2 = L3_2 + L4_2
        return L3_2
      end
    end
  end
  L3_2 = A1_2 + L2_2
  return L3_2
end

L5_1.calcuate_expires = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L2_2 = L1_2.type
  L3_2 = L0_1.donate_type
  L3_2 = L3_2.subscribe
  L2_2 = L2_2 == L3_2
  return L2_2
end

L5_1.is_subscribe = L11_1
return L5_1

local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.actions.simple"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = L2_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L3_1.name = "newbie_packs"

function L4_1()
  local L0_2, L1_2
  L0_2 = L0_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L3_1.day_reset_time = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2.started_at
    L4_2 = A0_2.local_started_at
    if L4_2 ~= 0 then
      L3_2 = A0_2.local_started_at
    end
    L4_2 = {}
    L5_2 = L2_2.name
    L4_2.name = L5_2
    L4_2.def = L2_2
    L4_2.mul = 1
    L4_2.active = true
    L4_2.start_at = L3_2
    L5_2 = L2_2.length
    L5_2 = L3_2 + L5_2
    L4_2.end_at = L5_2
    L5_2 = A0_2.version
    L4_2.version = L5_2
    return L4_2
  else
    L3_2 = {}
    L4_2 = L2_2.name
    L3_2.name = L4_2
    L3_2.def = L2_2
    L3_2.mul = 1
    L3_2.active = false
    return L3_2
  end
end

L3_1.get_info = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L2_2 = L2_2.newbie_alternate_subscriptions
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.newbie_offer
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.started_at
  if L3_2 == 0 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.started_at
  L4_2 = A0_2.local_started_at
  if L4_2 ~= 0 then
    L3_2 = A0_2.local_started_at
  end
  L4_2 = A1_2 >= L3_2
  return L4_2
end

L3_1.is_active = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.started_at
  if L2_2 then
    L2_2 = A0_2.started_at
    if 0 < L2_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = L0_1.settings
  L3_2 = L3_2.newbie_packs_max_level
  if L2_2 > L3_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.tutorial
  L2_2 = L2_2.intro
  if L2_2 < 100 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L0_1.action_settings
  L2_2 = L2_2.newbie_packs_available
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.newbie_offer
  L3_2 = A0_2.root
  L3_2 = L3_2.actions
  L3_2 = L3_2.newbie_offer_alternate
  if L2_2 then
    L4_2 = L2_2.started_at
    if L4_2 then
      L4_2 = L2_2.started_at
      if 0 < L4_2 then
        L4_2 = false
        return L4_2
      end
    end
  end
  if L3_2 then
    L4_2 = L3_2.started_at
    if L4_2 then
      L4_2 = L3_2.started_at
      if 0 < L4_2 then
        L4_2 = false
        return L4_2
      end
    end
  end
  L4_2 = true
  return L4_2
end

L3_1.need_start = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A1_2.exec_time
  A0_2.started_at = L3_2
  L3_2 = L0_1.action_settings
  L3_2 = L3_2.newbie_packs_version
  A0_2.version = L3_2
end

L3_1.start = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = ipairs
  L3_2 = L0_1.newbie_packs
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L7_2 = L7_2.newbie_packs_offers
    L8_2 = L6_2.id
    L7_2 = L7_2[L8_2]
    L9_2 = L7_2
    L8_2 = L7_2.have_rewards
    L10_2 = A1_2
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
    if L9_2 then
      L11_2 = L9_2[1]
      if L11_2 then
        L11_2 = true
        return L11_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L3_1.daily_reward_available = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.local_started_at
  if L3_2 == 0 then
    L4_2 = A1_2
    L3_2 = A1_2.get_begin_of_local_day
    L5_2 = L3_1.day_reset_time
    L5_2 = L5_2()
    L6_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    A0_2.local_started_at = L3_2
  end
end

L3_1.do_purchase = L4_1
return L3_1

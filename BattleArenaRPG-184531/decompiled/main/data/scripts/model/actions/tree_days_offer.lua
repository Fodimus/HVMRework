local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.actions.timetable_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = L2_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L3_1.name = "tree_days_offer"

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L0_1.action_settings
  L2_2 = L2_2.tree_days_global_time
  if L2_2 then
    L3_2 = 0
    if L3_2 then
      goto lbl_12
    end
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  ::lbl_12::
  L4_2 = A1_2 + L3_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L3_1.get_local_time = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L0_1.action_settings
  L3_2 = L3_2.tree_days_global_time
  if L3_2 then
    L4_2 = 0
    if L4_2 then
      goto lbl_12
    end
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L4_2 = L4_2.tz
  ::lbl_12::
  L5_2 = L3_1.baseclass
  L5_2 = L5_2.get_info
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L5_2.active
  if L6_2 then
    L6_2 = A0_2.offer_id
    L7_2 = L5_2.def
    L7_2 = L7_2.id
    if L6_2 ~= L7_2 then
      L5_2.active = false
      L5_2.need_start = true
  end
  else
    L6_2 = A0_2.local_started_at
    if L6_2 ~= 0 then
      L6_2 = A0_2.local_started_at
      L6_2 = L6_2 - L4_2
      L5_2.start_at = L6_2
      L6_2 = A0_2.local_started_at
      L7_2 = L5_2.def
      L7_2 = L7_2.length
      L6_2 = L6_2 + L7_2
      L6_2 = L6_2 - L4_2
      L5_2.end_at = L6_2
      L6_2 = L5_2.end_at
      L6_2 = A1_2 <= L6_2
      L5_2.active = L6_2
    end
  end
  return L5_2
end

L3_1.get_info = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.tree_days_offer
  L1_2 = L1_2.by_id
  L2_2 = A0_2.offer_id
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L1_2 = {}
  end
  return L1_2
end

L3_1.get_active_def = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.offer_id
  if L3_2 ~= 0 then
    L3_2 = L0_1.tree_days_offer
    L3_2 = L3_2.by_id
    L4_2 = A0_2.offer_id
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L4_2 = L3_2.start_at
      L5_2 = A0_2.local_started_at
      if L5_2 ~= 0 then
        L4_2 = A0_2.local_started_at
      end
      L5_2 = L3_2.length
      L5_2 = L4_2 + L5_2
      if A2_2 <= L5_2 then
        L5_2 = L3_2
        L6_2 = true
        return L5_2, L6_2
      end
    end
  end
  L3_2 = L3_1.baseclass
  L3_2 = L3_2.get_active_def_at
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L3_1.get_active_def_at = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  return L3_2
end

L3_1.is_active = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.need_start
  return L3_2
end

L3_1.need_start = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.need_start
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "tree_days offer not active"
    L4_2(L5_2)
  end
  A0_2.local_started_at = 0
  L4_2 = A1_2.data_storage
  L5_2 = L4_2
  L4_2 = L4_2.remove_key
  L6_2 = "tree_days_packs"
  L4_2(L5_2, L6_2)
  L4_2 = L3_2.def
  L4_2 = L4_2.id
  A0_2.offer_id = L4_2
end

L3_1.start = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L2_2.def
  L4_2 = L4_2.packs_id
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L8_2 = L8_2.tree_days_packs
    L8_2 = L8_2[L7_2]
    L10_2 = L8_2
    L9_2 = L8_2.have_rewards
    L11_2 = A1_2
    L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
    if L10_2 then
      L12_2 = L10_2[1]
      if L12_2 then
        L12_2 = true
        return L12_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L3_1.daily_reward_available = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.local_started_at
  if L3_2 == 0 then
    L4_2 = A1_2
    L3_2 = A1_2.get_begin_of_local_day
    L5_2 = 0
    L6_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    A0_2.local_started_at = L3_2
  end
end

L3_1.do_purchase = L4_1
return L3_1

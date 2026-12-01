local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.actions.hero_packs_action"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = require
L6_1 = "model.actions.timetable_base"
L5_1, L6_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1)
L4_1.name = "high_hero_packs"
L5_1 = L3_1.get_local_time
L4_1.get_local_time = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A0_2
  L4_2 = A0_2.get_curr_pack
  L6_2 = A3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[high_hero_packs] no available purchase"
    L7_2(L8_2)
    return
  end
  L7_2 = {}
  L8_2 = L2_1.reward_type
  L8_2 = L8_2.item
  L7_2.type = L8_2
  L8_2 = L5_2.item_id
  L7_2.id = L8_2
  L8_2 = L5_2.item_count
  L7_2.amount = L8_2
  L8_2 = table
  L8_2 = L8_2.insert
  L9_2 = A2_2.rewards
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L9_2 = L8_2
  L8_2 = L8_2.add_skillpoints
  L10_2 = L5_2.skillpoints_count
  L11_2 = A3_2
  L8_2(L9_2, L10_2, L11_2)
end

L4_1.do_purchase = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.started_at
  L3_2 = A1_2 - L3_2
  L4_2 = L2_2.def
  L4_2 = L4_2.length
  L3_2 = L3_2 < L4_2
  L4_2 = L2_2.active
  if L4_2 then
    L4_2 = not L3_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.next_action_info
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2 or L6_2
  if L5_2 then
    L6_2 = L5_2.start_at
  end
  L7_2 = L4_2
  L8_2 = L6_2
  return L7_2, L8_2
end

L4_1.need_start = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_local_time
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.high_hero_packs
  L3_2 = L3_2.by_id_sorted
  L4_2 = #L3_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2[L7_2]
    L9_2 = L8_2.start_at
    if L2_2 >= L9_2 then
      L9_2 = L7_2 + 1
      L9_2 = L3_2[L9_2]
      return L9_2
    end
  end
end

L4_1.next_action_info = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.need_start
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "[high_hero_packs] false attempt to start"
    L2_2(L3_2)
    return
  end
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "[high_hero_packs] action start"
  L5_2 = A1_2.exec_time
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.start_at
  A0_2.started_at = L3_2
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = L1_1.action_settings
  L4_2 = L4_2.action_high_hero_pack_level
  L3_2 = L3_2 < L4_2
  A0_2.hidden = L3_2
end

L4_1.start = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.real_active
  L5_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L2_2.start_at = nil
    L2_2.end_at = nil
  end
  L2_2.active = L4_2
  return L2_2
end

L4_1.get_info = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = L1_1.action_settings
  L3_2 = L3_2.action_high_hero_pack_level
  if L2_2 < L3_2 then
    L2_2 = false
    L3_2 = false
    return L2_2, L3_2
  end
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  L5_2 = A0_2
  L4_2 = A0_2.need_start
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = not L4_2
  L5_2 = A0_2.hidden
  L5_2 = L5_2 ~= 0
  L6_2 = L3_2 or L6_2
  L6_2 = L4_2 or L6_2
  if L3_2 and L4_2 then
    L6_2 = not L5_2
  end
  if L3_2 and not L6_2 then
    L7_2 = false
    L8_2 = false
    return L7_2, L8_2
  end
  L7_2 = true
  L8_2 = L6_2
  return L7_2, L8_2
end

L4_1.real_active = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.start_at
  return L3_2
end

L4_1.need_anounce = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L4_1.check_level = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.def
    L3_2 = L3_2.pack
    L3_2 = L3_2.by_id_sorted
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A0_2.root
      L9_2 = L9_2.donate
      L10_2 = L8_2.donate_id
      L9_2 = L9_2[L10_2]
      L10_2 = L9_2.last_purchased_at
      L11_2 = A0_2.started_at
      if L10_2 < L11_2 then
        L10_2 = setmetatable
        L11_2 = {}
        L12_2 = L2_2.def
        L12_2 = L12_2.item_id
        L11_2.item_id = L12_2
        L12_2 = {}
        L12_2.__index = L8_2
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = true
        L12_2 = L10_2
        L13_2 = L9_2
        return L11_2, L12_2, L13_2
      end
    end
    L4_2 = false
    return L4_2
  end
  L3_2 = false
  return L3_2
end

L4_1.get_curr_pack = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  if not A2_2 then
    L3_2 = {}
    L4_2 = A1_2.item_id
    L3_2.item_id = L4_2
    A2_2 = L3_2
  end
  return A2_2
end

L4_1.patch_sale_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

L4_1.was_used_recently = L5_1
return L4_1

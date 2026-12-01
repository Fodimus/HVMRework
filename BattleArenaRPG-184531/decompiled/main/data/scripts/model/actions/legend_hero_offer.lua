local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.actions.timetable_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L1_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)
L4_1.name = "legend_hero_offer"

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0
  L3_2 = A1_2 + L2_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L4_1.get_local_time = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_hero_id_reward
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.hero_id = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.is_donate_available
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.active = L3_2
  end
  return L2_2
end

L4_1.get_offer_info = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = A0_2.started_at
    L4_2 = L2_2.start_at
    L3_2 = L3_2 == L4_2
    L2_2.active = L3_2
    L3_2 = A0_2.started_at
    L4_2 = L2_2.start_at
    L3_2 = L3_2 ~= L4_2
    L2_2.need_start = L3_2
  end
  return L2_2
end

L4_1.get_info = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.is_donate_available
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  end
  L3_2 = false
  return L3_2
end

L4_1.is_active = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_offer_donate_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2.root
    L3_2 = L3_2.donate
    L3_2 = L3_2[L2_2]
    L5_2 = L3_2
    L4_2 = L3_2.get_last_purchased_at
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.started_at
    if L4_2 >= L5_2 then
      L5_2 = false
      return L5_2
    end
    L5_2 = true
    return L5_2
  end
  L3_2 = false
  return L3_2
end

L4_1.is_donate_available = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.donate_id
  return L3_2
end

L4_1.get_offer_donate_id = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A0_2.started_at
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.baseclass
  L3_2 = L3_2.get_info
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.started_at
  if 0 < L4_2 then
    L4_2 = L2_2.def
    L4_2 = L4_2.id
    L5_2 = L3_2.def
    L5_2 = L5_2.id
  end
  L4_2 = L4_2 == L5_2 or L4_2
  L5_2 = L3_2.active
  if L5_2 then
    L5_2 = not L4_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.next_action_info
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2 or L7_2
  if L6_2 then
    L7_2 = L6_2.start_at
  end
  L8_2 = L5_2
  L9_2 = L7_2
  return L8_2, L9_2
end

L4_1.need_start = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_local_time
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.legend_hero_offer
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

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.need_start
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A2_2.throw
    L4_2 = "[legend_hero_offer] action not need start"
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = "[legend_hero_offer] action start"
  L6_2 = A1_2.exec_time
  L4_2(L5_2, L6_2)
  L4_2 = L3_2.start_at
  A0_2.started_at = L4_2
end

L4_1.start = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = L2_2.rewards
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L3_1.reward_type
    L10_2 = L10_2.item
    if L9_2 == L10_2 then
      L9_2 = L0_1.items
      L9_2 = L9_2.by_id
      L10_2 = L8_2.id
      L9_2 = L9_2[L10_2]
      if L9_2 then
        L10_2 = L9_2.category
        L11_2 = L3_1.item_category_types
        L11_2 = L11_2.soul_stone
        if L10_2 == L11_2 then
          L10_2 = L0_1
          L11_2 = L10_2
          L10_2 = L10_2.get_hero_with_stone
          L12_2 = L8_2.id
          L10_2 = L10_2(L11_2, L12_2)
          if L10_2 then
            L3_2 = L10_2.id
            break
          end
        end
      end
    end
  end
  return L3_2
end

L4_1.get_hero_id_reward = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[legend_hero_offer] action not started"
    L4_2(L5_2)
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_rewards
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2.rewards
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A2_2.rewards
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
end

L4_1.do_purchase = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.def
    L3_2 = L3_2.rewards
    return L3_2
  end
  L3_2 = {}
  return L3_2
end

L4_1.get_rewards = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = L0_1.action_settings
  L1_2 = L1_2.legend_hero_offer_stages
  return L1_2
end

L4_1.get_stages = L5_1
return L4_1

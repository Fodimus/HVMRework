local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.action_trophy_road_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = pairs
L5_1 = L1_1
L4_1, L5_1, L6_1 = L4_1(L5_1)
for L7_1, L8_1 in L4_1, L5_1, L6_1 do
  L3_1[L7_1] = L8_1
end
L3_1.name = "depths_chaos_quests_trophy_road"

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L1_2
  L1_2 = L1_2.clear
  L1_2(L2_2)
end

L3_1.on_season_start = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = {}
  L4_2 = A2_2.rewards
  L3_2.rewards = L4_2
  L4_2 = A2_2.chests
  L3_2.chests = L4_2
  L4_2 = A2_2.chests_rewards
  L3_2.chests_rewards = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.collect_road_rewards
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = pairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = ipairs
    L10_2 = L8_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = A2_2[L7_2]
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
  L4_2 = A0_2.state
  L5_2 = L4_2
  L4_2 = L4_2.clear
  L4_2(L5_2)
end

L3_1.on_season_complete = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = tonumber
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_last_active_def
  L4_2 = L4_2(L5_2)
  if not L3_2 or not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L5_2 = L5_2[L3_2]
  L5_2 = L5_2.last_purchased_at
  L6_2 = 0 < L5_2
  return L6_2
end

L3_1.has_pass = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_active_def
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.from
    if not (A1_2 < L3_2) then
      L3_2 = L2_2.to
      if not (A1_2 > L3_2) then
        L3_2 = A0_2.root
        L3_2 = L3_2.actions
        L3_2 = L3_2.depths_chaos
        L4_2 = L3_2
        L3_2 = L3_2.is_active
        L5_2 = A1_2
        L3_2 = L3_2(L4_2, L5_2)
        if L3_2 then
          goto lbl_21
        end
      end
    end
  end
  L3_2 = 1
  do return L3_2 end
  ::lbl_21::
  L3_2 = 1
  L4_2 = ipairs
  L5_2 = L0_1.depths_chaos_quest_pass_rewards
  L5_2 = L5_2.by_donate_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.has_pass
    L11_2 = A1_2
    L12_2 = L8_2.donate_id
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if L9_2 then
      L9_2 = math
      L9_2 = L9_2.max
      L10_2 = L3_2
      L11_2 = L8_2.multiplier
      if not L11_2 then
        L11_2 = 1
      end
      L9_2 = L9_2(L10_2, L11_2)
      L3_2 = L9_2
    end
  end
  return L3_2
end

L3_1.get_modifier = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_trophy_rewards
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = ipairs
      L4_2 = L0_1.depths_chaos_quest_pass_rewards
      L4_2 = L4_2.by_donate_id_sorted
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L9_2 = A0_2
        L8_2 = A0_2.has_pass
        L10_2 = A1_2
        L11_2 = L7_2.donate_id
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        if not L8_2 then
          return L7_2
        end
      end
    end
  end
end

L3_1.get_pass_to_buy = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.root
  L3_2 = L3_2.actions
  L3_2 = L3_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L0_1.depths_chaos_quest_pass_rewards
    L4_2 = L4_2.by_donate_id
    L4_2 = L4_2[A2_2]
    if not L4_2 then
      L4_2 = {}
    end
    return L4_2
  end
  L4_2 = {}
  return L4_2
end

L3_1.get_pass_rewards = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = A0_2
  L4_2 = A0_2.get_last_active_def
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L4_2.from
    if not (A3_2 < L5_2) then
      L5_2 = L4_2.to
      if not (A3_2 > L5_2) then
        L5_2 = A0_2.root
        L5_2 = L5_2.actions
        L5_2 = L5_2.depths_chaos
        L6_2 = L5_2
        L5_2 = L5_2.is_active
        L7_2 = A3_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          goto lbl_26
        end
      end
    end
  end
  L5_2 = log
  L5_2 = L5_2.error
  L6_2 = "[depths_chaos_quest_pass] not active at: "
  L7_2 = A3_2
  L6_2 = L6_2 .. L7_2
  L5_2(L6_2)
  do return end
  ::lbl_26::
  L5_2 = A2_2.args
  L5_2 = L5_2.product_id
  L7_2 = A0_2
  L6_2 = A0_2.has_pass
  L8_2 = A3_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[depths_chaos_quest_pass] already purchased: "
    L8_2 = L5_2
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
    return
  end
  L6_2 = L0_1.depths_chaos_quest_pass_rewards
  L6_2 = L6_2.by_donate_id
  L6_2 = L6_2[L5_2]
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "[depths_chaos_quest_pass] rewards not found: "
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
    return
  end
  L7_2 = ipairs
  L8_2 = L6_2.rewards
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.type
    L13_2 = L2_1.extra_reward_type
    L13_2 = L13_2.gems
    if L12_2 == L13_2 then
      L12_2 = L11_2.amount
      if 0 < L12_2 then
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = A2_2.rewards
        L14_2 = {}
        L15_2 = L11_2.type
        L14_2.type = L15_2
        L15_2 = A1_2.ds
        L15_2 = L15_2.user
        L16_2 = L15_2
        L15_2 = L15_2.get_vip_bonus_gems
        L17_2 = L11_2.amount
        L15_2 = L15_2(L16_2, L17_2)
        L14_2.amount = L15_2
        L12_2(L13_2, L14_2)
    end
    else
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A2_2.rewards
      L14_2 = {}
      L15_2 = L11_2.type
      L14_2.type = L15_2
      L15_2 = L11_2.id
      L14_2.id = L15_2
      L15_2 = L11_2.amount
      L14_2.amount = L15_2
      L15_2 = L11_2.tag
      L14_2.tag = L15_2
      L12_2(L13_2, L14_2)
    end
  end
end

L3_1.do_purchase = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.scores
  return L1_2
end

L3_1.get_current_progress = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_last_active_def
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.quest_road
    if L2_2 then
      return L1_2
    end
  end
end

L3_1.get_season_def = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_season_def
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.quest_road
    L2_2 = L2_2.list
    return L2_2
  end
end

L3_1.get_trophy_rewards = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.state
  L3_2 = A0_2.state
  L3_2 = L3_2.scores
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = 0
  end
  L3_2 = L3_2 + L4_2
  L2_2.scores = L3_2
end

L3_1.add_scores = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = "depths_chaos_quests_trophy_road"
  return L1_2
end

L3_1.get_event_name = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = "depths_chaos_quests_trophy_road"
  return L1_2
end

L3_1.get_trophy_road_mechanic = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = "state"
  L2_2 = "trophy_rewards"
  return L1_2, L2_2
end

L3_1.get_trophy_road_field = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.depths_chaos
  L2_2 = L1_2
  L1_2 = L1_2.get_last_active_def
  return L1_2(L2_2)
end

L3_1.get_last_active_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_season_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    L4_2 = "season not active"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_trophy_rewards
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.by_id
    L4_2 = L4_2[A1_2]
    if L4_2 then
      goto lbl_19
    end
  end
  L4_2 = false
  L5_2 = "no road"
  do return L4_2, L5_2 end
  ::lbl_19::
  if L3_2 then
    L4_2 = L3_2.by_id
    L4_2 = L4_2[A1_2]
    L5_2 = L4_2.reward_type
    L6_2 = L2_1.reward_type
    L6_2 = L6_2.depths_chaos_attack
    if L5_2 == L6_2 then
      L5_2 = false
      L6_2 = "event reward"
      return L5_2, L6_2
    else
      L5_2 = L4_2.reward_type
      L6_2 = L2_1.reward_type
      L6_2 = L6_2.depths_chaos_coins
      if L5_2 == L6_2 then
        L5_2 = false
        L6_2 = "event reward"
        return L5_2, L6_2
      else
        L5_2 = L4_2.reward_type
        L6_2 = L2_1.reward_type
        L6_2 = L6_2.depths_chaos_coins2
        if L5_2 == L6_2 then
          L5_2 = false
          L6_2 = "event reward"
          return L5_2, L6_2
        end
      end
    end
  end
  L4_2 = true
  return L4_2
end

L3_1.is_trophy_available_after_end = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

L3_1.endless_bank_ready = L4_1
return L3_1

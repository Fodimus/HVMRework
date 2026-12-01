local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.quest"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = L2_1.class
L6_1 = L3_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.state
  L3_2 = L1_1.quest_state
  L3_2 = L3_2.active
  if L2_2 == L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.today_complete
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = L1_1.quest_state
      L3_2 = L3_2.inactive
      return L3_2
  end
  else
    L3_2 = L1_1.quest_state
    L3_2 = L3_2.complete
    if L2_2 ~= L3_2 then
      L3_2 = L1_1.quest_state
      L3_2 = L3_2.taken
      if L2_2 ~= L3_2 then
        goto lbl_29
      end
    end
    L3_2 = A0_2.last_complete_at
    if A1_2 < L3_2 then
      L3_2 = L1_1.quest_state
      L3_2 = L3_2.inactive
      return L3_2
    end
  end
  ::lbl_29::
  return L2_2
end

L5_1.get_state = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.tz
  L4_2 = A0_2
  L3_2 = A0_2.was_complete
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L0_1.settings
  L3_2 = L3_2.day_reset
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L4_1.day_of_time
  L5_2 = A0_2.last_complete_at
  L5_2 = L5_2 + L2_2
  L5_2 = L5_2 - L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_1.day_of_time
  L6_2 = A1_2 + L2_2
  L6_2 = L6_2 - L3_2
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 >= L5_2
  return L4_2
end

L5_1.today_complete = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.last_complete_at
  L1_2 = 0 < L1_2
  return L1_2
end

L5_1.was_complete = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L1_1.quest_state
  L2_2 = L2_2.inactive
  L1_2 = L1_2 == L2_2
  return L1_2
end

L5_1.is_inactive = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.def
  L1_2 = L1_2.progress_type
  if L1_2 == "event_improve_skill" then
    L1_2 = A0_2.def
    L1_2 = L1_2.progress_target
    L3_2 = A0_2
    L2_2 = A0_2.get_progress
    L2_2 = L2_2(L3_2)
    L1_2 = L1_2 - L2_2
    L2_2 = pairs
    L3_2 = A0_2.root
    L3_2 = L3_2.heroes
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L8_2 = L6_2
      L7_2 = L6_2.is_unlocked
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.count_skills_can_be_improved
        L7_2 = L7_2(L8_2)
        L1_2 = L1_2 - L7_2
        if L1_2 <= 0 then
          L8_2 = true
          return L8_2
        end
      end
    end
    L2_2 = false
    return L2_2
  else
    L1_2 = A0_2.def
    L1_2 = L1_2.progress_type
    if L1_2 == "event_enchant_equipment" then
      L1_2 = A0_2.def
      L1_2 = L1_2.progress_target
      L3_2 = A0_2
      L2_2 = A0_2.get_progress
      L2_2 = L2_2(L3_2)
      L1_2 = L1_2 - L2_2
      L2_2 = pairs
      L3_2 = A0_2.root
      L3_2 = L3_2.heroes
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L8_2 = L6_2
        L7_2 = L6_2.is_unlocked
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L8_2 = L6_2
          L7_2 = L6_2.count_equipment_can_be_enchant
          L7_2 = L7_2(L8_2)
          L1_2 = L1_2 - L7_2
          if L1_2 <= 0 then
            L8_2 = true
            return L8_2
          end
        end
      end
      L2_2 = false
      return L2_2
    end
  end
  L1_2 = true
  return L1_2
end

L5_1.can_achieve = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.def
  L3_2 = L3_2.modificator
  if L3_2 then
    L3_2 = L2_1.is_element_in_table
    L4_2 = A0_2.def
    L4_2 = L4_2.modificator
    L5_2 = "tournament_pass"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = A1_2.model
      L3_2 = L3_2.tournament
      L5_2 = L3_2
      L4_2 = L3_2.has_pass
      L6_2 = A2_2
      return L4_2(L5_2, L6_2)
    else
      L3_2 = L2_1.is_element_in_table
      L4_2 = A0_2.def
      L4_2 = L4_2.modificator
      L5_2 = "vip_tree"
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L3_2 = A1_2.model
        L3_2 = L3_2.actions
        L3_2 = L3_2.vip_tree
        L4_2 = L3_2
        L3_2 = L3_2.is_active
        L5_2 = A2_2
        L3_2 = L3_2(L4_2, L5_2)
        if L3_2 then
          L3_2 = true
          return L3_2
      end
      else
        L3_2 = L2_1.is_element_in_table
        L4_2 = A0_2.def
        L4_2 = L4_2.modificator
        L5_2 = "valor_tree"
        L3_2 = L3_2(L4_2, L5_2)
        if L3_2 then
          L3_2 = A1_2.model
          L3_2 = L3_2.actions
          L3_2 = L3_2.valor_tree
          L4_2 = L3_2
          L3_2 = L3_2.is_active
          L5_2 = A2_2
          L3_2 = L3_2(L4_2, L5_2)
          if L3_2 then
            L3_2 = true
            return L3_2
          end
        end
      end
    end
  end
  L3_2 = false
  return L3_2
end

L5_1.have_modificator = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A0_2.def
  L4_2 = L4_2.modificator
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 == "tournament_pass" then
      L10_2 = {}
      L11_2 = L0_1.tournament_settings
      L11_2 = L11_2.pass_tickets_bonus
      L12_2 = A2_2.model
      L12_2 = L12_2.tournament
      L13_2 = L12_2
      L12_2 = L12_2.has_champion_pass
      L14_2 = A3_2
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L12_2 = L0_1.tournament_settings
        L12_2 = L12_2.champion_pass_tickets_bonus
        L11_2 = L11_2 + L12_2
      end
      L12_2 = ipairs
      L13_2 = A1_2
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L17_2 = L2_1.wraptable
        L18_2 = L16_2
        L19_2 = {}
        L20_2 = L16_2.amount
        L20_2 = L20_2 + L11_2
        L19_2.amount = L20_2
        L17_2 = L17_2(L18_2, L19_2)
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = L10_2
        L20_2 = L17_2
        L18_2(L19_2, L20_2)
      end
      return L10_2
    elseif L9_2 == "vip_tree" then
      L10_2 = A2_2.model
      L10_2 = L10_2.actions
      L10_2 = L10_2.vip_tree
      L11_2 = L10_2
      L10_2 = L10_2.get_daily_quest_reward
      L12_2 = A3_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A1_2
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    elseif L9_2 == "valor_tree" then
      L10_2 = A2_2.model
      L10_2 = L10_2.actions
      L10_2 = L10_2.valor_tree
      L11_2 = L10_2
      L10_2 = L10_2.get_daily_quest_reward
      L12_2 = A3_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A1_2
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  return A1_2
end

L5_1.apply_modificator = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = L0_1.get_level_rewards
  L5_2 = A0_2.def
  L5_2 = L5_2.rewards
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.def
  L5_2 = L5_2.modificator
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.have_modificator
    L7_2 = A1_2
    L8_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.apply_modificator
      L7_2 = L4_2
      L8_2 = A1_2
      L9_2 = A2_2
      L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
      L4_2 = L5_2
    end
  end
  return L4_2
end

L5_1.get_rewards = L6_1
return L5_1

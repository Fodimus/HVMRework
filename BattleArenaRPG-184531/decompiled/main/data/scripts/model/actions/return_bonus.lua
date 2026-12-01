local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.actions.simple"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.chest_drop"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)
L5_1.name = "return_bonus"
L6_1 = 86400

function L7_1()
  local L0_2, L1_2
  L0_2 = L1_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L5_1.day_reset_time = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_bonus_data
    L4_2 = L4_2(L5_2)
    L4_2 = #L4_2
    L5_2 = L6_1
    L4_2 = L4_2 * L5_2
    L5_2 = {}
    L6_2 = L3_2.name
    L5_2.name = L6_2
    L5_2.def = L3_2
    L6_2 = L3_2.mul
    L5_2.mul = L6_2
    L5_2.active = true
    L6_2 = A0_2.started_at
    L5_2.start_at = L6_2
    L6_2 = A0_2.started_at
    L6_2 = L6_2 + L4_2
    L5_2.end_at = L6_2
    return L5_2
  end
  L4_2 = {}
  L5_2 = A0_2.name
  L4_2.name = L5_2
  L4_2.def = L3_2
  L4_2.active = false
  return L4_2
end

L5_1.get_info = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.started_at
  if L1_2 == 0 then
    L1_2 = false
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_bonus_data
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2[1]
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.last_quest_taken
  L3_2 = #L1_2
  if L2_2 >= L3_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = true
  return L2_2
end

L5_1.is_active = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.get_action_extra_data
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L2_2.quests
  if not L3_2 then
    L3_2 = {}
  end
  return L3_2
end

L5_1.get_bonus_data = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.need_start
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = "[return_bonus] time is ok"
    L4_2 = A1_2.exec_time
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.start
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L5_1.process_login = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.last_login_at
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = L2_2.level
  if L3_2 < L4_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.tutorial
  L3_2 = L3_2.intro
  if L3_2 < 100 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.last_login_at
  L3_2 = A1_2 - L3_2
  L4_2 = A0_2.counter_start
  L4_2 = L4_2 + 1
  L5_2 = L1_1.action_settings
  L5_2 = L5_2.return_bonus_offline
  L5_2 = L5_2[L4_2]
  if not L5_2 then
    L5_2 = L1_1.action_settings
    L5_2 = L5_2.return_bonus_offline
    L6_2 = L1_1.action_settings
    L6_2 = L6_2.return_bonus_offline
    L6_2 = #L6_2
    L5_2 = L5_2[L6_2]
  end
  L6_2 = L6_1
  L6_2 = L5_2 * L6_2
  L7_2 = L3_2 > L6_2
  return L7_2
end

L5_1.need_start = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.need_start
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = A1_2.exec_time
  A0_2.started_at = L2_2
  L2_2 = A0_2.counter_start
  L2_2 = L2_2 + 1
  A0_2.counter_start = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_skins
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.exec_time
  A0_2.next_quest_at = L2_2
  A0_2.last_quest_taken = 0
end

L5_1.start = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.get_action_extra_data
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.heroes
  L6_2 = ipairs
  L7_2 = L4_2.skins
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L1_1.skins
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L12_2 = L3_1.skin_types
      L12_2 = L12_2._tostring
      L13_2 = L11_2.type
      L12_2 = L12_2[L13_2]
      L13_2 = L11_2.hero_id
      L13_2 = L5_2[L13_2]
      L14_2 = 1
      L16_2 = L13_2
      L15_2 = L13_2.is_unlocked
      L15_2 = L15_2(L16_2)
      if L15_2 then
        L16_2 = L13_2
        L15_2 = L13_2.get_skin_level
        L17_2 = L11_2.id
        L15_2 = L15_2(L16_2, L17_2)
        if 0 < L15_2 then
          L14_2 = 0
        end
      end
      L15_2 = L2_2[L12_2]
      if not L15_2 then
        L15_2 = {}
        L2_2[L12_2] = L15_2
      end
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L2_2[L12_2]
      L17_2 = {}
      L17_2.skin_id = L10_2
      L17_2.priority = L14_2
      L15_2(L16_2, L17_2)
    end
  end
  L6_2 = {}
  L7_2 = pairs
  L8_2 = L2_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = {}
    L6_2[L10_2] = L12_2
    L12_2 = 0
    L13_2 = table
    L13_2 = L13_2.sort
    L14_2 = L11_2
    
    function L15_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = L12_2
      L3_3 = A0_3.priority
      if L2_3 < L3_3 then
        L2_3 = A0_3.priority
        L12_2 = L2_3
      end
      L2_3 = L12_2
      L3_3 = A1_3.priority
      if L2_3 < L3_3 then
        L2_3 = A1_3.priority
        L12_2 = L2_3
      end
      L2_3 = A0_3.priority
      L3_3 = A1_3.priority
      if L2_3 == L3_3 then
        L2_3 = A0_3.skin_id
        L3_3 = A1_3.skin_id
        L2_3 = L2_3 < L3_3
        return L2_3
      end
      L2_3 = A0_3.priority
      L3_3 = A1_3.priority
      L2_3 = L2_3 > L3_3
      return L2_3
    end
    
    L13_2(L14_2, L15_2)
    L13_2 = ipairs
    L14_2 = L11_2
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = L17_2.priority
      if L12_2 > L18_2 then
        goto lbl_84
      end
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L6_2[L10_2]
      L20_2 = L17_2.skin_id
      L18_2(L19_2, L20_2)
    end
    ::lbl_84::
  end
  L7_2 = {}
  L8_2 = ipairs
  L9_2 = L4_2.quests
  if not L9_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.t
    if L13_2 == "skin" then
      L13_2 = L12_2.f
      L13_2 = L6_2[L13_2]
      if not L13_2 then
        L13_2 = {}
      end
      L14_2 = A1_2.rand
      L15_2 = L14_2
      L14_2 = L14_2.random_element
      L16_2 = L13_2
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L7_2
      L17_2 = L12_2.f
      L18_2 = ":"
      L19_2 = L14_2
      L17_2 = L17_2 .. L18_2 .. L19_2
      L15_2(L16_2, L17_2)
    end
  end
  L8_2 = table
  L8_2 = L8_2.concat
  L9_2 = L7_2
  L10_2 = ";"
  L8_2 = L8_2(L9_2, L10_2)
  A0_2.skins = L8_2
end

L5_1.set_skins = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = type
  L2_2 = A0_2.skins
  L1_2 = L1_2(L2_2)
  if L1_2 == "number" then
    L1_2 = A0_2.skins
    if L1_2 == 0 then
      L1_2 = {}
      return L1_2
    end
  end
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = A0_2.skins
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = string
    L6_2 = L6_2.match
    L7_2 = L5_2
    L8_2 = "^([%a-z_]+):([%d_]+)"
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    if L6_2 and L7_2 then
      L8_2 = tonumber
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      L1_2[L6_2] = L8_2
    end
  end
  return L1_2
end

L5_1.get_skins = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.get_skins
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2[A1_2]
  if not L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_def
    L4_2 = L4_2(L5_2)
    L5_2 = L1_1
    L6_2 = L5_2
    L5_2 = L5_2.get_action_extra_data
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L5_2 = {}
    end
    L6_2 = ipairs
    L7_2 = L5_2.skins
    if not L7_2 then
      L7_2 = {}
    end
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L1_1.skins
      L11_2 = L11_2.by_id
      L11_2 = L11_2[L10_2]
      if L11_2 then
        L12_2 = L3_1.skin_types
        L12_2 = L12_2._tostring
        L13_2 = L11_2.type
        L12_2 = L12_2[L13_2]
        if L12_2 == A1_2 then
          L3_2 = L10_2
          break
        end
      end
    end
  end
  return L3_2
end

L5_1.get_skin = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A2_2.throw
    L4_2 = "not active"
    L3_2(L4_2)
  end
  L3_2 = A0_2.last_quest_taken
  L3_2 = L3_2 + 1
  L5_2 = A0_2
  L4_2 = A0_2.get_bonus_data
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2[L3_2]
  if not L5_2 then
    L6_2 = A2_2.throw
    L7_2 = "not exist"
    L6_2(L7_2)
  end
  L6_2 = A1_2.exec_time
  L7_2 = A0_2.next_quest_at
  if L6_2 <= L7_2 then
    L6_2 = A2_2.throw
    L7_2 = "not ready"
    L6_2(L7_2)
  end
  A0_2.last_quest_taken = L3_2
  L7_2 = A1_2
  L6_2 = A1_2.get_begin_of_local_day
  L8_2 = L5_1.day_reset_time
  L8_2 = L8_2()
  L9_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L6_1
  L7_2 = L6_2 + L7_2
  A0_2.next_quest_at = L7_2
  L7_2 = {}
  A2_2.rewards = L7_2
  L7_2 = {}
  A2_2.chests = L7_2
  L7_2 = L5_2.t
  if L7_2 == "skin" then
    L8_2 = A0_2
    L7_2 = A0_2.get_skin
    L9_2 = L5_2.f
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A2_2.rewards
    L10_2 = {}
    L10_2.id = L7_2
    L11_2 = L3_1.reward_type
    L11_2 = L11_2.skin
    L10_2.type = L11_2
    L10_2.amount = 1
    L8_2(L9_2, L10_2)
  else
    L7_2 = L5_2.t
    if L7_2 == "legend_chest" then
      L7_2 = A1_2.ds
      L7_2 = L7_2.user
      L7_2 = L7_2.pvp_arena
      L8_2 = L7_2
      L7_2 = L7_2.get_current_league
      L9_2 = A1_2.exec_time
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = 1
      L9_2 = L1_1.pvp_arena_leagues
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L7_2]
      if L9_2 then
        L10_2 = L9_2.chest_level
        L8_2 = L10_2 or L8_2
        if not L10_2 then
        end
      end
      L10_2 = L4_1.generate
      L11_2 = A1_2
      L12_2 = {}
      L12_2.type = "legend"
      L12_2.level = L8_2
      L13_2 = A0_2.name
      L12_2.mechanics = L13_2
      L13_2 = A2_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = {}
      L11_2.type = "legend"
      L11_2.level = L8_2
      L11_2.rewards = L10_2
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A2_2.chests
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
      L12_2 = ipairs
      L13_2 = L10_2 or L13_2
      if not L10_2 then
        L13_2 = {}
      end
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = A2_2.rewards
        L19_2 = L16_2
        L17_2(L18_2, L19_2)
      end
    end
  end
  L7_2 = ipairs
  L8_2 = A2_2.rewards
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A2_2
    L12_2 = A2_2.add_item
    L14_2 = A1_2
    L15_2 = L11_2
    L12_2(L13_2, L14_2, L15_2)
  end
end

L5_1.accept = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.next_quest_at
    L2_2 = A1_2 > L2_2
    return L2_2
  end
end

L5_1.has_complete = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2.last_quest_taken
  L3_2 = L3_2 + 1
  if A1_2 == L3_2 then
    L4_2 = A0_2.next_quest_at
    if A2_2 > L4_2 then
      L4_2 = "ready"
      return L4_2
  end
  elseif A1_2 < L3_2 then
    L4_2 = "complete"
    return L4_2
  else
    L4_2 = "wait"
    return L4_2
  end
end

L5_1.get_state = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A1_2
  L4_2 = A1_2.get_begin_of_local_day
  L6_2 = L5_1.day_reset_time
  L6_2 = L6_2()
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2
  L5_2 = A1_2.get_begin_of_local_day
  L7_2 = L5_1.day_reset_time
  L7_2 = L7_2()
  L8_2 = A0_2.next_quest_at
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2.last_quest_taken
  L6_2 = L6_2 + 1
  if L4_2 >= L5_2 then
    L6_2 = L6_2 + 1
  end
  L7_2 = A2_2 == L6_2
  return L7_2
end

L5_1.is_tomorow_day = L7_1
return L5_1

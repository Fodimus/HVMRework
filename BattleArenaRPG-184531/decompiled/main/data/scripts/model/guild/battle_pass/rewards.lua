local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.get_context
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_defs_list
  L5_2 = L5_2(L6_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.get
    L13_2 = L10_2.id
    L11_2 = L11_2(L12_2, L13_2)
    L13_2 = L11_2
    L12_2 = L11_2.can_take
    L14_2 = L4_2
    L15_2 = L10_2
    L16_2 = A2_2
    L17_2 = A3_2
    L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
    if L12_2 then
      L15_2 = L11_2
      L14_2 = L11_2.take
      L16_2 = L4_2
      L17_2 = L10_2
      L18_2 = A1_2
      L14_2(L15_2, L16_2, L17_2, L18_2)
    end
  end
end

L1_1.take_all = L2_1

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L1_1.get = L2_1

function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.guild_battle_pass
  L2_2 = L1_2
  L1_2 = L1_2.get_season_def
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = {}
    return L2_2
  end
  L2_2 = L1_2.rewards
  L2_2 = L2_2.list
  L2_2 = L2_2.by_id_sorted
  return L2_2
end

L1_1.get_list = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if A1_2 then
    L2_2 = {}
    L3_2 = pairs
    L4_2 = A1_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L2_2[L6_2] = L7_2
    end
    A1_2 = L2_2
  else
    L2_2 = {}
    A1_2 = L2_2
  end
  L2_2 = setmetatable
  L3_2 = A1_2
  L4_2 = {}
  L4_2.__index = A0_2
  return L2_2(L3_2, L4_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = A0_2.root
    L3_2 = L3_2.guild_battle_pass
    L4_2 = L3_2
    L3_2 = L3_2.get_season_def
    L3_2 = L3_2(L4_2)
  end
  if not L3_2 then
    L4_2 = {}
    return L4_2
  end
  L4_2 = ipairs
  L5_2 = L3_2.rewards
  L5_2 = L5_2.list
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L3_2.seasonal
    L9_2 = L9_2.by_id
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L10_2 = L2_1
    L11_2 = L8_2
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    L2_2[L7_2] = L10_2
  end
  return L2_2
end

L1_1.get_defs_list = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.root
  L2_2 = L2_2.guild_battle_pass
  L3_2 = L2_2
  L2_2 = L2_2.get_season_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = {}
    return L3_2
  end
  L3_2 = L2_2.rewards
  L3_2 = L3_2.list
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = L2_2.seasonal
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = L2_1
  L6_2 = L3_2
  L7_2 = L4_2
  return L5_2(L6_2, L7_2)
end

L1_1.get_def = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_list
  L1_2 = L1_2(L2_2)
  L2_2 = #L1_2
  if L2_2 == 0 then
    L3_2 = 0
    return L3_2
  end
  L3_2 = L1_2[L2_2]
  L3_2 = L3_2.personal_progress_target
  return L3_2
end

L1_1.get_max_show_pp = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_defs_list
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.personal_progress_target
    L10_2 = L1_2[L9_2]
    if not L10_2 then
      L11_2 = {}
      L11_2.progress_target = L9_2
      L10_2 = L11_2
      L1_2[L9_2] = L10_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L2_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
    L11_2 = {}
    L12_2 = L8_2.id
    L11_2.id = L12_2
    L11_2.def = L8_2
    L13_2 = A0_2
    L12_2 = A0_2.get
    L14_2 = L8_2.id
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.model = L12_2
    L12_2 = L0_1.guild_bp_reward_type
    L12_2 = L12_2._tostring
    L13_2 = L8_2.type
    L12_2 = L12_2[L13_2]
    L10_2[L12_2] = L11_2
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L2_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.progress_target
    L3_3 = A1_3.progress_target
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  return L2_2
end

L1_1.get_format_list = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.get_list
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.reward_tag
    if L7_2 == "safe" then
      return L6_2
    end
  end
  L2_2 = nil
  return L2_2
end

L1_1.get_safe_def = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A1_2.guild
  L4_2 = L3_2
  L3_2 = L3_2.is_valid
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.guild_battle_pass
  L4_2 = L3_2
  L3_2 = L3_2.get_season_def
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.guild_battle_pass
  L5_2 = L4_2
  L4_2 = L4_2.get_progress
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_list
  L5_2 = L5_2(L6_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.lock_for_take
    if not L11_2 then
      L12_2 = A0_2
      L11_2 = A0_2.get
      L13_2 = L10_2.id
      L11_2 = L11_2(L12_2, L13_2)
      L13_2 = L11_2
      L12_2 = L11_2.can_take
      L14_2 = A1_2
      L15_2 = L10_2
      L16_2 = L4_2
      L17_2 = A2_2
      L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
      if L12_2 then
        L14_2 = true
        return L14_2
      end
    end
  end
end

L1_1.has_complete = L3_1
return L1_1

local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = 86400

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = L0_1.guild_bp_daily_quests
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get
    L9_2 = L6_2.id
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.start
    L8_2(L9_2)
  end
  L2_2 = A0_2.info
  L2_2.last_reset_at = A1_2
end

L2_1.generate = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L2_1.get = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L1_2 = L1_2.guild_battle_pass
  L2_2 = L1_2
  L1_2 = L1_2.get_reset_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.info
  L2_2 = L2_2.last_reset_at
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_begin_of_the_day
  L6_2 = L1_2
  L7_2 = L3_1
  L7_2 = L2_2 + L7_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  return L4_2
end

L2_1.get_next_reset_time = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_next_reset_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.guild_battle_pass
  L4_2 = L3_2
  L3_2 = L3_2.is_active
  L5_2 = A1_2
  L3_2 = A1_2 >= L2_2 and L3_2
  return L3_2
end

L2_1.need_reset = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.reset
    L6_2(L7_2)
  end
end

L2_1.reset = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.need_reset
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    return
  end
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.get_state
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L6_2
    L8_2 = L6_2.is_video
    L8_2 = L8_2(L9_2)
    if not L8_2 then
      L8_2 = L1_1.quest_state
      L8_2 = L8_2.taken
      if L7_2 ~= L8_2 then
        return
      end
    end
  end
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.start
    L7_2(L8_2)
  end
  L2_2 = true
  return L2_2
end

L2_1.try_restart = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.get_state
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L1_1.quest_state
    L8_2 = L8_2.complete
    if L7_2 == L8_2 then
      L8_2 = true
      return L8_2
    end
  end
end

L2_1.has_complete = L4_1
return L2_1

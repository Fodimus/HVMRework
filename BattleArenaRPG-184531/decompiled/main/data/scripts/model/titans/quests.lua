local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = L0_1.titans_pve_quests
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
  L2_2.last_season = A1_2
end

L2_1.generate = L3_1

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L2_1.get = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.titans_pve
  L2_2 = L1_2
  L1_2 = L1_2.get_active_season
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.info
  L2_2 = L2_2.last_season
  L2_2 = L2_2 ~= L1_2
  return L2_2
end

L2_1.need_reset = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.clear
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.generate
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L2_1.on_season_start = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.need_reset
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.start
  L4_2(L5_2)
  L4_2 = true
  return L4_2
end

L2_1.try_restart = L3_1

function L3_1(A0_2, A1_2)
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

L2_1.has_complete = L3_1
return L2_1

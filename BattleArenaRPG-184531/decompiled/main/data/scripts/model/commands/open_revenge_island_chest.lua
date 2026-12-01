local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.chest_drop"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "open_revenge_island_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L6_1.optional = true
L5_1.count = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = {}
  A0_2.chests = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.islands
  L4_2 = L2_2
  L3_2 = L2_2.get_revenge_total_enemies
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_revenge_current_wins
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_revenge_chest_taken
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.pvp_arena
  L7_2 = L6_2
  L6_2 = L6_2.get_current_league_level
  L8_2 = A1_2.exec_time
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L8_2 = L2_1.revenge_chests
  L8_2 = L8_2.by_teams
  L8_2 = L8_2[L3_2]
  if L8_2 then
    L8_2 = L2_1.revenge_chests
    L8_2 = L8_2.by_teams
    L8_2 = L8_2[L3_2]
    L8_2 = L8_2.chests
  end
  if not L8_2 then
    L9_2 = A0_2.throw
    L10_2 = "chests doesnt exist"
    L9_2(L10_2)
  end
  L9_2 = A0_2.args
  L9_2 = L9_2.count
  if not L9_2 then
    L9_2 = 1
  end
  L10_2 = 1
  L11_2 = L9_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = L5_2 + L13_2
    L14_2 = L8_2[L14_2]
    if not L14_2 then
      L15_2 = A0_2.throw
      L16_2 = "reward chest dont exist"
      L15_2(L16_2)
    end
    L15_2 = L14_2.target_wins
    if L4_2 < L15_2 then
      L15_2 = A0_2.throw
      L16_2 = "reward chest requests more wins"
      L15_2(L16_2)
    end
    L15_2 = {}
    L16_2 = L14_2.chest_type_name
    L15_2.type = L16_2
    L15_2.level = L7_2
    L15_2.mechanics = "islands"
    L16_2 = L3_1.generate
    L17_2 = A1_2
    L18_2 = L15_2
    L19_2 = A0_2
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    L17_2 = A0_2.chests
    L18_2 = {}
    L17_2[L13_2] = L18_2
    L17_2 = ipairs
    L18_2 = L16_2
    L17_2, L18_2, L19_2 = L17_2(L18_2)
    for L20_2, L21_2 in L17_2, L18_2, L19_2 do
      L23_2 = A0_2
      L22_2 = A0_2.add_item
      L24_2 = A1_2
      L25_2 = L21_2
      L26_2 = {}
      L22_2(L23_2, L24_2, L25_2, L26_2)
      L22_2 = table
      L22_2 = L22_2.insert
      L23_2 = A0_2.rewards
      L24_2 = L21_2
      L22_2(L23_2, L24_2)
      L22_2 = table
      L22_2 = L22_2.insert
      L23_2 = A0_2.chests
      L23_2 = L23_2[L13_2]
      L24_2 = L21_2
      L22_2(L23_2, L24_2)
    end
    L17_2 = L2_2.revenge
    L18_2 = L2_2.revenge
    L18_2 = L18_2.chest_taken
    L18_2 = L18_2 + 1
    L17_2.chest_taken = L18_2
  end
  L11_2 = A0_2
  L10_2 = A0_2.emmit_quest_event
  L12_2 = "event_island_chest_open"
  L13_2 = {}
  L13_2.count = L9_2
  L10_2(L11_2, L12_2, L13_2)
end

L4_1.execute_impl = L5_1
return L4_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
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
L5_1 = {}
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "open_daily_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.chests_daily
  L4_2 = L2_2
  L3_2 = L2_2.fixed_today
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "not fixed_today"
    L3_2(L4_2)
  end
  L3_2 = L2_2.group_id
  L4_2 = L2_2.chest_id_taken
  L4_2 = L4_2 + 1
  L5_2 = L2_1.chests_daily
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  L5_2 = L5_2.chests
  L5_2 = L5_2.by_chest_id
  L5_2 = L5_2[L4_2]
  if not L5_2 then
    L6_2 = A0_2.throw
    L7_2 = "chest does not exist"
    L6_2(L7_2)
  end
  L7_2 = L2_2
  L6_2 = L2_2.get_info
  L8_2 = A1_2.exec_time
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L9_2 = L2_2
  L8_2 = L2_2.get_curr_progress
  L10_2 = A1_2.exec_time
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L7_2[L4_2]
  L9_2 = L9_2.progress_target
  if L8_2 < L9_2 then
    L8_2 = A0_2.throw
    L9_2 = "curr_progress not enough"
    L8_2(L9_2)
  end
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L8_2 = L8_2.pvp_arena
  L9_2 = L8_2
  L8_2 = L8_2.get_current_league
  L10_2 = A1_2.exec_time
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = 1
  L10_2 = L2_1.pvp_arena_leagues
  L10_2 = L10_2.by_id
  L10_2 = L10_2[L8_2]
  if L10_2 then
    L11_2 = L10_2.chest_level
    L9_2 = L11_2 or L9_2
    if not L11_2 then
    end
  end
  L11_2 = {}
  L12_2 = L5_2.chest_type_name
  L11_2.type = L12_2
  L11_2.level = L9_2
  A0_2.chest = L11_2
  L11_2 = {}
  L12_2 = L5_2.chest_type_name
  L11_2.type = L12_2
  L11_2.level = L9_2
  L11_2.mechanics = "daily"
  L2_2.chest_id_taken = L4_2
  L12_2 = L3_1.generate
  L13_2 = A1_2
  L14_2 = L11_2
  L15_2 = A0_2
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L13_2 = ipairs
  L14_2 = L12_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L19_2 = A0_2
    L18_2 = A0_2.add_item
    L20_2 = A1_2
    L21_2 = L17_2
    L22_2 = {}
    L18_2(L19_2, L20_2, L21_2, L22_2)
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = A0_2.rewards
    L20_2 = L17_2
    L18_2(L19_2, L20_2)
  end
end

L4_1.execute_impl = L5_1
return L4_1

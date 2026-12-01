local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.set_pvp_arena_battle_result"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = {}
L4_1.type = "number"
L3_1.battle_id = L4_1
L4_1 = {}
L4_1.type = "number"
L4_1.is_enum = "battle_result_code"
L3_1.result_code = L4_1
L4_1 = {}
L4_1.type = "table"
L3_1.log = L4_1
L2_1.arguments_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_pvp_duel_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
end

L2_1.add_rewards = L3_1

function L3_1(A0_2, A1_2)
end

L2_1.process_battle_result = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1.process_quest_events = L3_1
return L2_1

local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L4_1.id = "number"
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "take_guild_battle_pass_quest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.guild_battle_pass_daily_quests
  L4_2 = L2_2
  L3_2 = L2_2.get
  L5_2 = A0_2.args
  L5_2 = L5_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.state
  L5_2 = L2_1.quest_state
  L5_2 = L5_2.complete
  if L4_2 ~= L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "quest must be completed"
    L4_2(L5_2)
  end
  L4_2 = {}
  A0_2.rewards = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.collect
  L6_2 = A0_2
  L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L4_2 = L2_2.try_restart
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.daily_quests_restarted = L4_2
  L4_2 = ipairs
  L5_2 = A0_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.add_item
    L11_2 = A1_2
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.emmit_quest_event
  L6_2 = "event_take_guild_battle_pass_quest"
  L4_2(L5_2, L6_2)
end

L3_1.execute_impl = L4_1
return L3_1

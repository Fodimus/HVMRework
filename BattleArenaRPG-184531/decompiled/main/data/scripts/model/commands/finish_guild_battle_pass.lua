local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L3_1 = {}
L2_1.arguments_def = L3_1
L2_1.need_guild_world = true

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "finish_guild_battle_pass"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.guild_battle_pass
  L4_2 = L2_2
  L3_2 = L2_2.need_finish_season
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "not need finish season"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_current_season_id
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.guild
  L4_2 = L4_2.ds
  L4_2 = L4_2.battle_pass
  L4_2 = L4_2[L3_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_progress
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  A0_2.rewards = L6_2
  L7_2 = L2_2
  L6_2 = L2_2.finish_season
  L8_2 = A0_2
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = ipairs
  L7_2 = A0_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.add_item
    L13_2 = A1_2
    L14_2 = L10_2
    L11_2(L12_2, L13_2, L14_2)
  end
end

L2_1.execute_impl = L3_1
return L2_1

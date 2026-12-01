local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.guild_base"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = {}
L4_1.type = "boolean"
L3_1.clear_old = L4_1
L2_1.arguments_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_guild_battle_pass"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.guild_battle_pass
  L3_2 = L2_2
  L2_2 = L2_2.get_active_season
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A0_2.throw
    L4_2 = "action not exist"
    L3_2(L4_2)
  end
  L3_2 = L2_2.id
  return L3_2
end

L2_1.get_season_id = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.guild_battle_pass
  L4_2 = L2_2
  L3_2 = L2_2.need_finish_season
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "need finish season"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.need_start_season
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "not need start season"
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_season_id
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.start_season
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L2_1.execute_user_world = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.args
  L3_2 = L3_2.clear_old
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_season_id
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = pairs
    L5_2 = A2_2.ds
    L5_2 = L5_2.battle_pass
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A2_2.ds
      L9_2 = L9_2.battle_pass
      L9_2 = L9_2[L7_2]
      if L9_2 then
        L11_2 = L9_2
        L10_2 = L9_2.clear_old
        L12_2 = L3_2
        L13_2 = A1_2.exec_time
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
end

L2_1.execute_guild_world = L3_1
return L2_1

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
L4_1.type = "number"
L4_1.optional = true
L3_1.guild_id = L4_1
L2_1.arguments_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "do_clanwar_withdraw"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
end

L2_1.execute_user_world = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.args
  L3_2 = L3_2.guild_id
  if L3_2 then
    L3_2 = A0_2.args
    L3_2 = L3_2.guild_id
    L4_2 = A2_2.id
    if L3_2 ~= L4_2 then
      return
    end
  end
  L3_2 = A2_2.ds
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.clanwar_withdraw_season
  L5_2 = A1_2.exec_time
  L3_2(L4_2, L5_2)
end

L2_1.execute_guild_world = L3_1
return L2_1

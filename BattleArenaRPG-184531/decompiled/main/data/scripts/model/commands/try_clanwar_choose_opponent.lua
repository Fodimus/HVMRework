local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.guild_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "table"
L5_1.guild_world = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.guild_id = L6_1
L6_1 = {}
L6_1.type = "number"
L6_1.is_enum = "guild_member_role"
L5_1.guild_role = L6_1
L6_1 = {}
L6_1.type = "boolean"
L5_1.is_hi = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.phase = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "try_clanwar_choose_opponent"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.clanwar
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "event not active"
    L4_2(L5_2)
  end
  L4_2 = L3_2.state
  L5_2 = L2_1.clanwar_state
  L5_2 = L5_2.battle
  if L4_2 ~= L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "event wrong state"
    L4_2(L5_2)
  end
  L4_2 = L3_2.current_season
  L4_2 = L4_2.join_time_to
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.guild_join_time
  if L4_2 < L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "event is locked"
    L4_2(L5_2)
  end
  L4_2 = L3_2.phase
  L5_2 = A0_2.args
  L5_2 = L5_2.phase
  if L4_2 ~= L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "wrong state"
    L4_2(L5_2)
  end
end

L4_1.execute_user_world = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.args
  L3_2 = L3_2.guild_role
  L4_2 = L2_1.guild_member_role
  L4_2 = L4_2.commander
  if L3_2 ~= L4_2 then
    L3_2 = A0_2.throw
    L4_2 = "wrong role"
    L3_2(L4_2)
  end
  L3_2 = A2_2.ds
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.clanwar_approved
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "clanwar is not approved"
    L3_2(L4_2)
  end
  L3_2 = A2_2.ds
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.has_enemy_for_phase
  L5_2 = A0_2.args
  L5_2 = L5_2.phase
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "have opponent"
    L3_2(L4_2)
  end
  L3_2 = A2_2.ds
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.old_opponent
  L5_2 = A0_2.args
  L5_2 = L5_2.guild_id
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "wrong opponent"
    L3_2(L4_2)
  end
  L3_2 = ipairs
  L4_2 = L3_1.clanwar_divisions
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.args
    L8_2 = L8_2.guild_world
    L9_2 = "clanwar_map_divisions_"
    L10_2 = L7_2.id
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    if not L8_2 then
      L9_2 = A0_2.throw
      L10_2 = "wrong map data"
      L9_2(L10_2)
    end
  end
  L3_2 = A2_2.ds
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.set_wait_oponent
  L3_2(L4_2)
end

L4_1.execute_guild_world = L5_1
return L4_1

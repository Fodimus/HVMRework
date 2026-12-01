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
L6_1.type = "number"
L6_1.is_enum = "guild_member_role"
L5_1.guild_role = L6_1
L6_1 = {}
L6_1.type = "table"
L5_1.params = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "try_clanwar_approve"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
  L5_2 = L5_2.prepare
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
  L4_2 = {}
  A0_2.divisions_search = L4_2
  L4_2 = ipairs
  L5_2 = L3_1.clanwar_divisions
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = "divisions_"
    L10_2 = L8_2.id
    L9_2 = L9_2 .. L10_2
    L10_2 = A0_2.args
    L10_2 = L10_2.params
    L11_2 = L8_2.id
    L10_2 = L10_2[L11_2]
    if not L10_2 or L10_2 == 0 then
      L11_2 = A0_2.throw
      L12_2 = "wrong divisions"
      L11_2(L12_2)
    end
    L11_2 = A0_2.divisions_search
    L11_2[L9_2] = L10_2
  end
end

L4_1.execute_user_world = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.args
  L3_2 = L3_2.guild_role
  L4_2 = L2_1.guild_member_role
  L4_2 = L4_2.commander
  if L3_2 ~= L4_2 then
    L3_2 = A0_2.args
    L3_2 = L3_2.guild_role
    L4_2 = L2_1.guild_member_role
    L4_2 = L4_2.coleader
    if L3_2 ~= L4_2 then
      L3_2 = A0_2.throw
      L4_2 = "wrong role"
      L3_2(L4_2)
    end
  end
  L3_2 = L3_1
  L4_2 = L3_2
  L3_2 = L3_2.get_event_season
  L5_2 = A1_2.exec_time
  L6_2 = "clanwar"
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A2_2.ds
  L4_2 = L4_2.clanwar
  L5_2 = L4_2
  L4_2 = L4_2.get_clanwar_season
  L4_2 = L4_2(L5_2)
  if not L3_2 or L3_2 ~= L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "clanwar not ready"
    L5_2(L6_2)
  end
  L5_2 = A2_2.ds
  L5_2 = L5_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.wait_approved
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = A2_2.ds
    L5_2 = L5_2.clanwar
    L6_2 = L5_2
    L5_2 = L5_2.clanwar_approved
    L7_2 = A1_2.exec_time
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = A0_2.throw
      L6_2 = "clanwar is approved"
      L5_2(L6_2)
    end
  end
  L5_2 = ipairs
  L6_2 = L3_1.clanwar_divisions
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A1_2.guild
    L10_2 = L10_2.ds
    L10_2 = L10_2.clanwar_map_divisions
    L11_2 = L9_2.id
    L10_2 = L10_2[L11_2]
    L12_2 = L10_2
    L11_2 = L10_2.get_defenders
    L13_2 = A1_2.exec_time
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L11_2[1]
    if not L12_2 then
      L12_2 = A0_2.throw
      L13_2 = "empty division"
      L12_2(L13_2)
    end
  end
  L5_2 = A2_2.ds
  L5_2 = L5_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.try_clanwar_approve_season
  L5_2(L6_2)
end

L4_1.execute_guild_world = L5_1
return L4_1

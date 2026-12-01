local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.guild_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.type = "number"
L4_1.division = L5_1
L5_1 = {}
L5_1.type = "number"
L4_1.zone_id = L5_1
L5_1 = {}
L5_1.type = "table"
L4_1.users = L5_1
L5_1 = {}
L5_1.type = "number"
L5_1.is_enum = "guild_member_role"
L4_1.guild_role = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "clanwar_delete_defender"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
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
end

L3_1.execute_user_world = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
  L3_2 = A2_2.ds
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.clanwar_approved
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "clanwar is approved"
    L3_2(L4_2)
  end
  L3_2 = A2_2.ds
  L3_2 = L3_2.clanwar_map_divisions
  L4_2 = A0_2.args
  L4_2 = L4_2.division
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_zone
  L6_2 = A0_2.args
  L6_2 = L6_2.zone_id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = A0_2.args
  L6_2 = L6_2.users
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A2_2.ds
    L10_2 = L10_2.clanwar_divisions
    L11_2 = L10_2
    L10_2 = L10_2.get_division
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = A0_2.args
    L11_2 = L11_2.division
    if L10_2 ~= L11_2 then
      L11_2 = A0_2.throw
      L12_2 = "wrong division"
      L11_2(L12_2)
    end
    L12_2 = L4_2
    L11_2 = L4_2.delete_defender
    L13_2 = L9_2
    L14_2 = A1_2.exec_time
    L11_2(L12_2, L13_2, L14_2)
  end
end

L3_1.execute_guild_world = L4_1
return L3_1

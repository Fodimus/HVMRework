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
L5_1.division = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.zone_id = L6_1
L6_1 = {}
L6_1.type = "table"
L5_1.users = L6_1
L6_1 = {}
L6_1.type = "number"
L6_1.is_enum = "guild_member_role"
L5_1.guild_role = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "clanwar_set_defender"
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

L4_1.execute_user_world = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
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
  L6_2 = L4_2
  L5_2 = L4_2.clear_defenders
  L5_2(L6_2)
  L5_2 = L4_2.def
  L6_2 = L5_2.defense
  L7_2 = A0_2.args
  L7_2 = L7_2.users
  L7_2 = #L7_2
  if L6_2 < L7_2 then
    L6_2 = A0_2.throw
    L7_2 = "defense limited"
    L6_2(L7_2)
  end
  L6_2 = L5_2.is_titan
  if L6_2 then
    L6_2 = "titans"
    if L6_2 then
      goto lbl_54
    end
  end
  L6_2 = "heroes"
  ::lbl_54::
  L7_2 = A2_2.ds
  L7_2 = L7_2.clanwar_defenders
  L9_2 = L7_2
  L8_2 = L7_2.get_type_defenders
  L10_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L3_1
  L10_2 = L9_2
  L9_2 = L9_2.get_event_season
  L11_2 = A1_2.exec_time
  L12_2 = "clanwar"
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = ipairs
  L11_2 = A0_2.args
  L11_2 = L11_2.users
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L8_2[L14_2]
    if not L15_2 then
      L15_2 = A2_2.ds
      L15_2 = L15_2.clanwar_divisions
      L16_2 = L15_2
      L15_2 = L15_2.squad_is_ready
      L17_2 = L14_2
      L18_2 = L9_2
      L15_2 = L15_2(L16_2, L17_2, L18_2)
      if L15_2 then
        goto lbl_83
      end
    end
    L15_2 = A0_2.throw
    L16_2 = "wrong user"
    L15_2(L16_2)
    ::lbl_83::
    L15_2 = A2_2.ds
    L15_2 = L15_2.clanwar_divisions
    L16_2 = L15_2
    L15_2 = L15_2.get_division
    L17_2 = L14_2
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = A0_2.args
    L16_2 = L16_2.division
    if L15_2 ~= L16_2 then
      L16_2 = A0_2.throw
      L17_2 = "wrong division"
      L16_2(L17_2)
    end
    L16_2 = A2_2.ds
    L16_2 = L16_2.clanwar_divisions
    L17_2 = L16_2
    L16_2 = L16_2.get_user_dimention
    L18_2 = L14_2
    L16_2 = L16_2(L17_2, L18_2)
    L18_2 = L4_2
    L17_2 = L4_2.set_defender
    L19_2 = L14_2
    L20_2 = L16_2
    L21_2 = A1_2.exec_time
    L17_2(L18_2, L19_2, L20_2, L21_2)
  end
end

L4_1.execute_guild_world = L5_1
return L4_1

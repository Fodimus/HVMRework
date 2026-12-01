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
  L4_2 = "clanwar_set_divisions"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
end

L4_1.execute_user_world = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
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
  L3_2 = A1_2.ds
  L3_2 = L3_2.actions
  L3_2 = L3_2.clanwar
  L5_2 = L3_2
  L4_2 = L3_2.get_info
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.state
  L6_2 = L2_1.clanwar_state
  L6_2 = L6_2.prepare
  if L5_2 ~= L6_2 then
    L5_2 = A0_2.throw
    L6_2 = "wrong state"
    L5_2(L6_2)
  end
  L5_2 = {}
  L6_2 = {}
  L7_2 = A2_2.ds
  L7_2 = L7_2.clanwar_map_divisions
  L8_2 = ipairs
  L9_2 = L3_1.clanwar_divisions
  L9_2 = L9_2.by_id_sorted
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.id
    L14_2 = {}
    L14_2.m = 0
    L14_2.def = L12_2
    L5_2[L13_2] = L14_2
    L13_2 = L12_2.id
    L13_2 = L7_2[L13_2]
    L15_2 = L13_2
    L14_2 = L13_2.get_defenders
    L16_2 = A1_2.exec_time
    L14_2, L15_2 = L14_2(L15_2, L16_2)
    L16_2 = L12_2.id
    L6_2[L16_2] = L15_2
  end
  L8_2 = ipairs
  L9_2 = A0_2.args
  L9_2 = L9_2.users
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.d
    L13_2 = L5_2[L13_2]
    if not L13_2 then
      L13_2 = A0_2.throw
      L14_2 = "wrong division"
      L13_2(L14_2)
    end
    L13_2 = L12_2.d
    L13_2 = L5_2[L13_2]
    L14_2 = L12_2.d
    L14_2 = L5_2[L14_2]
    L14_2 = L14_2.m
    L14_2 = L14_2 + 1
    L13_2.m = L14_2
  end
  L8_2 = pairs
  L9_2 = L5_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.m
    L14_2 = L12_2.def
    L14_2 = L14_2.max_users
    if not (L13_2 > L14_2) then
      L13_2 = L12_2.m
      L14_2 = L12_2.def
      L14_2 = L14_2.min_users
      if not (L13_2 < L14_2) then
        goto lbl_91
      end
    end
    L13_2 = A0_2.throw
    L14_2 = "wrong division"
    L13_2(L14_2)
    ::lbl_91::
  end
  L8_2 = L4_2.current_season
  L8_2 = L8_2.id
  L9_2 = A2_2.ds
  L9_2 = L9_2.clanwar_divisions
  L11_2 = L9_2
  L10_2 = L9_2.get_full_divisions
  L10_2 = L10_2(L11_2)
  L12_2 = L9_2
  L11_2 = L9_2.clear_leaders
  L11_2(L12_2)
  L11_2 = A2_2.ds
  L11_2 = L11_2.clanwar
  L12_2 = L11_2
  L11_2 = L11_2.clanwar_approved
  L13_2 = A1_2.exec_time
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L11_2 = A0_2.throw
    L12_2 = "clanwar is approved"
    L11_2(L12_2)
  end
  L11_2 = ipairs
  L12_2 = A0_2.args
  L12_2 = L12_2.users
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2.uid
    L10_2[L16_2] = nil
    L17_2 = L9_2
    L16_2 = L9_2.get_division
    L18_2 = L15_2.uid
    L16_2 = L16_2(L17_2, L18_2)
    if L16_2 then
      L17_2 = L15_2.d
      if L16_2 ~= L17_2 then
        L17_2 = L15_2.d
        L17_2 = L6_2[L17_2]
        L18_2 = L15_2.uid
        L17_2 = L17_2[L18_2]
        if L17_2 then
          L17_2 = A0_2.throw
          L18_2 = "user is defender"
          L17_2(L18_2)
        end
      end
    end
    L18_2 = L9_2
    L17_2 = L9_2.set_division
    L19_2 = L15_2.uid
    L20_2 = L15_2.d
    L17_2 = L17_2(L18_2, L19_2, L20_2)
    if not L17_2 then
      L17_2 = A0_2.throw
      L18_2 = "wrong division"
      L17_2(L18_2)
    end
  end
  L11_2 = pairs
  L12_2 = L10_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L17_2 = L9_2
    L16_2 = L9_2.delete_user_from_division
    L18_2 = L14_2
    L16_2(L17_2, L18_2)
  end
  L11_2 = A2_2.ds
  L11_2 = L11_2.clanwar
  L12_2 = L11_2
  L11_2 = L11_2.set_clanwar_season
  L13_2 = L8_2
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L12_2 = ipairs
    L13_2 = L3_1.clanwar_divisions
    L13_2 = L13_2.by_id_sorted
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = A2_2.ds
      L17_2 = L17_2.clanwar_map_divisions
      L18_2 = L16_2.id
      L17_2 = L17_2[L18_2]
      L18_2 = L17_2
      L17_2 = L17_2.on_division_set
      L19_2 = L8_2
      L17_2(L18_2, L19_2)
      L17_2 = A2_2.ds
      L17_2 = L17_2.clanwar_enemy_map_divisions
      L18_2 = L16_2.id
      L17_2 = L17_2[L18_2]
      L18_2 = L17_2
      L17_2 = L17_2.clear
      L17_2(L18_2)
    end
    L12_2 = A2_2.ds
    L12_2 = L12_2.clanwar
    L13_2 = L12_2
    L12_2 = L12_2.reset_withdraw
    L12_2(L13_2)
    L12_2 = A2_2.ds
    L12_2 = L12_2.clanwar_defenders
    L13_2 = L12_2
    L12_2 = L12_2.clear_data
    L12_2(L13_2)
  end
end

L4_1.execute_guild_world = L5_1
return L4_1

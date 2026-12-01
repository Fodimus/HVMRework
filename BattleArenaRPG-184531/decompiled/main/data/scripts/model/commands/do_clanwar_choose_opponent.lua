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
  L4_2 = "do_clanwar_choose_opponent"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
end

L4_1.execute_user_world = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A2_2.ds
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.on_choose_opponent
  L5_2 = A0_2.args
  L5_2 = L5_2.phase
  L6_2 = A0_2.args
  L6_2 = L6_2.guild_id
  L7_2 = A0_2.args
  L7_2 = L7_2.is_hi
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if not L3_2 then
    return
  end
  L4_2 = ipairs
  L5_2 = L3_1.clanwar_divisions
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A2_2.ds
    L9_2 = L9_2.clanwar_enemy_map_divisions
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L11_2 = L9_2
    L10_2 = L9_2.clear
    L10_2(L11_2)
    L10_2 = A0_2.args
    L10_2 = L10_2.guild_world
    L11_2 = "clanwar_map_divisions_"
    L12_2 = L8_2.id
    L11_2 = L11_2 .. L12_2
    L10_2 = L10_2[L11_2]
    if L10_2 then
      L12_2 = L9_2
      L11_2 = L9_2.create_map
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L4_2 = A2_2.ds
  L4_2 = L4_2.clanwar_history
  L5_2 = L4_2
  L4_2 = L4_2.clear
  L4_2(L5_2)
  L4_2 = A2_2.ds
  L4_2 = L4_2.clanwar
  L5_2 = L4_2
  L4_2 = L4_2.delete_wait_oponent
  L4_2(L5_2)
end

L4_1.execute_guild_world = L5_1
return L4_1

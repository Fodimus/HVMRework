local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.guild_expedition_battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.guild_expedition_boss_battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = require
L7_1 = "battle.headless_battle"
L6_1, L7_1 = L6_1(L7_1)
L5_1 = L5_1(L6_1, L7_1)

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.mechanics = "guild_expedition"
  A0_2.data = A1_2
  L2_2 = A1_2.expedition_id
  A0_2.expedition_id = L2_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = A0_2.data
  L2_2 = L2_2.opponent_type
  L3_2 = L4_1.expedition_opponent_type
  L3_2 = L3_2.pve_boss
  if L2_2 == L3_2 then
    L2_2 = L3_1.create
    L3_2 = A0_2.data
    L4_2 = L1_1.instance
    L2_2 = L2_2(L3_2, L4_2)
    L1_2 = L2_2
  else
    L2_2 = L2_1.create
    L3_2 = A0_2.data
    L4_2 = L1_1.instance
    L2_2 = L2_2(L3_2, L4_2)
    L1_2 = L2_2
  end
  return L1_2
end

L5_1.create_battle = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.create_battle
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_units_data
  L2_2, L3_2 = L2_2(L3_2)
  L5_2 = L1_2
  L4_2 = L1_2.init_left_camp
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L5_2 = L1_2
  L4_2 = L1_2.init_right_camp
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  A0_2.model = L1_2
end

L5_1.init_battle = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.guild_expedition_heroes
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2
  L2_2 = L2_2.dump
  L4_2 = A0_2.expedition_id
  L5_2 = L1_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  return L2_2(L3_2, L4_2, L5_2, L6_2)
end

L5_1.dump_unit = L6_1
return L5_1

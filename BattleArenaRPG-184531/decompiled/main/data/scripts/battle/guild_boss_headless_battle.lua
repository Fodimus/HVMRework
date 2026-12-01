local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.guild_boss_battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "scenes.guild_boss_battle_scene"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = require
L6_1 = "battle.headless_battle"
L5_1, L6_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1)
L5_1 = L3_1.get_stat_data
L4_1.get_stat_data = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.mechanics = "guild_boss"
  A0_2.data = A1_2
  A0_2.battle = A0_2
  L2_2 = A1_2.battle_at
  A0_2.battle_at = L2_2
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = A0_2.data
  L3_2 = L3_2.seed
  L2_2.seed = L3_2
  L2_2.at = L1_2
  A0_2.battle_start_data = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_units_data
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L2_1.create
  L5_2 = A0_2.battle_start_data
  L6_2 = L1_1.instance
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.init_left_camp
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.init_right_camp
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  A0_2.model = L4_2
end

L4_1.init_battle = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.data
  L2_2 = L3_1.load_heroes_data
  L3_2 = L1_2.heroes
  L4_2 = "guild_boss"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.load_boss_data
  L4_2 = A0_2.battle_start_data
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L4_1.get_units_data = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.stat_end = L5_1
return L4_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.guild_expedition_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.unit"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.random"
L4_1 = L4_1(L5_1)
L5_1 = L3_1.modify
L6_1 = L0_1.class
L7_1 = L3_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = {}
  L5_2.is_monster = true
  L6_2 = L5_1
  L7_2 = 1
  L8_2 = A1_2.hp_mod
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.hp_mod = L6_2
  L6_2 = L5_1
  L7_2 = 1
  L8_2 = A1_2.pd_mod
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.pd_mod = L6_2
  L5_2.estimate_rank = true
  L5_2.estimate_skill = true
  L6_2 = A1_2.is_boss
  L5_2.is_boss = L6_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.seed
  L3_2 = A0_2.opponent_id
  L4_2 = A0_2.opponent_type
  L5_2 = L7_1
  L6_2 = L3_2
  L7_2 = L4_1
  L8_2 = L2_2
  L7_2 = L7_2(L8_2)
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L5_2.random_seed = L2_2
  L6_2 = A0_2.at
  L5_2.start_time = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.load_battle_options
  L9_2 = L5_2
  L8_2 = L5_2.load_user_battle_options
  L10_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = nil
  L6_2(L7_2, L8_2, L9_2)
  return L5_2
end

L7_1.create = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "GuildExpeditionBossBattle.from_log"
  L3_2 = L0_1.tostringf
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = L7_1
  L2_2 = A0_2.opponent_id
  L3_2 = L4_1
  L4_2 = A0_2.seed
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.opponent_type
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2.seed
  L1_2.random_seed = L2_2
  L2_2 = A0_2.heroes_battle_options
  if not L2_2 then
    L2_2 = {}
  end
  L1_2.heroes_battle_options = L2_2
  L2_2 = A0_2.enemies_battle_options
  if not L2_2 then
    L2_2 = {}
  end
  L1_2.enemies_battle_options = L2_2
  L2_2 = L7_1.init_from_log
  L3_2 = L1_2
  L4_2 = A0_2
  return L2_2(L3_2, L4_2)
end

L7_1.from_log = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L6_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L7_1.create_right_unit = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2.on_unit_die
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.config
  L3_2 = L3_2.is_boss
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.foreach_alive_unit
    L5_2 = L2_1.camp
    L5_2 = L5_2.right
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L8_2 = L6_2
      L7_2 = L6_2.do_die
      L7_2(L8_2)
    end
  end
end

L7_1.on_unit_die = L8_1
return L7_1

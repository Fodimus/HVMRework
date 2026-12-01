local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.stage_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.random"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.unit"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands.set_exercise_battle_result"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.buffs_class"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = assert
  L4_2 = L2_1.special_stages
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L5_2 = "unknown special_stage:"
  L6_2 = tostring
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.stage_def = L3_2
  L3_2 = assert
  L4_2 = L2_1.special_battles
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L5_2 = "unknown special_battle:"
  L6_2 = tostring
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.battle_def = L3_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.special_stages
  L3_2 = L3_2[A0_2]
  L3_2 = L3_2.start_id
  L4_2 = L3_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.generate_loot
  L6_2 = L4_2
  L7_2 = A1_2.model
  L7_2 = L7_2.special_stages
  L7_2 = L7_2[A0_2]
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = log
  L6_2 = L6_2.debug
  L7_2 = "ExerciseBattle:create monsters_loot:"
  L8_2 = L0_1.tostringf
  L9_2 = L5_2
  L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = L8_1
  L7_2 = A0_2
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.random_seed = L3_2
  L6_2.waves_monsters_loot = L5_2
  L8_2 = L6_2
  L7_2 = L6_2.load_battle_options
  L10_2 = L6_2
  L9_2 = L6_2.load_user_battle_options
  L11_2 = A1_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = nil
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = L6_2
  L7_2 = L6_2.setup_battle
  L9_2 = L6_2.battle_def
  L10_2 = 1
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = L6_2
  L7_2 = L6_2.collect_all_monsters
  L9_2 = L6_2.battle_def
  L9_2 = L9_2.waves
  L7_2(L8_2, L9_2)
  L6_2.start_time = A2_2
  return L6_2
end

L8_1.create = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "StageBattle.from_log"
  L3_2 = L0_1.tostringf
  L4_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L1_2 = L3_1
  L2_2 = A0_2.seed
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = A0_2.battle
  L3_2 = L3_2.stage
  L2_2.id = L3_2
  L3_2 = L2_1.special_stages
  L3_2 = L3_2.by_id
  L4_2 = A0_2.battle
  L4_2 = L4_2.stage
  L3_2 = L3_2[L4_2]
  L2_2.def = L3_2
  L3_2 = L6_1.generate_loot
  L4_2 = L1_2
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L8_1
  L5_2 = A0_2.battle
  L5_2 = L5_2.stage
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.restore_log = A0_2
  L4_2.waves_monsters_loot = L3_2
  L5_2 = A0_2.heroes_battle_options
  if not L5_2 then
    L5_2 = {}
  end
  L4_2.heroes_battle_options = L5_2
  L5_2 = A0_2.enemies_battle_options
  if not L5_2 then
    L5_2 = {}
  end
  L4_2.enemies_battle_options = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.setup_battle
  L7_2 = L4_2.battle_def
  L8_2 = 1
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L4_2
  L5_2 = L4_2.init_left_camp
  L7_2 = A0_2.heroes
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.restore_events
  L7_2 = A0_2.waves
  L8_2 = L4_2.wave_id
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.events
  L5_2(L6_2, L7_2)
  return L4_2
end

L8_1.from_log = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L7_1.check_apply_buffs
  L2_2 = A0_2
  L3_2 = A0_2.wave_def
  L3_2 = L3_2.exercise_action
  L1_2(L2_2, L3_2)
end

L8_1.start = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L2_1.special_stage_rewards
  L1_2 = L1_2.by_id
  L2_2 = A0_2.stage_def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_2.rewards
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = #L2_2
    L8_2 = L8_2 + 1
    L9_2 = L7_2.id
    L2_2[L8_2] = L9_2
  end
  A0_2.wave_monstres_loot = L2_2
end

L8_1.collect_all_loot = L9_1
return L8_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.pvp_battle"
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
L7_1 = "model.battle.local_bot_hero"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.pvp_hero"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A2_2
  L5_2 = L8_1
  L6_2 = L3_1
  L7_2 = L4_2
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2.random_seed = L4_2
  L5_2.start_id = A2_2
  if A3_2 then
    L7_2 = L5_2
    L6_2 = L5_2.load_battle_options
    L9_2 = L5_2
    L8_2 = L5_2.load_user_battle_options
    L10_2 = A3_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = nil
    L6_2(L7_2, L8_2, L9_2)
  end
  L7_2 = L5_2
  L6_2 = L5_2.init_left_camp
  L8_2 = A0_2
  L6_2(L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.init_right_camp
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  return L5_2
end

L8_1.create = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L4_1.camp
  L2_2 = L2_2.left
  A0_2.player_camp = L2_2
  L2_2 = L4_1.camp
  L2_2 = L2_2.right
  A0_2.enemy_camp = L2_2
  L2_2 = L2_1.islands_settings
  L2_2 = L2_2.battle_time
  A0_2.time = L2_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.result
  L3_2 = L4_1.battle_result_code
  L3_2 = L3_2.cancel
  if L2_2 == L3_2 then
    L2_2 = true
    L3_2 = ipairs
    L4_2 = L1_2.enemies
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.is_dead
      if not L8_2 then
        L2_2 = false
        break
      end
    end
    if L2_2 then
      L3_2 = L4_1.battle_result_code
      L3_2 = L3_2.win
      L1_2.result = L3_2
    end
  end
  L2_2 = {}
  L1_2.start_heroes = L2_2
  L2_2 = ipairs
  L3_2 = A0_2.start_heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L0_1.copy
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L8_2 = L6_2.id
    L7_2.id = L8_2
    L8_2 = L6_2.hp_percent
    L7_2.hp_percent = L8_2
    L8_2 = L6_2.mp_percent
    L7_2.mp_percent = L8_2
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2.start_heroes
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L2_2 = {}
  L1_2.start_enemies = L2_2
  L2_2 = ipairs
  L3_2 = A0_2.start_enemies
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L0_1.copy
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L8_2 = L6_2.id
    L7_2.id = L8_2
    L8_2 = L6_2.hp_percent
    L7_2.hp_percent = L8_2
    L8_2 = L6_2.mp_percent
    L7_2.mp_percent = L8_2
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2.start_enemies
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L1_2.type = "islands"
  return L1_2
end

L8_1.get_log = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "IslandsBattle.from_log"
  L3_2 = L0_1.tostringf
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = L8_1
  L2_2 = A0_2.opponent_id
  L3_2 = L3_1
  L4_2 = A0_2.seed
  L3_2, L4_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2.level
  L1_2.spaceport_level = L2_2
  L1_2.restore_log = A0_2
  L2_2 = A0_2.enemies
  L1_2.enemies = L2_2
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
  L3_2 = L1_2
  L2_2 = L1_2.init_left_camp
  L4_2 = A0_2.start_heroes
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.init_right_camp
  L4_2 = A0_2.start_enemies
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.restore_events
  L4_2 = A0_2.events
  L2_2(L3_2, L4_2)
  return L1_2
end

L8_1.from_log = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L6_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L8_1.create_right_unit = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L7_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L8_1.create_left_unit = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L4_1.battle_result_code
  L2_2 = L2_2.win
  if A1_2 == L2_2 then
    L2_2 = 1
    L4_2 = A0_2
    L3_2 = A0_2.foreach_alive_unit
    L5_2 = A0_2.player_camp
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L6_2.attribs
      L7_2 = L7_2.HP_RECOVERY
      if 0 < L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.take_heal
        L9_2 = L6_2.attribs
        L9_2 = L9_2.HP_RECOVERY
        L10_2 = "hp_restore"
        L7_2(L8_2, L9_2, L10_2)
      end
      L7_2 = L6_2.attribs
      L7_2 = L7_2.ENERGY_RECOVERY
      L7_2 = L7_2 * L2_2
      if 0 < L7_2 then
        L9_2 = L6_2
        L8_2 = L6_2.take_heal
        L10_2 = L7_2
        L11_2 = "mp_restore"
        L8_2(L9_2, L10_2, L11_2)
      end
    end
  end
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.end_battle
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.end_battle = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.time
  if 0 < L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.foreach_alive_unit
    L3_2 = A0_2.player_camp
    L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
    for L4_2 in L1_2, L2_2, L3_2 do
      L6_2 = L4_2
      L5_2 = L4_2.allow_battle_end
      L5_2 = L5_2(L6_2)
      if not L5_2 then
        return
      end
    end
  end
  L1_2 = A0_2.active_relic
  if L1_2 then
    return
  end
  L1_2 = A0_2.alive_camps
  L2_2 = L4_1.camp_mod
  L2_2 = L2_2.both
  L1_2 = L1_2[L2_2]
  L1_2 = #L1_2
  if L1_2 == 0 then
    L2_2 = A0_2
    L1_2 = A0_2.end_battle
    L3_2 = L4_1.battle_result_code
    L3_2 = L3_2.draw
    L1_2(L2_2, L3_2)
  else
    L1_2 = L8_1.baseclass
    L1_2 = L1_2.process_end_conditions
    L2_2 = A0_2
    L1_2(L2_2)
  end
end

L8_1.process_end_conditions = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.start_heroes = L2_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.init_left_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.init_left_camp = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.start_enemies = L2_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.init_right_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.init_right_camp = L9_1
return L8_1

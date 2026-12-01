local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L7_1 = "model.battle.pvp_hero"
L6_1 = L6_1(L7_1)
L7_1 = L5_1.modify
L8_1 = L0_1.class
L9_1 = L5_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = {}
  L5_2.is_monster = true
  L6_2 = L7_1
  L7_2 = 1
  L8_2 = A1_2.hp_mod
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.hp_mod = L6_2
  L6_2 = L7_1
  L7_2 = 1
  L8_2 = A1_2.pd_mod
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.pd_mod = L6_2
  L5_2.estimate_rank = true
  L5_2.estimate_skill = true
  L2_2(L3_2, L4_2, L5_2)
end

L8_1._init = L9_1
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.seed
  L3_2 = A0_2.opponent_id
  L4_2 = A0_2.opponent_type
  L5_2 = L9_1
  L6_2 = L3_2
  L7_2 = L3_1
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

L9_1.create = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = assert
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  A0_2.opponent_id = L4_2
  A0_2.opponent_type = A3_2
  L4_2 = L9_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = L2_1.expedition_settings
  L4_2 = L4_2.battle_length
  A0_2.time = L4_2
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.opponent_id
  L1_2.opponent_id = L2_2
  L2_2 = A0_2.opponent_type
  L1_2.opponent_type = L2_2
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
  return L1_2
end

L9_1.get_log = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "GuildExpeditionBattle.from_log"
  L3_2 = L0_1.tostringf
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = L9_1
  L2_2 = A0_2.opponent_id
  L3_2 = L3_1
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
  L2_2 = L9_1.init_from_log
  L3_2 = L1_2
  L4_2 = A0_2
  return L2_2(L3_2, L4_2)
end

L9_1.from_log = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L8_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L9_1.create_right_unit = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L6_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L9_1.create_left_unit = L10_1

function L10_1(A0_2, A1_2)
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
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.end_battle
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.end_battle = L10_1

function L10_1(A0_2)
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
    L3_2 = L3_2.win
    L1_2(L2_2, L3_2)
  else
    L1_2 = L9_1.baseclass
    L1_2 = L1_2.process_end_conditions
    L2_2 = A0_2
    L1_2(L2_2)
  end
end

L9_1.process_end_conditions = L10_1
return L9_1

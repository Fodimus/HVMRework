local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.guild_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands.set_battle_result_base"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.battle_clanwar"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.type = "number"
L7_1.division_id = L8_1
L8_1 = {}
L8_1.type = "number"
L7_1.zone_id = L8_1
L8_1 = {}
L8_1.type = "number"
L8_1.is_enum = "battle_result_code"
L7_1.result_code = L8_1
L8_1 = {}
L8_1.type = "table"
L7_1.log = L8_1
L8_1 = {}
L8_1.type = "string"
L7_1.defender = L8_1
L8_1 = {}
L8_1.type = "number"
L7_1.team_id = L8_1
L6_1.arguments_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_clanwar_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = L4_1.verify_log_heroes
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L4_1.verify_log_enemies
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.guild
  L2_2 = L2_2.ds
  L2_2 = L2_2.clanwar_enemy_map_divisions
  L3_2 = A0_2.args
  L3_2 = L3_2.division_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_zone
  L5_2 = A0_2.args
  L5_2 = L5_2.zone_id
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.check_state
  L6_2 = L3_1.clanwar_zone_state
  L6_2 = L6_2.defended
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "wrong zone state"
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.divide_units
  L6_2 = A0_2.args
  L6_2 = L6_2.log
  L6_2 = L6_2.heroes
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L7_2 = #L4_2
  L8_2 = #L6_2
  L9_2 = L7_2 + L8_2
  if not (0 < L9_2) then
    L9_2 = A0_2.throw
    L10_2 = "empty units"
    L9_2(L10_2)
  end
  L10_2 = L3_2
  L9_2 = L3_2.get_defenders
  L9_2, L10_2 = L9_2(L10_2)
  L11_2 = A0_2.args
  L11_2 = L11_2.defender
  L11_2 = L10_2[L11_2]
  if not L11_2 then
    L11_2 = A0_2.throw
    L12_2 = "wrong opponent"
    L11_2(L12_2)
  end
  L11_2 = A0_2.args
  L11_2 = L11_2.log
  L11_2 = L11_2.battle_phase
  if not L11_2 then
    L12_2 = A0_2.throw
    L13_2 = "wrong phase"
    L12_2(L13_2)
  end
  L13_2 = L3_2
  L12_2 = L3_2.get_killed
  L12_2 = L12_2(L13_2)
  L13_2 = ipairs
  L14_2 = L12_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L17_2.uid
    L19_2 = A0_2.args
    L19_2 = L19_2.defender
    if L18_2 == L19_2 then
      L18_2 = L0_1.is_element_in_table
      L19_2 = L17_2.teams
      L20_2 = A0_2.args
      L20_2 = L20_2.team_id
      L18_2 = L18_2(L19_2, L20_2)
      if L18_2 then
        L18_2 = A0_2.throw
        L19_2 = "wrong opponent"
        L18_2(L19_2)
      end
    end
  end
  L13_2 = A0_2.args
  L13_2 = L13_2.result_code
  L14_2 = L3_1.battle_result_code
  L14_2 = L14_2.win
  L13_2 = L13_2 == L14_2
  A0_2.battle_scores = 0
  if L13_2 then
    L15_2 = L3_2
    L14_2 = L3_2.on_battle_win
    L16_2 = A0_2.args
    L16_2 = L16_2.log
    L16_2 = L16_2.battle_time
    L14_2 = L14_2(L15_2, L16_2)
    A0_2.battle_scores = L14_2
    L15_2 = L3_2
    L14_2 = L3_2.add_killed
    L16_2 = A0_2.args
    L16_2 = L16_2.defender
    L17_2 = A0_2.args
    L17_2 = L17_2.team_id
    L14_2(L15_2, L16_2, L17_2)
    L15_2 = L3_2
    L14_2 = L3_2.have_alive_defenders
    L16_2 = A1_2.exec_time
    L14_2 = L14_2(L15_2, L16_2)
    if not L14_2 then
      L15_2 = L3_2
      L14_2 = L3_2.set_state
      L16_2 = L3_1.clanwar_zone_state
      L16_2 = L16_2.boss
      L14_2(L15_2, L16_2)
    end
    L14_2 = A1_2.ds
    L14_2 = L14_2.clanwar_heroes
    L15_2 = ipairs
    L16_2 = A0_2.args
    L16_2 = L16_2.log
    L16_2 = L16_2.heroes
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = L19_2.id
      L20_2 = L14_2[L20_2]
      L20_2.is_dead = 0
      L20_2.is_defend = 0
      L21_2 = L19_2.is_dead
      if L21_2 then
        L20_2.is_dead = 1
      else
        L20_2.is_defend = 1
      end
      L20_2.phase_used = L11_2
    end
    L16_2 = A0_2
    L15_2 = A0_2.emmit_quest_event
    L17_2 = "add_clanwar_scores"
    L18_2 = {}
    L19_2 = A0_2.battle_scores
    L18_2.count = L19_2
    L15_2(L16_2, L17_2, L18_2)
  end
  L14_2 = {}
  L15_2 = A0_2.battle_scores
  L14_2.scores = L15_2
  L14_2.phase_num = L11_2
  L15_2 = A0_2.args
  L15_2 = L15_2.zone_id
  L14_2.zone_id = L15_2
  L15_2 = A0_2.args
  L15_2 = L15_2.team_id
  L14_2.team_id = L15_2
  L15_2 = A0_2.args
  L15_2 = L15_2.defender
  L14_2.opponent_uid = L15_2
  A0_2.battle_result = L14_2
  L15_2 = L2_2
  L14_2 = L2_2.unlock_by_user
  L16_2 = A1_2.user_id
  L14_2(L15_2, L16_2)
  L14_2 = A1_2.guild
  L14_2 = L14_2.ds
  L14_2 = L14_2.clanwar_history
  L15_2 = L14_2
  L14_2 = L14_2.on_battle_finish
  L16_2 = {}
  L17_2 = A0_2.args
  L17_2 = L17_2.log
  L17_2 = L17_2.start_time
  L16_2.attacked_at = L17_2
  L17_2 = A0_2.args
  L17_2 = L17_2.result_code
  L16_2.result = L17_2
  L17_2 = A0_2.args
  L17_2 = L17_2.zone_id
  L16_2.zone_id = L17_2
  L17_2 = A0_2.args
  L17_2 = L17_2.division_id
  L16_2.division_id = L17_2
  L17_2 = A1_2.user_id
  L16_2.attacker_uid = L17_2
  L17_2 = A0_2.args
  L17_2 = L17_2.defender
  L16_2.defender_uid = L17_2
  L17_2 = A0_2.args
  L17_2 = L17_2.team_id
  L16_2.team_id = L17_2
  L17_2 = A0_2.battle_scores
  L16_2.points = L17_2
  L14_2(L15_2, L16_2)
  L14_2 = A1_2.ds
  L14_2 = L14_2.clanwar_road
  L15_2 = L14_2
  L14_2 = L14_2.add_scores
  L16_2 = A0_2.battle_scores
  L14_2(L15_2, L16_2)
end

L6_1.execute_impl = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.args
  L3_2 = L3_2.log
  L3_2 = L3_2.battle_phase
  L5_2 = A2_2
  L4_2 = A2_2.dump
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L6_1.hero_dump = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L4_2 = A2_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = nil
  L5_2 = A2_2.type
  L6_2 = L3_1.unit_type
  L6_2 = L6_2.hero
  if L5_2 == L6_2 then
    L5_2 = A1_2.ds
    L5_2 = L5_2.heroes
    L6_2 = L3_2.id
    L5_2 = L5_2[L6_2]
    L6_2 = A0_2.assert
    L8_2 = L5_2
    L7_2 = L5_2.is_unlocked
    L7_2 = L7_2(L8_2)
    L8_2 = "locked hero"
    L9_2 = {}
    L10_2 = A2_2.id
    L9_2.hero_id = L10_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A1_2.ds
    L6_2 = L6_2.clanwar_heroes
    L7_2 = L3_2.id
    L4_2 = L6_2[L7_2]
  else
    L5_2 = A2_2.type
    L6_2 = L3_1.unit_type
    L6_2 = L6_2.pet
    if L5_2 == L6_2 then
      L5_2 = A1_2.ds
      L5_2 = L5_2.pets
      L6_2 = L3_2.id
      L5_2 = L5_2[L6_2]
      L6_2 = A0_2.assert
      L8_2 = L5_2
      L7_2 = L5_2.is_unlocked
      L7_2 = L7_2(L8_2)
      L8_2 = "locked pet"
      L9_2 = {}
      L10_2 = A2_2.id
      L9_2.pet_id = L10_2
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = A1_2.ds
      L6_2 = L6_2.clanwar_heroes
      L7_2 = L3_2.id
      L4_2 = L6_2[L7_2]
    else
      L5_2 = A2_2.type
      L6_2 = L3_1.unit_type
      L6_2 = L6_2.titan
      if L5_2 == L6_2 then
        L5_2 = A1_2.ds
        L5_2 = L5_2.titans
        L6_2 = L3_2.id
        L5_2 = L5_2[L6_2]
        L6_2 = A0_2.assert
        L8_2 = L5_2
        L7_2 = L5_2.is_unlocked
        L7_2 = L7_2(L8_2)
        L8_2 = "locked titan"
        L9_2 = {}
        L10_2 = A2_2.id
        L9_2.titan_id = L10_2
        L6_2(L7_2, L8_2, L9_2)
        L6_2 = A1_2.ds
        L6_2 = L6_2.clanwar_heroes
        L7_2 = L3_2.id
        L4_2 = L6_2[L7_2]
      end
    end
  end
  return L4_2
end

L6_1.get_hero_model = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.args
  L2_2 = L2_2.log
  L2_2 = L2_2.battle_phase
  L4_2 = A1_2
  L3_2 = A1_2.dump
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.is_dead
  if L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "try use dead hero"
    L4_2(L5_2)
  else
    L4_2 = L3_2.is_defend
    if L4_2 then
      L4_2 = A0_2.throw
      L5_2 = "try use defend hero"
      L4_2(L5_2)
    end
  end
end

L6_1.verify_sp_fields = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unit_type
  L4_2 = L3_1.unit_type
  L4_2 = L4_2.pet
  if L3_2 == L4_2 then
    L3_2 = L5_1.create_pet
    L4_2 = {}
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  else
    L3_2 = L2_2.unit_type
    L4_2 = L3_1.unit_type
    L4_2 = L4_2.titan
    if L3_2 == L4_2 then
      L3_2 = L5_1.create_titan
      L4_2 = {}
      L5_2 = A1_2
      return L3_2(L4_2, L5_2)
    else
      L3_2 = L5_1.create_left_unit
      L4_2 = {}
      L5_2 = A1_2
      return L3_2(L4_2, L5_2)
    end
  end
end

L6_1.get_battle_hero = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unit_type
  L4_2 = L3_1.unit_type
  L4_2 = L4_2.pet
  if L3_2 == L4_2 then
    L3_2 = L5_1.create_pet
    L4_2 = {}
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  else
    L3_2 = L5_1.create_right_unit
    L4_2 = {}
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  end
end

L6_1.get_battle_enemy = L7_1
return L6_1

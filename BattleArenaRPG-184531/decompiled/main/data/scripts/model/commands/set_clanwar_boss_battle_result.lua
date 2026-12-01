local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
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
L6_1 = "model.battle.battle_boss_clanwar"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.battle_immortal_boss_clanwar"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.battle_titan_immortal_boss_clanwar"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.battle_titan_boss_clanwar"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L10_1 = {}
L11_1 = {}
L11_1.type = "number"
L10_1.division_id = L11_1
L11_1 = {}
L11_1.type = "number"
L10_1.zone_id = L11_1
L11_1 = {}
L11_1.type = "number"
L11_1.is_enum = "battle_result_code"
L10_1.result_code = L11_1
L11_1 = {}
L11_1.type = "table"
L10_1.log = L11_1
L9_1.arguments_def = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_clanwar_boss_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = L4_1.verify_log_heroes
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.verify_log_enemies
  L4_2 = A0_2
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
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
  L6_2 = L6_2.boss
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
    L10_2 = "empty heroes"
    L9_2(L10_2)
  end
  L9_2 = A0_2.args
  L9_2 = L9_2.log
  L9_2 = L9_2.battle_phase
  if not L9_2 then
    L10_2 = A0_2.throw
    L11_2 = "wrong phase"
    L10_2(L11_2)
  end
  L10_2 = A0_2.args
  L10_2 = L10_2.result_code
  L11_2 = L3_1.battle_result_code
  L11_2 = L11_2.win
  L10_2 = L10_2 == L11_2
  A0_2.battle_scores = 0
  if L10_2 then
    L11_2 = A1_2.ds
    L11_2 = L11_2.clanwar_heroes
    L12_2 = ipairs
    L13_2 = A0_2.args
    L13_2 = L13_2.log
    L13_2 = L13_2.heroes
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L16_2.id
      L17_2 = L11_2[L17_2]
      L17_2.is_dead = 0
      L17_2.is_defend = 0
      L18_2 = L16_2.is_dead
      if L18_2 then
        L17_2.is_dead = 1
      else
        L17_2.is_defend = 1
      end
      L17_2.phase_used = L9_2
    end
    L13_2 = L3_2
    L12_2 = L3_2.on_boss_win
    L14_2 = A0_2.args
    L14_2 = L14_2.log
    L14_2 = L14_2.boss_soul
    if not L14_2 then
      L14_2 = 0
    end
    L12_2 = L12_2(L13_2, L14_2)
    A0_2.battle_scores = L12_2
    L13_2 = A0_2
    L12_2 = A0_2.emmit_quest_event
    L14_2 = "add_clanwar_scores"
    L15_2 = {}
    L16_2 = A0_2.battle_scores
    L15_2.count = L16_2
    L12_2(L13_2, L14_2, L15_2)
  end
  L11_2 = {}
  L12_2 = A0_2.battle_scores
  L11_2.scores = L12_2
  L11_2.phase_num = L9_2
  L12_2 = A0_2.args
  L12_2 = L12_2.zone_id
  L11_2.zone_id = L12_2
  L11_2.is_boss = true
  A0_2.battle_result = L11_2
  L12_2 = L2_2
  L11_2 = L2_2.unlock_by_user
  L13_2 = A1_2.user_id
  L11_2(L12_2, L13_2)
  L11_2 = A1_2.guild
  L11_2 = L11_2.ds
  L11_2 = L11_2.clanwar_history
  L12_2 = L11_2
  L11_2 = L11_2.on_battle_finish
  L13_2 = {}
  L14_2 = A0_2.args
  L14_2 = L14_2.log
  L14_2 = L14_2.start_time
  L13_2.attacked_at = L14_2
  L14_2 = A0_2.args
  L14_2 = L14_2.result_code
  L13_2.result = L14_2
  L14_2 = A0_2.args
  L14_2 = L14_2.zone_id
  L13_2.zone_id = L14_2
  L14_2 = A0_2.args
  L14_2 = L14_2.division_id
  L13_2.division_id = L14_2
  L14_2 = A1_2.user_id
  L13_2.attacker_uid = L14_2
  L13_2.defender_uid = "boss"
  L14_2 = A0_2.battle_scores
  L13_2.points = L14_2
  L11_2(L12_2, L13_2)
  L11_2 = A1_2.ds
  L11_2 = L11_2.clanwar_road
  L12_2 = L11_2
  L11_2 = L11_2.add_scores
  L13_2 = A0_2.battle_scores
  L11_2(L12_2, L13_2)
end

L9_1.execute_impl = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.args
  L3_2 = L3_2.log
  L3_2 = L3_2.battle_phase
  L5_2 = A2_2
  L4_2 = A2_2.dump
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L9_1.hero_dump = L10_1

function L10_1(A0_2, A1_2, A2_2)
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

L9_1.get_hero_model = L10_1

function L10_1(A0_2, A1_2)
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

L9_1.verify_sp_fields = L10_1

function L10_1(A0_2, A1_2)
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

L9_1.get_battle_hero = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.args
  L2_2 = L2_2.zone_id
  L3_2 = L2_1.clanwar_map_configs
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2.args
  L4_2 = L4_2.log
  L4_2 = L4_2.boss_config
  L5_2 = L3_2.immortal
  if L5_2 then
    L5_2 = L3_2.is_titan
    if L5_2 then
      L5_2 = L7_1.create_right_unit
      L6_2 = {}
      L6_2.boss_config = L4_2
      L7_2 = A1_2
      return L5_2(L6_2, L7_2)
    else
      L5_2 = L6_1.create_right_unit
      L6_2 = {}
      L6_2.boss_config = L4_2
      L7_2 = A1_2
      return L5_2(L6_2, L7_2)
    end
  else
    L5_2 = L3_2.is_titan
    if L5_2 then
      L5_2 = L8_1.create_right_unit
      L6_2 = {}
      L6_2.boss_config = L4_2
      L7_2 = A1_2
      return L5_2(L6_2, L7_2)
    else
      L5_2 = L5_1.create_right_unit
      L6_2 = {}
      L6_2.boss_config = L4_2
      L7_2 = A1_2
      return L5_2(L6_2, L7_2)
    end
  end
end

L9_1.get_battle_enemy = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = L4_1.verify_log_enemies
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.args
  L2_2 = L2_2.log
  L3_2 = L2_2.boss_config
  L4_2 = L2_1.clanwar_boss_configs
  L4_2 = L4_2.by_id
  L5_2 = L3_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = A0_2.assert
  L6_2 = L4_2
  L7_2 = "boss_config not exist"
  L8_2 = {}
  L9_2 = L3_2.id
  L8_2.log = L9_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.assert
  L6_2 = L4_2.boss_id
  L7_2 = L3_2.boss_id
  L6_2 = L6_2 == L7_2
  L7_2 = "boss_config invalid"
  L8_2 = {}
  L8_2.field = "boss_id"
  L9_2 = L4_2.boss_id
  L8_2.expected = L9_2
  L9_2 = L3_2.boss_id
  L8_2.log = L9_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = ipairs
  L6_2 = L4_2.abilities
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.assert
    L11_2 = L3_2.abilities
    L11_2 = L11_2[L8_2]
    L11_2 = L9_2 == L11_2
    L12_2 = "boss_config abilities invalid"
    L13_2 = {}
    L13_2.field = L8_2
    L13_2.expected = L9_2
    L14_2 = L3_2.abilities
    L14_2 = L14_2[L8_2]
    L13_2.log = L14_2
    L10_2(L11_2, L12_2, L13_2)
  end
  L5_2 = L2_1.clanwar_map_configs
  L5_2 = L5_2.by_id
  L6_2 = A0_2.args
  L6_2 = L6_2.zone_id
  L5_2 = L5_2[L6_2]
  L6_2 = L2_2.boss_soul
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = 0
  L8_2 = L5_2.is_titan
  if L8_2 then
    L8_2 = "clanwar_titan_boss_levels"
    if L8_2 then
      goto lbl_72
    end
  end
  L8_2 = "clanwar_boss_levels"
  ::lbl_72::
  L9_2 = L2_2.immortal_boss
  if L9_2 then
    L9_2 = L5_2.is_titan
    if L9_2 then
      L9_2 = "clanwar_titan_immortal_boss_levels"
      if L9_2 then
        goto lbl_82
        L8_2 = L9_2 or L8_2
      end
    end
    L8_2 = "clanwar_immortal_boss_levels"
  end
  ::lbl_82::
  L9_2 = 1
  L10_2 = L6_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = L2_1[L8_2]
    L13_2 = L13_2.by_level
    L13_2 = L13_2[L12_2]
    L14_2 = A0_2.assert
    L15_2 = L13_2
    L16_2 = "boss_HP invalid"
    L17_2 = {}
    L17_2.field = "boss_def"
    L17_2.level = L12_2
    L14_2(L15_2, L16_2, L17_2)
    L14_2 = L13_2.HP
    L7_2 = L7_2 + L14_2
  end
  L9_2 = ipairs
  L10_2 = L2_2.enemies
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.id
    L15_2 = L3_2.boss_id
    if L14_2 == L15_2 then
      L14_2 = L13_2.damage_taken
      if L14_2 then
        L14_2 = A0_2.assert
        L15_2 = L13_2.damage_taken
        L15_2 = L7_2 <= L15_2
        L16_2 = "boss_HP invalid"
        L17_2 = {}
        L17_2.field = "damage_taken"
        L17_2.expected = L7_2
        L18_2 = L13_2.damage_taken
        L17_2.log = L18_2
        L14_2(L15_2, L16_2, L17_2)
      end
    end
  end
end

L9_1.verify_log_enemies = L10_1
return L9_1

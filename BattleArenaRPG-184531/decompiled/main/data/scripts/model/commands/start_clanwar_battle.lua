local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "table"
L5_1.heroes = L6_1
L6_1 = {}
L6_1.type = "table"
L5_1.perks = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.division_id = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.zone_id = L6_1
L6_1 = {}
L6_1.type = "string"
L6_1.optional = true
L5_1.defender = L6_1
L6_1 = {}
L6_1.type = "number"
L6_1.optional = true
L5_1.team_id = L6_1
L6_1 = {}
L6_1.type = "boolean"
L5_1.boss = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_clanwar_battle"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.clanwar
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "event not active"
    L4_2(L5_2)
  end
  L4_2 = L3_2.current_season
  L4_2 = L4_2.join_time_to
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.guild_join_time
  if L4_2 < L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "event is locked"
    L4_2(L5_2)
  end
  L4_2 = L3_2.state
  L5_2 = L3_1.clanwar_state
  L5_2 = L5_2.battle
  if L4_2 ~= L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "event wrong state"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.clanwar
  L5_2 = L4_2.attack
  L5_2 = L5_2.max
  if L5_2 == 0 then
    L5_2 = A0_2.throw
    L6_2 = "event no join"
    L5_2(L6_2)
  end
  L5_2 = L3_2.phase
  L6_2 = A1_2.guild
  L6_2 = L6_2.ds
  L6_2 = L6_2.clanwar
  L6_2 = L6_2.info
  L6_2 = L6_2.phase
  if L5_2 ~= L6_2 then
    L5_2 = A0_2.throw
    L6_2 = "wrong phase"
    L5_2(L6_2)
  end
  L6_2 = L4_2
  L5_2 = L4_2.get_attacks
  L7_2 = L3_2.phase
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 < 1 then
    L6_2 = A0_2.throw
    L7_2 = "zero attacks"
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.divide_units
  L8_2 = A0_2.args
  L8_2 = L8_2.heroes
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L9_2 = #L6_2
  L10_2 = #L8_2
  L11_2 = L4_2.min_heroes_count
  L11_2 = L11_2()
  if L9_2 < L11_2 then
    L11_2 = L4_2.min_titans_count
    L11_2 = L11_2()
    if L10_2 < L11_2 then
      L11_2 = A0_2.throw
      L12_2 = "need more units"
      L11_2(L12_2)
    end
  end
  if 5 < L9_2 then
    L11_2 = A0_2.throw
    L12_2 = "too many heroes"
    L11_2(L12_2)
  end
  if 5 < L10_2 then
    L11_2 = A0_2.throw
    L12_2 = "too many titans"
    L11_2(L12_2)
  end
  L11_2 = #L7_2
  if 1 < L11_2 then
    L11_2 = A0_2.throw
    L12_2 = "too many pets"
    L11_2(L12_2)
  end
  L11_2 = "clanwar"
  L12_2 = L2_1.clanwar_map_configs
  L12_2 = L12_2.by_id
  L13_2 = A0_2.args
  L13_2 = L13_2.zone_id
  L12_2 = L12_2[L13_2]
  L13_2 = L12_2.is_titan
  if L13_2 then
    L11_2 = "clanwar_titans"
    if not (L10_2 < 1) then
      L13_2 = #L7_2
    end
    if 0 < L13_2 or 0 < L9_2 then
      L13_2 = A0_2.throw
      L14_2 = "cant use pets or heroes"
      L13_2(L14_2)
    end
  elseif 0 < L10_2 then
    L13_2 = A0_2.throw
    L14_2 = "cant use titans"
    L13_2(L14_2)
  end
  L13_2 = A1_2.ds
  L13_2 = L13_2.clanwar_heroes
  L14_2 = ipairs
  L15_2 = A0_2.args
  L15_2 = L15_2.heroes
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = nil
    L20_2 = L18_2.type
    L21_2 = L3_1.unit_type
    L21_2 = L21_2.hero
    if L20_2 ~= L21_2 then
      L20_2 = L18_2.type
      L21_2 = L3_1.unit_type
      L21_2 = L21_2.pet
      if L20_2 ~= L21_2 then
        L20_2 = L18_2.type
        L21_2 = L3_1.unit_type
        L21_2 = L21_2.titan
        if L20_2 ~= L21_2 then
          goto lbl_164
        end
      end
    end
    L20_2 = L18_2.id
    L20_2 = L13_2[L20_2]
    L21_2 = L20_2
    L20_2 = L20_2.dump
    L22_2 = L3_2.phase
    L20_2 = L20_2(L21_2, L22_2)
    L19_2 = L20_2
    L20_2 = A0_2.assert
    L21_2 = L19_2.is_dead
    L21_2 = L21_2 == false
    L22_2 = "try use dead hero"
    L20_2(L21_2, L22_2)
    L20_2 = A0_2.assert
    L21_2 = L19_2.is_defend
    L21_2 = L21_2 == false
    L22_2 = "try use dead hero"
    L20_2(L21_2, L22_2)
    ::lbl_164::
  end
  L14_2 = A1_2.ds
  L14_2 = L14_2.squad
  L14_2 = L14_2[L11_2]
  L16_2 = L14_2
  L15_2 = L14_2.set
  L17_2 = A0_2.args
  L17_2 = L17_2.heroes
  L18_2 = A0_2.throw
  L15_2(L16_2, L17_2, L18_2)
  L16_2 = L4_2
  L15_2 = L4_2.use_attack
  L17_2 = L3_2.phase
  L18_2 = A0_2
  L15_2(L16_2, L17_2, L18_2)
  L15_2 = A1_2.exec_time
  A0_2.battle_start_at = L15_2
  L15_2 = L3_2.phase
  A0_2.battle_phase = L15_2
  L16_2 = L4_2
  L15_2 = L4_2.spend_perks
  L17_2 = A0_2.args
  L17_2 = L17_2.perks
  L18_2 = A0_2
  L15_2(L16_2, L17_2, L18_2)
end

L4_1.execute_user_world = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A2_2.ds
  L3_2 = L3_2.clanwar_enemy_map_divisions
  L4_2 = A0_2.args
  L4_2 = L4_2.division_id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_zone
  L6_2 = A0_2.args
  L6_2 = L6_2.zone_id
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.is_unlock_defend
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "zone locked"
    L5_2(L6_2)
  end
  L5_2 = A0_2.args
  L5_2 = L5_2.boss
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.check_state
    L7_2 = L3_1.clanwar_zone_state
    L7_2 = L7_2.boss
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L5_2 = A0_2.throw
      L6_2 = "wrong zone state"
      L5_2(L6_2)
    end
    L6_2 = L3_2
    L5_2 = L3_2.lock_zone
    L7_2 = A0_2.args
    L7_2 = L7_2.zone_id
    L8_2 = A1_2.user_id
    L9_2 = A1_2.exec_time
    L10_2 = L2_1.clanwar_settings
    L10_2 = L10_2.boss_battle_time
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
    if not L5_2 then
      L5_2 = A0_2.throw
      L6_2 = "zone already locked"
      L5_2(L6_2)
    end
    A0_2.battle_with_boss = true
  else
    L6_2 = L4_2
    L5_2 = L4_2.check_state
    L7_2 = L3_1.clanwar_zone_state
    L7_2 = L7_2.defended
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L5_2 = A0_2.throw
      L6_2 = "wrong zone state"
      L5_2(L6_2)
    end
    L6_2 = L4_2
    L5_2 = L4_2.get_defenders
    L5_2, L6_2 = L5_2(L6_2)
    L7_2 = A0_2.args
    L7_2 = L7_2.defender
    L7_2 = L6_2[L7_2]
    if not L7_2 then
      L7_2 = A0_2.throw
      L8_2 = "wrong opponent"
      L7_2(L8_2)
    end
    L7_2 = ipairs
    L8_2 = L5_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.uid
      L13_2 = A0_2.args
      L13_2 = L13_2.defender
      if L12_2 == L13_2 then
        L12_2 = L0_1.is_element_in_table
        L13_2 = L11_2.teams
        L14_2 = A0_2.args
        L14_2 = L14_2.team_id
        L12_2 = L12_2(L13_2, L14_2)
        if not L12_2 then
          L12_2 = A0_2.throw
          L13_2 = "wrong opponent command"
          L12_2(L13_2)
        end
      end
    end
    L8_2 = L4_2
    L7_2 = L4_2.get_killed
    L7_2 = L7_2(L8_2)
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.uid
      L14_2 = A0_2.args
      L14_2 = L14_2.defender
      if L13_2 == L14_2 then
        L13_2 = L0_1.is_element_in_table
        L14_2 = L12_2.teams
        L15_2 = A0_2.args
        L15_2 = L15_2.team_id
        L13_2 = L13_2(L14_2, L15_2)
        if L13_2 then
          L13_2 = A0_2.throw
          L14_2 = "wrong opponent"
          L13_2(L14_2)
        end
      end
    end
    L9_2 = L3_2
    L8_2 = L3_2.lock_zone
    L10_2 = A0_2.args
    L10_2 = L10_2.zone_id
    L11_2 = A1_2.user_id
    L12_2 = A1_2.exec_time
    L13_2 = L2_1.clanwar_settings
    L13_2 = L13_2.battle_time
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    if not L8_2 then
      L8_2 = A0_2.throw
      L9_2 = "zone already locked"
      L8_2(L9_2)
    end
  end
  L5_2 = {}
  L6_2 = A0_2.battle_start_at
  L5_2.attacked_at = L6_2
  L6_2 = A0_2.args
  L6_2 = L6_2.zone_id
  L5_2.zone_id = L6_2
  L6_2 = A0_2.args
  L6_2 = L6_2.division_id
  L5_2.division_id = L6_2
  L6_2 = A1_2.user_id
  L5_2.attacker_uid = L6_2
  L6_2 = A0_2.args
  L6_2 = L6_2.defender
  L5_2.defender_uid = L6_2
  L6_2 = A0_2.args
  L6_2 = L6_2.team_id
  L5_2.team_id = L6_2
  L6_2 = A0_2.args
  L6_2 = L6_2.boss
  L5_2.is_boss = L6_2
  L6_2 = A0_2.args
  L6_2 = L6_2.boss
  if L6_2 then
    L5_2.defender_uid = "boss"
    L5_2.team_id = nil
  end
  L6_2 = A1_2.guild
  L6_2 = L6_2.ds
  L6_2 = L6_2.clanwar_history
  L7_2 = L6_2
  L6_2 = L6_2.on_battle_start
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L4_1.execute_guild_world = L5_1
return L4_1

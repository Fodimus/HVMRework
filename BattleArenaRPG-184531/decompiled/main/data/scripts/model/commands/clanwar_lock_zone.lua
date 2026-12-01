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
L6_1.type = "integer"
L5_1.division_id = L6_1
L6_1 = {}
L6_1.type = "integer"
L5_1.zone_id = L6_1
L6_1 = {}
L6_1.type = "boolean"
L5_1.lock = L6_1
L6_1 = {}
L6_1.type = "string"
L6_1.optional = true
L5_1.defender = L6_1
L6_1 = {}
L6_1.type = "integer"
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
  L4_2 = "clanwar_lock_zone"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L5_2 = L2_1.clanwar_state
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
  L6_2 = L4_2
  L5_2 = L4_2.get_attacks
  L7_2 = L3_2.phase
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 < 1 then
    L6_2 = A0_2.throw
    L7_2 = "zero attacks"
    L6_2(L7_2)
  end
end

L4_1.execute_user_world = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A2_2.ds
  L3_2 = L3_2.clanwar_divisions
  L4_2 = L3_2
  L3_2 = L3_2.get_division
  L5_2 = A1_2.user_id
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.args
  L4_2 = L4_2.division_id
  if L3_2 ~= L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "invalid division id"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.clanwar
  L6_2 = L4_2
  L5_2 = L4_2.get_info
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2.ds
  L6_2 = L6_2.clanwar
  L7_2 = L6_2
  L6_2 = L6_2.has_enemy_for_phase
  L8_2 = L5_2.phase
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = A0_2.throw
    L7_2 = "invalid phase"
    L6_2(L7_2)
  end
  L6_2 = A2_2.ds
  L6_2 = L6_2.clanwar_enemy_map_divisions
  L7_2 = A0_2.args
  L7_2 = L7_2.division_id
  L6_2 = L6_2[L7_2]
  L8_2 = L6_2
  L7_2 = L6_2.get_zone
  L9_2 = A0_2.args
  L9_2 = L9_2.zone_id
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.is_unlock_defend
  L8_2 = L8_2(L9_2)
  if not L8_2 then
    L8_2 = A0_2.throw
    L9_2 = "zone locked"
    L8_2(L9_2)
  end
  L9_2 = L7_2
  L8_2 = L7_2.get_state
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2.args
  L9_2 = L9_2.boss
  if L9_2 then
    L9_2 = L2_1.clanwar_zone_state
    L9_2 = L9_2.boss
    if L8_2 ~= L9_2 then
      L9_2 = A0_2.throw
      L10_2 = "invalid zone state"
      L9_2(L10_2)
    end
  end
  L9_2 = A0_2.args
  L9_2 = L9_2.boss
  if not L9_2 then
    L9_2 = L2_1.clanwar_zone_state
    L9_2 = L9_2.defended
    if L8_2 ~= L9_2 then
      L9_2 = A0_2.throw
      L10_2 = "invalid zone state"
      L9_2(L10_2)
    end
  end
  L10_2 = L7_2
  L9_2 = L7_2.get_killed
  L9_2 = L9_2(L10_2)
  L10_2 = A0_2.args
  L10_2 = L10_2.boss
  if L10_2 then
  else
    L10_2 = ipairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.uid
      L16_2 = A0_2.args
      L16_2 = L16_2.defender
      if L15_2 == L16_2 then
        L15_2 = L0_1.is_element_in_table
        L16_2 = L14_2.teams
        L17_2 = A0_2.args
        L17_2 = L17_2.team_id
        L15_2 = L15_2(L16_2, L17_2)
        if L15_2 then
          L15_2 = A0_2.throw
          L16_2 = "looted"
          L15_2(L16_2)
        end
      end
    end
  end
  L10_2 = A0_2.args
  L10_2 = L10_2.lock
  if L10_2 then
    L11_2 = L7_2
    L10_2 = L7_2.is_locked
    L12_2 = A1_2.exec_time
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L10_2 = A0_2.throw
      L11_2 = "zone locked"
      L10_2(L11_2)
    end
    L11_2 = L6_2
    L10_2 = L6_2.lock_zone
    L12_2 = A0_2.args
    L12_2 = L12_2.zone_id
    L13_2 = A1_2.user_id
    L14_2 = A1_2.exec_time
    L15_2 = L3_1.clanwar_settings
    L15_2 = L15_2.zone_lock_timeout
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    if not L10_2 then
      L10_2 = error
      L11_2 = {}
      L11_2.code = "expected"
      L11_2.text = "zone already locked"
      L10_2(L11_2)
    end
  else
    L11_2 = L7_2
    L10_2 = L7_2.unlock
    L12_2 = A1_2.user_id
    L10_2 = L10_2(L11_2, L12_2)
    if not L10_2 then
      L10_2 = A0_2.throw
      L11_2 = "failed zone unlock"
      L10_2(L11_2)
    end
  end
end

L4_1.execute_guild_world = L5_1
return L4_1

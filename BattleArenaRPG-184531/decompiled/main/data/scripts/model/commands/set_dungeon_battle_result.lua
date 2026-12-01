local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.set_battle_result_base"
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
L6_1.type = "number"
L6_1.is_enum = "battle_result_code"
L5_1.result_code = L6_1
L6_1 = {}
L6_1.type = "table"
L5_1.log = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_dungeon_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L2_2 = 0
  L3_2 = A0_2.args
  L3_2 = L3_2.result_code
  L4_2 = L3_1.battle_result_code
  L4_2 = L4_2.lose
  L3_2 = L3_2 == L4_2
  L4_2 = A0_2.args
  L4_2 = L4_2.log
  L4_2 = L4_2.enemies
  L4_2 = #L4_2
  if not (0 < L4_2) then
    L4_2 = A0_2.throw
    L5_2 = "empty enemies"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.dungeon
  L6_2 = L4_2
  L5_2 = L4_2.set_resurrect_time
  L7_2 = A1_2
  L8_2 = A1_2.exec_time
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.verify_log_heroes
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.args
  L5_2 = L5_2.result_code
  L6_2 = L3_1.battle_result_code
  L6_2 = L6_2.draw
  if L5_2 ~= L6_2 then
    L5_2 = ipairs
    L6_2 = A0_2.args
    L6_2 = L6_2.log
    L6_2 = L6_2.heroes
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = A0_2
      L10_2 = A0_2.get_hero_model
      L12_2 = A1_2
      L13_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = L9_2.is_dead
      if L11_2 == true or L3_2 then
        L10_2.is_dead = 1
        L10_2.hp_percent = 0
        L2_2 = L2_2 + 1
      else
        L10_2.is_dead = 0
        L11_2 = L9_2.hp_percent
        L10_2.hp_percent = L11_2
        L11_2 = L9_2.mp_percent
        L10_2.mp_percent = L11_2
      end
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.emmit_quest_event
  L7_2 = "event_dungeon_battle"
  L5_2(L6_2, L7_2)
  L5_2 = {}
  A0_2.rewards = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.is_boss_battle
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L2_1.dungeon_boss_settings
    L6_2 = L6_2.boss_coins
    L6_2 = L6_2 / 100
    if L6_2 then
      goto lbl_75
    end
  end
  L6_2 = 1
  ::lbl_75::
  if L5_2 then
    L7_2 = L2_1.dungeon_boss_settings
    L7_2 = L7_2.boss_cost
    if L7_2 then
      goto lbl_82
    end
  end
  L7_2 = 1
  ::lbl_82::
  L9_2 = L4_2
  L8_2 = L4_2.get_level_def
  L8_2 = L8_2(L9_2)
  L9_2 = nil
  L10_2 = L8_2.coins_reward
  L10_2 = L10_2 * L6_2
  L12_2 = L4_2
  L11_2 = L4_2.get_take_coins
  L11_2 = L11_2(L12_2)
  L12_2 = math
  L12_2 = L12_2.max
  L13_2 = L10_2 - L11_2
  L14_2 = 0
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = L4_2
  L13_2 = L4_2.dump_opponent_info
  L15_2 = A0_2.args
  L15_2 = L15_2.log
  L15_2 = L15_2.enemies
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L4_1.calculate_hp
  L15_2 = A1_2
  L16_2 = L13_2
  L14_2, L15_2 = L14_2(L15_2, L16_2)
  L16_2 = L4_1.calculate_new_hp
  L17_2 = L13_2
  L16_2 = L16_2(L17_2)
  A0_2.full_hp = L14_2
  A0_2.old_hp = L15_2
  A0_2.new_hp = L16_2
  L17_2 = A0_2.args
  L17_2 = L17_2.result_code
  L18_2 = L3_1.battle_result_code
  L18_2 = L18_2.win
  if L17_2 == L18_2 then
    L18_2 = L4_2
    L17_2 = L4_2.on_win
    L19_2 = A1_2
    L17_2(L18_2, L19_2)
    L17_2 = A1_2.ds
    L17_2 = L17_2.dungeon_opponents
    L18_2 = L17_2
    L17_2 = L17_2.clear
    L17_2(L18_2)
    L17_2 = L8_2.energy_cost
    L17_2 = L17_2 * L7_2
    L18_2 = A1_2.ds
    L18_2 = L18_2.user
    L19_2 = L18_2
    L18_2 = L18_2.add_team_exp
    L20_2 = L17_2
    L21_2 = A0_2
    L18_2(L19_2, L20_2, L21_2)
    L18_2 = {}
    L19_2 = L3_1.reward_type
    L19_2 = L19_2.dungeon_coins
    L18_2.type = L19_2
    L18_2.amount = L12_2
    L9_2 = L18_2
  else
    L17_2 = math
    L17_2 = L17_2.floor
    L18_2 = L14_2 - L16_2
    L18_2 = L10_2 * L18_2
    L18_2 = L18_2 / L14_2
    L17_2 = L17_2(L18_2)
    L18_2 = L17_2 - L11_2
    if L18_2 < 0 then
      L18_2 = 0
    elseif L12_2 < L18_2 then
      L18_2 = L12_2
    end
    L19_2 = {}
    L20_2 = L3_1.reward_type
    L20_2 = L20_2.dungeon_coins
    L19_2.type = L20_2
    L19_2.amount = L18_2
    L9_2 = L19_2
    L19_2 = A0_2.args
    L19_2 = L19_2.result_code
    L20_2 = L3_1.battle_result_code
    L20_2 = L20_2.draw
    if L19_2 ~= L20_2 then
      L19_2 = ipairs
      L20_2 = A0_2.args
      L20_2 = L20_2.log
      L20_2 = L20_2.enemies
      L19_2, L20_2, L21_2 = L19_2(L20_2)
      for L22_2, L23_2 in L19_2, L20_2, L21_2 do
        L24_2 = A1_2.ds
        L24_2 = L24_2.dungeon_opponents
        L25_2 = L23_2.id
        L24_2 = L24_2[L25_2]
        L25_2 = L24_2
        L24_2 = L24_2.save
        L26_2 = L23_2
        L24_2(L25_2, L26_2)
      end
    end
    L19_2 = L8_2.energy_cost
    L19_2 = L19_2 * L7_2
    L20_2 = math
    L20_2 = L20_2.floor
    L21_2 = L2_1.dungeon_settings
    L21_2 = L21_2.return_energy
    L21_2 = L19_2 * L21_2
    L21_2 = L21_2 / 100
    L20_2 = L20_2(L21_2)
    L21_2 = A1_2.ds
    L21_2 = L21_2.user
    L22_2 = L21_2
    L21_2 = L21_2.add_energy
    L23_2 = L20_2
    L24_2 = A1_2.exec_time
    L21_2(L22_2, L23_2, L24_2)
  end
  if L9_2 then
    L17_2 = L9_2.amount
    if 0 < L17_2 then
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = A0_2.rewards
      L19_2 = L9_2
      L17_2(L18_2, L19_2)
      L18_2 = L4_2
      L17_2 = L4_2.save_coins
      L19_2 = L9_2.amount
      L17_2(L18_2, L19_2)
    end
  end
  L17_2 = ipairs
  L18_2 = A0_2.rewards
  L17_2, L18_2, L19_2 = L17_2(L18_2)
  for L20_2, L21_2 in L17_2, L18_2, L19_2 do
    L23_2 = A0_2
    L22_2 = A0_2.add_item
    L24_2 = A1_2
    L25_2 = L21_2
    L22_2(L23_2, L24_2, L25_2)
  end
end

L4_1.execute_impl = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = 0
  L3_2 = 0
  L4_2 = A0_2.ds
  L4_2 = L4_2.dungeon
  L6_2 = L4_2
  L5_2 = L4_2.get_last_oppponent
  L5_2 = L5_2(L6_2)
  L6_2 = pairs
  L7_2 = L5_2.mobs
  L7_2 = L7_2.by_id
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = A0_2.ds
    L11_2 = L11_2.dungeon_opponents
    L12_2 = L10_2.id
    L11_2 = L11_2[L12_2]
    L12_2 = L11_2
    L11_2 = L11_2.dump
    L11_2 = L11_2(L12_2)
    if not L11_2 then
      L12_2 = ipairs
      L13_2 = A1_2
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L17_2 = L16_2.id
        L18_2 = L10_2.id
        if L17_2 == L18_2 then
          L17_2 = L16_2.max_hp
          L2_2 = L2_2 + L17_2
          L17_2 = L16_2.max_hp
          L3_2 = L3_2 + L17_2
        end
      end
    else
      L12_2 = L11_2.max_hp
      L2_2 = L2_2 + L12_2
      L12_2 = L11_2.max_hp
      L13_2 = L11_2.hp_percent
      L12_2 = L12_2 * L13_2
      L12_2 = L12_2 / 100
      L3_2 = L3_2 + L12_2
    end
  end
  L6_2 = L2_2
  L7_2 = L3_2
  return L6_2, L7_2
end

L4_1.calculate_hp = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 0
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.max_hp
    L8_2 = L6_2.hp_percent
    L7_2 = L7_2 * L8_2
    L7_2 = L7_2 / 100
    L1_2 = L1_2 + L7_2
  end
  return L1_2
end

L4_1.calculate_new_hp = L5_1

function L5_1(A0_2, A1_2, A2_2)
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
    L6_2 = L6_2.dungeon_heroes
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
      L6_2 = L6_2.dungeon_heroes
      L7_2 = L3_2.id
      L4_2 = L6_2[L7_2]
    end
  end
  return L4_2
end

L4_1.get_hero_model = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.is_dead
  if L2_2 ~= 0 then
    L2_2 = A0_2.throw
    L3_2 = "try use dead hero"
    L2_2(L3_2)
  end
end

L4_1.verify_sp_fields = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unit_type
  L4_2 = L3_1.unit_type
  L4_2 = L4_2.hero
  if L3_2 == L4_2 then
    L3_2 = require
    L4_2 = "model.battle.pvp_hero"
    L3_2 = L3_2(L4_2)
    L4_2 = L2_1.dungeon_settings
    L4_2 = L4_2.battle_hp_mod
    if not L4_2 then
      L4_2 = 1
    end
    L5_2 = L3_2
    L6_2 = A1_2
    L7_2 = {}
    L7_2.hp_mod = L4_2
    return L5_2(L6_2, L7_2)
  else
    L3_2 = L2_2.unit_type
    L4_2 = L3_1.unit_type
    L4_2 = L4_2.pet
    if L3_2 == L4_2 then
      L3_2 = require
      L4_2 = "model.battle.pet"
      L3_2 = L3_2(L4_2)
      L4_2 = L3_2
      L5_2 = A1_2
      return L4_2(L5_2)
    end
  end
end

L4_1.get_battle_hero = L5_1
return L4_1

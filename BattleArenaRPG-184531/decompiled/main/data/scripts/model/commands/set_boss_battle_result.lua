local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L4_1 = require
L5_1 = "model.commands.set_stage_battle_result"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.random"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.unit"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L8_1 = {}
L9_1 = {}
L9_1.type = "number"
L8_1.stage_id = L9_1
L9_1 = {}
L9_1.type = "number"
L9_1.is_enum = "battle_result_code"
L8_1.result_code = L9_1
L9_1 = {}
L9_1.type = "table"
L8_1.log = L9_1
L7_1.arguments_def = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "set_boss_battle_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = assert
  L5_2 = L2_1.boss_battles
  L5_2 = L5_2.by_id
  L6_2 = A1_2.id
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L4_2.waves
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = {}
    L11_2 = {}
    L12_2 = ipairs
    L13_2 = L9_2.monsters
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = {}
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L10_2
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L11_2
      L20_2 = {}
      L21_2 = L16_2.size
      if L21_2 then
        L21_2 = L16_2.size
        if L21_2 ~= 0 then
          L21_2 = L16_2.size
          if L21_2 then
            goto lbl_39
          end
        end
      end
      L21_2 = 10
      ::lbl_39::
      L20_2.p = L21_2
      L20_2.v = L17_2
      L18_2(L19_2, L20_2)
    end
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L2_2
    L14_2 = L10_2
    L12_2(L13_2, L14_2)
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L3_2
    L14_2 = {}
    L15_2 = L0_1.iif
    L16_2 = L4_2.waves
    L16_2 = #L16_2
    L16_2 = L16_2 == L8_2
    L17_2 = 70
    L18_2 = 30
    L15_2 = L15_2(L16_2, L17_2, L18_2)
    L14_2.p = L15_2
    L14_2.v = L11_2
    L12_2(L13_2, L14_2)
  end
  return L2_2
end

L7_1.generate_loot = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.boss_stages
  L3_2 = A0_2.args
  L3_2 = L3_2.stage_id
  L2_2 = L2_2[L3_2]
  return L2_2
end

L7_1.get_stage_info = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.boss_battles
  L1_2 = L1_2.by_id
  L2_2 = A0_2.args
  L2_2 = L2_2.stage_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L7_1.get_battle_def = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.boss_battles
  L1_2 = L1_2.by_id
  L2_2 = A0_2.args
  L2_2 = L2_2.stage_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L7_1.get_stage_def = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = 0
  return L1_2
end

L7_1.return_energy = L8_1

function L8_1(A0_2, A1_2)
end

L7_1.process_rewards = L8_1

function L8_1(A0_2, A1_2)
end

L7_1.on_stage_complete = L8_1

function L8_1(A0_2, ...)
  local L1_2
end

L7_1.on_stage_win = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = 0
  L4_2 = 0
  L6_2 = A0_2
  L5_2 = A0_2.get_stage_def
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_stage_info
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = math
  L7_2 = L7_2.floor
  L9_2 = L6_2
  L8_2 = L6_2.get_hero_exp_reward
  L8_2 = L8_2(L9_2)
  L9_2 = #A2_2
  L8_2 = L8_2 / L9_2
  L7_2 = L7_2(L8_2)
  L4_2 = L7_2
  L7_2 = L5_2.energy_cost
  L3_2 = L7_2 * 1
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = A0_2.boss_damage
  if not L8_2 then
    L8_2 = 0
  end
  L9_2 = L5_2.boss_money
  if not L9_2 then
    L9_2 = 1
  end
  L8_2 = L8_2 * L9_2
  L7_2 = L7_2(L8_2)
  A0_2.collected_money = L7_2
  L7_2 = A0_2.collected_money
  if L7_2 ~= 0 then
    L7_2 = A1_2.ds
    L7_2 = L7_2.user
    L8_2 = L7_2
    L7_2 = L7_2.add_gold
    L9_2 = A0_2.collected_money
    L10_2 = A0_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L7_2 = L3_2
  L8_2 = L4_2
  return L7_2, L8_2
end

L7_1.apply_battle_log_result = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L3_2 = A0_2
  L2_2 = A0_2.get_stage_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.args
  L3_2 = L3_2.log
  L4_2 = L2_2.wave
  if L4_2 == 0 then
    L4_2 = 1
  end
  L5_2 = L3_2.start_wave
  if L5_2 ~= L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "invalid start_wave"
    L7_2 = {}
    L7_2.expected = L4_2
    L8_2 = L3_2.start_wave
    L7_2.actual = L8_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = L2_2.start_id
  L6_2 = _G
  L6_2 = L6_2.log
  L6_2 = L6_2.info
  L7_2 = "seed"
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = L3_2.seed
  if L6_2 then
    L6_2 = L3_2.seed
    if L6_2 == L5_2 then
      goto lbl_40
    end
  end
  L6_2 = A0_2.throw
  L7_2 = "invalid seed"
  L8_2 = {}
  L8_2.expected = L5_2
  L9_2 = L3_2.seed
  L8_2.actual = L9_2
  L6_2(L7_2, L8_2)
  ::lbl_40::
  L6_2 = A0_2.args
  L6_2 = L6_2.stage_id
  L7_2 = L7_1.generate_loot
  L8_2 = L5_1
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  L10_2 = A0_2
  L9_2 = A0_2.get_stage_info
  L11_2 = A1_2
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2 = L9_2(L10_2, L11_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
  L8_2 = _G
  L8_2 = L8_2.log
  L8_2 = L8_2.info
  L9_2 = "loot:"
  L10_2 = L0_1.tostring
  L11_2 = L7_2
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2 = L10_2(L11_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
  L8_2 = {}
  A0_2.rewards = L8_2
  L8_2 = 0
  L10_2 = A0_2
  L9_2 = A0_2.divide_units
  L11_2 = L3_2.heroes
  L9_2, L10_2 = L9_2(L10_2, L11_2)
  L11_2 = #L9_2
  if not (0 < L11_2) then
    L12_2 = A0_2.throw
    L13_2 = "empty heroes"
    L12_2(L13_2)
  end
  L13_2 = A0_2
  L12_2 = A0_2.verify_log_heroes
  L14_2 = A1_2
  L12_2(L13_2, L14_2)
  L12_2 = A0_2.args
  L12_2 = L12_2.result_code
  L13_2 = L3_1.battle_result_code
  L13_2 = L13_2.lose
  L12_2 = L12_2 == L13_2
  L13_2 = ipairs
  L14_2 = L3_2.heroes
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L19_2 = A0_2
    L18_2 = A0_2.get_hero_model
    L20_2 = A1_2
    L21_2 = L17_2
    L18_2 = L18_2(L19_2, L20_2, L21_2)
    L19_2 = L17_2.is_dead
    if L19_2 == true or L12_2 then
      L18_2.is_dead = 1
      L18_2.hp_percent = 0
      L8_2 = L8_2 + 1
    else
      L19_2 = L17_2.hp_percent
      L18_2.hp_percent = L19_2
      L19_2 = L17_2.mp_percent
      L18_2.mp_percent = L19_2
    end
  end
  L13_2 = A1_2.ds
  L13_2 = L13_2.boss_stages
  L13_2 = L13_2[L6_2]
  L15_2 = A0_2
  L14_2 = A0_2.get_stage_def
  L16_2 = L6_2
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = A1_2.ds
  L15_2 = L15_2.bosses
  L16_2 = L14_2.boss_id
  L15_2 = L15_2[L16_2]
  L16_2 = L3_2.start_wave
  L17_2 = L3_2.waves
  L17_2 = #L17_2
  L16_2 = L16_2 + L17_2
  L16_2 = L16_2 - 1
  A0_2.boss_damage = 0
  L17_2 = nil
  L18_2 = A0_2.args
  L18_2 = L18_2.result_code
  L19_2 = L3_1.battle_result_code
  L19_2 = L19_2.win
  if L18_2 == L19_2 then
    L19_2 = A0_2
    L18_2 = A0_2.emmit_quest_event
    L20_2 = "event_boss_battle_win"
    L18_2(L19_2, L20_2)
    L18_2 = A1_2.ds
    L18_2 = L18_2.user
    L18_2 = L18_2.pvp_arena
    L19_2 = L18_2
    L18_2 = L18_2.get_current_league
    L20_2 = A1_2.exec_time
    L18_2 = L18_2(L19_2, L20_2)
    L19_2 = 1
    L20_2 = L2_1.pvp_arena_leagues
    L20_2 = L20_2.by_id
    L20_2 = L20_2[L18_2]
    if L20_2 then
      L21_2 = L20_2.chest_level
      L19_2 = L21_2 or L19_2
      if not L21_2 then
      end
    end
    L21_2 = {}
    L21_2.level = L19_2
    A0_2.chest = L21_2
    L21_2 = L15_2.completed_level
    L22_2 = L14_2.level
    if L21_2 < L22_2 then
      L21_2 = L14_2.level
      L15_2.completed_level = L21_2
      L21_2 = L3_1.pve_boss_chest
      L21_2 = L21_2.first
      L15_2.chest = L21_2
      L21_2 = A0_2.chest
      L22_2 = L14_2.first_chest_type_name
      L21_2.type = L22_2
    else
      L21_2 = L3_1.pve_boss_chest
      L21_2 = L21_2.other
      L15_2.chest = L21_2
      L21_2 = A0_2.chest
      L22_2 = L14_2.chest_type_name
      L21_2.type = L22_2
    end
    L21_2 = L14_2.level
    L21_2 = L21_2 + 1
    L15_2.level = L21_2
    L15_2.progress = 0
    L21_2 = L14_2.waves
    L21_2 = L21_2[L16_2]
    L22_2 = ipairs
    L23_2 = L3_2.waves
    L24_2 = L3_2.waves
    L24_2 = #L24_2
    L23_2 = L23_2[L24_2]
    L23_2 = L23_2.enemies
    L22_2, L23_2, L24_2 = L22_2(L23_2)
    for L25_2, L26_2 in L22_2, L23_2, L24_2 do
      L27_2 = L21_2.boss_position
      if L27_2 == L25_2 then
        L27_2 = L26_2.damage_taken
        if L27_2 then
          L27_2 = L26_2.damage_taken
          A0_2.boss_damage = L27_2
          L27_2 = L0_1.wraptable
          L28_2 = L26_2
          L29_2 = {}
          L27_2 = L27_2(L28_2, L29_2)
          L17_2 = L27_2
          L27_2 = L21_2.monsters
          L27_2 = L27_2[L25_2]
          L17_2.def = L27_2
        end
      end
    end
  else
    L13_2.wave = L16_2
    L18_2 = L14_2.waves
    L18_2 = L18_2[L16_2]
    L19_2 = ipairs
    L20_2 = L3_2.waves
    L21_2 = L3_2.waves
    L21_2 = #L21_2
    L20_2 = L20_2[L21_2]
    L20_2 = L20_2.enemies
    L19_2, L20_2, L21_2 = L19_2(L20_2)
    for L22_2, L23_2 in L19_2, L20_2, L21_2 do
      L25_2 = L13_2
      L24_2 = L13_2.set_monster_progress
      L26_2 = L16_2
      L27_2 = L22_2
      L28_2 = L23_2
      L24_2(L25_2, L26_2, L27_2, L28_2)
      L24_2 = L18_2.boss_position
      if L24_2 == L22_2 then
        L24_2 = L23_2.hp_percent
        if L24_2 then
          L24_2 = L23_2.hp_percent
          L24_2 = 100 - L24_2
          if L24_2 then
            goto lbl_227
          end
        end
        L24_2 = 0
        ::lbl_227::
        L15_2.progress = L24_2
        L24_2 = L23_2.damage_taken
        if L24_2 then
          L24_2 = L23_2.damage_taken
          A0_2.boss_damage = L24_2
          L24_2 = L0_1.wraptable
          L25_2 = L23_2
          L26_2 = {}
          L24_2 = L24_2(L25_2, L26_2)
          L17_2 = L24_2
          L24_2 = L18_2.monsters
          L24_2 = L24_2[L22_2]
          L17_2.def = L24_2
        end
      end
    end
  end
  if L17_2 then
    L18_2 = L17_2.def
    if L18_2 then
      L18_2 = L17_2.def
      L18_2 = L18_2.id
      L19_2 = L17_2.id
      if L18_2 == L19_2 then
        L18_2 = {}
        L18_2.is_monster = true
        L18_2.is_boss = true
        L19_2 = L6_1.modify
        L20_2 = 1
        L21_2 = L17_2.def
        L21_2 = L21_2.hp_mod
        L19_2 = L19_2(L20_2, L21_2)
        L18_2.hp_mod = L19_2
        L19_2 = L6_1.modify
        L20_2 = 1
        L21_2 = L17_2.def
        L21_2 = L21_2.pd_mod
        L19_2 = L19_2(L20_2, L21_2)
        L18_2.pd_mod = L19_2
        L19_2 = L6_1.modify
        L20_2 = 1
        L21_2 = L17_2.def
        L21_2 = L21_2.size_mod
        L19_2 = L19_2(L20_2, L21_2)
        L18_2.size_mod = L19_2
        L18_2.estimate_rank = true
        L18_2.estimate_skill = true
        L19_2 = {}
        L20_2 = L17_2.id
        L19_2.id = L20_2
        L20_2 = L17_2.level
        L19_2.level = L20_2
        L20_2 = L17_2.stars
        L19_2.stars = L20_2
        L20_2 = L6_1
        L21_2 = L19_2
        L22_2 = L18_2
        L20_2 = L20_2(L21_2, L22_2)
        L21_2 = L20_2.attribs
        L21_2 = L21_2.HP
        L22_2 = L21_2 * 2
        L23_2 = A0_2.boss_damage
        if L22_2 < L23_2 then
          A0_2.boss_damage = L22_2
        end
      end
    end
  end
  L18_2 = L4_1.process_battle_log
  L19_2 = A0_2
  L20_2 = A1_2
  L21_2 = L3_2
  L22_2 = L7_2
  L18_2(L19_2, L20_2, L21_2, L22_2)
end

L7_1.execute_impl = L8_1

function L8_1(A0_2, A1_2, A2_2)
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
    L6_2 = L6_2.boss_heroes
    L7_2 = L3_2.id
    L4_2 = L6_2[L7_2]
  else
    L5_2 = A2_2.type
    L6_2 = L3_1.unit_type
    L6_2 = L6_2.mercenary
    if L5_2 == L6_2 then
      L5_2 = A1_2.ds
      L5_2 = L5_2.mercenaries
      L4_2 = L5_2.pve_boss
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
        L6_2 = L6_2.boss_heroes
        L7_2 = L3_2.id
        L4_2 = L6_2[L7_2]
      end
    end
  end
  return L4_2
end

L7_1.get_hero_model = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unit_type
  L4_2 = L3_1.unit_type
  L4_2 = L4_2.hero
  if L3_2 == L4_2 then
    L3_2 = require
    L4_2 = "model.battle.hero"
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L5_2 = A1_2
    return L4_2(L5_2)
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

L7_1.get_battle_hero = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.is_dead
  if L2_2 ~= 0 then
    L2_2 = A0_2.throw
    L3_2 = "try use dead hero"
    L2_2(L3_2)
  end
end

L7_1.verify_sp_fields = L8_1
return L7_1

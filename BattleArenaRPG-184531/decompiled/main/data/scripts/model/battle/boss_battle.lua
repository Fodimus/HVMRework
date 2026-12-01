local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L7_1 = "model.commands.set_boss_battle_result"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.buffs_class"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L5_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L8_1.baseclass
  L4_2 = L4_2.on_hp_damaged
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  if 0 < A1_2 then
    L4_2 = A0_2.lost_saved
    if not L4_2 then
      L4_2 = 0
    end
    L4_2 = L4_2 + A1_2
    if A3_2 then
      A0_2.lost_saved = L4_2
    else
      L5_2 = A0_2.delegate
      if L5_2 then
        L5_2 = A0_2.delegate
        L6_2 = L5_2
        L5_2 = L5_2.drop_money
        L7_2 = A0_2.hp_damage_to_money
        L7_2 = L4_2 * L7_2
        L5_2(L6_2, L7_2)
      end
      A0_2.lost_saved = 0
    end
  end
end

L8_1.on_hp_damaged = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.lost_saved
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = A0_2.delegate
  if L3_2 and 0 < L2_2 then
    L3_2 = A0_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.drop_money
    L5_2 = A0_2.hp_damage_to_money
    L5_2 = L2_2 * L5_2
    L3_2(L4_2, L5_2)
  end
  A0_2.lost_saved = 0
end

L8_1.on_buff_removed = L9_1
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = assert
  L4_2 = L2_1.boss_battles
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L5_2 = "unknown bot_battle:"
  L6_2 = tostring
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.battle_def = L3_2
  L3_2 = A0_2.battle_def
  A0_2.stage_def = L3_2
  L3_2 = L9_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = nil
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.mp_bonus = 1
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.boss_stages
  L3_2 = L3_2[A0_2]
  L3_2 = L3_2.start_id
  L4_2 = L3_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.generate_loot
  L6_2 = L4_2
  L7_2 = A1_2.model
  L7_2 = L7_2.boss_stages
  L7_2 = L7_2[A0_2]
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = log
  L6_2 = L6_2.debug
  L7_2 = "BossBattle:create monsters_loot:"
  L8_2 = L0_1.tostringf
  L9_2 = L5_2
  L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = L9_1
  L7_2 = A0_2
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.random_seed = L3_2
  L7_2 = A2_2.monsters
  L6_2.monsters_config = L7_2
  L6_2.waves_monsters_loot = L5_2
  L7_2 = A2_2.boss_hp_damage_to_money
  L6_2.boss_hp_damage_to_money = L7_2
  L7_2 = A2_2.start_wave
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.start_wave = L7_2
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
  L10_2 = L6_2.start_wave
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A2_2.at
  L6_2.start_time = L7_2
  return L6_2
end

L9_1.create = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "BossBattle.from_log"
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
  L3_2 = L2_1.boss_battles
  L3_2 = L3_2.by_id
  L4_2 = A0_2.battle
  L4_2 = L4_2.stage
  L3_2 = L3_2[L4_2]
  L2_2.def = L3_2
  L3_2 = L6_1.generate_loot
  L4_2 = L1_2
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L9_1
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
  L8_2 = A0_2.start_wave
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

L9_1.from_log = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.start_wave
  L1_2.start_wave = L2_2
  return L1_2
end

L9_1.get_log = L10_1

function L10_1(A0_2, A1_2)
end

L9_1.get_log_stars = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L7_1.check_apply_buffs
  L2_2 = A0_2
  L3_2 = A0_2.wave_def
  L3_2 = L3_2.exercise_action
  L1_2(L2_2, L3_2)
end

L9_1.start = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2
  L3_2 = L5_1.modify
  L4_2 = A1_2.boss_position
  L5_2 = A0_2.monsters_config
  L6_2 = A1_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.def
    L12_2 = L2_1.units
    L12_2 = L12_2.by_id
    L13_2 = L11_2.id
    L12_2 = L12_2[L13_2]
    if not L12_2 then
      L12_2 = log
      L12_2 = L12_2.warning
      L13_2 = "Unit info missing for id:"
      L14_2 = L11_2.id
      L12_2(L13_2, L14_2)
    else
      L12_2 = L10_2.is_dead
      if L12_2 then
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = A0_2.right_info_list
        L14_2 = {}
        L15_2 = L11_2.id
        L14_2.id = L15_2
        L15_2 = L11_2.stars
        L14_2.stars = L15_2
        L15_2 = L11_2.level
        L14_2.level = L15_2
        L14_2.is_dead = true
        L12_2(L13_2, L14_2)
      else
        L12_2 = L11_2.level
        L13_2 = L11_2.stars
        L14_2 = {}
        L14_2.is_monster = true
        L15_2 = L10_2.idx
        L15_2 = L15_2 == L4_2
        L14_2.is_boss = L15_2
        L15_2 = L3_2
        L16_2 = 1
        L17_2 = L11_2.hp_mod
        L15_2 = L15_2(L16_2, L17_2)
        L14_2.hp_mod = L15_2
        L15_2 = L3_2
        L16_2 = 1
        L17_2 = L11_2.pd_mod
        L15_2 = L15_2(L16_2, L17_2)
        L14_2.pd_mod = L15_2
        L15_2 = L3_2
        L16_2 = 1
        L17_2 = L11_2.size_mod
        L15_2 = L15_2(L16_2, L17_2)
        L14_2.size_mod = L15_2
        L15_2 = L11_2.money
        L14_2.money = L15_2
        L14_2.estimate_rank = true
        L14_2.estimate_skill = true
        L15_2 = L12_2
        L16_2 = {}
        L17_2 = L11_2.id
        L16_2.id = L17_2
        L16_2.level = L12_2
        L16_2.stars = L13_2
        L17_2 = L10_2.hp_percent
        L16_2.hp_percent = L17_2
        L17_2 = L10_2.mp_percent
        L16_2.mp_percent = L17_2
        L17_2 = L14_2.is_boss
        if L17_2 then
          L17_2 = L8_1
          if L17_2 then
            goto lbl_85
          end
        end
        L17_2 = L5_1
        ::lbl_85::
        L18_2 = L16_2
        L19_2 = L14_2
        L17_2 = L17_2(L18_2, L19_2)
        L18_2 = L14_2.is_boss
        if L18_2 then
          L18_2 = A0_2.boss_hp_damage_to_money
          L17_2.hp_damage_to_money = L18_2
        end
        L17_2.mp = 0
        L18_2 = L10_2.mp_percent
        if L18_2 then
          L18_2 = L10_2.mp_percent
          L19_2 = L17_2.attribs
          L19_2 = L19_2.MP
          L18_2 = L18_2 * L19_2
          L18_2 = L18_2 / 100
          L17_2.mp = L18_2
        end
        L18_2 = log
        L18_2 = L18_2.debug
        L19_2 = "create unit:"
        L20_2 = L16_2.id
        L21_2 = ", mp="
        L22_2 = L17_2.mp
        L23_2 = "/"
        L24_2 = L17_2.attribs
        L24_2 = L24_2.MP
        L25_2 = ", hp="
        L26_2 = L17_2.hp
        L27_2 = "/"
        L28_2 = L17_2.attribs
        L28_2 = L28_2.HP
        L29_2 = ", level="
        L30_2 = L17_2.proto
        L30_2 = L30_2.level
        L31_2 = ", stars="
        L32_2 = L17_2.proto
        L32_2 = L32_2.stars
        L19_2 = L19_2 .. L20_2 .. L21_2 .. L22_2 .. L23_2 .. L24_2 .. L25_2 .. L26_2 .. L27_2 .. L28_2 .. L29_2 .. L30_2 .. L31_2 .. L32_2
        L18_2(L19_2)
        L18_2 = A2_2
        L19_2 = L17_2
        L20_2 = L9_2
        L18_2(L19_2, L20_2)
      end
    end
  end
end

L9_1.create_monsters = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L9_1.baseclass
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
    L5_2 = L4_1.camp
    L5_2 = L5_2.right
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L8_2 = L6_2
      L7_2 = L6_2.do_die
      L7_2(L8_2)
    end
  end
end

L9_1.on_unit_die = L10_1
return L9_1

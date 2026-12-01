local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.random"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.unit"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.engine"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.depths_chaos_normal_battle"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L6_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.position
  L2_2 = L1_2[1]
  L3_2 = L1_2[2]
  L4_2 = A0_2.stage_rect
  if not L4_2 then
    L4_2 = L5_1.stage_rect
  end
  L5_2 = 80
  L6_2 = L4_2.minX
  L6_2 = L6_2 + L5_2
  L6_2 = L2_2 < L6_2
  return L6_2
end

L9_1 = L0_1.class
L10_1 = L4_1
L9_1 = L9_1(L10_1)

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1
  L2_2 = A0_2
  return L1_2(L2_2)
end

L9_1.is_out_of_view = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.rank
  L2_2 = A0_2.config
  L2_2 = L2_2.all_skills
  if L2_2 then
    L2_2 = L3_1.max_promote_level
    A0_2.rank = L2_2
  end
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.init_skills
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.rank = L1_2
end

L9_1.init_skills = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.battle_def
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.load_opponent_waves
    L5_2 = A1_2.opponent
    L5_2 = L5_2.battle_def
    L3_2(L4_2, L5_2)
  end
  L3_2 = A1_2.opponent
  L3_2 = L3_2.battle_id
  A0_2.battle_id = L3_2
  L3_2 = A0_2.battle_def
  L3_2 = L3_2.waves
  L3_2 = #L3_2
  A0_2.waves_count = L3_2
  L3_2 = A0_2.log
  L4_2 = {}
  L3_2.waves = L4_2
  L3_2 = A0_2.time
  A0_2.all_battle_time = L3_2
  L3_2 = {}
  A0_2.boss_create_config = L3_2
  L3_2 = {}
  A0_2.unit_create_config = L3_2
end

L7_1._init = L10_1
L10_1 = {}
L11_1 = {}
L11_1.script = "MonsTutorialTroll"
L10_1[135] = L11_1
L11_1 = {}
L11_1.script = "none"
L10_1[136] = L11_1
L11_1 = {}
L11_1.script = "BossDragonIsometricTutor"
L11_1.all_skills = true
L10_1[152] = L11_1

function L11_1()
  local L0_2, L1_2
  L0_2 = L10_1
  return L0_2
end

L7_1.get_script_path = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A1_2.waves
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.id
    L10_2 = {}
    L2_2[L9_2] = L10_2
    L9_2 = L8_2.id
    L10_2 = {}
    L11_2 = L8_2.boss_hp_mod
    L10_2.boss_hp_mod = L11_2
    L11_2 = L8_2.boss_pd_mod
    L10_2.boss_pd_mod = L11_2
    L11_2 = L8_2.boss_position
    L10_2.boss_position = L11_2
    L11_2 = L8_2.boss_size_mod
    L10_2.boss_size_mod = L11_2
    L11_2 = L8_2.pd_mod
    L10_2.pd_mod = L11_2
    L11_2 = L8_2.hp_mod
    L10_2.hp_mod = L11_2
    L3_2[L9_2] = L10_2
    L9_2 = ipairs
    L10_2 = L8_2.monsters
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L8_2.id
      L15_2 = L2_2[L15_2]
      L16_2 = {}
      L17_2 = L13_2.id
      L16_2.id = L17_2
      L17_2 = L13_2.level
      L16_2.level = L17_2
      L17_2 = L13_2.stars
      L16_2.stars = L17_2
      L17_2 = L13_2.mp
      L16_2.mp = L17_2
      L17_2 = L13_2.is_gui_boss
      L16_2.is_gui_boss = L17_2
      L17_2 = L13_2.skin_id
      L16_2.active_skin = L17_2
      L14_2(L15_2, L16_2)
    end
  end
  A0_2.mods = L3_2
  L4_2 = {}
  A0_2.battle_def = L4_2
  L4_2 = A0_2.battle_def
  L4_2.waves = L2_2
end

L7_1.load_opponent_waves = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = L4_1.modify
  L4_2 = A0_2.battle_def
  L4_2 = L4_2.waves
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "[isometric_tutor] no units in wave"
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = A0_2.mods
  L5_2 = L5_2[A1_2]
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = L5_2.boss_position
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = L2_1.isometric_tutorial_battles_rewards
  L7_2 = L7_2.by_id
  L8_2 = A0_2.battle_id
  L7_2 = L7_2[L8_2]
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = L7_2.rewards
  if not L8_2 then
    L8_2 = {}
  end
  L9_2 = nil
  L10_2 = {}
  L11_2 = #L4_2
  L12_2 = 0
  L13_2 = ipairs
  L14_2 = L8_2.by_num_sorted
  if not L14_2 then
    L14_2 = {}
  end
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L17_2.type
    L19_2 = L3_1.reward_type
    L19_2 = L19_2.item
    if L18_2 == L19_2 then
      L12_2 = L12_2 + 1
      if L11_2 < L12_2 then
        L12_2 = 1
      end
      L18_2 = L10_2[L12_2]
      if not L18_2 then
        L18_2 = {}
        L10_2[L12_2] = L18_2
      end
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L10_2[L12_2]
      L20_2 = {}
      L21_2 = L17_2.id
      L20_2.id = L21_2
      L21_2 = L17_2.amount
      L20_2.amount = L21_2
      L18_2(L19_2, L20_2)
    else
      L18_2 = L17_2.type
      L19_2 = L3_1.reward_type
      L19_2 = L19_2.money
      if L18_2 == L19_2 then
        L9_2 = L17_2.amount
      end
    end
  end
  L13_2 = ipairs
  L14_2 = L4_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = {}
    L18_2.money = L9_2
    L18_2.is_monster = true
    L18_2.estimate_skill = true
    L18_2.estimate_rank = true
    if L16_2 == L6_2 then
      L19_2 = L3_2
      L20_2 = 1
      L21_2 = L5_2.boss_hp_mod
      if not L21_2 then
        L21_2 = 100
      end
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.hp_mod = L19_2
      L19_2 = L3_2
      L20_2 = 1
      L21_2 = L5_2.boss_pd_mod
      if not L21_2 then
        L21_2 = 100
      end
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.pd_mod = L19_2
      L19_2 = L3_2
      L20_2 = 1
      L21_2 = L5_2.boss_size_mod
      if not L21_2 then
        L21_2 = 100
      end
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.size_mod = L19_2
    else
      L19_2 = L3_2
      L20_2 = 1
      L21_2 = L5_2.hp_mod
      if not L21_2 then
        L21_2 = 100
      end
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.hp_mod = L19_2
      L19_2 = L3_2
      L20_2 = 1
      L21_2 = L5_2.pd_mod
      if not L21_2 then
        L21_2 = 100
      end
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.pd_mod = L19_2
    end
    L20_2 = A0_2
    L19_2 = A0_2.create_monster_unit
    L21_2 = L17_2
    L22_2 = L18_2
    L19_2 = L19_2(L20_2, L21_2, L22_2)
    L20_2 = L10_2[L16_2]
    L19_2.loot = L20_2
    L20_2 = A2_2
    L21_2 = L19_2
    L22_2 = L16_2
    L20_2(L21_2, L22_2)
    L9_2 = nil
  end
end

L7_1.create_right_units = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.unit_type
  L5_2 = L3_1.unit_type
  L5_2 = L5_2.pet
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.create_pet
    L6_2 = A1_2
    return L4_2(L5_2, L6_2)
  else
    L4_2 = A1_2.id
    L4_2 = L10_1[L4_2]
    if L4_2 then
      L5_2 = pairs
      L6_2 = L4_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        A2_2[L8_2] = L9_2
      end
    end
    L5_2 = L9_1
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.will_cast_manual_skill = true
    return L5_2
  end
end

L7_1.create_monster_unit = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.start_at
  L4_2 = L1_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L7_1
  L6_2 = A0_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.load_battle_options
  L9_2 = L5_2
  L8_2 = L5_2.load_user_battle_options
  L10_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = nil
  L6_2(L7_2, L8_2, L9_2)
  L5_2.random_seed = L3_2
  L5_2.hp_mod = 1
  L7_2 = L5_2
  L6_2 = L5_2.setup_battle
  L8_2 = 1
  L6_2(L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.collect_all_opponents
  L8_2 = L5_2.battle_def
  L8_2 = L8_2.waves
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.start_at
  L5_2.start_time = L6_2
  L5_2.include_tutor = A2_2
  return L5_2
end

L7_1.create = L11_1

function L11_1(A0_2)
  local L1_2
end

L7_1.process_relic = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L7_1.baseclass
  L4_2 = L4_2.baseclass
  L4_2 = L4_2.on_unit_die
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L7_1.on_unit_die = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.do_tick
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.include_tutor
  if L1_2 then
    L1_2 = A0_2.include_tutor
    if L1_2 == "ult" then
      L2_2 = A0_2
      L1_2 = A0_2.check_unit_for_ult
      L1_2(L2_2)
    else
      L1_2 = A0_2.include_tutor
      if L1_2 == "auto" then
      end
    end
  end
end

L7_1.do_tick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L3_2 = A0_2
  L2_2 = A0_2.foreach_alive_unit
  L4_2 = L3_1.camp
  L4_2 = L4_2.left
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L1_2
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.def
    L2_3 = L2_3.id
    L3_3 = A1_3.def
    L3_3 = L3_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = L1_2[1]
  return L2_2
end

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._first_ult_cast
  if not L1_2 then
    L1_2 = L11_1
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = L1_2.mp
      if 0 < L2_2 then
        L3_2 = L1_2
        L2_2 = L1_2.set_mp
        L4_2 = L1_2.attribs
        L4_2 = L4_2.MP
        if not L4_2 then
          L4_2 = 100500
        end
        L2_2(L3_2, L4_2)
        A0_2._first_ult_cast = true
      end
    end
  end
end

L7_1.check_unit_for_ult = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L3_1.camp
  L3_2 = L3_2.left
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = L4_2.hp
    L6_2 = L4_2.attribs
    L6_2 = L6_2.HP
    if L5_2 < L6_2 then
      return L4_2
    end
  end
end

L7_1.find_unit_with_dmg = L12_1
return L7_1

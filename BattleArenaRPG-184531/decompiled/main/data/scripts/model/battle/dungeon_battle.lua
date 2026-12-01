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
L7_1 = require
L8_1 = "model.unremovable_buffs_class"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L5_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = L0_1.merge
  L7_2 = A2_2 or L7_2
  if not A2_2 then
    L7_2 = {}
  end
  L8_2 = {}
  L8_2.estimate_rank = false
  L8_2.estimate_skill = true
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2.will_cast_manual_skill = true
end

L8_1._init = L9_1
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2
  L3_2 = L9_1
  L4_2 = L3_1
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.random_seed = L2_2
  L3_2.start_id = A1_2
  L5_2 = L3_2
  L4_2 = L3_2.load_battle_options
  L7_2 = L3_2
  L6_2 = L3_2.load_user_battle_options
  L8_2 = A0_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = nil
  L4_2(L5_2, L6_2, L7_2)
  return L3_2
end

L9_1.create = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L9_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  A0_2._ctx = A2_2
  L3_2 = L4_1.camp
  L3_2 = L3_2.left
  A0_2.player_camp = L3_2
  L3_2 = L4_1.camp
  L3_2 = L3_2.right
  A0_2.enemy_camp = L3_2
  L3_2 = L2_1.dungeon_settings
  L3_2 = L3_2.battle_time
  A0_2.time = L3_2
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  if A1_2 then
    L2_2 = A1_2.exercise_action_function
    if L2_2 then
      L2_2 = {}
      L3_2 = A1_2.exercise_action_function
      L2_2["function"] = L3_2
      L3_2 = A1_2.exercise_action_param
      L2_2.param = L3_2
      A0_2.exercise_action = L2_2
    end
  end
end

L9_1.setup_battle = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L7_1.check_apply_buffs
  L2_2 = A0_2
  L3_2 = A0_2.exercise_action
  L1_2(L2_2, L3_2)
end

L9_1.start = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.do_tick
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.unremovable_buffs
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.is_playing
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = pairs
      L2_2 = A0_2.unremovable_buffs
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L7_2 = L4_2
        L6_2 = L4_2.is_alive
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L7_2 = L4_2
          L6_2 = L4_2.add_buff
          L8_2 = L5_2
          L9_2 = nil
          L6_2(L7_2, L8_2, L9_2)
        end
      end
      A0_2.unremovable_buffs = nil
    end
  end
end

L9_1.do_tick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L9_1.baseclass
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
  L1_2.type = "dungeon"
  return L1_2
end

L9_1.get_log = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "DungeonBattle.from_log"
  L3_2 = L0_1.tostringf
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2)
  return
end

L9_1.from_log = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L2_1.dungeon_settings
  L1_2 = L1_2.battle_hp_mod
  if not L1_2 then
    L1_2 = 1
  end
  return L1_2
end

L9_1.get_pvp_hp_mod = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.model
  L3_2 = L3_2.dungeon
  L4_2 = L3_2
  L3_2 = L3_2.get_bot_proto
  L5_2 = A2_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.start_time
  if L4_2 then
    L4_2 = L3_2.selected_at
    if not L4_2 then
      L4_2 = L0_1.wraptable
      L5_2 = L3_2
      L6_2 = {}
      L7_2 = A0_2.start_time
      L6_2.selected_at = L7_2
      return L4_2(L5_2, L6_2)
    end
  end
  return L3_2
end

L9_1.get_bot_proto = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  L4_2 = A2_2.model
  L4_2 = L4_2.dungeon
  L5_2 = L4_2
  L4_2 = L4_2.is_boss_battle
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A2_2.model
    L10_2 = L10_2.dungeon_opponents
    L11_2 = L9_2.id
    L10_2 = L10_2[L11_2]
    L11_2 = L10_2
    L10_2 = L10_2.dump
    L10_2 = L10_2(L11_2)
    if not L10_2 then
      L11_2 = {}
      return L11_2
    end
    if L4_2 then
      L11_2 = L9_2.is_boss
      if L11_2 then
        goto lbl_26
      end
    end
    L11_2 = nil
    ::lbl_26::
    L10_2.boss = L11_2
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L3_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  return L3_2
end

L9_1.get_save_bot = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L3_2 = A0_2.get_save_bot
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = next
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = A2_2.model
    L4_2 = L4_2.dungeon
    L5_2 = L4_2
    L4_2 = L4_2.is_boss_battle
    L4_2 = L4_2(L5_2)
    L5_2 = ipairs
    L6_2 = A1_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = A0_2
      L10_2 = A0_2.get_bot_proto
      L12_2 = A2_2
      L13_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      if L4_2 then
        L11_2 = L9_2.is_boss
        if L11_2 then
          goto lbl_28
        end
      end
      L11_2 = nil
      ::lbl_28::
      L10_2.boss = L11_2
      L11_2 = L9_2.id
      L10_2.id = L11_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  return L3_2
end

L9_1.get_bot_list = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.start_enemies = L2_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.init_right_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.init_right_camp = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = {}
  L3_2 = A0_2._ctx
  if L3_2 then
    L3_2 = A0_2._ctx
    L3_2 = L3_2.model
    L3_2 = L3_2.dungeon
    L5_2 = L3_2
    L4_2 = L3_2.is_boss_battle
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A1_2.boss
      if L5_2 then
        L6_2 = L3_2
        L5_2 = L3_2.get_boss_config
        L5_2 = L5_2(L6_2)
        L2_2 = L5_2
    end
    else
      L6_2 = L3_2
      L5_2 = L3_2.get_bot_config
      L5_2 = L5_2(L6_2)
      L2_2 = L5_2
    end
  end
  L3_2 = L8_1
  L4_2 = A1_2
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L9_1.create_right_unit = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pvp_hp_mod
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1
  L4_2 = A1_2
  L5_2 = {}
  L5_2.hp_mod = L2_2
  return L3_2(L4_2, L5_2)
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
    L3_2 = L3_2.draw
    L1_2(L2_2, L3_2)
  else
    L1_2 = L9_1.baseclass
    L1_2 = L1_2.process_end_conditions
    L2_2 = A0_2
    L1_2(L2_2)
  end
end

L9_1.process_end_conditions = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.init_left_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.init_left_camp = L10_1
return L9_1

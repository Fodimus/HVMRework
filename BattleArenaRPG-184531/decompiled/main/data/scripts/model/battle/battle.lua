local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.unit"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.hero"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.pet"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.engine"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.random"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L8_1 = L8_1()
L9_1 = require
L10_1 = "model.battle.titan"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.battle.local_bot_titan"
L10_1 = L10_1(L11_1)
L11_1 = {}
L12_1 = {}
L13_1 = 0
L14_1 = 0
L12_1[1] = L13_1
L12_1[2] = L14_1
L13_1 = {}
L14_1 = -80
L15_1 = -40
L13_1[1] = L14_1
L13_1[2] = L15_1
L14_1 = {}
L15_1 = -160
L16_1 = 0
L14_1[1] = L15_1
L14_1[2] = L16_1
L15_1 = {}
L16_1 = -240
L17_1 = -40
L15_1[1] = L16_1
L15_1[2] = L17_1
L16_1 = {}
L17_1 = -320
L18_1 = 0
L16_1[1] = L17_1
L16_1[2] = L18_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L11_1[3] = L14_1
L11_1[4] = L15_1
L11_1[5] = L16_1
L12_1 = 0.125

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1
  A0_2.initial_positions = L2_2
  L2_2 = {}
  A0_2.alive_camps = L2_2
  L2_2 = A0_2.alive_camps
  L3_2 = L5_1.camp
  L3_2 = L3_2.left
  L4_2 = {}
  L2_2[L3_2] = L4_2
  L2_2 = A0_2.alive_camps
  L3_2 = L5_1.camp
  L3_2 = L3_2.right
  L4_2 = {}
  L2_2[L3_2] = L4_2
  L2_2 = A0_2.alive_camps
  L3_2 = L5_1.camp
  L3_2 = L3_2.both
  L4_2 = {}
  L2_2[L3_2] = L4_2
  A0_2.tick = 0
  A0_2.time = 180
  L2_2 = {}
  A0_2.units_list = L2_2
  L2_2 = L6_1.stage_rect
  A0_2.stage_rect = L2_2
  L2_2 = L12_1
  A0_2.tick_interval = L2_2
  A0_2.mp_bonus = 1
  L2_2 = {}
  A0_2.projectile_list = L2_2
  A0_2.freeze_level = 0
  A0_2.freeze_camp = nil
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = L7_1
    L2_2 = L2_2()
  end
  A0_2.rand = L2_2
  L2_2 = {}
  A0_2.log = L2_2
  L2_2 = A0_2.log
  L3_2 = {}
  L2_2.events = L3_2
  L2_2 = L5_1.battle_state
  L2_2 = L2_2.start
  A0_2.state = L2_2
  A0_2.unit_id_counter = 0
  L2_2 = {}
  A0_2.statistics = L2_2
  L2_2 = L5_1.camp
  L2_2 = L2_2.left
  A0_2.player_camp = L2_2
  L2_2 = L4_1.settings
  L2_2 = L2_2.pve_speedup
  L2_2 = L2_2 / 100
  A0_2.cd_speedup = L2_2
  L2_2 = {}
  A0_2.heal_event_subscribers = L2_2
  L2_2 = {}
  A0_2.heroes_battle_options = L2_2
  L2_2 = {}
  A0_2.enemies_battle_options = L2_2
end

L8_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.player_camp
  L2_2 = L5_1.camp
  L2_2 = L2_2.left
  if L1_2 == L2_2 then
    L1_2 = A0_2.left_info_list
    if L1_2 then
      goto lbl_10
    end
  end
  L1_2 = A0_2.right_info_list
  ::lbl_10::
  return L1_2
end

L8_1.get_player_info_list = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.player_camp
  L2_2 = L5_1.camp
  L2_2 = L2_2.left
  if L1_2 == L2_2 then
    L1_2 = A0_2.right_info_list
    if L1_2 then
      goto lbl_10
    end
  end
  L1_2 = A0_2.left_info_list
  ::lbl_10::
  return L1_2
end

L8_1.get_enemy_info_list = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2
  L2_2 = A1_2.is_pet
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L5_1.unit_state
    L2_2 = L2_2._tostring
    L3_2 = A1_2.state
    L2_2 = L2_2[L3_2]
    L4_2 = A1_2
    L3_2 = A1_2.check_alive_ally
    L3_2 = L3_2(L4_2)
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "state = "
    L6_2 = L2_2
    L7_2 = "alive_ally = "
    L8_2 = L3_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
end

L8_1.log_pet_info = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.player_camp
  L2_2 = L5_1.camp
  L2_2 = L2_2.left
  if L1_2 == L2_2 then
    L1_2 = A0_2.heroes_battle_options
    if L1_2 then
      goto lbl_10
    end
  end
  L1_2 = A0_2.enemies_battle_options
  ::lbl_10::
  return L1_2
end

L8_1.get_player_battle_options = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.player_camp
  L2_2 = L5_1.camp
  L2_2 = L2_2.left
  if L1_2 == L2_2 then
    L1_2 = A0_2.enemies_battle_options
    if L1_2 then
      goto lbl_10
    end
  end
  L1_2 = A0_2.heroes_battle_options
  ::lbl_10::
  return L1_2
end

L8_1.get_enemy_battle_options = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  L2_2 = A0_2.log
  L2_2 = L2_2.seed
  L1_2.seed = L2_2
  L2_2 = A0_2.weak_bot
  if L2_2 then
    L2_2 = 1
  end
  L1_2.weak_bot = L2_2
  L2_2 = {}
  L1_2.heroes = L2_2
  L2_2 = ipairs
  L4_2 = A0_2
  L3_2 = A0_2.get_player_info_list
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L3_2(L4_2)
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L0_1.copy
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L8_2 = L6_2.id
    L7_2.id = L8_2
    L8_2 = A0_2.statistics
    L9_2 = L7_2.unit_id
    L8_2 = L8_2[L9_2]
    if L8_2 then
      L9_2 = math
      L9_2 = L9_2.ceil
      L10_2 = L8_2.damage_taken
      if not L10_2 then
        L10_2 = 0
      end
      L9_2 = L9_2(L10_2)
      L7_2.damage_taken = L9_2
      L9_2 = math
      L9_2 = L9_2.ceil
      L10_2 = L8_2.damage_done
      if not L10_2 then
        L10_2 = 0
      end
      L9_2 = L9_2(L10_2)
      L7_2.damage_done = L9_2
      L9_2 = math
      L9_2 = L9_2.ceil
      L10_2 = L8_2.heal_done
      if not L10_2 then
        L10_2 = 0
      end
      L9_2 = L9_2(L10_2)
      L7_2.heal_done = L9_2
      L9_2 = math
      L9_2 = L9_2.ceil
      L10_2 = L8_2.shield_taken
      if not L10_2 then
        L10_2 = 0
      end
      L9_2 = L9_2(L10_2)
      L7_2.shield_taken = L9_2
      L9_2 = math
      L9_2 = L9_2.ceil
      L10_2 = L8_2.bonus_damage_done
      if not L10_2 then
        L10_2 = 0
      end
      L9_2 = L9_2(L10_2)
      L7_2.bonus_damage_done = L9_2
      L9_2 = math
      L9_2 = L9_2.ceil
      L10_2 = L8_2.damage_done_summoned
      if not L10_2 then
        L10_2 = 0
      end
      L9_2 = L9_2(L10_2)
      L7_2.damage_done_summoned = L9_2
    else
      L7_2.damage_taken = 0
      L7_2.damage_done = 0
      L7_2.heal_done = 0
      L7_2.shield_taken = 0
      L7_2.bonus_damage_done = 0
      L7_2.damage_done_summoned = 0
    end
    L10_2 = A0_2
    L9_2 = A0_2.get_unit
    L11_2 = L7_2.unit_id
    L12_2 = A0_2.player_camp
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if L9_2 then
      L11_2 = L9_2
      L10_2 = L9_2.is_alive
      L10_2 = L10_2(L11_2)
      if L10_2 then
        goto lbl_96
      end
    end
    L7_2.is_dead = true
    L7_2.hp_percent = 0
    L7_2.mp_percent = 0
    goto lbl_105
    ::lbl_96::
    L11_2 = A0_2
    L10_2 = A0_2.log_pet_info
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L11_2 = L9_2
    L10_2 = L9_2.get_hp_percent
    L10_2 = L10_2(L11_2)
    L7_2.hp_percent = L10_2
    L11_2 = L9_2
    L10_2 = L9_2.get_mp_percent
    L10_2 = L10_2(L11_2)
    L7_2.mp_percent = L10_2
    ::lbl_105::
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L1_2.heroes
    L12_2 = L7_2
    L10_2(L11_2, L12_2)
  end
  L2_2 = {}
  L1_2.enemies = L2_2
  L2_2 = ipairs
  L4_2 = A0_2
  L3_2 = A0_2.get_enemy_info_list
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L3_2(L4_2)
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L0_1.copy
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L8_2 = A0_2.statistics
    L9_2 = L7_2.unit_id
    L8_2 = L8_2[L9_2]
    if L8_2 then
      L9_2 = math
      L9_2 = L9_2.ceil
      L10_2 = L8_2.damage_taken
      if not L10_2 then
        L10_2 = 0
      end
      L9_2 = L9_2(L10_2)
      L7_2.damage_taken = L9_2
      L9_2 = math
      L9_2 = L9_2.ceil
      L10_2 = L8_2.damage_done
      if not L10_2 then
        L10_2 = 0
      end
      L9_2 = L9_2(L10_2)
      L7_2.damage_done = L9_2
      L9_2 = math
      L9_2 = L9_2.ceil
      L10_2 = L8_2.heal_done
      if not L10_2 then
        L10_2 = 0
      end
      L9_2 = L9_2(L10_2)
      L7_2.heal_done = L9_2
      L9_2 = math
      L9_2 = L9_2.ceil
      L10_2 = L8_2.shield_taken
      if not L10_2 then
        L10_2 = 0
      end
      L9_2 = L9_2(L10_2)
      L7_2.shield_taken = L9_2
      L9_2 = math
      L9_2 = L9_2.ceil
      L10_2 = L8_2.bonus_damage_done
      if not L10_2 then
        L10_2 = 0
      end
      L9_2 = L9_2(L10_2)
      L7_2.bonus_damage_done = L9_2
      L9_2 = math
      L9_2 = L9_2.ceil
      L10_2 = L8_2.bonus_damage_done
      if not L10_2 then
        L10_2 = 0
      end
      L9_2 = L9_2(L10_2)
      L7_2.damage_done_summoned = L9_2
    else
      L7_2.damage_taken = 0
      L7_2.damage_done = 0
      L7_2.heal_done = 0
      L7_2.shield_taken = 0
      L7_2.bonus_damage_done = 0
      L7_2.damage_done_summoned = 0
    end
    L10_2 = A0_2
    L9_2 = A0_2.get_unit
    L11_2 = L7_2.unit_id
    L12_2 = A0_2.player_camp
    L13_2 = L5_1.camp_mod
    L13_2 = L13_2.enemy
    L12_2 = L12_2 * L13_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if L9_2 then
      L11_2 = L9_2
      L10_2 = L9_2.is_alive
      L10_2 = L10_2(L11_2)
      if L10_2 then
        goto lbl_199
      end
    end
    L7_2.is_dead = true
    L7_2.hp_percent = 0
    L7_2.mp_percent = 0
    goto lbl_208
    ::lbl_199::
    L11_2 = A0_2
    L10_2 = A0_2.log_pet_info
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L11_2 = L9_2
    L10_2 = L9_2.get_hp_percent
    L10_2 = L10_2(L11_2)
    L7_2.hp_percent = L10_2
    L11_2 = L9_2
    L10_2 = L9_2.get_mp_percent
    L10_2 = L10_2(L11_2)
    L7_2.mp_percent = L10_2
    ::lbl_208::
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L1_2.enemies
    L12_2 = L7_2
    L10_2(L11_2, L12_2)
  end
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2.log
  L4_2 = L4_2.events
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L0_1.copy
      L14_2 = L12_2
      L13_2 = L13_2(L14_2)
      L13_2.t = L6_2
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L2_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.t
    L3_3 = A1_3.t
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  L1_2.events = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.get_player_battle_options
  L3_2 = L3_2(L4_2)
  L1_2.heroes_battle_options = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_enemy_battle_options
  L3_2 = L3_2(L4_2)
  L1_2.enemies_battle_options = L3_2
  return L1_2
end

L8_1.get_log = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.log
  L3_2 = {}
  L2_2.events = L3_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.log
    L7_2 = L7_2.events
    L8_2 = L6_2.t
    L7_2 = L7_2[L8_2]
    if not L7_2 then
      L7_2 = {}
    end
    L8_2 = A0_2.log
    L8_2 = L8_2.events
    L9_2 = L6_2.t
    L8_2[L9_2] = L7_2
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L7_2
    L10_2 = L6_2
    L8_2(L9_2, L10_2)
  end
end

L8_1.restore_events = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.write_event
  L4_2 = A0_2.tick
  L4_2 = L4_2 + 1
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L8_1.emmit_event = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.e
  if L2_2 then
    L2_2 = A1_2.e
    if L2_2 then
      L2_2 = A0_2.e
      L3_2 = A1_2.e
      if L2_2 == L3_2 then
        L2_2 = A0_2.u
        if L2_2 then
          L2_2 = A1_2.u
          if L2_2 then
            L2_2 = A0_2.u
            L3_2 = A1_2.u
            if L2_2 == L3_2 then
              L2_2 = A0_2.c
              if L2_2 then
                L2_2 = A1_2.c
                if L2_2 then
                  L2_2 = A0_2.c
                  L3_2 = A1_2.c
                  if L2_2 == L3_2 then
                    L2_2 = true
                    return L2_2
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  L2_2 = false
  return L2_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2.log
  L3_2 = L3_2.events
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L13_1
    L10_2 = A2_2
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L9_2 = false
      return L9_2
    end
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.log
  L4_2 = L4_2.events
  L4_2[A1_2] = L3_2
  L4_2 = true
  return L4_2
end

L8_1.write_event = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.write_event
  L4_2 = A0_2.tick
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L8_1.log_event = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.running = false
  L1_2 = {}
  A0_2.projectile_list = L1_2
  A0_2.tick = 0
  A0_2.freeze_level = 0
  A0_2.freeze_camp = nil
  L1_2 = A0_2.log
  L2_2 = {}
  L1_2.events = L2_2
  L1_2 = {}
  A0_2.units_list = L1_2
  L1_2 = {}
  A0_2.alive_camps = L1_2
  L1_2 = A0_2.alive_camps
  L2_2 = L5_1.camp
  L2_2 = L2_2.left
  L3_2 = {}
  L1_2[L2_2] = L3_2
  L1_2 = A0_2.alive_camps
  L2_2 = L5_1.camp
  L2_2 = L2_2.right
  L3_2 = {}
  L1_2[L2_2] = L3_2
  L1_2 = A0_2.alive_camps
  L2_2 = L5_1.camp
  L2_2 = L2_2.both
  L3_2 = {}
  L1_2[L2_2] = L3_2
  L1_2 = {}
  A0_2.heal_event_subscribers = L1_2
  L1_2 = L5_1.battle_state
  L1_2 = L1_2.start
  A0_2.state = L1_2
end

L8_1.reset = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = ipairs
  L2_2 = A0_2.alive_camps
  L3_2 = L5_1.camp
  L3_2 = L3_2.left
  L2_2 = L2_2[L3_2]
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L5_2.destination = nil
    if 0 < L4_2 then
      L6_2 = A0_2.initial_positions
      L6_2 = #L6_2
      if L4_2 <= L6_2 then
        L6_2 = {}
        L7_2 = A0_2.initial_positions
        L7_2 = L7_2[L4_2]
        L7_2 = L7_2[1]
        L8_2 = A0_2.initial_positions
        L8_2 = L8_2[L4_2]
        L8_2 = L8_2[2]
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L5_2.position = L6_2
      end
    end
  end
  L1_2 = ipairs
  L2_2 = A0_2.alive_camps
  L3_2 = L5_1.camp
  L3_2 = L3_2.right
  L2_2 = L2_2[L3_2]
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L5_2.destination = nil
    if 0 < L4_2 then
      L6_2 = A0_2.initial_positions
      L6_2 = #L6_2
      if L4_2 <= L6_2 then
        L6_2 = {}
        L7_2 = A0_2.stage_rect
        L7_2 = L7_2.maxX
        L8_2 = A0_2.initial_positions
        L8_2 = L8_2[L4_2]
        L8_2 = L8_2[1]
        L7_2 = L7_2 - L8_2
        L8_2 = A0_2.initial_positions
        L8_2 = L8_2[L4_2]
        L8_2 = L8_2[2]
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L5_2.position = L6_2
      end
    end
  end
  L1_2 = ipairs
  L3_2 = A0_2
  L2_2 = A0_2.get_pets_list
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L2_2(L3_2)
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.get_pet_initial_positions
    L6_2 = L6_2(L7_2)
    L7_2 = L5_2.self_camp
    L8_2 = L5_1.camp
    L8_2 = L8_2.left
    if L7_2 == L8_2 then
      L7_2 = {}
      L8_2 = L6_2[1]
      L9_2 = L6_2[2]
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L5_2.position = L7_2
    else
      L7_2 = {}
      L8_2 = A0_2.stage_rect
      L8_2 = L8_2.maxX
      L9_2 = L6_2[1]
      L8_2 = L8_2 - L9_2
      L9_2 = L6_2[2]
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L5_2.position = L7_2
    end
  end
end

L8_1.reset_unit_positions = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.reset_unit_positions
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2.units_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.reset
    L6_2(L7_2)
  end
end

L8_1.reset_units = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.add_unit
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L8_1.register_unit = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.reset_units
  L1_2(L2_2)
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "****** battle start wave:"
  L3_2 = A0_2.wave_id
  L4_2 = "**********"
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.log
  L2_2 = A0_2.rand
  L2_2 = L2_2.seed
  L1_2.seed = L2_2
  A0_2.running = true
  L1_2 = pairs
  L2_2 = A0_2.units_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.register_unit
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L1_2 = L5_1.battle_state
  L1_2 = L1_2.play
  A0_2.state = L1_2
end

L8_1.start = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.alive_camps
  L3_2 = L5_1.camp
  L3_2 = L3_2.both
  L2_2 = L2_2[L3_2]
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.alive_camps
    L7_2 = L5_1.camp
    L7_2 = L7_2.both
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2[L5_2]
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.on_end_battle
      L9_2 = L6_2.self_camp
      L10_2 = A0_2.player_camp
      L9_2 = L9_2 == L10_2 and L9_2
      L7_2(L8_2, L9_2)
    end
  end
end

L8_1.notify_units_battle_end = L14_1

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.heal_event_subscribers
  L2_2[A1_2] = true
end

L8_1.subscribe_on_heal_event = L14_1

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.heal_event_subscribers
  L2_2[A1_2] = nil
end

L8_1.unsubscribe_on_heal_event = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = pairs
  L6_2 = A0_2.heal_event_subscribers
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L8_2
    L10_2 = L8_2.handle_on_heal_event
    L12_2 = A1_2
    L13_2 = A2_2
    L14_2 = A3_2
    L15_2 = A4_2
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  end
end

L8_1.notify_heal_event = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_alive_pets
  L2_2(L3_2)
  L2_2 = L5_1.battle_state
  L2_2 = L2_2.finish
  A0_2.state = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.notify_units_battle_end
  L4_2 = L5_1.battle_result_code
  L4_2 = L4_2.win
  L4_2 = A1_2 == L4_2
  L2_2(L3_2, L4_2)
  A0_2.result_code = A1_2
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.battle_end
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L8_1.end_battle = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L3_2 = A0_2
  L2_2 = A0_2.get_pets_list
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L2_2(L3_2)
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.check_alive_ally
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.is_alive
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = log
        L6_2 = L6_2.error
        L7_2 = "pet is alive without company"
        L8_2 = L5_2.unit_id
        L6_2(L7_2, L8_2)
        L7_2 = L5_2
        L6_2 = L5_2.do_die
        L6_2(L7_2)
      end
    end
  end
end

L8_1.check_alive_pets = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L5_1.battle_state
  L2_2 = L2_2.play
  L1_2 = L1_2 == L2_2
  return L1_2
end

L8_1.is_playing = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.result_code
  L2_2 = L5_1.battle_result_code
  L2_2 = L2_2.win
  L1_2 = L1_2 == L2_2
  return L1_2
end

L8_1.is_win = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.result_code
  L2_2 = L5_1.battle_result_code
  L2_2 = L2_2.timeout
  L1_2 = L1_2 == L2_2
  return L1_2
end

L8_1.is_timeout = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.result_code
  L2_2 = L5_1.battle_result_code
  L2_2 = L2_2.cancel
  L1_2 = L1_2 == L2_2
  return L1_2
end

L8_1.is_canceled = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.result_code
  L2_2 = L5_1.battle_result_code
  L2_2 = L2_2.draw
  L1_2 = L1_2 == L2_2
  return L1_2
end

L8_1.is_draw = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.is_win
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = "battle_win"
    return L2_2
  else
    L3_2 = A0_2
    L2_2 = A0_2.is_timeout
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.is_draw
      L2_2 = L2_2(L3_2)
      if not L2_2 then
        goto lbl_19
      end
    end
    L2_2 = "battle_draw"
    do return L2_2 end
    goto lbl_29
    ::lbl_19::
    if A1_2 then
      L3_2 = A0_2
      L2_2 = A0_2.is_canceled
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = "battle_backtrack"
        return L2_2
      end
    end
    L2_2 = "battle_loss"
    return L2_2
  end
  ::lbl_29::
end

L8_1.get_result_status_for_stats = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = assert
  L3_2 = A0_2[A1_2]
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.tick_interval
  L4_2 = 1
  while true do
    L5_2 = L2_2[L4_2]
    if not L5_2 then
      break
    end
    L6_2 = L5_2.frozen_model
    if not L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.update
      L8_2 = L3_2
      L6_2(L7_2, L8_2)
    end
    L6_2 = L5_2.terminated
    if L6_2 then
      L6_2 = table
      L6_2 = L6_2.remove
      L7_2 = L2_2
      L8_2 = L4_2
      L6_2(L7_2, L8_2)
    else
      L4_2 = L4_2 + 1
    end
  end
end

L8_1.process_tick = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.alive_camps
  L2_2 = A0_2.player_camp
  L1_2 = L1_2[L2_2]
  L1_2 = #L1_2
  return L1_2
end

L8_1.get_player_alive_count = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.process_tick
  L3_2 = "projectile_list"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_tick
  L3_2 = "units_list"
  L1_2(L2_2, L3_2)
end

L8_1.update_world = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.log
  L1_2 = L1_2.events
  L2_2 = A0_2.tick
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    return
  end
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.e
    if L7_2 == "cms" then
      L8_2 = A0_2
      L7_2 = A0_2.get_unit
      L9_2 = L6_2.u
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L8_2 = log
        L8_2 = L8_2.info
        L9_2 = "unit"
        L10_2 = L7_2.unit_id
        L11_2 = "cast_manual_skill by cms at"
        L12_2 = A0_2.tick
        L8_2(L9_2, L10_2, L11_2, L12_2)
        L9_2 = L7_2
        L8_2 = L7_2.cast_manual_skill
        L10_2 = L6_2.p
        L8_2(L9_2, L10_2)
      end
    else
      L7_2 = A0_2.delegate
      if L7_2 then
        L7_2 = A0_2.delegate
        L7_2 = L7_2.process_log_event
        if L7_2 then
          L7_2 = A0_2.delegate
          L8_2 = L7_2
          L7_2 = L7_2.process_log_event
          L9_2 = L6_2
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
end

L8_1.process_log_events = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.active_relic
  if L1_2 then
    return
  end
  L1_2 = A0_2.alive_camps
  L2_2 = A0_2.player_camp
  L3_2 = L5_1.camp_mod
  L3_2 = L3_2.enemy
  L2_2 = L2_2 * L3_2
  L1_2 = L1_2[L2_2]
  L1_2 = #L1_2
  if L1_2 == 0 then
    L2_2 = A0_2
    L1_2 = A0_2.end_battle
    L3_2 = L5_1.battle_result_code
    L3_2 = L3_2.win
    L1_2(L2_2, L3_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.get_player_alive_count
    L1_2 = L1_2(L2_2)
    if L1_2 == 0 then
      L2_2 = A0_2
      L1_2 = A0_2.end_battle
      L3_2 = L5_1.battle_result_code
      L3_2 = L3_2.lose
      L1_2(L2_2, L3_2)
    else
      L1_2 = A0_2.time
      if L1_2 <= 0 then
        L2_2 = A0_2
        L1_2 = A0_2.end_battle
        L3_2 = L5_1.battle_result_code
        L3_2 = L3_2.timeout
        L1_2(L2_2, L3_2)
      end
    end
  end
end

L8_1.process_end_conditions = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tick
  L1_2 = L1_2 + 1
  A0_2.tick = L1_2
  L1_2 = A0_2.time
  L2_2 = A0_2.tick_interval
  L1_2 = L1_2 - L2_2
  A0_2.time = L1_2
end

L8_1.process_tick_time = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.is_playing
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.process_tick_time
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_log_events
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_world
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_relic
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_end_conditions
  L1_2(L2_2)
  A0_2.disable_manual_casting = false
  L1_2 = ipairs
  L2_2 = A0_2.units_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.disable_any_manual_casting
    L6_2 = L6_2(L7_2)
    if L6_2 then
      A0_2.disable_manual_casting = true
      break
    end
  end
end

L8_1.do_tick = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  
  function L2_2(A0_3)
    local L1_3, L2_3
    L1_3 = L4_1.units
    L1_3 = L1_3.by_id
    L2_3 = A0_3.id
    L1_3 = L1_3[L2_3]
    L1_3 = L1_3.basic_skill
    L1_3 = L1_3.max_range
    return L1_3
  end
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = L4_1.units
    L1_3 = L1_3.by_id
    L2_3 = A0_3.id
    L1_3 = L1_3[L2_3]
    L1_3 = L1_3.unit_type
    L2_3 = L5_1.unit_type
    L2_3 = L2_3.pet
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  if A1_2 then
    L4_2 = table
    L4_2 = L4_2.sort
    L5_2 = A0_2
    
    function L6_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3
      L2_3 = L3_2
      L3_3 = A0_3
      L2_3 = L2_3(L3_3)
      if L2_3 then
        L2_3 = true
        return L2_3
      end
      L2_3 = L3_2
      L3_3 = A1_3
      L2_3 = L2_3(L3_3)
      if L2_3 then
        L2_3 = false
        return L2_3
      end
      L2_3 = L2_2
      L3_3 = A0_3
      L2_3 = L2_3(L3_3)
      L3_3 = L2_2
      L4_3 = A1_3
      L3_3 = L3_3(L4_3)
      if L2_3 == L3_3 then
        L2_3 = A0_3.id
        L3_3 = A1_3.id
        L2_3 = L2_3 > L3_3
        return L2_3
      end
      L2_3 = L2_2
      L3_3 = A0_3
      L2_3 = L2_3(L3_3)
      L3_3 = L2_2
      L4_3 = A1_3
      L3_3 = L3_3(L4_3)
      L2_3 = L2_3 > L3_3
      return L2_3
    end
    
    L4_2(L5_2, L6_2)
  else
    L4_2 = table
    L4_2 = L4_2.sort
    L5_2 = A0_2
    
    function L6_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3
      L2_3 = L3_2
      L3_3 = A0_3
      L2_3 = L2_3(L3_3)
      if L2_3 then
        L2_3 = true
        return L2_3
      end
      L2_3 = L3_2
      L3_3 = A1_3
      L2_3 = L2_3(L3_3)
      if L2_3 then
        L2_3 = false
        return L2_3
      end
      L2_3 = L2_2
      L3_3 = A0_3
      L2_3 = L2_3(L3_3)
      L3_3 = L2_2
      L4_3 = A1_3
      L3_3 = L3_3(L4_3)
      if L2_3 == L3_3 then
        L2_3 = A0_3.id
        L3_3 = A1_3.id
        L2_3 = L2_3 < L3_3
        return L2_3
      end
      L2_3 = L2_2
      L3_3 = A0_3
      L2_3 = L2_3(L3_3)
      L3_3 = L2_2
      L4_3 = A1_3
      L3_3 = L3_3(L4_3)
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L4_2(L5_2, L6_2)
  end
end

L8_1.sort_hero_list = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L2_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L8_1.create_left_unit = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A2_2
  L4_2 = "_battle_options"
  L3_2 = L3_2 .. L4_2
  L3_2 = A0_2[L3_2]
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = L3_2.team
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = L4_2.potential
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = {}
  L6_2.owner_potential = L5_2
  L7_2 = A0_2.start_time
  if L7_2 then
    L7_2 = A1_2.selected_at
    if not L7_2 then
      L7_2 = A0_2.start_time
      L6_2.selected_at = L7_2
    end
  end
  L7_2 = L0_1.wraptable
  L8_2 = A1_2
  L9_2 = L6_2
  return L7_2(L8_2, L9_2)
end

L8_1.get_unit_proto = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L3_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L8_1.create_pet = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L9_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L8_1.create_titan = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L9_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L8_1.create_right_titan = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  A0_2.left_info_list = A1_2
  L2_2 = A0_2.sort_hero_list
  L3_2 = A0_2.left_info_list
  L2_2(L3_2)
  L2_2 = A0_2.alive_camps
  L3_2 = L5_1.camp
  L3_2 = L3_2.left
  L4_2 = {}
  L2_2[L3_2] = L4_2
  L2_2 = 0
  L3_2 = 0
  L4_2 = A0_2.player_camp
  L5_2 = L5_1.camp
  L5_2 = L5_2.left
  L4_2 = L4_2 == L5_2
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.get_unit_proto
    L12_2 = L9_2
    if L4_2 then
      L13_2 = "heroes"
      if L13_2 then
        goto lbl_34
      end
    end
    L13_2 = "enemies"
    ::lbl_34::
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = L4_1.units
    L11_2 = L11_2.by_id
    L12_2 = L10_2.id
    L11_2 = L11_2[L12_2]
    L12_2 = nil
    L13_2 = L11_2.unit_type
    L14_2 = L5_1.unit_type
    L14_2 = L14_2.pet
    if L13_2 == L14_2 then
      L14_2 = A0_2
      L13_2 = A0_2.create_pet
      L15_2 = L10_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2 = L13_2
    else
      L13_2 = L11_2.unit_type
      L14_2 = L5_1.unit_type
      L14_2 = L14_2.titan
      if L13_2 == L14_2 then
        L14_2 = A0_2
        L13_2 = A0_2.create_titan
        L15_2 = L10_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2 = L13_2
      else
        L14_2 = A0_2
        L13_2 = A0_2.create_left_unit
        L15_2 = L10_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2 = L13_2
      end
    end
    L14_2 = L12_2
    L13_2 = L12_2.set_camp
    L15_2 = L5_1.camp
    L15_2 = L15_2.left
    L13_2(L14_2, L15_2)
    L13_2 = L12_2.def
    L13_2 = L13_2.unit_type
    L14_2 = L5_1.unit_type
    L14_2 = L14_2.pet
    if L13_2 == L14_2 then
      L14_2 = A0_2
      L13_2 = A0_2.get_pet_initial_positions
      L13_2 = L13_2(L14_2)
      L14_2 = {}
      L15_2 = L13_2[1]
      L16_2 = L13_2[2]
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L12_2.position = L14_2
    else
      L3_2 = L3_2 + 1
      L13_2 = {}
      L14_2 = A0_2.initial_positions
      L14_2 = L14_2[L3_2]
      L14_2 = L14_2[1]
      L15_2 = A0_2.initial_positions
      L15_2 = L15_2[L3_2]
      L15_2 = L15_2[2]
      L13_2[1] = L14_2
      L13_2[2] = L15_2
      L12_2.position = L13_2
    end
    L14_2 = A0_2
    L13_2 = A0_2.add_unit
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = L12_2.gs
    L2_2 = L2_2 + L13_2
    L13_2 = L12_2.unit_id
    L9_2.unit_id = L13_2
    L13_2 = math
    L13_2 = L13_2.ceil
    L14_2 = L12_2.gs
    L13_2 = L13_2(L14_2)
    L9_2.gs = L13_2
  end
  L5_2 = math
  L5_2 = L5_2.ceil
  L6_2 = L2_2
  L5_2 = L5_2(L6_2)
  A0_2.left_camp_power = L5_2
end

L8_1.init_left_camp = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if A2_2 then
    L3_2 = ipairs
    L4_2 = A0_2.units_list
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.self_camp
      if L8_2 == A2_2 then
        L8_2 = L7_2.unit_id
        if L8_2 == A1_2 then
          return L7_2
        end
      end
    end
  else
    L3_2 = ipairs
    L4_2 = A0_2.units_list
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.unit_id
      if L8_2 == A1_2 then
        return L7_2
      end
    end
  end
  L3_2 = nil
  return L3_2
end

L8_1.get_unit = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.units_list
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A1_2.battle = A0_2
  L2_2 = A1_2.unit_id
  if not L2_2 then
    L2_2 = A0_2.unit_id_counter
    A1_2.unit_id = L2_2
    L2_2 = A0_2.unit_id_counter
    L2_2 = L2_2 + 1
    A0_2.unit_id_counter = L2_2
  end
  L2_2 = A1_2.prev_position
  L3_2 = A1_2.position
  L3_2 = L3_2[1]
  L2_2[1] = L3_2
  L2_2 = A1_2.prev_position
  L3_2 = A1_2.position
  L3_2 = L3_2[2]
  L2_2[2] = L3_2
  L3_2 = A1_2
  L2_2 = A1_2.is_alive
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A1_2.def
    L2_2 = L2_2.unit_type
    L3_2 = L5_1.unit_type
    L3_2 = L3_2.pet
    if L2_2 ~= L3_2 then
      L2_2 = table
      L2_2 = L2_2.insert
      L3_2 = A0_2.alive_camps
      L4_2 = A1_2.self_camp
      L3_2 = L3_2[L4_2]
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = A0_2.alive_camps
    L4_2 = L5_1.camp
    L4_2 = L4_2.both
    L3_2 = L3_2[L4_2]
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.statistics
  L3_2 = A1_2.unit_id
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.dump_for_stat
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.statistics
    L4_2 = A1_2.unit_id
    L3_2[L4_2] = L2_2
  end
end

L8_1.add_unit = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A1_2.config
  L5_2.is_summoned = true
  A1_2.position = A2_2
  L6_2 = A0_2
  L5_2 = A0_2.add_unit
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.register_unit
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L6_2 = A1_2
  L5_2 = A1_2.do_summon
  L7_2 = A4_2
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.config
  L5_2.summoner = A3_2
  L5_2 = A0_2.alive_camps
  L6_2 = L5_1.camp
  L6_2 = L6_2.both
  L5_2 = L5_2[L6_2]
  L6_2 = pairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.handle_summon_unit_event
    L13_2 = A1_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = pairs
  L7_2 = A0_2.projectile_list
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.handle_summon_unit_event
    L13_2 = A1_2
    L11_2(L12_2, L13_2)
  end
end

L8_1.summon_unit = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.alive_camps
  L2_2 = L2_2[A1_2]
  L3_2 = #L2_2
  L3_2 = L3_2 + 1
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = L3_2
    L0_3 = L0_3 - 1
    L3_2 = L0_3
    L0_3 = L3_2
    L0_3 = L2_2[L0_3]
    return L0_3
  end
  
  return L4_2
end

L8_1.foreach_alive_unit = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = "units_list"
  L3_2 = "projectile_list"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L2_2 = 1
  L3_2 = 1
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    while true do
      L0_3 = L2_2
      L0_3 = L1_2[L0_3]
      L0_3 = A0_2[L0_3]
      if L0_3 == nil then
        L1_3 = nil
        return L1_3
      end
      L1_3 = L3_2
      L1_3 = L0_3[L1_3]
      L2_3 = L3_2
      L3_3 = #L0_3
      if L2_3 >= L3_3 then
        L2_3 = L2_2
        L2_3 = L2_3 + 1
        L2_2 = L2_3
        L2_3 = 1
        L3_2 = L2_3
      else
        L2_3 = L3_2
        L2_3 = L2_3 + 1
        L3_2 = L2_3
      end
      if L1_3 then
        return L1_3
      end
    end
  end
  
  return L4_2
end

L8_1.foreach_entity = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A0_2.alive_camps
  L5_2 = A1_2.self_camp
  L4_2 = L4_2[L5_2]
  L5_2 = pairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 == A1_2 then
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = L4_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      break
    end
  end
  L5_2 = A0_2.alive_camps
  L6_2 = L5_1.camp
  L6_2 = L6_2.both
  L4_2 = L5_2[L6_2]
  L5_2 = nil
  L6_2 = pairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L10_2 == A1_2 then
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = L4_2
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
      break
    end
  end
  L6_2 = #L4_2
  L7_2 = L6_2
  L8_2 = 1
  L9_2 = -1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L4_2[L10_2]
    if L11_2 then
      L13_2 = L11_2
      L12_2 = L11_2.handle_unit_die_event
      L14_2 = A1_2
      L15_2 = A2_2
      L16_2 = A3_2
      L12_2(L13_2, L14_2, L15_2, L16_2)
    end
  end
  if A2_2 then
    L8_2 = A2_2
    L7_2 = A2_2.is_hero
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L8_2 = A2_2
      L7_2 = A2_2.is_titan
      L7_2 = L7_2(L8_2)
      if not L7_2 then
        goto lbl_86
      end
    end
    L7_2 = A1_2.config
    L7_2 = L7_2.is_summoned
    if not L7_2 then
      L8_2 = A2_2
      L7_2 = A2_2.set_mp
      L9_2 = A2_2.mp
      L9_2 = L9_2 + 300
      L7_2(L8_2, L9_2)
      L7_2 = A2_2.self_camp
      L8_2 = A0_2.player_camp
      if L7_2 == L8_2 then
        L7_2 = L5_1.color_team
        if L7_2 then
          goto lbl_77
        end
      end
      L7_2 = L5_1.color_enemy
      ::lbl_77::
      L9_2 = A2_2
      L8_2 = A2_2.is_player
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L9_2 = A2_2
        L8_2 = A2_2.add_info_popup
        L10_2 = {}
        L10_2.field = "kill"
        L10_2.key = "battle.popup.kill"
        L8_2(L9_2, L10_2)
      end
    end
  end
  ::lbl_86::
  L8_2 = A0_2
  L7_2 = A0_2.verification_killer
  L9_2 = A2_2
  L10_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  A2_2 = L7_2
  L8_2 = A1_2
  L7_2 = A1_2.is_monster
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = A1_2.loot
    if L7_2 then
      L7_2 = A0_2.delegate
      if L7_2 then
        L7_2 = ipairs
        L8_2 = A1_2.loot
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = A0_2.delegate
          L13_2 = L12_2
          L12_2 = L12_2.drop_monster_loot
          L14_2 = {}
          L15_2 = A1_2.unit_id
          L14_2.id = L15_2
          L14_2.itm = L11_2
          L14_2.idx = L10_2
          L12_2(L13_2, L14_2)
        end
      end
    end
    L8_2 = A0_2
    L7_2 = A0_2.log_event
    L9_2 = {}
    L9_2.e = "mkl"
    L10_2 = A1_2.unit_id
    L9_2.m = L10_2
    L10_2 = A2_2 or L10_2
    if A2_2 then
      L10_2 = A2_2.unit_id
    end
    L9_2.k = L10_2
    L7_2(L8_2, L9_2)
  else
    L8_2 = A0_2
    L7_2 = A0_2.log_event
    L9_2 = {}
    L9_2.e = "hkl"
    L10_2 = A1_2.unit_id
    L9_2.u = L10_2
    L10_2 = A2_2 or L10_2
    if A2_2 then
      L10_2 = A2_2.unit_id
    end
    L9_2.k = L10_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = A0_2.delegate
  if L7_2 then
    L7_2 = A0_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.on_unit_die
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L8_1.on_unit_die = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.alive_camps
  L3_2 = L5_1.camp
  L3_2 = L3_2.both
  L2_2 = L2_2[L3_2]
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.handle_unit_ult_casting_event
    L10_2 = A1_2
    L8_2(L9_2, L10_2)
  end
end

L8_1.on_unit_ult_casting = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if not A1_2 then
    return
  end
  L3_2 = A1_2.config
  L3_2 = L3_2.is_summoned
  if L3_2 then
    L3_2 = A1_2.config
    A1_2 = L3_2.summoner
  end
  L3_2 = A1_2.buff_effects
  L3_2 = L3_2.enchanted
  if L3_2 then
    L3_2 = A1_2.self_camp
    L4_2 = A2_2.self_camp
    if L3_2 == L4_2 then
      L3_2 = pairs
      L4_2 = A1_2.buff_list
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = ipairs
        L9_2 = L7_2.def
        L9_2 = L9_2.control_effects
        L8_2, L9_2, L10_2 = L8_2(L9_2)
        for L11_2, L12_2 in L8_2, L9_2, L10_2 do
          if L12_2 == "enchanted" then
            A1_2 = L7_2.caster
            break
          end
        end
      end
    end
  end
  return A1_2
end

L8_1.verification_killer = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  L3_2 = A1_2.position
  L3_2 = L3_2[1]
  L4_2 = A1_2.position
  L4_2 = L4_2[2]
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A1_2.prev_position = L2_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.projectile_list
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.add_projectile
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L8_1.add_projectile = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.projectile_list
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.add_chain = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.add_chain_effect
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L8_1.add_chain_effect = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.projectile_list
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.add_area_effect
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L3_2 = A1_2
  L2_2 = A1_2.on_battle_add
  L2_2(L3_2)
end

L8_1.add_area = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if not A1_2 then
    return
  end
  L2_2 = A0_2.projectile_list
  L2_2 = #L2_2
  if L2_2 == 0 then
    return
  end
  L2_2 = 1
  L3_2 = A0_2.projectile_list
  L3_2 = #L3_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.projectile_list
    L6_2 = L6_2[L5_2]
    L6_2 = L6_2.skill
    if L6_2 then
      L6_2 = A0_2.projectile_list
      L6_2 = L6_2[L5_2]
      L6_2 = L6_2.skill
      if L6_2 == A1_2 then
        L6_2 = A0_2.projectile_list
        L6_2 = L6_2[L5_2]
        L7_2 = L6_2
        L6_2 = L6_2.on_skill_interrupted
        L6_2(L7_2)
      end
    end
  end
end

L8_1.on_skill_interrupt = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.freeze_level
  if L2_2 == 0 then
    L2_2 = A0_2.delegate
    if L2_2 then
      L2_2 = A0_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.freeze_begin
      L2_2(L3_2)
    end
    L3_2 = A0_2
    L2_2 = A0_2.foreach_entity
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2 in L2_2, L3_2, L4_2 do
      L7_2 = L5_2
      L6_2 = L5_2.freeze
      L6_2(L7_2)
    end
  end
  L2_2 = A0_2.freeze_level
  L2_2 = L2_2 + 1
  A0_2.freeze_level = L2_2
  A0_2.freeze_camp = A1_2
end

L8_1.freeze = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if A1_2 then
    L2_2 = A0_2.freeze_level
    if L2_2 == 0 then
      A0_2.freeze_camp = nil
      return
    else
      A0_2.freeze_level = 1
    end
  end
  L2_2 = A0_2.freeze_level
  L2_2 = L2_2 - 1
  A0_2.freeze_level = L2_2
  L2_2 = A0_2.freeze_level
  if L2_2 < 0 then
    L2_2 = assert
    L3_2 = false
    L2_2(L3_2)
  end
  L2_2 = A0_2.freeze_level
  if L2_2 == 0 then
    A0_2.freeze_camp = nil
    L3_2 = A0_2
    L2_2 = A0_2.foreach_entity
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2 in L2_2, L3_2, L4_2 do
      L7_2 = L5_2
      L6_2 = L5_2.unfreeze
      L6_2(L7_2)
    end
    L2_2 = A0_2.delegate
    if L2_2 then
      L2_2 = A0_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.freeze_end
      L2_2(L3_2)
    end
  end
end

L8_1.unfreeze = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.delegate
  if not L2_2 then
    return
  end
  L2_2 = A1_2.scale
  if not L2_2 then
    L2_2 = {}
    L3_2 = 1
    L4_2 = 1
    L2_2[1] = L3_2
    L2_2[2] = L4_2
  end
  L3_2 = A1_2.height
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = A0_2.delegate
  L5_2 = L4_2
  L4_2 = L4_2.add_effect
  L6_2 = {}
  L7_2 = A1_2.def
  L6_2.def = L7_2
  L7_2 = A1_2.origin
  L6_2.origin = L7_2
  L6_2.height = L3_2
  L6_2.scale = L2_2
  L7_2 = A1_2.zOrder
  L6_2.z = L7_2
  L4_2(L5_2, L6_2)
end

L8_1.play_effect_on_scene = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L8_1.is_arena_mode = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L8_1.is_realtime_pvp = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  if A1_2 then
    L5_2 = nil
    L6_2 = A1_2.config
    L6_2 = L6_2.is_summoned
    if L6_2 then
      L6_2 = A1_2.config
      L5_2 = L6_2.summoner
    end
    L6_2 = A0_2.statistics
    L7_2 = A1_2.unit_id
    L6_2 = L6_2[L7_2]
    if L5_2 then
      L7_2 = A0_2.statistics
      L8_2 = L5_2.unit_id
      L6_2 = L7_2[L8_2]
    end
    if L6_2 then
      if L5_2 then
        L7_2 = L6_2.damage_done_summoned
        L7_2 = L7_2 + A3_2
        L6_2.damage_done_summoned = L7_2
      elseif A4_2 then
        L7_2 = L6_2.bonus_damage_done
        L7_2 = L7_2 + A3_2
        L6_2.bonus_damage_done = L7_2
      else
        L7_2 = L6_2.damage_done
        L7_2 = L7_2 + A3_2
        L6_2.damage_done = L7_2
      end
    end
  end
  if A2_2 then
    L5_2 = A0_2.statistics
    L6_2 = A2_2.unit_id
    L5_2 = L5_2[L6_2]
    if L5_2 then
      L6_2 = L5_2.damage_taken
      L6_2 = L6_2 + A3_2
      L5_2.damage_taken = L6_2
    end
  end
end

L8_1.add_damage_statistics = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  if A1_2 then
    L4_2 = A0_2.statistics
    L5_2 = A1_2.unit_id
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L5_2 = L4_2.heal_done
      L5_2 = L5_2 + A3_2
      L4_2.heal_done = L5_2
    end
  end
end

L8_1.add_heal_statistics = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  if A1_2 then
    L3_2 = A0_2.statistics
    L4_2 = A1_2.unit_id
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L4_2 = L3_2.shield_taken
      L4_2 = L4_2 + A2_2
      L3_2.shield_taken = L4_2
    end
  end
end

L8_1.add_shield_statistics = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.foreach_alive_unit
  L4_2 = L5_1.camp
  L4_2 = L4_2.both
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L7_2 = L5_2
    L6_2 = L5_2.preload_resources
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
  end
end

L8_1.preload_resources = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.deactivate
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.is_playing
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.on_ignore
    L2_2(L3_2)
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "ignore start relic "
    L4_2 = A1_2.def
    L4_2 = L4_2.id
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = A0_2.active_relic
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.freeze
    L4_2 = A1_2.unit
    L4_2 = L4_2.self_camp
    L2_2(L3_2, L4_2)
    A0_2.active_relic = A1_2
    L2_2 = A0_2.active_relic
    L3_2 = L2_2
    L2_2 = L2_2.start
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.on_relic_started
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.active_relic
    L2_2 = L2_2.next
    A1_2.next = L2_2
    L2_2 = A0_2.active_relic
    L2_2.next = A1_2
  end
end

L8_1.start_relic = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.active_relic
  if L1_2 then
    L1_2 = A0_2.tick_interval
    L2_2 = A0_2.active_relic
    L3_2 = L2_2
    L2_2 = L2_2.process
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      L2_2 = A0_2.active_relic
      L2_2 = L2_2.next
      while L2_2 do
        L4_2 = L2_2
        L3_2 = L2_2.can_start_from_order
        L3_2 = L3_2(L4_2)
        if L3_2 then
          break
        end
        L3_2 = L2_2.next
        L2_2 = L3_2
      end
      if L2_2 then
        A0_2.active_relic = L2_2
        L3_2 = A0_2.active_relic
        L4_2 = L3_2
        L3_2 = L3_2.start
        L3_2(L4_2)
        L3_2 = A0_2.active_relic
        L3_2 = L3_2.is_resonance
        if not L3_2 then
          L4_2 = A0_2
          L3_2 = A0_2.on_relic_started
          L5_2 = A0_2.active_relic
          L3_2(L4_2, L5_2)
        end
      else
        A0_2.active_relic = nil
        L4_2 = A0_2
        L3_2 = A0_2.unfreeze
        L3_2(L4_2)
      end
    end
  end
end

L8_1.process_relic = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.is_playing
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A0_2.active_relic
  while L2_2 do
    if L2_2 == A1_2 then
      return
    end
    L3_2 = L2_2.next
    if not L3_2 then
      break
    end
    L2_2 = L2_2.next
  end
  A1_2.next = nil
  L3_2 = A0_2.active_relic
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.freeze
    L5_2 = A1_2.unit
    L5_2 = L5_2.self_camp
    L3_2(L4_2, L5_2)
    A0_2.active_relic = A1_2
    L3_2 = A0_2.active_relic
    L4_2 = L3_2
    L3_2 = L3_2.start
    L3_2(L4_2)
  else
    L2_2.next = A1_2
  end
end

L8_1.start_resonance = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.foreach_alive_unit
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L7_2 = L5_2
    L6_2 = L5_2.on_relic_started
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
  end
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.on_relics_changed
    L2_2(L3_2)
  end
end

L8_1.on_relic_started = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L5_1.camp
  L3_2 = L3_2.both
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = ipairs
    L6_2 = L4_2.relics
    if not L6_2 then
      L6_2 = {}
    end
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = L9_2
      L10_2 = L9_2.check_deactivate
      L10_2(L11_2)
    end
  end
end

L8_1.deactivate_relics = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L5_1.battle_state
  L2_2 = L2_2.finish
  L1_2 = L1_2 == L2_2
  return L1_2
end

L8_1.is_finished = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L1_1
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

L8_1.create_monster_unit = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = A0_2.stage_rect
  L2_2 = L2_2.maxX
  L3_2 = A0_2.stage_rect
  L3_2 = L3_2.minX
  L2_2 = L2_2 + L3_2
  L2_2 = L2_2 * 0.5
  L2_2 = L2_2 - 150
  L3_2 = -145
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L8_1.get_pet_initial_positions = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  
  function L2_2(A0_3)
    local L1_3, L2_3
    L1_3 = A1_2
    L1_3 = not L1_3
    return L1_3
  end
  
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.foreach_alive_unit
  L6_2 = L5_1.camp
  L6_2 = L6_2.both
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.unit_type
    L9_2 = L5_1.unit_type
    L9_2 = L9_2.pet
    if L8_2 == L9_2 then
      L8_2 = L2_2
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = #L3_2
        L8_2 = L8_2 + 1
        L3_2[L8_2] = L7_2
      end
    end
  end
  return L3_2
end

L8_1.get_pets_list = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  
  function L2_2(A0_3)
    local L1_3, L2_3
    L1_3 = A1_2
    L1_3 = not L1_3
    return L1_3
  end
  
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.foreach_alive_unit
  L6_2 = L5_1.camp
  L6_2 = L6_2.both
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.unit_type
    L9_2 = L5_1.unit_type
    L9_2 = L9_2.pet
    if L8_2 ~= L9_2 then
      L8_2 = L2_2
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = #L3_2
        L8_2 = L8_2 + 1
        L3_2[L8_2] = L7_2
      end
    end
  end
  return L3_2
end

L8_1.get_heroes_list = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if A1_2 then
    L3_2 = {}
    L4_2 = A1_2.team
    if not L4_2 then
      L4_2 = {}
    end
    L3_2.team = L4_2
    A0_2.heroes_battle_options = L3_2
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "[Battle:load_battle_options] heroes"
    L5_2 = L0_1.tostringf
    L6_2 = A0_2.heroes_battle_options
    L5_2, L6_2 = L5_2(L6_2)
    L3_2(L4_2, L5_2, L6_2)
  end
  if A2_2 then
    L3_2 = {}
    L4_2 = A2_2.team
    if not L4_2 then
      L4_2 = {}
    end
    L3_2.team = L4_2
    A0_2.enemies_battle_options = L3_2
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "[Battle:load_battle_options] enemies"
    L5_2 = L0_1.tostringf
    L6_2 = A0_2.enemies_battle_options
    L5_2, L6_2 = L5_2(L6_2)
    L3_2(L4_2, L5_2, L6_2)
  end
end

L8_1.load_battle_options = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.model
  L2_2 = L2_2.battle_options
  L3_2 = L2_2
  L2_2 = L2_2.dump
  return L2_2(L3_2)
end

L8_1.load_user_battle_options = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = require
  L3_2 = "model.battle_options_class"
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.normalize_data
  L5_2 = A1_2
  return L3_2(L4_2, L5_2)
end

L8_1.load_opponent_battle_options = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = A0_2.units_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L5_2.define_out_of_view = true
  end
end

L8_1.set_out_of_view = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = ipairs
  L2_2 = A0_2.units_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L5_2.define_out_of_view = nil
  end
end

L8_1.reset_out_of_view = L14_1
return L8_1

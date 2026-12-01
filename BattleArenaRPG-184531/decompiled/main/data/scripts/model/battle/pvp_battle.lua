local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.battle"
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

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.mp_bonus = 1
  A0_2.start_ticks = 0
  A0_2.cd_speedup = 1
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.restore_log = A1_2
  L2_2 = A1_2.enemies
  A0_2.enemies = L2_2
  L2_2 = A1_2.heroes_battle_options
  if not L2_2 then
    L2_2 = {}
  end
  A0_2.heroes_battle_options = L2_2
  L2_2 = A1_2.enemies_battle_options
  if not L2_2 then
    L2_2 = {}
  end
  A0_2.enemies_battle_options = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.init_left_camp
  L4_2 = A1_2.heroes
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.init_right_camp
  L4_2 = A1_2.enemies
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.restore_events
  L4_2 = A1_2.events
  L2_2(L3_2, L4_2)
  return A0_2
end

L4_1.init_from_log = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = error
  L3_2 = "abstract"
  L2_2(L3_2)
end

L4_1.create_right_unit = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  A0_2.right_info_list = A1_2
  L2_2 = A0_2.sort_hero_list
  L3_2 = A0_2.right_info_list
  L2_2(L3_2)
  L2_2 = A0_2.alive_camps
  L3_2 = L3_1.camp
  L3_2 = L3_2.right
  L4_2 = {}
  L2_2[L3_2] = L4_2
  L2_2 = 0
  L3_2 = 0
  L4_2 = A0_2.player_camp
  L5_2 = L3_1.camp
  L5_2 = L5_2.left
  L4_2 = L4_2 == L5_2
  L5_2 = ipairs
  L6_2 = A0_2.right_info_list
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.get_unit_proto
    L12_2 = L9_2
    if L4_2 then
      L13_2 = "enemies"
      if L13_2 then
        goto lbl_31
      end
    end
    L13_2 = "heroes"
    ::lbl_31::
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = L2_1.units
    L11_2 = L11_2.by_id
    L12_2 = L10_2.id
    L11_2 = L11_2[L12_2]
    L12_2 = nil
    L13_2 = L11_2.unit_type
    L14_2 = L3_1.unit_type
    L14_2 = L14_2.pet
    if L13_2 == L14_2 then
      L14_2 = A0_2
      L13_2 = A0_2.create_pet
      L15_2 = L10_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2 = L13_2
    else
      L13_2 = L11_2.unit_type
      L14_2 = L3_1.unit_type
      L14_2 = L14_2.titan
      if L13_2 == L14_2 then
        L14_2 = A0_2
        L13_2 = A0_2.create_right_titan
        L15_2 = L10_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2 = L13_2
      else
        L14_2 = A0_2
        L13_2 = A0_2.create_right_unit
        L15_2 = L10_2
        L13_2 = L13_2(L14_2, L15_2)
        L12_2 = L13_2
      end
    end
    L14_2 = L12_2
    L13_2 = L12_2.set_camp
    L15_2 = L3_1.camp
    L15_2 = L15_2.right
    L13_2(L14_2, L15_2)
    L13_2 = L12_2.def
    L13_2 = L13_2.unit_type
    L14_2 = L3_1.unit_type
    L14_2 = L14_2.pet
    if L13_2 == L14_2 then
      L14_2 = A0_2
      L13_2 = A0_2.get_pet_initial_positions
      L13_2 = L13_2(L14_2)
      L14_2 = {}
      L15_2 = A0_2.stage_rect
      L15_2 = L15_2.maxX
      L16_2 = L13_2[1]
      L15_2 = L15_2 - L16_2
      L16_2 = L13_2[2]
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L12_2.position = L14_2
    else
      L3_2 = L3_2 + 1
      L13_2 = {}
      L14_2 = A0_2.stage_rect
      L14_2 = L14_2.maxX
      L15_2 = A0_2.initial_positions
      L15_2 = L15_2[L3_2]
      L15_2 = L15_2[1]
      L14_2 = L14_2 - L15_2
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
  A0_2.right_camp_power = L5_2
end

L4_1.init_right_camp = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = assert
  L2_2 = false
  L3_2 = "abstract"
  L1_2(L2_2, L3_2)
end

L4_1.from_log = L5_1

function L5_1(A0_2, A1_2)
end

L4_1.generate_monsters_loot = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.random_seed
  L1_2.seed = L2_2
  L2_2 = A0_2.start_id
  L1_2.start_id = L2_2
  L2_2 = A0_2.result_code
  L1_2.result = L2_2
  L2_2 = A0_2.initial_time
  L1_2.time = L2_2
  L2_2 = A0_2.tick_interval
  L1_2.tick_interval = L2_2
  return L1_2
end

L4_1.get_log = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = L3_1.battle_result_code
  L1_2 = L1_2.cancel
  A0_2.result_code = L1_2
  L1_2 = L3_1.battle_state
  L1_2 = L1_2.finish
  A0_2.state = L1_2
end

L4_1.cancel = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.state
  L2_2 = L3_1.battle_state
  L2_2 = L2_2.finish
  if L1_2 ~= L2_2 then
    return
  end
  L1_2 = nil
  L2_2 = A0_2.result_code
  L3_2 = L3_1.battle_result_code
  L3_2 = L3_2.win
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_player_info_list
    L2_2 = L2_2(L3_2)
    L1_2 = L2_2
  else
    L2_2 = A0_2.result_code
    L3_2 = L3_1.battle_result_code
    L3_2 = L3_2.lose
    if L2_2 == L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.get_enemy_info_list
      L2_2 = L2_2(L3_2)
      L1_2 = L2_2
    else
      L2_2 = 0
      return L2_2
    end
  end
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_unit
    L10_2 = L7_2.unit_id
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L10_2 = L8_2
      L9_2 = L8_2.is_alive
      L9_2 = L9_2(L10_2)
      if L9_2 then
        goto lbl_43
      end
    end
    L2_2 = L2_2 + 1
    ::lbl_43::
  end
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = 1
  L5_2 = 3 - L2_2
  return L3_2(L4_2, L5_2)
end

L4_1.get_stars = L5_1
return L4_1

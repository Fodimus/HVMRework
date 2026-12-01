local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.fight_stat.new_fight_stat_modal"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)
L4_1.name = "bastion_fight_stat"

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/fight_stat/bastion_window.layout"
  L2_2 = A1_2.logs
  A0_2.logs = L2_2
  A0_2.idx = 1
  L2_2 = L0_1.copy
  L3_2 = A1_2.player_data
  L2_2 = L2_2(L3_2)
  A0_2.player_data = L2_2
  L2_2 = L0_1.copy
  L3_2 = A1_2.opponent_data
  L2_2 = L2_2(L3_2)
  A0_2.opponent_data = L2_2
  L2_2 = A1_2.my_log
  A0_2.my_log = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.prepear_players
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.prepear_data
  L2_2(L3_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.player_data
  A0_2.hero = L1_2
  L1_2 = A0_2.hero
  L1_2.is_opponent = false
  L1_2 = A0_2.opponent_data
  A0_2.opponent = L1_2
  L1_2 = A0_2.opponent
  L1_2.is_opponent = true
end

L4_1.prepear_players = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.logs
  L2_2 = A0_2.idx
  L1_2 = L1_2[L2_2]
  A0_2.log = L1_2
  L2_2 = {}
  A0_2.hero_units = L2_2
  L2_2 = {}
  A0_2.opponent_units = L2_2
  L2_2 = assert
  L3_2 = L1_2.type
  L2_2 = L2_2(L3_2)
  A0_2.type = L2_2
  L2_2 = {}
  A0_2.units = L2_2
  L2_2 = A0_2.my_log
  if L2_2 then
    L2_2 = A0_2.hero
    L3_2 = A0_2.log
    L3_2 = L3_2.result
    L4_2 = L1_1.battle_result_code
    L4_2 = L4_2.win
    L3_2 = L3_2 == L4_2
    L2_2.win = L3_2
    L2_2 = A0_2.opponent
    L3_2 = A0_2.log
    L3_2 = L3_2.result
    L4_2 = L1_1.battle_result_code
    L4_2 = L4_2.lose
    L3_2 = L3_2 == L4_2
    L2_2.win = L3_2
  else
    L2_2 = A0_2.hero
    L3_2 = A0_2.log
    L3_2 = L3_2.result
    L4_2 = L1_1.battle_result_code
    L4_2 = L4_2.lose
    L3_2 = L3_2 == L4_2
    L2_2.win = L3_2
    L2_2 = A0_2.opponent
    L3_2 = A0_2.log
    L3_2 = L3_2.result
    L4_2 = L1_1.battle_result_code
    L4_2 = L4_2.win
    L3_2 = L3_2 == L4_2
    L2_2.win = L3_2
  end
  L2_2 = 0
  L3_2 = 0
  L4_2 = 0
  L5_2 = pairs
  L6_2 = L1_2.heroes
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L2_1.units
    L10_2 = L10_2.by_id
    L11_2 = L9_2.id
    L10_2 = L10_2[L11_2]
    L11_2 = {}
    L12_2 = L9_2.id
    L11_2.id = L12_2
    L12_2 = L9_2.stars
    if not L12_2 then
      L12_2 = 1
    end
    L11_2.stars = L12_2
    L12_2 = L9_2.rank
    if not L12_2 then
      L12_2 = 1
    end
    L11_2.rank = L12_2
    L12_2 = L9_2.level
    if not L12_2 then
      L12_2 = 1
    end
    L11_2.level = L12_2
    L12_2 = L9_2.damage_done
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.damage_done = L12_2
    L12_2 = L9_2.bonus_damage_done
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.bonus_damage_done = L12_2
    L12_2 = L9_2.damage_done_summoned
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.damage_done_summoned = L12_2
    L12_2 = L9_2.damage_taken
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.damage_taken = L12_2
    L12_2 = L9_2.heal_done
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.heal_done = L12_2
    L12_2 = L9_2.shield_taken
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.shield_taken = L12_2
    L12_2 = L9_2.wave_id
    if not L12_2 then
      L12_2 = 1
    end
    L11_2.wave_id = L12_2
    L12_2 = L9_2.is_dead
    L11_2.is_dead = L12_2
    L12_2 = L9_2.unit_id
    L11_2.unit_id = L12_2
    L12_2 = L9_2.active_skin
    L11_2.active_skin = L12_2
    L12_2 = L10_2.unit_type
    L11_2.unit_type = L12_2
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A0_2.hero_units
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L12_2 = math
    L12_2 = L12_2.max
    L13_2 = L2_2
    L14_2 = L11_2.damage_done
    L15_2 = L11_2.bonus_damage_done
    L14_2 = L14_2 + L15_2
    L15_2 = L11_2.damage_done_summoned
    L14_2 = L14_2 + L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L2_2 = L12_2
    L12_2 = math
    L12_2 = L12_2.max
    L13_2 = L3_2
    L14_2 = L11_2.damage_taken
    L12_2 = L12_2(L13_2, L14_2)
    L3_2 = L12_2
    L12_2 = math
    L12_2 = L12_2.max
    L13_2 = L4_2
    L14_2 = L11_2.heal_done
    L12_2 = L12_2(L13_2, L14_2)
    L4_2 = L12_2
    L13_2 = A0_2
    L12_2 = A0_2.save_unit
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = A0_2.hero_units
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.unit_type
    L3_3 = L1_1.unit_type
    L3_3 = L3_3.pet
    if L2_3 ~= L3_3 then
      L2_3 = A1_3.unit_type
      L3_3 = L1_1.unit_type
      L3_3 = L3_3.pet
      if L2_3 ~= L3_3 then
        L2_3 = A0_3.unit_id
        L3_3 = A1_3.unit_id
        L2_3 = L2_3 < L3_3
        return L2_3
    end
    else
      L2_3 = A0_3.unit_type
      L3_3 = L1_1.unit_type
      L3_3 = L3_3.pet
      L2_3 = L2_3 == L3_3
      return L2_3
    end
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = pairs
  L6_2 = L1_2.enemies
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L2_1.units
    L10_2 = L10_2.by_id
    L11_2 = L9_2.id
    L10_2 = L10_2[L11_2]
    L11_2 = {}
    L12_2 = L9_2.id
    L11_2.id = L12_2
    L12_2 = L9_2.stars
    if not L12_2 then
      L12_2 = 1
    end
    L11_2.stars = L12_2
    L12_2 = L9_2.rank
    if not L12_2 then
      L12_2 = 1
    end
    L11_2.rank = L12_2
    L12_2 = L9_2.level
    if not L12_2 then
      L12_2 = 1
    end
    L11_2.level = L12_2
    L12_2 = L9_2.damage_done
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.damage_done = L12_2
    L12_2 = L9_2.bonus_damage_done
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.bonus_damage_done = L12_2
    L12_2 = L9_2.damage_done_summoned
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.damage_done_summoned = L12_2
    L12_2 = L9_2.damage_taken
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.damage_taken = L12_2
    L12_2 = L9_2.heal_done
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.heal_done = L12_2
    L12_2 = L9_2.shield_taken
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.shield_taken = L12_2
    L12_2 = L9_2.wave_id
    if not L12_2 then
      L12_2 = 1
    end
    L11_2.wave_id = L12_2
    L12_2 = L9_2.is_dead
    L11_2.is_dead = L12_2
    L12_2 = L9_2.unit_id
    L11_2.unit_id = L12_2
    L12_2 = L9_2.active_skin
    L11_2.active_skin = L12_2
    L12_2 = L10_2.unit_type
    L11_2.unit_type = L12_2
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A0_2.opponent_units
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L12_2 = math
    L12_2 = L12_2.max
    L13_2 = L2_2
    L14_2 = L11_2.damage_done
    L15_2 = L11_2.bonus_damage_done
    L14_2 = L14_2 + L15_2
    L15_2 = L11_2.damage_done_summoned
    L14_2 = L14_2 + L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L2_2 = L12_2
    L12_2 = math
    L12_2 = L12_2.max
    L13_2 = L3_2
    L14_2 = L11_2.damage_taken
    L12_2 = L12_2(L13_2, L14_2)
    L3_2 = L12_2
    L12_2 = math
    L12_2 = L12_2.max
    L13_2 = L4_2
    L14_2 = L11_2.heal_done
    L12_2 = L12_2(L13_2, L14_2)
    L4_2 = L12_2
    L13_2 = A0_2
    L12_2 = A0_2.save_unit
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = A0_2.opponent_units
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.unit_type
    L3_3 = L1_1.unit_type
    L3_3 = L3_3.pet
    if L2_3 ~= L3_3 then
      L2_3 = A1_3.unit_type
      L3_3 = L1_1.unit_type
      L3_3 = L3_3.pet
      if L2_3 ~= L3_3 then
        L2_3 = A0_3.unit_id
        L3_3 = A1_3.unit_id
        L2_3 = L2_3 < L3_3
        return L2_3
    end
    else
      L2_3 = A0_3.unit_type
      L3_3 = L1_1.unit_type
      L3_3 = L3_3.pet
      L2_3 = L2_3 == L3_3
      return L2_3
    end
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = pairs
  L6_2 = A0_2.hero_units
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L9_2.damage_done_max = L2_2
    L9_2.damage_taken_max = L3_2
    L9_2.heal_done_max = L4_2
  end
  L5_2 = pairs
  L6_2 = A0_2.opponent_units
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L9_2.damage_done_max = L2_2
    L9_2.damage_taken_max = L3_2
    L9_2.heal_done_max = L4_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.setup_kill_events
  L5_2(L6_2)
end

L4_1.prepear_data = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.info_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  L1_2 = A0_2.idx
  L1_2 = L1_2 - 1
  A0_2.idx = L1_2
  L1_2 = A0_2.idx
  if L1_2 <= 0 then
    L1_2 = L1_1.bastion_battles_count
    A0_2.idx = L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.prepear_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_head_and_bnt
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_units_block
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_killing_panel
  L1_2(L2_2)
end

L4_1.on_window_prev_pressed = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.info_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  L1_2 = A0_2.idx
  L1_2 = L1_2 + 1
  A0_2.idx = L1_2
  L1_2 = A0_2.idx
  L2_2 = L1_1.bastion_battles_count
  if L1_2 > L2_2 then
    A0_2.idx = 1
  end
  L2_2 = A0_2
  L1_2 = A0_2.prepear_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_head_and_bnt
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_units_block
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_killing_panel
  L1_2(L2_2)
end

L4_1.on_window_next_pressed = L5_1
return L4_1

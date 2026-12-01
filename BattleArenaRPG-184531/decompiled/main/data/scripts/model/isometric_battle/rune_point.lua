local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_battle.engine"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.isometric_battle.map_tile"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.id
  A0_2.id = L3_2
  L3_2 = A1_2.def
  A0_2.def = L3_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A2_2
  L6_2 = A0_2.def
  L6_2 = L6_2.position
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.island_id
  A0_2.island_id = L3_2
  L3_2 = L1_1.vec_sum
  L4_2 = L1_1.grid_to_iso
  L5_2 = A0_2.def
  L5_2 = L5_2.size
  L5_2 = L5_2[1]
  L5_2 = L5_2 * 0.5
  L6_2 = A0_2.def
  L6_2 = L6_2.size
  L6_2 = L6_2[2]
  L6_2 = L6_2 * 0.5
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.position
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.center_position = L3_2
  A0_2.available = false
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.available
  if not L2_2 then
    return
  end
  A0_2.available = false
  L2_2 = A0_2._attach_quest
  L3_2 = L2_2
  L2_2 = L2_2.on_rune_interact
  L4_2 = A0_2
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1.interact = L5_1

function L5_1(A0_2)
  local L1_2
  A0_2.available = true
end

L4_1.set_available = L5_1

function L5_1(A0_2)
  local L1_2
  A0_2.available = false
end

L4_1.lock = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2 == "active"
  return L1_2
end

L4_1.is_alive = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.available
  if L2_2 then
    L2_2 = A0_2.battle
    L2_2 = L2_2.main_hero
    if L2_2 then
      L2_2 = L1_1.calc_distance_sq
      L3_2 = A0_2.center_position
      L4_2 = A0_2.battle
      L4_2 = L4_2.main_hero
      L4_2 = L4_2.position
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 <= 1500 then
        L4_2 = A0_2
        L3_2 = A0_2.interact
        L3_2(L4_2)
      end
    end
  end
end

L4_1.update = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if not A1_2 then
    A1_2 = "active"
  end
  A0_2.state = A1_2
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.update_state
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L4_1.set_state = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2._attach_quest
  L3_2 = L2_2
  L2_2 = L2_2.get_oponent_config
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2.def
  L3_2 = L3_2.grid
  L2_2.position = L3_2
  L3_2 = A0_2.island_id
  L2_2.island_id = L3_2
  L3_2 = A0_2.id
  L2_2.quest_progress = L3_2
  L2_2.fix_level = true
  L3_2 = A0_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.add_battle_opp_unit
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.delegate
  if L4_2 then
    L4_2 = L3_2.delegate
    L4_2 = L4_2.bars
    if L4_2 then
      L4_2 = L3_2.delegate
      L4_2 = L4_2.bars
      L5_2 = L4_2
      L4_2 = L4_2.hide
      L4_2(L5_2)
    end
  end
  A0_2._opponent = L3_2
  L4_2 = A0_2.battle
  L4_2 = L4_2.delegate
  if L4_2 then
    L4_2 = A0_2.battle
    L4_2 = L4_2.delegate
    L4_2 = L4_2.objects_map_cnt
    if L4_2 then
      L4_2 = A0_2.battle
      L4_2 = L4_2.delegate
      L4_2 = L4_2.objects_map_cnt
      L5_2 = L4_2
      L4_2 = L4_2.init_buildings_list
      L4_2(L5_2)
    end
  end
  if not A1_2 then
    L4_2 = A0_2.battle
    L4_2 = L4_2.main_hero
    L5_2 = {}
    L6_2 = L3_1.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.disappear_frog_snd
    L5_2.def = L6_2
    L6_2 = L4_2.position
    L5_2.origin = L6_2
    L6_2 = {}
    L7_2 = 1
    L8_2 = 1
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.scale = L6_2
    L6_2 = A0_2.battle
    L7_2 = L6_2
    L6_2 = L6_2.play_effect_on_scene
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L6_2 = A0_2.battle
    L7_2 = L6_2
    L6_2 = L6_2.push_away_hero
    L8_2 = A0_2._opponent
    L6_2(L7_2, L8_2)
  end
end

L4_1.battle_mod_on = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.delegate
  if L2_2 then
    if A1_2 then
      L2_2 = A0_2.delegate
      L2_2 = L2_2.cm
      L2_2.Alpha = 0
    else
      L2_2 = A0_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.make_visible
      L4_2 = {}
      L4_2.alpha = 0
      L4_2.time = 0.5
      L2_2(L3_2, L4_2)
    end
  end
end

L4_1.hide = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.make_visible
    L3_2 = {}
    L3_2.alpha = 1
    L3_2.time = 0.5
    L1_2(L2_2, L3_2)
  end
end

L4_1.show = L5_1
return L4_1

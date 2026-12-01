local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_tutorial.battle.unit"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.isometric_battle.engine"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.isometric_tutorial.normal_battle"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.position
  if L2_2 then
    A1_2 = A1_2.position
  end
  L2_2 = L2_1.calc_distance_sq
  L3_2 = A1_2
  L4_2 = A0_2.position
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.attack_range
  L4_2 = A0_2.attack_range
  L3_2 = L3_2 * L4_2
  if L2_2 <= L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.do_idle
    L3_2(L4_2)
    L3_2 = false
    return L3_2
  else
    L4_2 = A0_2
    L3_2 = A0_2.do_walk
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L5_1.walk_to = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A2_2.script = nil
  L3_2 = L4_1.get_script_path
  L3_2 = L3_2()
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = A1_2.id
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L3_2[L4_2]
  if L4_2 then
    L5_2 = pairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      A2_2[L8_2] = L9_2
    end
  end
  L5_2 = L0_1.merge
  L6_2 = A2_2 or L6_2
  if not A2_2 then
    L6_2 = {}
  end
  L7_2 = {}
  L7_2.estimate_rank = true
  L7_2.estimate_skill = true
  L5_2 = L5_2(L6_2, L7_2)
  A2_2 = L5_2
  L5_2 = L5_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  A0_2.waiting_around = true
  A0_2.timer = 1
  A0_2.ai_state = "patrolling"
  A0_2.will_cast_manual_skill = true
  L5_2 = A1_2.sp
  A0_2.sp = L5_2
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.calc_distance_sq
  L3_2 = A0_2.position
  L5_2 = A0_2
  L4_2 = A0_2.get_anchor_position
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_anchor_radius
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2 ^ 2
  if L2_2 > L4_2 then
    A0_2.ai_state = "returning"
  end
  L4_2 = A0_2.ai_state
  if L4_2 == "patrolling" then
  else
    L4_2 = A0_2.ai_state
    if L4_2 == "returning" then
      L5_2 = A0_2
      L4_2 = A0_2.update_returning
      L4_2(L5_2)
    end
  end
end

L5_1.process_ai = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.anchor
  if L1_2 then
    L1_2 = A0_2.anchor
    L1_2 = L1_2.patrol_radius
    return L1_2
  else
    L1_2 = L3_1.depths_chaos_battle_settings
    L1_2 = L1_2.patrol_radius
    return L1_2
  end
end

L5_1.get_anchor_patrol_radius = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_anchor_position
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.calc_distance_sq
  L3_2 = A0_2.position
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.radius
  L3_2 = L3_2 ^ 2
  if L2_2 < L3_2 then
    A0_2.ai_state = "patrolling"
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.do_walk
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
end

L5_1.update_returning = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = L3_1.depths_chaos_battle_settings
  L1_2 = L1_2.monsters_walk_speed
  return L1_2
end

L5_1.get_walk_speed = L6_1

function L6_1(A0_2)
  local L1_2
end

L5_1.check_is_blocked = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = 0
  L2_2 = 0
  return L1_2, L2_2
end

L5_1.collide_with_units = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.anchor
  if L1_2 then
    L1_2 = A0_2.anchor
    L1_2 = L1_2.radius
    return L1_2
  else
    L1_2 = L3_1.isometric_tutorial_battle_settings
    L1_2 = L1_2.anchor_radius
    return L1_2
  end
end

L5_1.get_anchor_radius = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.anchor
  if L1_2 then
    L1_2 = A0_2.anchor
    L1_2 = L1_2.position
    return L1_2
  else
    L1_2 = A0_2.position
    return L1_2
  end
end

L5_1.get_anchor_position = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.do_die
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.on_monster_die
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
end

L5_1.do_die = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.process_move
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.battle
  L1_2 = L1_2.monsters_watching
  if L1_2 then
    L1_2 = A0_2.battle
    L1_2 = L1_2.main_hero
    if L1_2 then
      L1_2 = A0_2.battle
      L1_2 = L1_2.main_hero
      L1_2 = L1_2.direction
      if L1_2 then
        L1_2 = L2_1.calc_distance_sq
        L2_2 = A0_2.position
        L3_2 = A0_2.battle
        L3_2 = L3_2.main_hero
        L3_2 = L3_2.position
        L1_2 = L1_2(L2_2, L3_2)
        if L1_2 <= 40000 then
          L2_2 = A0_2.position
          L2_2 = L2_2[1]
          L3_2 = A0_2.battle
          L3_2 = L3_2.main_hero
          L3_2 = L3_2.position
          L3_2 = L3_2[1]
          if L2_2 < L3_2 then
            A0_2.direction = 1
          else
            A0_2.direction = -1
          end
        end
      end
    end
  end
end

L5_1.process_move = L6_1
return L5_1

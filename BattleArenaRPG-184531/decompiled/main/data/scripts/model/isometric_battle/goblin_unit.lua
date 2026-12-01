local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_battle.unit"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.isometric_battle.engine"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.isometric_battle.hero"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.isometric_battle.monster_unit"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = L4_1.find_destination_path
L6_1.find_destination_path = L7_1
L7_1 = L5_1.get_anchor_patrol_radius
L6_1.get_anchor_patrol_radius = L7_1
L7_1 = L5_1.get_anchor_position
L6_1.get_anchor_position = L7_1
L7_1 = L5_1.get_anchor_radius
L6_1.get_anchor_radius = L7_1
L7_1 = L5_1.is_safe_distance_from_target
L6_1.is_safe_distance_from_target = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.is_goblin = true
  L3_2 = A2_2.goblin_type
  A0_2.rare_type = L3_2
  L3_2 = L6_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.will_cast_manual_skill = false
  A0_2.waiting_around = true
  A0_2.timer = 1
  A0_2.ai_state = "patrolling"
  L3_2 = L3_1.depths_chaos_battle_settings
  L3_2 = L3_2.goblin_attack_range
  A0_2.attack_range = L3_2
  A0_2.lock_damage = true
  A0_2.block_timer = 1
  A0_2.is_blocked = 0
  L3_2 = {}
  L4_2 = 0
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  A0_2.prev_vert_collision = L3_2
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = L3_1.depths_chaos_battle_settings
  L1_2 = L1_2.goblin_walk_speed
  return L1_2
end

L6_1.get_walk_speed = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.destination
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.process_destination
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.ai_state
  if L2_2 == "patrolling" then
    L3_2 = A0_2
    L2_2 = A0_2.update_patrolling
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.ai_state
    if L2_2 == "returning" then
      L3_2 = A0_2
      L2_2 = A0_2.update_returning
      L2_2(L3_2)
    else
      L2_2 = A0_2.ai_state
      if L2_2 == "runaway" then
        L3_2 = A0_2
        L2_2 = A0_2.update_runaway
        L4_2 = A1_2
        L2_2(L3_2, L4_2)
      end
    end
  end
  L2_2 = A0_2.ai_state
  if L2_2 ~= "runaway" then
    L3_2 = A0_2
    L2_2 = A0_2.search_target
    L2_2 = L2_2(L3_2)
    A0_2.target = L2_2
    L2_2 = A0_2.target
    if L2_2 then
      A0_2.lock_damage = nil
      L2_2 = A0_2.delegate
      if L2_2 then
        L2_2 = A0_2.delegate
        L3_2 = L2_2
        L2_2 = L2_2.play_runaway_effect
        L2_2(L3_2)
      end
      A0_2.ai_state = "runaway"
    end
  end
end

L6_1.process_ai = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.find_destination_path
  L3_2 = A0_2.destination
  L3_2 = L3_2.position
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L2_1.calc_distance_sq
    L3_2 = A0_2.destination
    L3_2 = L3_2.position
    L4_2 = A0_2.position
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2.radius
    L4_2 = A0_2.radius
    L3_2 = L3_2 * L4_2
    if L2_2 <= L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.do_idle
      L3_2(L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.set_anchor
      L5_2 = A0_2.destination
      L3_2(L4_2, L5_2)
      A0_2.destination = nil
      A0_2.ai_state = "patrolling"
      A0_2.waiting_around = true
      A0_2.is_blocked = 0
    else
      L4_2 = A0_2
      L3_2 = A0_2.do_walk
      L5_2 = L1_2
      L3_2(L4_2, L5_2)
    end
  else
    L3_2 = A0_2
    L2_2 = A0_2.walk_to_destination
    L4_2 = A0_2.destination
    L2_2(L3_2, L4_2)
  end
end

L6_1.process_destination = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  A0_2.anchor = A1_2
  L2_2 = A1_2.island_id
  A0_2.island_id = L2_2
end

L6_1.set_anchor = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.destination
  if not L2_2 then
    L2_2 = A0_2.battle
    L3_2 = nil
    L4_2 = A0_2.island_id
    if 2 < L4_2 then
      L4_2 = L2_2.anchor_cache
      L5_2 = A0_2.island_id
      L5_2 = L5_2 - 1
      L3_2 = L4_2[L5_2]
    end
    L4_2 = L2_2.anchor_cache
    L5_2 = A0_2.island_id
    L5_2 = L5_2 + 1
    L4_2 = L4_2[L5_2]
    if L3_2 and L4_2 then
      L5_2 = L4_2
      L6_2 = L2_1.calc_distance_sq
      L7_2 = L5_2.position
      L8_2 = A0_2.position
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L2_1.calc_distance_sq
      L8_2 = L5_2.position
      L9_2 = A0_2.target
      L9_2 = L9_2.position
      L7_2 = L7_2(L8_2, L9_2)
      if L6_2 > L7_2 then
        L5_2 = L3_2
      end
      A0_2.destination = L5_2
    else
      L5_2 = L3_2 or L5_2
      if not L3_2 then
        L5_2 = L4_2
      end
      if L5_2 then
        A0_2.destination = L5_2
      end
    end
  end
end

L6_1.update_runaway = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.timer
  L2_2 = L2_2 - A1_2
  A0_2.timer = L2_2
  L2_2 = A0_2.waiting_around
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.do_idle
    L2_2(L3_2)
    L2_2 = A0_2.timer
    if L2_2 < 0 then
      L2_2 = A0_2.battle
      L2_2 = L2_2.rand
      L3_2 = L2_2
      L2_2 = L2_2.rand
      L2_2 = L2_2(L3_2)
      L3_2 = A0_2.battle
      L3_2 = L3_2.rand
      L4_2 = L3_2
      L3_2 = L3_2.rand
      L3_2 = L3_2(L4_2)
      A0_2.timer = L2_2
      A0_2.waiting_around = false
      L4_2 = L2_1.calc_distance_sq
      L5_2 = {}
      L6_2 = 0
      L7_2 = 0
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L6_2 = {}
      L7_2 = L2_2
      L8_2 = L3_2
      L6_2[1] = L7_2
      L6_2[2] = L8_2
      L4_2 = L4_2(L5_2, L6_2)
      if 1 < L4_2 then
        L4_2 = L4_2 ^ 0.5
        L2_2 = L2_2 / L4_2
        L3_2 = L3_2 / L4_2
      end
      L6_2 = A0_2
      L5_2 = A0_2.get_anchor_patrol_radius
      L5_2 = L5_2(L6_2)
      L6_2 = L2_2 - 0.5
      L2_2 = L6_2 * L5_2
      L6_2 = L3_2 - 0.5
      L3_2 = L6_2 * L5_2
      L7_2 = A0_2
      L6_2 = A0_2.get_anchor_position
      L6_2 = L6_2(L7_2)
      L7_2 = {}
      L8_2 = L6_2[1]
      L8_2 = L8_2 + L2_2
      L9_2 = L6_2[2]
      L9_2 = L9_2 + L3_2
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      A0_2.pos_to_around = L7_2
    end
  else
    L3_2 = A0_2
    L2_2 = A0_2.get_anchor_position
    L2_2 = L2_2(L3_2)
    L3_2 = L2_1.calc_distance_sq
    L4_2 = A0_2.position
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.get_anchor_radius
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2 ^ 2
    if L3_2 > L5_2 then
      A0_2.ai_state = "returning"
    else
      L5_2 = A0_2.pos_to_around
      if not L5_2 then
        L5_2 = L2_2
      end
      L7_2 = A0_2
      L6_2 = A0_2.do_walk
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
      L6_2 = A0_2.timer
      if L6_2 < 0 then
        A0_2.timer = 1
        A0_2.waiting_around = true
      end
    end
  end
end

L6_1.update_patrolling = L7_1

function L7_1(A0_2)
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

L6_1.update_returning = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.battle
  if L1_2 then
    L1_2 = A0_2.battle
    L1_2 = L1_2.main_hero
    if L1_2 then
      L1_2 = A0_2.battle
      L1_2 = L1_2.main_hero
      L3_2 = A0_2
      L2_2 = A0_2.is_safe_distance_from_target
      L4_2 = L1_2.position
      L5_2 = A0_2.attack_range
      L2_2 = L2_2(L3_2, L4_2, L5_2)
      if not L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.is_in_vision_range
        L4_2 = A0_2.position
        L5_2 = L1_2.position
        L6_2 = A0_2.attack_range
        L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
        L4_2 = L1_2
        L5_2 = L3_2
        return L4_2, L5_2
      end
    end
  end
  L1_2 = nil
  L2_2 = math
  L2_2 = L2_2.huge
  return L1_2, L2_2
end

L6_1.search_target = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = nil
  return L2_2
end

L6_1.ai_find_skill_to_cast = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L6_1.is_out_of_view = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.prev_vert_collision
  L4_2 = A0_2.vert_collision
  L4_2 = L4_2[1]
  L3_2[1] = L4_2
  L3_2 = A0_2.prev_vert_collision
  L4_2 = A0_2.vert_collision
  L4_2 = L4_2[2]
  L3_2[2] = L4_2
  L3_2 = L6_1.baseclass
  L3_2 = L3_2.process_move
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L6_1.process_move = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.ai_state
  if L2_2 == "runaway" then
    L2_2 = A0_2.destination
    if L2_2 then
      L2_2 = A0_2.block_timer
      if not L2_2 then
        L2_2 = 1
      end
      L2_2 = L2_2 - A1_2
      A0_2.block_timer = L2_2
      L2_2 = A0_2.block_timer
      if L2_2 <= 0 then
        A0_2.block_timer = 1
        L2_2 = A0_2.vert_collision
        L2_2 = L2_2[1]
        if L2_2 == 0 then
          L2_2 = A0_2.vert_collision
          L2_2 = L2_2[2]
          if L2_2 == 0 then
            goto lbl_77
          end
        end
        L2_2 = A0_2.vert_collision
        L2_2 = L2_2[1]
        L3_2 = A0_2.prev_vert_collision
        L3_2 = L3_2[1]
        L2_2 = L2_2 - L3_2
        L3_2 = A0_2.vert_collision
        L3_2 = L3_2[2]
        L4_2 = A0_2.prev_vert_collision
        L4_2 = L4_2[2]
        L3_2 = L3_2 - L4_2
        L4_2 = L2_2 * L2_2
        if L4_2 < 1 then
          L4_2 = L3_2 * L3_2
          if L4_2 < 1 then
            L4_2 = A0_2.is_blocked
            if not L4_2 then
              L4_2 = 0
            end
            L4_2 = L4_2 + 1
            A0_2.is_blocked = L4_2
            L4_2 = A0_2.is_blocked
            if 5 <= L4_2 then
              L4_2 = A0_2.destination
              L4_2 = L4_2.island_id
              L5_2 = nil
              L6_2 = A0_2.island_id
              if L4_2 < L6_2 then
                L6_2 = A0_2.battle
                L6_2 = L6_2.anchor_cache
                L7_2 = A0_2.island_id
                L7_2 = L7_2 + 1
                L5_2 = L6_2[L7_2]
              else
                L6_2 = A0_2.battle
                L6_2 = L6_2.anchor_cache
                L7_2 = A0_2.island_id
                L7_2 = L7_2 - 1
                L5_2 = L6_2[L7_2]
              end
              if not L5_2 then
                L6_2 = A0_2.battle
                L6_2 = L6_2.anchor_cache
                L7_2 = A0_2.island_id
                L5_2 = L6_2[L7_2]
              end
              A0_2.destination = L5_2
              A0_2.is_blocked = 0
            end
        end
        else
          A0_2.is_blocked = 0
        end
      end
    end
  end
  ::lbl_77::
end

L6_1.check_is_blocked = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.init_attribs
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.rare_type
  if L1_2 == "legend" then
    L1_2 = A0_2.attribs
    L2_2 = L3_1.depths_chaos_battle_settings
    L2_2 = L2_2.goblin_common_hp
    L1_2.HP = L2_2
  else
    L1_2 = A0_2.attribs
    L2_2 = L3_1.depths_chaos_battle_settings
    L2_2 = L2_2.goblin_legend_hp
    L1_2.HP = L2_2
  end
end

L6_1.init_attribs = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.hp_inited
  if L2_2 then
    return
  end
  L2_2 = A0_2.attribs
  L2_2 = L2_2.HP
  A0_2.hp = L2_2
  A0_2.mp = 0
  if A1_2 then
    A0_2.hp_inited = true
  end
end

L6_1.init_hp_mp_info = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 0
  return L2_2
end

L6_1.set_mp = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.buff_effects
  L2_2.noHEALTH_SUPPLY = true
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.update = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.pause
  L3_2 = "hp"
  L4_2 = A1_2.source
  L6_2 = A0_2
  L5_2 = A0_2.is_alive
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    return
  end
  if not L4_2 then
    return
  end
  L5_2 = A0_2.lock_damage
  if L5_2 then
    L5_2 = A0_2.battle
    L5_2 = L5_2.main_hero
    if L5_2 then
      L5_2 = A0_2.battle
      L5_2 = L5_2.main_hero
      if L5_2 == L4_2 then
        A0_2.lock_damage = nil
    end
    else
      L6_2 = A0_2
      L5_2 = A0_2.add_dodge_popup
      L5_2(L6_2)
      return
    end
  end
  L5_2 = A1_2.bonus_atk
  if L5_2 then
    L5_2 = nil
    L6_2 = false
    return L5_2, L6_2
  end
  L5_2 = math
  L5_2 = L5_2.abs
  L7_2 = A0_2
  L6_2 = A0_2.set_hp
  L8_2 = A0_2.hp
  L8_2 = L8_2 - 1
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = A0_2.hp
  if L6_2 == 0 then
    L7_2 = A0_2
    L6_2 = A0_2.do_die
    L8_2 = L4_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = A0_2.delegate
  if L6_2 then
    L6_2 = "-"
    L7_2 = L5_2
    L6_2 = L6_2 .. L7_2
    L7_2 = A0_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.add_popup
    L9_2 = {}
    L9_2.str = L6_2
    L9_2.pause = L2_2
    L9_2.field = "hp"
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.do_highligt
    L9_2 = L2_2
    L7_2(L8_2, L9_2)
  end
  L6_2 = 1
  L7_2 = false
  return L6_2, L7_2
end

L6_1.take_damage = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2
  L4_2 = A1_2.is_a
  if L4_2 then
    L3_2 = A1_2.def
  end
  if L3_2 then
    L4_2 = L3_2.HEALTH_SUPPLY
    if L4_2 ~= 0 then
      L4_2 = false
      return L4_2
    end
  end
  L4_2 = L6_1.baseclass
  L4_2 = L4_2.add_buff
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L6_1.add_buff = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  A0_2.ai_state = nil
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.do_die
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.play_death_effect
    L1_2(L2_2)
  end
  L1_2 = A0_2.battle
  if L1_2 then
    L1_2 = A0_2.battle
    L2_2 = L1_2
    L1_2 = L1_2.on_goblin_die
    L1_2(L2_2)
  end
end

L6_1.do_die = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L6_1.is_stable = L7_1
return L6_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_battle.hero"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.isometric_tutorial.battle.unit"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.isometric_tutorial.battle.skill"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.isometric_battle.engine"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = L2_1.take_damage
L6_1.take_damage = L7_1
L7_1 = L2_1.change_sp
L6_1.change_sp = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A2_2.script = nil
  L3_2 = L6_1.baseclass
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
  L8_2.estimate_skill = false
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2.will_cast_manual_skill = false
  L3_2 = A1_2.sp
  if not L3_2 then
    L3_2 = L5_1.isometric_tutorial_battle_settings
    L3_2 = L3_2.start_hp
  end
  A0_2.sp = L3_2
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  A0_2.destination = nil
  A0_2.move = nil
  L1_2 = A0_2.prev_position
  L2_2 = A0_2.position
  L2_2 = L2_2[1]
  L1_2[1] = L2_2
  L1_2 = A0_2.prev_position
  L2_2 = A0_2.position
  L2_2 = L2_2[2]
  L1_2[2] = L2_2
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L1_2 = L1_2.do_stop_move
    if L1_2 then
      L1_2 = A0_2.delegate
      L2_2 = L1_2
      L1_2 = L1_2.do_stop_move
      L1_2(L2_2)
    end
  end
end

L6_1.stop_move = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = L5_1.isometric_tutorial_battle_settings
  L1_2 = L1_2.main_hero_walk_speed
  return L1_2
end

L6_1.get_walk_speed = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L3_1
  L2_2 = ...
  return L1_2(L2_2)
end

L6_1.create_skill_class = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L6_1.is_out_of_view = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.check_power_in_position
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.do_check_power_in_position
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.move
  if not L2_2 then
    L2_2 = A0_2.destination
    if not L2_2 then
      goto lbl_28
    end
  end
  L2_2 = A0_2.current_skill
  if L2_2 then
    L2_2 = A0_2.current_skill
    L3_2 = A0_2.manual_skill
    if L2_2 ~= L3_2 then
      L2_2 = A0_2.current_skill
      L3_2 = L2_2
      L2_2 = L2_2.interrupt
      L2_2(L3_2)
    end
  end
  ::lbl_28::
end

L6_1.update = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = nil
  L2_2 = A0_2.knock_up_time
  if 0 < L2_2 then
    L1_2 = A0_2.direction
  end
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.process_move
  L3_2 = A0_2
  L4_2 = ...
  L2_2(L3_2, L4_2)
  L2_2 = L1_2 or L2_2
  if not L1_2 then
    L2_2 = A0_2.direction
  end
  A0_2.direction = L2_2
end

L6_1.process_move = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.buff_effects
  L2_2 = L2_2.building
  if not L2_2 then
    L2_2 = A0_2.buff_effects
    L2_2 = L2_2.immoblilize
  end
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.do_idle
    L3_2(L4_2)
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_main_hero
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.destination
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.find_destination_path
      L5_2 = A0_2.destination
      L5_2 = L5_2.position
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L4_2 = L4_1.calc_distance_sq
        L5_2 = A0_2.destination
        L5_2 = L5_2.position
        L6_2 = A0_2.position
        L4_2 = L4_2(L5_2, L6_2)
        L5_2 = A0_2.radius
        L6_2 = A0_2.radius
        L5_2 = L5_2 * L6_2
        L6_2 = A0_2.speeder
        L5_2 = L5_2 * L6_2
        L6_2 = A0_2.speeder
        L5_2 = L5_2 * L6_2
        if L4_2 <= L5_2 then
          L6_2 = A0_2
          L5_2 = A0_2.do_idle
          L5_2(L6_2)
          A0_2.destination = nil
        else
          L6_2 = A0_2
          L5_2 = A0_2.do_walk
          L7_2 = L3_2
          L5_2(L6_2, L7_2)
        end
      else
        L5_2 = A0_2
        L4_2 = A0_2.walk_to_destination
        L6_2 = A0_2.destination
        L4_2(L5_2, L6_2)
      end
    else
      L3_2 = A0_2.move
      if L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.do_walk
        L5_2 = A0_2.move
        L3_2(L4_2, L5_2)
      else
        L4_2 = A0_2
        L3_2 = A0_2.search_target
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L5_2 = A0_2
          L4_2 = A0_2.is_in_attack_range
          L6_2 = L3_2.position
          L7_2 = A0_2.attack_range
          L4_2 = L4_2(L5_2, L6_2, L7_2)
          if L4_2 then
            A0_2.ai_target = L3_2
            L4_2 = A0_2.basic_skill
            L6_2 = L4_2
            L5_2 = L4_2.can_cast_with_target
            L7_2 = L3_2
            L5_2 = L5_2(L6_2, L7_2)
            if L5_2 then
              L6_2 = A0_2
              L5_2 = A0_2.cast_skill
              L7_2 = L4_2
              L8_2 = L3_2
              L5_2(L6_2, L7_2, L8_2)
            else
              L6_2 = A0_2
              L5_2 = A0_2.do_idle
              L5_2(L6_2)
            end
          else
            L5_2 = A0_2
            L4_2 = A0_2.do_idle
            L4_2(L5_2)
          end
        else
          A0_2.ai_target = nil
          L4_2 = L5_1.isometric_tutorial_battle_settings
          L4_2 = L4_2.collect_distance
          L6_2 = A0_2
          L5_2 = A0_2.search_collectable
          L7_2 = L4_2
          L5_2 = L5_2(L6_2, L7_2)
          L7_2 = A0_2
          L6_2 = A0_2.search_collectable_chest
          L8_2 = L4_2
          L6_2 = L6_2(L7_2, L8_2)
          if L5_2 or L6_2 then
            L7_2 = L6_2
            if not L7_2 then
              L7_2 = L5_2
            end
            L8_2 = A0_2.basic_skill
            L9_2 = A0_2.interact_cd
            if L9_2 < 0 and L8_2 then
              L10_2 = A0_2
              L9_2 = A0_2.is_in_attack_range
              L11_2 = L7_2.position
              L12_2 = L8_2.max_range
              L9_2 = L9_2(L10_2, L11_2, L12_2)
              if L9_2 then
                L10_2 = A0_2
                L9_2 = A0_2.can_walk_to
                L11_2 = L7_2.position
                L9_2 = L9_2(L10_2, L11_2)
                if L9_2 then
                  L10_2 = A0_2
                  L9_2 = A0_2.skill_animation
                  L11_2 = L8_2
                  L12_2 = L7_2
                  L9_2(L10_2, L11_2, L12_2)
              end
            end
            else
              L10_2 = A0_2
              L9_2 = A0_2.can_walk_to
              L11_2 = L7_2.position
              L9_2 = L9_2(L10_2, L11_2)
              if L9_2 then
                L10_2 = A0_2
                L9_2 = A0_2.walk_to
                L11_2 = L7_2.position
                L9_2(L10_2, L11_2)
              else
                L10_2 = A0_2
                L9_2 = A0_2.do_idle
                L9_2(L10_2)
              end
            end
          else
            L8_2 = A0_2
            L7_2 = A0_2.do_idle
            L7_2(L8_2)
          end
        end
      end
    end
  end
end

L6_1.process_ai = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A2_2._interest_type
  if L3_2 then
    L3_2 = A2_2._interest_type
    if L3_2 == "equipment_chest" then
      A0_2.atk_action_name = "Enrollment"
    end
  end
  L3_2 = L6_1.baseclass
  L3_2 = L3_2.skill_animation
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.atk_action_name = nil
end

L6_1.skill_animation = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.atk_action_name
  if L4_2 then
    A1_2 = A0_2.atk_action_name
  end
  L4_2 = L6_1.baseclass
  L4_2 = L4_2.set_action
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L6_1.set_action = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.position
  L3_2 = math
  L3_2 = L3_2.huge
  L4_2 = nil
  L5_2 = A1_2 or L5_2
  if not A1_2 then
    L5_2 = 90000
  end
  L6_2 = A0_2.ai_target
  if L6_2 then
    L6_2 = L4_2
    L7_2 = L3_2
    return L6_2, L7_2
  end
  L6_2 = pairs
  L7_2 = A0_2.battle
  L7_2 = L7_2.collectables_chest
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.available
    if L11_2 then
      L11_2 = L10_2.interacted
      if not L11_2 then
        L12_2 = L10_2
        L11_2 = L10_2.is_alive
        L11_2 = L11_2(L12_2)
        if L11_2 then
          L11_2 = L10_2.main_hero_collect
          if L11_2 then
            L12_2 = A0_2
            L11_2 = A0_2.is_main_hero
            L11_2 = L11_2(L12_2)
            L11_2 = not L11_2
            if L11_2 then
              goto lbl_57
            end
          end
          L11_2 = L10_2.center_position
          L11_2 = L11_2[1]
          L12_2 = L2_2[1]
          L11_2 = L11_2 - L12_2
          L12_2 = L10_2.center_position
          L12_2 = L12_2[2]
          L13_2 = L2_2[2]
          L12_2 = L12_2 - L13_2
          L13_2 = L11_2 * L11_2
          L14_2 = L12_2 * L12_2
          L13_2 = L13_2 + L14_2
          if L3_2 > L13_2 and L5_2 > L13_2 then
            L3_2 = L13_2
            L4_2 = L10_2
          end
        end
      end
    end
    ::lbl_57::
  end
  L6_2 = L4_2
  L7_2 = L3_2
  return L6_2, L7_2
end

L6_1.search_collectable_chest = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = math
  L3_2 = L3_2.abs
  L4_2 = A1_2[1]
  L5_2 = A0_2.position
  L5_2 = L5_2[1]
  L4_2 = L4_2 - L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.abs
  L5_2 = A1_2[2]
  L6_2 = A0_2.position
  L6_2 = L6_2[2]
  L5_2 = L5_2 - L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_1.iso_aspect
  L5_2 = A2_2 * L5_2
  L6_2 = L4_2 < L5_2 and A2_2 > L3_2
  return L6_2
end

L6_1.is_in_attack_range = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.position
  if L2_2 then
    A1_2 = A1_2.position
  end
  L2_2 = L4_1.isometric_raycast
  L3_2 = A0_2.battle
  L3_2 = L3_2.map
  L4_2 = A0_2.position
  L5_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2)
  L5_2 = L4_1.calc_distance_sq
  L6_2 = A1_2
  L7_2 = A0_2.position
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.radius
  L7_2 = A0_2.radius
  L6_2 = L6_2 * L7_2
  L7_2 = A0_2.speeder
  L6_2 = L6_2 * L7_2
  L7_2 = A0_2.speeder
  L6_2 = L6_2 * L7_2
  if L5_2 <= L6_2 or L2_2 and L4_2 < 0.707 then
    L7_2 = A0_2
    L6_2 = A0_2.do_idle
    L6_2(L7_2)
    A0_2.destination = nil
    L6_2 = false
    return L6_2
  else
    L7_2 = A0_2
    L6_2 = A0_2.do_walk
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
  end
end

L6_1.walk_to_destination = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = math
  L2_2 = L2_2.abs
  L3_2 = A1_2.sp
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2.sp
    if L2_2 <= L3_2 then
      L3_2 = true
      return L3_2
  end
  else
    L3_2 = false
    return L3_2
  end
end

L6_1.can_hit_sp = L7_1

function L7_1(A0_2)
  local L1_2
end

L6_1.notify_get_damage = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L6_1.baseclass
  L4_2 = L4_2.cast_skill
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2.direction
  L4_2 = -L4_2
  A2_2.direction = L4_2
  if A2_2 then
    L4_2 = A2_2.delegate
    if L4_2 then
      L4_2 = A2_2.delegate
      L5_2 = L4_2
      L4_2 = L4_2.do_action
      L6_2 = "atk"
      L7_2 = false
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = A2_2.delegate
      L5_2 = L4_2
      L4_2 = L4_2.add_animation
      L6_2 = "Idle"
      L7_2 = true
      L4_2(L5_2, L6_2, L7_2)
    end
  end
end

L6_1.cast_skill = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.delegate
  if L3_2 then
    L3_2 = A0_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.show_tutor_popup
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L6_1.show_tutor_popup = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = {}
  L3_2.power = A1_2
  L3_2.position = A2_2
  A0_2.check_power_in_position = L3_2
end

L6_1.start_check_power_in_position = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  A0_2.check_power_in_position = nil
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.stop_low_power
    L1_2(L2_2)
  end
end

L6_1.end_check_power_in_position = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.check_power_in_position
  L2_2 = L2_2.power
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = A0_2.sp
  if not L3_2 then
    L3_2 = 0
  end
  if L2_2 <= L3_2 then
    return
  end
  L3_2 = A0_2.check_power_in_position
  L3_2 = L3_2.position
  L5_2 = A0_2
  L4_2 = A0_2.is_in_attack_range
  L6_2 = L3_2
  L7_2 = 60
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = A0_2.delegate
    if L4_2 then
      L4_2 = A0_2.delegate
      L5_2 = L4_2
      L4_2 = L4_2.do_low_power
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
  end
  else
    L4_2 = A0_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.stop_low_power
    L4_2(L5_2)
  end
end

L6_1.do_check_power_in_position = L7_1
return L6_1

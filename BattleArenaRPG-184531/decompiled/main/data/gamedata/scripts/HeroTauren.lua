local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = 0.875

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  L3_2 = nil
  if not A1_2 then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "HeroTauren ult_target missing"
    L4_2(L5_2)
  end
  L4_2 = A0_2.position
  L4_2 = L4_2[1]
  L5_2 = A1_2.position
  L5_2 = L5_2[1]
  L4_2 = L4_2 - L5_2
  L6_2 = A0_2
  L5_2 = A0_2.get_jump_borders
  L5_2 = L5_2(L6_2)
  if L4_2 < 0 then
    L6_2 = {}
    L7_2 = L5_2.maxX
    L7_2 = L7_2 + 60
    L8_2 = L5_2.maxY
    L8_2 = L8_2 + 1
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L2_2 = L6_2
    L3_2 = -1
  else
    L6_2 = {}
    L7_2 = L5_2.minX
    L7_2 = L7_2 - 60
    L8_2 = L5_2.minY
    L8_2 = L8_2 + 1
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L2_2 = L6_2
    L3_2 = 1
  end
  L6_2 = L2_2
  L7_2 = L3_2
  return L6_2, L7_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = nil
    L6_2 = nil
    if A2_2 then
      L8_2 = A2_2
      L7_2 = A2_2.is_alive
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = A1_2.ult_target
        if not L7_2 then
          A1_2.ult_target = A2_2
          L7_2 = log
          L7_2 = L7_2.info
          L8_2 = "HeroTauren ult_target target: "
          L9_2 = A2_2.def
          L9_2 = L9_2.id
          L7_2(L8_2, L9_2)
        end
        L7_2 = L4_2.position
        A1_2.init_position = L7_2
        L7_2 = nil
        L8_2 = L1_1
        L9_2 = L4_2
        L10_2 = A1_2.ult_target
        L8_2, L9_2 = L8_2(L9_2, L10_2)
        L7_2 = L9_2
        L4_2.position = L8_2
        A1_2.ult_dir = L7_2
        L8_2 = math
        L8_2 = L8_2.abs
        L9_2 = L4_2.position
        L9_2 = L9_2[1]
        L10_2 = A1_2.init_position
        L10_2 = L10_2[1]
        L9_2 = L9_2 - L10_2
        L8_2 = L8_2(L9_2)
        L6_2 = L8_2
        L8_2 = L0_1
        L8_2 = L6_2 / L8_2
        L9_2 = math
        L9_2 = L9_2.abs
        L10_2 = L4_2.position
        L10_2 = L10_2[1]
        L11_2 = A1_2.ult_target
        L11_2 = L11_2.position
        L11_2 = L11_2[1]
        L10_2 = L10_2 - L11_2
        L9_2 = L9_2(L10_2)
        L5_2 = L9_2
        L9_2 = L5_2 / L8_2
        A1_2.get_target_timer = L9_2
        L9_2 = L4_2.walk_velocity
        L10_2 = L8_2 * L7_2
        L9_2[1] = L10_2
        L10_2 = L4_2
        L9_2 = L4_2.update_velocity
        L9_2(L10_2)
        L9_2 = 272
        L10_2 = Defs
        L10_2 = L10_2.buffs
        L10_2 = L10_2.by_id
        L10_2 = L10_2[L9_2]
        L12_2 = A2_2
        L11_2 = A2_2.add_buff
        L13_2 = L10_2
        L14_2 = L4_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  else
    L5_2 = A1_2.attack_counter
    if L5_2 == 2 then
      L5_2 = {}
      L6_2 = 0
      L7_2 = 0
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L4_2.walk_velocity = L5_2
      L6_2 = L4_2
      L5_2 = L4_2.update_velocity
      L5_2(L6_2)
      L5_2 = A1_2.ult_target
      if L5_2 then
        L5_2 = A1_2.ult_target
        L6_2 = {}
        L7_2 = 0
        L8_2 = 0
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L5_2.walk_velocity = L6_2
        L5_2 = A1_2.ult_target
        L6_2 = L5_2
        L5_2 = L5_2.update_velocity
        L5_2(L6_2)
        L5_2 = A1_2.ult_target
        L6_2 = L5_2
        L5_2 = L5_2.remove_buff_by_id
        L7_2 = 272
        L5_2(L6_2, L7_2)
        L5_2 = A1_2.buff_def
        L6_2 = common
        L6_2 = L6_2.wraptable
        L7_2 = L5_2
        L8_2 = {}
        L8_2.HEALTH_SUPPLY = 0
        L6_2 = L6_2(L7_2, L8_2)
        A1_2.buff_def = L6_2
        L6_2 = A0_2
        L7_2 = A1_2
        L8_2 = A1_2.ult_target
        L9_2 = A3_2
        L6_2(L7_2, L8_2, L9_2)
        A1_2.ult_target = nil
        L6_2 = log
        L6_2 = L6_2.info
        L7_2 = "HeroTauren ult_target nil on ult end"
        L6_2(L7_2)
        A1_2.buff_def = L5_2
      end
      A1_2.get_target_timer = nil
      A1_2.ult_dir = nil
      A1_2.cast_collaps = nil
      L5_2 = A1_2.def
      L5_2 = L5_2.script_args
      L5_2 = L5_2[1]
      L6_2 = A1_2.level
      L7_2 = A1_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[2]
      L6_2 = L6_2 * L7_2
      L5_2 = L5_2 + L6_2
      if not L5_2 then
        L5_2 = 500
      end
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L7_2 = L7_2[274]
      L8_2 = {}
      L8_2.HEALTH_SUPPLY = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = L4_2
      L7_2 = L4_2.add_buff
      L9_2 = L6_2
      L10_2 = L4_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L3_2 = A0_2.ult_target
  L4_2 = L2_2.direction
  L5_2 = L2_2.battle
  L5_2 = L5_2.stage_rect
  L5_2 = L5_2.maxX
  L6_2 = L4_2 * A1_2
  L7_2 = L2_2.walk_velocity
  L7_2 = L7_2[1]
  L6_2 = L6_2 * L7_2
  L5_2 = L5_2 - L6_2
  L5_2 = L5_2 - 60
  L6_2 = L2_2.battle
  L6_2 = L6_2.stage_rect
  L6_2 = L6_2.minX
  L7_2 = L4_2 * A1_2
  L8_2 = L2_2.walk_velocity
  L8_2 = L8_2[1]
  L7_2 = L7_2 * L8_2
  L6_2 = L6_2 + L7_2
  L6_2 = L6_2 + 60
  if L3_2 then
    L7_2 = L3_2.position
    L7_2 = L7_2[1]
    if L6_2 > L7_2 and L4_2 == -1 then
      L7_2 = true
      return L7_2
  end
  elseif L3_2 then
    L7_2 = L3_2.position
    L7_2 = L7_2[1]
    if L5_2 < L7_2 and L4_2 == 1 then
      L7_2 = true
      return L7_2
    end
  end
  L7_2 = false
  return L7_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = A1_2.get_target_timer
  if L5_2 then
    L5_2 = A1_2.ult_target
    if L5_2 then
      L5_2 = A1_2.get_target_timer
      if A2_2 > L5_2 then
        L6_2 = L4_2
        L5_2 = L4_2.remove_buff_by_id
        L7_2 = 90
        L5_2(L6_2, L7_2)
        L5_2 = A1_2.ult_target
        L6_2 = L5_2
        L5_2 = L5_2.is_stable
        L5_2 = L5_2(L6_2)
        if L5_2 then
          L5_2 = A1_2.ult_target
          L7_2 = L5_2
          L6_2 = L5_2.add_miss_popup
          L6_2(L7_2)
          A1_2.ult_target = nil
          L6_2 = log
          L6_2 = L6_2.info
          L7_2 = "HeroTauren ult_target nil on stable"
          L6_2(L7_2)
        else
          L5_2 = A1_2.cast_collaps
          if not L5_2 then
            L5_2 = Defs
            L5_2 = L5_2.effects
            L5_2 = L5_2.by_name
            L5_2 = L5_2.HeroTauren_sp_explosion
            A1_2.cast_collaps = true
            L6_2 = A1_2.ult_target
            L7_2 = L6_2
            L6_2 = L6_2.add_effect
            L8_2 = {}
            L8_2.def = L5_2
            L8_2.external = true
            L6_2(L7_2, L8_2)
          end
          L5_2 = A1_2.ult_target
          L5_2 = L5_2.walk_velocity
          L6_2 = L4_2.walk_velocity
          L6_2 = L6_2[1]
          L5_2[1] = L6_2
          L5_2 = A1_2.ult_target
          L6_2 = L5_2
          L5_2 = L5_2.update_velocity
          L5_2(L6_2)
        end
        L5_2 = A1_2.need_stop
        if L5_2 then
          L5_2 = A1_2.ult_target
          L5_2 = L5_2.walk_velocity
          L5_2[1] = 0
          L5_2 = A1_2.ult_target
          L6_2 = L5_2
          L5_2 = L5_2.update_velocity
          L5_2(L6_2)
          L5_2 = L4_2.walk_velocity
          L5_2[1] = 0
          L6_2 = L4_2
          L5_2 = L4_2.update_velocity
          L5_2(L6_2)
        end
        L5_2 = L3_1
        L6_2 = A1_2
        L7_2 = A2_2
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L5_2 = A1_2.need_stop
          if not L5_2 then
            A1_2.need_stop = true
            L5_2 = math
            L5_2 = L5_2.min
            L6_2 = L4_2.battle
            L6_2 = L6_2.stage_rect
            L6_2 = L6_2.maxX
            L7_2 = A1_2.ult_target
            L7_2 = L7_2.position
            L7_2 = L7_2[1]
            L6_2 = L6_2 - L7_2
            L7_2 = A1_2.ult_target
            L7_2 = L7_2.position
            L7_2 = L7_2[1]
            L5_2 = L5_2(L6_2, L7_2)
            L6_2 = math
            L6_2 = L6_2.max
            L7_2 = 0
            L8_2 = L5_2 - 30
            L8_2 = L8_2 / A2_2
            L6_2 = L6_2(L7_2, L8_2)
            L7_2 = A1_2.ult_target
            L7_2 = L7_2.walk_velocity
            L7_2[1] = L6_2
            L7_2 = A1_2.ult_target
            L8_2 = L7_2
            L7_2 = L7_2.update_velocity
            L7_2(L8_2)
            L7_2 = L4_2.walk_velocity
            L7_2[1] = L6_2
            L8_2 = L4_2
            L7_2 = L4_2.update_velocity
            L7_2(L8_2)
          end
        end
      end
      L5_2 = A1_2.get_target_timer
      L5_2 = L5_2 - A2_2
      A1_2.get_target_timer = L5_2
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.ult_target
  if L3_2 then
    L3_2 = A1_2.ult_target
    L4_2 = L3_2
    L3_2 = L3_2.remove_buff_by_id
    L5_2 = 272
    L3_2(L4_2, L5_2)
    L3_2 = A1_2.ult_target
    L4_2 = {}
    L5_2 = 0
    L6_2 = 0
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.walk_velocity = L4_2
    L3_2 = A1_2.ult_target
    L4_2 = L3_2
    L3_2 = L3_2.update_velocity
    L3_2(L4_2)
    L3_2 = A1_2.ult_target
    L4_2 = L3_2
    L3_2 = L3_2.remove_buff_by_id
    L5_2 = 272
    L3_2(L4_2, L5_2)
    A1_2.ult_target = nil
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "HeroTauren ult_target nil on interrupt"
    L3_2(L4_2)
  end
  A1_2.get_target_timer = nil
  A1_2.ult_dir = nil
  A1_2.cast_collaps = nil
  L3_2 = {}
  L4_2 = 0
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.walk_velocity = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.update_velocity
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.remove_buff_by_id
  L5_2 = 90
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L5_2 = 90
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L5_2]
  A1_2.need_stop = false
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L7_2(L8_2, L9_2, L10_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.current_skill
  if L2_2 then
    L2_2 = A1_2.current_skill
    L3_2 = A1_2.manual_skill
    if L2_2 == L3_2 then
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = false
  return L2_2
end

L8_1 = hero
L9_1 = L8_1
L8_1 = L8_1.register_additional_effect
L10_1 = Defs
L10_1 = L10_1.effects
L10_1 = L10_1.by_name
L10_1 = L10_1.HeroTauren_sp_explosion
L8_1(L9_1, L10_1)
L8_1 = hero
L9_1 = L8_1
L8_1 = L8_1.register_additional_effect
L10_1 = Defs
L10_1 = L10_1.effects
L10_1 = L10_1.by_name
L10_1 = L10_1.HeroTauren_health
L8_1(L9_1, L10_1)
L8_1 = hero
L9_1 = L8_1
L8_1 = L8_1.register_additional_effect
L10_1 = Defs
L10_1 = L10_1.effects
L10_1 = L10_1.by_name
L10_1 = L10_1.HeroValkyrie_aura_atk3
L8_1(L9_1, L10_1)
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroTauren_ult
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.take_effect_on
  L11_1 = L2_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_on = L9_1
  L9_1 = override_method
  L10_1 = L8_1.start
  L11_1 = L6_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.start = L9_1
  L9_1 = override_method
  L10_1 = L8_1.update
  L11_1 = L4_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.update = L9_1
  L9_1 = override_method
  L10_1 = L8_1.interrupt
  L11_1 = L5_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.interrupt = L9_1
  L9_1 = hero
  L9_1 = L9_1.skip_camera_controll
  if L9_1 then
    L9_1 = hero
    L10_1 = override_method
    L11_1 = hero
    L11_1 = L11_1.skip_camera_controll
    L12_1 = L7_1
    L10_1 = L10_1(L11_1, L12_1)
    L9_1.skip_camera_controll = L10_1
  end
end

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
L0_1 = 5019
L1_1 = 413
L2_1 = 6
L3_1 = 483
L4_1 = require
L5_1 = "model.battle.buffs.defend"
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L4_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = {}
  L8_2 = L4_2.position
  L8_2 = L8_2[1]
  L9_2 = L4_2.position
  L9_2 = L9_2[2]
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L4_2.orig_position = L7_2
  L7_2 = L4_2.direction
  A1_2.init_dir = L7_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = 65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  elseif L6_2 == 3 then
    L7_2 = A1_2.init_dir
    if not L7_2 then
      L7_2 = L4_2.direction
    end
    L4_2.direction = L7_2
    L7_2 = L4_2.orig_position
    L4_2.position = L7_2
    A1_2.init_dir = nil
  else
    L7_2 = nil
    if L5_2 then
      L7_2 = L5_2.position
    end
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A3_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L7_2 = 482
    L8_2 = Defs
    L8_2 = L8_2.buffs
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L7_2]
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = L8_2
    L11_2 = A2_2
    L12_2 = L6_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = A2_2
    L10_2 = A2_2.add_buff
    L12_2 = L9_2
    L13_2 = L6_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroLoki_pasv2
  L7_2 = L6_2.def
  L7_2 = L7_2.base_value
  L4_2 = L4_2 + L7_2
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L1_1
  L5_2 = L5_2[L6_2]
  L7_2 = L4_2
  L6_2 = L4_2.add_buff
  L8_2 = L5_2
  L9_2 = L4_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L7_2 = L0_1
  L5_2 = L6_2[L7_2]
  L6_2 = L4_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L1_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  if L5_2 then
    L6_2 = A1_2.attack_counter
    if L6_2 == 1 then
      L7_2 = L4_2
      L6_2 = L4_2.set_position_near_target
      L8_2 = L5_2
      L9_2 = 65
      L10_2 = 1
      L11_2 = 100
      L12_2 = 1
      L13_2 = L4_2.direction
      L13_2 = -L13_2
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    else
      L6_2 = A0_2
      L7_2 = A1_2
      L8_2 = A1_2.target
      L8_2 = L8_2.position
      L9_2 = A3_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.skills
  L4_2 = L4_2.HeroLoki_atk3
  if L4_2 then
    L5_2 = L3_2.direction
    L6_2 = L3_2.position
    L7_2 = {}
    L8_2 = L6_2[1]
    L9_2 = L4_2.def
    L9_2 = L9_2.x_shift
    L9_2 = L9_2 * L5_2
    L8_2 = L8_2 + L9_2
    L9_2 = L6_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = L3_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_unit
    L11_2 = L4_2
    L10_2 = L4_2.affected_camp
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L10_2(L11_2)
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      L12_2 = L4_2.affected_units
      L13_2 = L12_2[L11_2]
      if not L13_2 then
        L13_2 = Engine
        L13_2 = L13_2.vec_sub
        L14_2 = L11_2.position
        L15_2 = L7_2
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = L4_2.test_point_in_shape
        L15_2 = L13_2
        L14_2 = L14_2(L15_2)
        if L14_2 then
          L12_2[L11_2] = true
          L15_2 = L4_2
          L14_2 = L4_2.take_effect_on
          L16_2 = L11_2
          L17_2 = L3_2
          L14_2, L15_2 = L14_2(L15_2, L16_2, L17_2)
          if L14_2 then
            L16_2 = L4_2.affected_units
            L16_2[L11_2] = true
            L16_2 = L2_1
            L17_2 = Defs
            L17_2 = L17_2.buffs
            L17_2 = L17_2.by_id
            L17_2 = L17_2[L16_2]
            L19_2 = L11_2
            L18_2 = L11_2.add_buff
            L20_2 = L17_2
            L21_2 = L3_2
            L18_2(L19_2, L20_2, L21_2)
          end
        end
      end
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

function L16_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = {}
  A1_2.affected_units = L4_2
  L4_2 = L3_1
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L6_2 = Buff
  L6_2 = L6_2.create
  L7_2 = L5_2
  L8_2 = L3_2
  L9_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L7_2 = override_method
    L8_2 = L6_2.update
    L9_2 = L15_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.update = L7_2
    L7_2 = override_method
    L8_2 = L6_2.is_conflict_invulnerable
    L9_2 = L16_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.is_conflict_invulnerable = L7_2
    L7_2 = override_method
    L8_2 = L6_2.is_conflict_invincible
    L9_2 = L16_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.is_conflict_invincible = L7_2
  end
  L8_2 = L3_2
  L7_2 = L3_2.add_buff
  L9_2 = L6_2
  L10_2 = L3_2
  L7_2(L8_2, L9_2, L10_2)
end

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.unit
  L3_2.waiting_abroad = nil
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.remove_buff_by_id
  L6_2 = L3_1
  L4_2(L5_2, L6_2)
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_jump_borders
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.direction
  if L6_2 == 1 then
    L6_2 = L5_2.maxX
    L7_2 = L4_2.position
    L7_2 = L7_2[1]
    L6_2 = L6_2 - L7_2
    L6_2 = L6_2 - 75
    if L6_2 then
      goto lbl_19
    end
  end
  L6_2 = L4_2.position
  L6_2 = L6_2[1]
  L7_2 = L5_2.minX
  L6_2 = L6_2 - L7_2
  L6_2 = L6_2 + 75
  ::lbl_19::
  L7_2 = L4_2.direction
  if L7_2 == 1 then
    L7_2 = L5_2.maxY
    L8_2 = L4_2.position
    L8_2 = L8_2[2]
    L7_2 = L7_2 - L8_2
    if L7_2 then
      goto lbl_32
    end
  end
  L7_2 = L4_2.position
  L7_2 = L7_2[2]
  L8_2 = L5_2.minY
  L7_2 = L7_2 - L8_2
  ::lbl_32::
  L8_2 = 0.6
  L9_2 = L6_2 / L8_2
  L10_2 = L7_2 / L8_2
  L11_2 = {}
  L12_2 = L4_2.direction
  L12_2 = L12_2 * L9_2
  L13_2 = L4_2.direction
  L13_2 = L13_2 * L10_2
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L4_2.walk_velocity = L11_2
  L12_2 = L4_2
  L11_2 = L4_2.update_velocity
  L11_2(L12_2)
end

function L20_1(A0_2, A1_2)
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

L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroLoki_ult
if L21_1 then
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_buff
  L24_1 = L0_1
  L22_1(L23_1, L24_1)
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L24_1 = L24_1.HeroMoonWitch_ring
  L22_1(L23_1, L24_1)
  L22_1 = override_method
  L23_1 = L21_1.start
  L24_1 = L6_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.start = L22_1
  L22_1 = override_method
  L23_1 = L21_1.calc_events_multiplier
  L24_1 = L5_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.calc_events_multiplier = L22_1
  L22_1 = override_method
  L23_1 = L21_1.finish
  L24_1 = L9_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.finish = L22_1
  L22_1 = override_method
  L23_1 = L21_1.take_effect_at
  L24_1 = L7_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_at = L22_1
  L22_1 = hero
  L22_1 = L22_1.skip_camera_controll
  if L22_1 then
    L22_1 = hero
    L23_1 = override_method
    L24_1 = hero
    L24_1 = L24_1.skip_camera_controll
    L25_1 = L20_1
    L23_1 = L23_1(L24_1, L25_1)
    L22_1.skip_camera_controll = L23_1
  end
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroLoki_atk2
if L22_1 then
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_buff
  L25_1 = L0_1
  L23_1(L24_1, L25_1)
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_buff
  L25_1 = L1_1
  L23_1(L24_1, L25_1)
  L23_1 = override_method
  L24_1 = L22_1.start
  L25_1 = L11_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.start = L23_1
  L23_1 = override_method
  L24_1 = L22_1.finish
  L25_1 = L12_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.finish = L23_1
  L23_1 = override_method
  L24_1 = L22_1.take_effect_at
  L25_1 = L13_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.take_effect_at = L23_1
  L23_1 = override_method
  L24_1 = L22_1.select_target
  L25_1 = L14_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.select_target = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroLoki_atk3
if L23_1 then
  L24_1 = {}
  L23_1.affected_units = L24_1
  L25_1 = L23_1
  L24_1 = L23_1.register_additional_buff
  L26_1 = L2_1
  L24_1(L25_1, L26_1)
  L25_1 = L23_1
  L24_1 = L23_1.register_additional_buff
  L26_1 = L3_1
  L24_1(L25_1, L26_1)
  L24_1 = override_method
  L25_1 = L23_1.take_effect_at
  L26_1 = L19_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.take_effect_at = L24_1
  L24_1 = override_method
  L25_1 = L23_1.start
  L26_1 = L17_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.start = L24_1
  L24_1 = override_method
  L25_1 = L23_1.finish
  L26_1 = L18_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.finish = L24_1
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroLoki_pasv2
if L24_1 then
  L25_1 = override_method
  L26_1 = L21_1.power
  L27_1 = L10_1
  L25_1 = L25_1(L26_1, L27_1)
  L21_1.power = L25_1
  L25_1 = override_method
  L26_1 = L21_1.take_effect_on
  L27_1 = L8_1
  L25_1 = L25_1(L26_1, L27_1)
  L21_1.take_effect_on = L25_1
end

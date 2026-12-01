local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = {}
L1_1 = {}
L2_1 = 0
L3_1 = 0
L1_1[1] = L2_1
L1_1[2] = L3_1
L2_1 = {}
L3_1 = -19
L4_1 = 5
L2_1[1] = L3_1
L2_1[2] = L4_1
L3_1 = {}
L4_1 = 5
L5_1 = -14
L3_1[1] = L4_1
L3_1[2] = L5_1
L0_1[1] = L1_1
L0_1[2] = L2_1
L0_1[3] = L3_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = 1
  L5_2 = L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A1_2
    L8_2 = A1_2.select_target
    L8_2(L9_2)
    L8_2 = A0_2
    L9_2 = A1_2
    L8_2 = L8_2(L9_2)
    L9_2 = A1_2.target
    if L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.enable_track
      L11_2 = A1_2.target
      L9_2(L10_2, L11_2)
      L9_2 = L2_2.rand
      L10_2 = L9_2
      L9_2 = L9_2.random_element
      L11_2 = L0_1
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L9_2[1]
      if L10_2 ~= 0 then
        L10_2 = L8_2.velocity
        L10_2 = L10_2[1]
        if L10_2 ~= 0 then
          L10_2 = {}
          L11_2 = A1_2.target
          L11_2 = L11_2.position
          L11_2 = L11_2[1]
          L12_2 = L9_2[1]
          L13_2 = A1_2.unit
          L14_2 = L13_2
          L13_2 = L13_2.get_init_dir
          L13_2 = L13_2(L14_2)
          L12_2 = L12_2 * L13_2
          L11_2 = L11_2 + L12_2
          L12_2 = A1_2.target
          L12_2 = L12_2.position
          L12_2 = L12_2[2]
          L13_2 = L9_2[2]
          L12_2 = L12_2 + L13_2
          L10_2[1] = L11_2
          L10_2[2] = L12_2
          L11_2 = math
          L11_2 = L11_2.abs
          L12_2 = L8_2.position
          L12_2 = L12_2[1]
          L13_2 = A1_2.target
          L13_2 = L13_2.position
          L13_2 = L13_2[1]
          L12_2 = L12_2 - L13_2
          L13_2 = L8_2.velocity
          L13_2 = L13_2[1]
          L12_2 = L12_2 / L13_2
          L11_2 = L11_2(L12_2)
          L12_2 = Engine
          L12_2 = L12_2.vec_sub
          L13_2 = L10_2
          L14_2 = A1_2.unit
          L14_2 = L14_2.position
          L12_2 = L12_2(L13_2, L14_2)
          L13_2 = Engine
          L13_2 = L13_2.vec_mult
          L14_2 = L12_2
          L15_2 = 1 / L11_2
          L13_2 = L13_2(L14_2, L15_2)
          L8_2.velocity = L13_2
        end
      end
    end
    L10_2 = L2_2
    L9_2 = L2_2.add_projectile
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = nil
  return L4_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.pasv_timer
  if L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.pasv_timer
      L3_2 = L3_2 - A2_2
      A1_2.pasv_timer = L3_2
      L3_2 = A1_2.pasv_timer
      if L3_2 <= 0 then
        L3_2 = A1_2.battle
        L4_2 = L3_2
        L3_2 = L3_2.is_finished
        L3_2 = L3_2(L4_2)
        if not L3_2 then
          L3_2 = A1_2.skills
          L3_2 = L3_2.TitanRobot_pasv1
          if L3_2 then
            L4_2 = A1_2.pasv_timer
            L5_2 = L3_2.def
            L5_2 = L5_2.script_args
            L5_2 = L5_2[1]
            L4_2 = L4_2 + L5_2
            A1_2.pasv_timer = L4_2
            L5_2 = L3_2
            L4_2 = L3_2.select_target
            L4_2(L5_2)
            L5_2 = L3_2
            L4_2 = L3_2.do_attack
            L4_2(L5_2)
          end
        end
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L3_2.time = L4_2
  return L3_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 and L5_2 and 0 < L5_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.TitanRobot_atk_support
    L7_2 = nil
    L8_2 = nil
    L9_2 = A1_2.unit
    L9_2 = L9_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.foreach_alive_unit
    L11_2 = A2_2.self_camp
    L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
    for L12_2 in L9_2, L10_2, L11_2 do
      if L12_2 ~= A2_2 then
        L13_2 = Engine
        L13_2 = L13_2.calc_distance_linear
        L14_2 = A2_2.position
        L15_2 = L12_2.position
        L13_2 = L13_2(L14_2, L15_2)
        if not L7_2 or L7_2 > L13_2 then
          L8_2 = L12_2
          L7_2 = L13_2
        end
      end
    end
    if L8_2 then
      L10_2 = L6_2
      L9_2 = L6_2.take_effect_on
      L11_2 = L8_2
      L12_2 = A1_2.unit
      L9_2(L10_2, L11_2, L12_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.TitanRobot_atk_support
  L7_2 = L6_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L4_2 = L4_2 + L7_2
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skill
  L4_2 = L3_2
  L3_2 = L3_2.take_effect_at
  L5_2 = A2_2.position
  L6_2 = A1_2.source
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.affect_times
  L4_2 = A1_2.affect_times
  L4_2 = L4_2[A2_2]
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L4_2 + 1
  L3_2[A2_2] = L4_2
  A1_2._do_bomb_damage = true
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.track_target
  if L3_2 then
    L3_2 = A1_2.track_target
    if A2_2 ~= L3_2 then
      L3_2 = false
      return L3_2
    end
  end
  L3_2 = A2_2.buff_effects
  L3_2 = L3_2.untargetable
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = 40
  L4_2 = A2_2.position
  L4_2 = L4_2[1]
  L5_2 = A2_2.prev_position
  L5_2 = L5_2[1]
  L6_2 = A1_2.position
  L6_2 = L6_2[1]
  L6_2 = L6_2 - L4_2
  L7_2 = A1_2.prev_position
  L7_2 = L7_2[1]
  L7_2 = L7_2 - L5_2
  if 0 < L6_2 and 0 < L7_2 then
    L6_2 = L6_2 - L3_2
    L7_2 = L7_2 - L3_2
  elseif L6_2 < 0 and L7_2 < 0 then
    L6_2 = L6_2 + L3_2
    L7_2 = L7_2 + L3_2
  end
  L8_2 = -L7_2
  L9_2 = L6_2 - L7_2
  L8_2 = L8_2 / L9_2
  if L8_2 < 0 or 1 < L8_2 then
    L9_2 = false
    return L9_2
  end
  return L8_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.track_target
  if L2_2 then
    L2_2 = A1_2.track_target
    L3_2 = L2_2
    L2_2 = L2_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = A1_2._do_bomb_damage
      if not L2_2 then
        L3_2 = A1_2
        L2_2 = A1_2.hit
        L4_2 = A1_2.track_target
        L2_2(L3_2, L4_2)
      end
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.target
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.enable_track
    L5_2 = A1_2.target
    L3_2(L4_2, L5_2)
    L3_2 = L2_2.height
    L4_2 = L2_2.z_speed
    L5_2 = A1_2.def
    L5_2 = L5_2.tile_gravity
    L6_2 = 0.5 * L5_2
    L7_2 = L4_2
    L8_2 = L3_2
    L9_2 = L7_2 ^ 2
    L10_2 = 4 * L6_2
    L10_2 = L10_2 * L8_2
    L9_2 = L9_2 - L10_2
    L10_2 = -L7_2
    L11_2 = L9_2 ^ 0.5
    L10_2 = L10_2 - L11_2
    L11_2 = 2 * L6_2
    L10_2 = L10_2 / L11_2
    L11_2 = A1_2.target
    L11_2 = L11_2.position
    L12_2 = Engine
    L12_2 = L12_2.vec_sub
    L13_2 = L11_2
    L14_2 = A1_2.unit
    L14_2 = L14_2.position
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = 1 / L10_2
    L2_2.fly_timer = L13_2
    L13_2 = Engine
    L13_2 = L13_2.vec_mult
    L14_2 = L12_2
    L15_2 = 1 / L10_2
    L13_2 = L13_2(L14_2, L15_2)
    L2_2.velocity = L13_2
    L13_2 = override_method
    L14_2 = L2_2.hit
    L15_2 = L6_1
    L13_2 = L13_2(L14_2, L15_2)
    L2_2.hit = L13_2
    L13_2 = override_method
    L14_2 = L2_2.collide_check
    L15_2 = L7_1
    L13_2 = L13_2(L14_2, L15_2)
    L2_2.collide_check = L13_2
    L13_2 = override_method
    L14_2 = L2_2.terminate
    L15_2 = L8_1
    L13_2 = L13_2(L14_2, L15_2)
    L2_2.terminate = L13_2
  end
  return L2_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 and A2_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L7_2 = A2_2
      L6_2 = A2_2.take_damage
      L8_2 = {}
      L9_2 = A2_2.mp
      L8_2.amount = L9_2
      L9_2 = Constants
      L9_2 = L9_2.damage_type
      L9_2 = L9_2.holy
      L8_2.damage_type = L9_2
      L8_2.field = "mp"
      L9_2 = A3_2 or L9_2
      if not A3_2 then
        L9_2 = A1_2.unit
      end
      L8_2.source = L9_2
      L6_2(L7_2, L8_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L11_1 = titan
L11_1 = L11_1.skills
L11_1 = L11_1.TitanRobot_ult
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.create_projectile
  L14_1 = L1_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.create_projectile = L12_1
end
L12_1 = titan
L12_1 = L12_1.support_skills
L12_1 = L12_1.TitanRobot_ult_support
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.create_buff
  L15_1 = L3_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.create_buff = L13_1
end
L13_1 = titan
L13_1 = L13_1.skills
L13_1 = L13_1.TitanRobot_atk_support
L14_1 = titan
L14_1 = L14_1.skills
L14_1 = L14_1.TitanRobot_atk
if L13_1 and L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.power
  L17_1 = L5_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.power = L15_1
  L15_1 = override_method
  L16_1 = L14_1.take_effect_on
  L17_1 = L4_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_on = L15_1
end
L15_1 = titan
L15_1 = L15_1.skills
L15_1 = L15_1.TitanRobot_pasv1
if L15_1 then
  L16_1 = titan
  L17_1 = L15_1.def
  L17_1 = L17_1.script_args
  L17_1 = L17_1[1]
  L16_1.pasv_timer = L17_1
  L16_1 = titan
  L17_1 = override_method
  L18_1 = titan
  L18_1 = L18_1.update
  L19_1 = L2_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.update = L17_1
  L16_1 = override_method
  L17_1 = L15_1.create_projectile
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.create_projectile = L16_1
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L10_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
end

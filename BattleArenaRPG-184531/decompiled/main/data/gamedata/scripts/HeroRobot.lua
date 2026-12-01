local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = 3
L1_1 = 3
L2_1 = 5019
L3_1 = require
L4_1 = "model.battle.buffs.defend"
L3_1 = L3_1(L4_1)

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L3_2 = A0_2
  L2_2 = A0_2.select_force_target
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = 1
    L4_2 = L0_1
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = L2_2
      L7_2(L8_2, L9_2)
    end
    return L1_2
  end
  L3_2 = A0_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L5_2 = A0_2
  L4_2 = A0_2.select_target
  L4_2 = L4_2(L5_2)
  L2_2 = L4_2
  if not L2_2 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L1_2
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L7_2 = A0_2
  L6_2 = A0_2.target_camp
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    if L7_2 ~= L2_2 then
      L8_2 = Engine
      L8_2 = L8_2.calc_distance_linear
      L9_2 = L7_2.position
      L10_2 = L2_2.position
      L8_2 = L8_2(L9_2, L10_2)
      if L3_2 >= L8_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L1_2
        L11_2 = L7_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  L4_2 = #L1_2
  L5_2 = L0_1
  if L4_2 < L5_2 then
    ::lbl_59::
    L4_2 = #L1_2
    L5_2 = L0_1
    if L4_2 < L5_2 then
      L4_2 = table
      L4_2 = L4_2.insert
      L5_2 = L1_2
      L6_2 = L2_2
      L4_2(L5_2, L6_2)
      goto lbl_59
    end
  else
    L4_2 = #L1_2
    L5_2 = L0_1
    if L4_2 > L5_2 then
      L4_2 = {}
      L5_2 = 1
      L6_2 = L0_1
      L7_2 = 1
      for L8_2 = L5_2, L6_2, L7_2 do
        L9_2 = L1_2[L8_2]
        L4_2[L8_2] = L9_2
      end
      return L4_2
    end
  end
  return L1_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A1_2.attack_counter
  if L2_2 == 1 then
    L3_2 = L4_1
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    A1_2.targets = L3_2
  end
  L3_2 = A1_2.targets
  if L3_2 then
    L3_2 = A1_2.targets
    L3_2 = L3_2[L2_2]
    if L3_2 then
      goto lbl_18
    end
  end
  L3_2 = nil
  do return L3_2 end
  goto lbl_68
  ::lbl_18::
  L3_2 = A1_2.targets
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.height
  L6_2 = L4_2.z_speed
  L7_2 = A1_2.def
  L7_2 = L7_2.tile_gravity
  L8_2 = 0.5 * L7_2
  L9_2 = L6_2
  L10_2 = L5_2
  L11_2 = L9_2 ^ 2
  L12_2 = 4 * L8_2
  L12_2 = L12_2 * L10_2
  L11_2 = L11_2 - L12_2
  L12_2 = -L9_2
  L13_2 = L11_2 ^ 0.5
  L12_2 = L12_2 - L13_2
  L13_2 = 2 * L8_2
  L12_2 = L12_2 / L13_2
  if L3_2 then
    L13_2 = L3_2.position
    if L13_2 then
      goto lbl_45
    end
  end
  L13_2 = A1_2.manual_position
  ::lbl_45::
  L14_2 = {}
  L15_2 = L13_2[1]
  L16_2 = L13_2[2]
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L15_2 = Engine
  L15_2 = L15_2.vec_sub
  L16_2 = L14_2
  L17_2 = A1_2.unit
  L17_2 = L17_2.position
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = Engine
  L16_2 = L16_2.vec_mult
  L17_2 = L15_2
  L18_2 = 1 / L12_2
  L16_2 = L16_2(L17_2, L18_2)
  L4_2.velocity = L16_2
  L16_2 = A1_2.unit
  L16_2 = L16_2.battle
  L17_2 = L16_2
  L16_2 = L16_2.add_projectile
  L18_2 = L4_2
  L16_2(L17_2, L18_2)
  L16_2 = nil
  do return L16_2 end
  ::lbl_68::
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.select_force_target
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = {}
    L5_2 = L3_2
    L4_2[1] = L5_2
    return L4_2
  end
  L4_2 = A0_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L7_2 = A0_2
  L6_2 = A0_2.target_camp
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2)
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L4_2 = A0_2.unit
  L4_2 = L4_2.battle
  L4_2 = L4_2.rand
  L5_2 = 1
  L6_2 = L1_1
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = #L1_2
    if 0 < L9_2 then
      L10_2 = L4_2
      L9_2 = L4_2.random
      L11_2 = 1
      L12_2 = #L1_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L2_2
      L12_2 = L1_2[L9_2]
      L10_2(L11_2, L12_2)
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = L1_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    else
      L9_2 = nil
      return L9_2
    end
  end
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = L6_1
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = 1
  L6_2 = #L4_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = A1_2
    L9_2 = A1_2.take_effect_on
    L11_2 = L4_2[L8_2]
    L12_2 = A3_2
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = A1_2.def
    L9_2 = L9_2.point_effect
    if L9_2 then
      L9_2 = A1_2.unit
      L9_2 = L9_2.battle
      L9_2 = L9_2.delegate
      if L9_2 then
        L9_2 = A1_2.unit
        L9_2 = L9_2.battle
        L9_2 = L9_2.delegate
        L10_2 = L9_2
        L9_2 = L9_2.add_effect
        L11_2 = {}
        L12_2 = A1_2.def
        L12_2 = L12_2.point_effect
        L11_2.def = L12_2
        L12_2 = L4_2[L8_2]
        L12_2 = L12_2.position
        L11_2.origin = L12_2
        L12_2 = A1_2.unit
        L12_2 = L12_2.direction
        L11_2.dir = L12_2
        L9_2(L10_2, L11_2)
      end
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.attack_counter
  if 1 < L3_2 then
    L4_2 = A1_2.target
    return L4_2
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  return L4_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    L7_2 = Defs
    L7_2 = L7_2.buffs
    L7_2 = L7_2.by_id
    L8_2 = L2_1
    L7_2 = L7_2[L8_2]
    L8_2 = L3_1.create
    L9_2 = L7_2
    L10_2 = L4_2
    L11_2 = L4_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = L4_2
    L9_2 = L4_2.add_buff
    L11_2 = L8_2
    L12_2 = L4_2
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = A1_2.target
    A1_2.orig_target = L9_2
    if L5_2 then
      L9_2 = L4_2.direction
      A1_2.init_dir = L9_2
      L9_2 = {}
      L10_2 = L5_2.position
      L10_2 = L10_2[1]
      L11_2 = L4_2.direction
      L11_2 = L11_2 * 60
      L10_2 = L10_2 - L11_2
      L11_2 = L5_2.position
      L11_2 = L11_2[2]
      L11_2 = L11_2 + 1
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L4_2.position = L9_2
      L9_2 = L4_2.position
      L9_2 = L9_2[1]
      if not (799 < L9_2) then
        L9_2 = L4_2.position
        L9_2 = L9_2[1]
      end
      if L9_2 < 1 then
        L9_2 = L4_2.position
        L10_2 = L5_2.position
        L10_2 = L10_2[1]
        L11_2 = L4_2.direction
        L11_2 = L11_2 * 60
        L10_2 = L10_2 + L11_2
        L9_2[1] = L10_2
      end
    end
  elseif L6_2 == 2 then
    L7_2 = A1_2.orig_target
    A1_2.target = L7_2
    L7_2 = nil
    L8_2 = A1_2.orig_target
    if L8_2 then
      L8_2 = A1_2.target
      L7_2 = L8_2.position
    end
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
  else
    L7_2 = {}
    L8_2 = L4_2.orig_position
    L8_2 = L8_2[1]
    L9_2 = L4_2.orig_position
    L9_2 = L9_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L4_2.position = L7_2
    L7_2 = A1_2.init_dir
    if not L7_2 then
      L7_2 = L4_2.direction
    end
    L4_2.direction = L7_2
    A1_2.init_dir = nil
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.target
  if A2_2 == L3_2 then
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  else
    L3_2 = A1_2.def
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2
    L6_2 = {}
    L7_2 = Constants
    L7_2 = L7_2.damage_type
    L7_2 = L7_2.unknown
    L6_2.damage_type = L7_2
    L6_2.aoe_origin = ""
    L6_2.aoe_radius = 0
    L6_2.base_value = 0
    L6_2.plus_mul = 0
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.hit
    L6_2.impact_effect = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    A1_2.def = L4_2
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
    A1_2.def = L3_2
  end
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  A1_2.attack_counter = 0
  L4_2 = A1_2.unit
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2.position
  L7_2 = L7_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.orig_position = L5_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L2_1
  L2_2(L3_2, L4_2)
  A1_2.attack_counter = 0
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A3_2 == A1_2 then
    L4_2 = A3_2.action_name
    if L4_2 == "ult" then
      L4_2 = A1_2.skills
      L4_2 = L4_2.HeroRobot_atk5
      if L4_2 then
        L6_2 = L4_2
        L5_2 = L4_2.take_effect_on
        L7_2 = A1_2
        L8_2 = A1_2
        L5_2(L6_2, L7_2, L8_2)
      end
    end
  end
end

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroRobot_atk2
if L15_1 then
  L16_1 = override_method
  L17_1 = L15_1.create_projectile
  L18_1 = L5_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.create_projectile = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroRobot_atk3
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L7_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroRobot_ult
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = L2_1
  L18_1(L19_1, L20_1)
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L20_1 = L20_1.hit
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.start
  L20_1 = L11_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.start = L18_1
  L18_1 = override_method
  L19_1 = L17_1.select_target
  L20_1 = L8_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.select_target = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_at
  L20_1 = L9_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L10_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
  L18_1 = override_method
  L19_1 = L17_1.calc_events_multiplier
  L20_1 = L14_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.calc_events_multiplier = L18_1
  L18_1 = override_method
  L19_1 = L17_1.finish
  L20_1 = L12_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.finish = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroRobot_atk5
if L18_1 then
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.handle_unit_die_event
  L22_1 = L13_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.handle_unit_die_event = L20_1
end

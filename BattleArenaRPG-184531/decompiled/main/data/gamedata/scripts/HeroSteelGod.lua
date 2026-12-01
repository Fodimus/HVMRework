local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = {}
L1_1 = {}
L1_1.atk2_goal = "HeroSteelGod_sp2_goal"
L1_1.atk2_bullet = "animation_HeroSteelGod_sp2_bullet"
L0_1.HeroSteelGod = L1_1
L1_1 = {}
L1_1.atk2_goal = "HeroSteelGod_epic_1_sp2_goal"
L1_1.atk2_bullet = "animation_HeroSteelGod_epic_1_sp2_bullet"
L0_1.HeroSteelGod_epic_1 = L1_1
L1_1 = 4

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSteelGod_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.atk2_goal
    L7_2 = L7_2[L8_2]
    L6_2.point_effect = L7_2
    L7_2 = L0_1[L2_2]
    L7_2 = L7_2.atk2_goal
    L6_2.point_effect_name = L7_2
    L7_2 = L0_1[L2_2]
    L7_2 = L7_2.atk2_bullet
    L6_2.tile_art = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroSteelGod_pasv
  if L2_2 then
    L4_2 = A1_2
    L3_2 = A1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.take_effect_on
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    end
  end
end

function L4_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  A1_2.orbital_strike_targets = L2_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.get_affected_camp
  L5_2 = A1_2
  L4_2 = A1_2.affected_camp
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L6_2 - 1
    L9_2 = L1_1
    L8_2 = L8_2 % L9_2
    L8_2 = L8_2 + 1
    L9_2 = A1_2.orbital_strike_targets
    L10_2 = A1_2.orbital_strike_targets
    L10_2 = L10_2[L8_2]
    if not L10_2 then
      L10_2 = {}
    end
    L9_2[L8_2] = L10_2
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A1_2.orbital_strike_targets
    L10_2 = L10_2[L8_2]
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = ...
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  A1_2.orbital_strike_targets = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L3_2 = A1_2
  L2_2 = A1_2.reset_unit_manually_casting
  L2_2(L3_2)
  L2_2 = A1_2.attack_counter
  L3_2 = L1_1
  if L2_2 > L3_2 then
    return
  end
  L2_2 = A1_2.orbital_strike_targets
  L3_2 = A1_2.attack_counter
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.is_alive
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = L7_2.buff_effects
      L8_2 = L8_2.untargetable
      if not L8_2 then
        A1_2.target = L7_2
        L9_2 = A1_2
        L8_2 = A1_2.do_attack
        L8_2(L9_2)
      end
    end
  end
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.set_mp
  L5_2 = A1_2.unit
  L5_2 = L5_2.mp
  L6_2 = A1_2.def
  L6_2 = L6_2.gain_mp
  L7_2 = A1_2.unit
  L7_2 = L7_2.battle
  L7_2 = L7_2.mp_bonus
  L6_2 = L6_2 * L7_2
  L5_2 = L5_2 + L6_2
  L3_2(L4_2, L5_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroSteelGod_pasv2
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.power
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L4_2 = L4_2 + L7_2
  end
  L7_2 = A3_2.def
  L7_2 = L7_2.role
  L8_2 = Constants
  L8_2 = L8_2.unit_role
  L8_2 = L8_2.tank
  if L7_2 == L8_2 then
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L7_2 = L4_2 * L7_2
    L4_2 = L7_2 * 0.1
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroSteelGod_pasv2
      if L6_2 then
        L8_2 = A2_2
        L7_2 = A2_2.add_buff
        L10_2 = L6_2
        L9_2 = L6_2.create_buff
        L11_2 = A2_2
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = A1_2.unit
        L7_2(L8_2, L9_2, L10_2)
      end
      L7_2 = L3_1
      L8_2 = A1_2
      L9_2 = A2_2
      L7_2(L8_2, L9_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A2_2.def
  L3_2 = L3_2.role
  L4_2 = Constants
  L4_2 = L4_2.unit_role
  L4_2 = L4_2.tank
  if L3_2 ~= L4_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.def
  L4_2 = L4_2.aoe_radius
  L5_2 = A1_2.def
  L5_2 = L5_2.aoe_radius
  L4_2 = L4_2 * L5_2
  L5_2 = ipairs
  L6_2 = A1_2.unit
  L7_2 = L6_2
  L6_2 = L6_2.get_affected_camp
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2 = L8_2(L9_2)
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 ~= A2_2 then
      L11_2 = L9_2
      L10_2 = L9_2.is_invulnerable
      L10_2 = L10_2(L11_2)
      if not L10_2 then
        L10_2 = Engine
        L10_2 = L10_2.calc_distance_sq
        L11_2 = L9_2.position
        L12_2 = A2_2.position
        L10_2 = L10_2(L11_2, L12_2)
        if L4_2 >= L10_2 then
          L10_2 = A0_2
          L11_2 = A1_2
          L12_2 = L9_2
          L10_2(L11_2, L12_2)
        end
      end
    end
  end
  return L3_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
    L6_2 = L4_2 * L4_2
    L7_2 = 2 * L5_2
    L7_2 = L7_2 * L3_2
    L6_2 = L6_2 - L7_2
    L7_2 = -L4_2
    L8_2 = math
    L8_2 = L8_2.sqrt
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2 - L8_2
    L7_2 = L7_2 / L5_2
    L8_2 = Engine
    L8_2 = L8_2.vec_sub
    L9_2 = A1_2.target
    L9_2 = L9_2.position
    L10_2 = L2_2.position
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = Engine
    L9_2 = L9_2.vec_mult
    L10_2 = L8_2
    L11_2 = 1 / L7_2
    L9_2 = L9_2(L10_2, L11_2)
    L2_2.velocity = L9_2
  end
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L7_2 = A2_2
      L6_2 = A2_2.remove_positive_buffs
      L6_2(L7_2)
      L6_2 = L3_1
      L7_2 = A1_2
      L8_2 = A2_2
      L6_2(L7_2, L8_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A3_2.attribs
  L4_2 = L4_2.HP
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L4_2 = L4_2 * L5_2
  L4_2 = L4_2 * 0.01
  L5_2 = A1_2.def
  L5_2 = L5_2.base_value
  L4_2 = L4_2 + L5_2
  L5_2 = L4_2
  L6_2 = 1
  return L5_2, L6_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = L3_1
      L7_2 = A1_2
      L8_2 = A2_2
      L6_2(L7_2, L8_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.gs_calc_mod
  if not L3_2 then
    L3_2 = 0.5
  end
  L3_2 = L2_2 * L3_2
  return L3_2
end

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L16_1(A0_2, A1_2)
  local L2_2
  L2_2 = 4
  return L2_2
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L5_2 = A2_2
  L4_2 = A2_2.load_art
  L6_2 = L0_1[L3_2]
  L6_2 = L6_2.atk2_bullet
  L4_2(L5_2, L6_2)
end

L18_1 = hero
L19_1 = override_method
L20_1 = hero
L20_1 = L20_1.reset
L21_1 = L2_1
L19_1 = L19_1(L20_1, L21_1)
L18_1.reset = L19_1
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroSteelGod_ult
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroSteelGod_pasv
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroSteelGod_pasv2
if L18_1 then
  L18_1.gs_calc_mod = 0.45
  L18_1.need_effect_reflection = true
  L21_1 = {}
  L18_1.orbital_strike_targets = L21_1
  L21_1 = override_method
  L22_1 = L18_1.start
  L23_1 = L4_1
  L21_1 = L21_1(L22_1, L23_1)
  L18_1.start = L21_1
  L21_1 = override_method
  L22_1 = L18_1.finish
  L23_1 = L5_1
  L21_1 = L21_1(L22_1, L23_1)
  L18_1.finish = L21_1
  L21_1 = override_method
  L22_1 = L18_1.on_attack_frame
  L23_1 = L6_1
  L21_1 = L21_1(L22_1, L23_1)
  L18_1.on_attack_frame = L21_1
  L21_1 = override_method
  L22_1 = L18_1.power
  L23_1 = L7_1
  L21_1 = L21_1(L22_1, L23_1)
  L18_1.power = L21_1
  L21_1 = override_method
  L22_1 = L18_1.try_apply_buff
  L23_1 = L9_1
  L21_1 = L21_1(L22_1, L23_1)
  L18_1.try_apply_buff = L21_1
  if L19_1 or L20_1 then
    L21_1 = override_method
    L22_1 = L18_1.take_effect_on
    L23_1 = L8_1
    L21_1 = L21_1(L22_1, L23_1)
    L18_1.take_effect_on = L21_1
  end
  L21_1 = override_method
  L22_1 = L18_1.calc_gs
  L23_1 = L14_1
  L21_1 = L21_1(L22_1, L23_1)
  L18_1.calc_gs = L21_1
end
if L20_1 then
  L20_1.gs_calc_mod = 0.1
  L21_1 = override_method
  L22_1 = L20_1.calc_gs
  L23_1 = L14_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.calc_gs = L21_1
  L21_1 = override_method
  L22_1 = L20_1.calc_events_multiplier
  L23_1 = L16_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.calc_events_multiplier = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroSteelGod_atk2
if L21_1 then
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L25_1 = hero
  L25_1 = L25_1.def
  L25_1 = L25_1.skelet
  L25_1 = L0_1[L25_1]
  L25_1 = L25_1.atk2_goal
  L24_1 = L24_1[L25_1]
  L22_1(L23_1, L24_1)
  L21_1.gs_calc_mod = 0.4
  L22_1 = override_method
  L23_1 = L21_1.preload_resources
  L24_1 = L17_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.preload_resources = L22_1
  L22_1 = override_method
  L23_1 = L21_1.create_projectile
  L24_1 = L10_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.create_projectile = L22_1
  if L19_1 then
    L22_1 = override_method
    L23_1 = L21_1.take_effect_on
    L24_1 = L13_1
    L22_1 = L22_1(L23_1, L24_1)
    L21_1.take_effect_on = L22_1
  end
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroSteelGod_atk3
if L22_1 then
  L22_1.gs_calc_mod = 0.4
  L23_1 = override_method
  L24_1 = L22_1.take_effect_on
  L25_1 = L11_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.take_effect_on = L23_1
  L23_1 = override_method
  L24_1 = L22_1.calc_gs
  L25_1 = L14_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.calc_gs = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroSteelGod_atk
if L19_1 and L23_1 then
  L24_1 = override_method
  L25_1 = L23_1.take_effect_on
  L26_1 = L13_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.take_effect_on = L24_1
end
if L19_1 then
  L19_1.gs_calc_mod = 0.5
  L24_1 = override_method
  L25_1 = L19_1.power
  L26_1 = L12_1
  L24_1 = L24_1(L25_1, L26_1)
  L19_1.power = L24_1
  L24_1 = override_method
  L25_1 = L19_1.calc_gs
  L26_1 = L14_1
  L24_1 = L24_1(L25_1, L26_1)
  L19_1.calc_gs = L24_1
  L24_1 = override_method
  L25_1 = L19_1.calc_events_multiplier
  L26_1 = L15_1
  L24_1 = L24_1(L25_1, L26_1)
  L19_1.calc_events_multiplier = L24_1
end

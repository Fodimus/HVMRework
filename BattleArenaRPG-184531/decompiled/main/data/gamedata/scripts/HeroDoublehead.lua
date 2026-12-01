local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.proto
  L3_2 = L3_2.active_skin
  L4_2 = L3_2 or L4_2
  L4_2 = L3_2 and L3_2 == 342
  if L4_2 then
    L6_2 = A2_2
    L5_2 = A2_2.load_art
    L7_2 = "animation_HeroDoublehead_epic1_sp3_bullet"
    L5_2(L6_2, L7_2)
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroDoublehead_atk3
  L3_2 = A1_2.proto
  L3_2 = L3_2.active_skin
  L4_2 = L3_2 or L4_2
  L4_2 = L3_2 and L3_2 == 342
  if L4_2 and L2_2 then
    L5_2 = L2_2.def
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L8_2.tile_art = "animation_HeroDoublehead_epic1_sp3_bullet"
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L9_2 = L9_2.HeroBabyDragon_laser_goal_atk3
    L8_2.impact_effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L2_2.def = L6_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = A1_2.attack_counter
  if L4_2 == 1 then
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L5_2 = L5_2[420]
    L7_2 = A2_2
    L6_2 = A2_2.add_buff
    L8_2 = L5_2
    L9_2 = L3_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L6_2 = L6_2[421]
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = L3_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = true
    L8_2 = 0
    return L7_2, L8_2
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2, L6_2 = L5_2(L6_2, L7_2)
    L7_2 = A1_2.unit
    L7_2 = L7_2.skills
    L7_2 = L7_2.HeroDoublehead_atk4
    if L5_2 and L7_2 then
      L8_2 = A2_2.def
      L8_2 = L8_2.role
      L9_2 = Constants
      L9_2 = L9_2.unit_role
      L9_2 = L9_2.killer
      if L8_2 ~= L9_2 then
        L8_2 = A2_2.def
        L8_2 = L8_2.role
        L9_2 = Constants
        L9_2 = L9_2.unit_role
        L9_2 = L9_2.doctor
        if L8_2 ~= L9_2 then
          goto lbl_54
        end
      end
      L9_2 = L7_2
      L8_2 = L7_2.take_effect_on
      L10_2 = A2_2
      L11_2 = L3_2
      L8_2(L9_2, L10_2, L11_2)
    end
    ::lbl_54::
    L8_2 = L5_2
    L9_2 = L6_2
    return L8_2, L9_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = 70
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[420]
  L5_2 = L4_2.time
  L6_2 = 10 * L5_2
  L6_2 = L6_2 - 1
  L6_2 = L6_2 * 0.04
  L5_2 = 1 + L6_2
  L6_2 = A1_2.level
  L6_2 = L6_2 * L3_2
  L6_2 = L6_2 * L5_2
  L2_2 = L2_2 + L6_2
  L7_2 = 100
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L8_2 = L8_2[421]
  L9_2 = L8_2.time
  L10_2 = 10 * L9_2
  L10_2 = L10_2 - 1
  L10_2 = L10_2 * 0.04
  L9_2 = 1 + L10_2
  L10_2 = A1_2.level
  L10_2 = L10_2 * L7_2
  L10_2 = L10_2 * L9_2
  L2_2 = L2_2 + L10_2
  return L2_2
end

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if A3_2 then
    L6_2 = A3_2.hp
    L7_2 = A3_2.attribs
    L7_2 = L7_2.HP
    L6_2 = L6_2 / L7_2
    if L6_2 < 0.5 then
      L6_2 = A1_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L4_2 = L4_2 * L6_2
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L2_2 = L2_2.rand
  L4_2 = L2_2
  L3_2 = L2_2.random
  L5_2 = 2
  L6_2 = 5
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = 1
  L5_2 = L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A1_2
    L8_2 = A1_2.select_target
    L10_2 = A1_2.target
    L8_2 = L8_2(L9_2, L10_2)
    A1_2.target = L8_2
    L8_2 = A0_2
    L9_2 = A1_2
    L8_2 = L8_2(L9_2)
    L10_2 = L8_2
    L9_2 = L8_2.enable_track
    L11_2 = A1_2.target
    L9_2(L10_2, L11_2)
    L9_2 = A1_2.unit
    L9_2 = L9_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.add_projectile
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

L8_1 = hero
L9_1 = override_method
L10_1 = hero
L10_1 = L10_1.reset
L11_1 = L1_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.reset = L9_1
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroDoublehead_ult
L10_1 = L8_1
L9_1 = L8_1.register_additional_buff
L11_1 = 420
L9_1(L10_1, L11_1)
L10_1 = L8_1
L9_1 = L8_1.register_additional_buff
L11_1 = 421
L9_1(L10_1, L11_1)
L9_1 = override_method
L10_1 = L8_1.take_effect_on
L11_1 = L2_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.take_effect_on = L9_1
L9_1 = override_method
L10_1 = L8_1.calc_gs
L11_1 = L3_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.calc_gs = L9_1
L9_1 = override_method
L10_1 = L8_1.calc_events_multiplier
L11_1 = L4_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.calc_events_multiplier = L9_1
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroDoublehead_atk2
if L9_1 then
  L10_1 = override_method
  L11_1 = L9_1.power
  L12_1 = L5_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.power = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroDoublehead_atk3
if L10_1 then
  L11_1 = override_method
  L12_1 = L10_1.create_projectile
  L13_1 = L6_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.create_projectile = L11_1
  L11_1 = override_method
  L12_1 = L10_1.calc_events_multiplier
  L13_1 = L7_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.calc_events_multiplier = L11_1
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L13_1 = L13_1.HeroBabyDragon_laser_goal_atk3
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.preload_resources
  L13_1 = L0_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.preload_resources = L11_1
end

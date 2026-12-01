local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = {}
L1_1 = {}
L2_1 = 0
L3_1 = 40
L4_1 = 35
L5_1 = 25
L1_1[1] = L2_1
L1_1[2] = L3_1
L1_1[3] = L4_1
L1_1[4] = L5_1
L0_1.HeroBlock_ult = L1_1
L1_1 = {}
L2_1 = 60
L3_1 = 32
L4_1 = 8
L1_1[1] = L2_1
L1_1[2] = L3_1
L1_1[3] = L4_1
L0_1.HeroBlock_atk2 = L1_1
L1_1 = {}
L2_1 = 50
L3_1 = 35
L4_1 = 10
L5_1 = 5
L1_1[1] = L2_1
L1_1[2] = L3_1
L1_1[3] = L4_1
L1_1[4] = L5_1
L0_1.HeroBlock_atk3 = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.name
  L1_2 = L0_1[L1_2]
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L2_2 = L2_2.rand
  L3_2 = L2_2
  L2_2 = L2_2.rand
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 * 100
  L3_2 = #L1_2
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L2_2 = L2_2 - L8_2
    if L2_2 < 0 then
      L3_2 = L7_2
      break
    end
  end
  return L3_2
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L1_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = A0_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L6_2 = A0_2
  L5_2 = A0_2.target_camp
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L5_2(L6_2)
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L2_2
    L9_2 = {}
    L10_2 = L6_2
    L11_2 = A0_2.unit
    L11_2 = L11_2.battle
    L11_2 = L11_2.rand
    L12_2 = L11_2
    L11_2 = L11_2.rand
    L11_2 = L11_2(L12_2)
    L11_2 = L11_2 * 100
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L7_2(L8_2, L9_2)
  end
  L3_2 = math
  L3_2 = L3_2.min
  L4_2 = L1_2
  L5_2 = #L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.select_force_target
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = {}
    L6_2 = 1
    L7_2 = L3_2
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L5_2
      L12_2 = L4_2
      L10_2(L11_2, L12_2)
    end
    return L5_2
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L2_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3[2]
    L3_3 = A1_3[2]
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = {}
  L6_2 = 1
  L7_2 = L3_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L2_2[L9_2]
    L10_2 = L10_2[1]
    L5_2[L9_2] = L10_2
  end
  return L5_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L1_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  L5_2 = L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = A2_2
    L8_2(L9_2, L10_2)
  end
end

function L4_1()
  local L0_2, L1_2
  L0_2 = 2.85
  return L0_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L2_2 = L2_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2
    L9_2 = A1_2
    L8_2 = L8_2(L9_2)
    L9_2 = L8_2.height
    L10_2 = L8_2.z_speed
    L11_2 = A1_2.def
    L11_2 = L11_2.tile_gravity
    L12_2 = 0.5 * L11_2
    L13_2 = L10_2
    L14_2 = L9_2
    L15_2 = L13_2 ^ 2
    L16_2 = 4 * L12_2
    L16_2 = L16_2 * L14_2
    L15_2 = L15_2 - L16_2
    L16_2 = -L13_2
    L17_2 = L15_2 ^ 0.5
    L16_2 = L16_2 - L17_2
    L17_2 = 2 * L12_2
    L16_2 = L16_2 / L17_2
    L17_2 = -50
    L18_2 = L7_2.position
    L19_2 = {}
    L20_2 = L18_2[1]
    L21_2 = L18_2[2]
    L21_2 = L21_2 + L17_2
    L19_2[1] = L20_2
    L19_2[2] = L21_2
    L20_2 = Engine
    L20_2 = L20_2.vec_sub
    L21_2 = L19_2
    L22_2 = L8_2.position
    L20_2 = L20_2(L21_2, L22_2)
    L21_2 = Engine
    L21_2 = L21_2.vec_mult
    L22_2 = L20_2
    L23_2 = 1 / L16_2
    L21_2 = L21_2(L22_2, L23_2)
    L8_2.velocity = L21_2
    L21_2 = A1_2.unit
    L21_2 = L21_2.battle
    L22_2 = L21_2
    L21_2 = L21_2.add_projectile
    L23_2 = L8_2
    L21_2(L22_2, L23_2)
  end
  L3_2 = nil
  return L3_2
end

function L6_1()
  local L0_2, L1_2
  L0_2 = 2.5
  return L0_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L2_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L10_2 = A1_2
    L11_2 = A2_2
    L9_2(L10_2, L11_2)
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.summon_cerber
  if L4_2 then
    L4_2 = A1_2.summon_cerber
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.summon_cerber
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.unit
  L1_2.summon_cerber = nil
  L2_2 = L1_2.config
  L2_2 = L2_2.hp_mod
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = {}
  L3_2.id = 175
  L4_2 = A0_2.level
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.level = L4_2
  L4_2 = L1_2.stars
  L3_2.stars = L4_2
  L4_2 = L1_2.rank
  L3_2.rank = L4_2
  L4_2 = {}
  L4_2.is_monster = true
  L4_2.estimate_rank = true
  L4_2.hp_mod = L2_2
  L5_2 = L1_2.config
  L5_2 = L5_2.dps_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.dps_mod = L5_2
  L5_2 = Unit
  L5_2 = L5_2.create
  L6_2 = L3_2
  L7_2 = L1_2.self_camp
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = override_method
  L7_2 = L5_2.on_end_battle
  L8_2 = L9_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_end_battle = L6_2
  L6_2 = L1_2.direction
  L5_2.direction = L6_2
  return L5_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.summon_cerber
  if L4_2 then
    L4_2 = L3_2.summon_cerber
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = L3_2.summon_cerber
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
  L4_2 = L10_1
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.get_position_near_target
  L7_2 = L3_2.position
  L8_2 = L4_2.direction
  L9_2 = 90
  L10_2 = 0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L6_2 = L3_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.summon_unit
  L8_2 = L4_2
  L9_2 = L5_2
  L10_2 = L3_2
  L11_2 = "Birth"
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L3_2.summon_cerber = L4_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[2]
  L3_2 = A1_2.def
  L3_2 = L3_2.base_value
  L4_2 = A1_2.level
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2 + L4_2
  L6_2 = L2_2 * L6_2
  L5_2 = L5_2 + L6_2
  return L5_2
end

L13_1 = hero
L14_1 = override_method
L15_1 = hero
L15_1 = L15_1.do_die
L16_1 = L8_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.do_die = L14_1
L13_1 = hero
L14_1 = L13_1
L13_1 = L13_1.register_additional_unit
L15_1 = 175
L16_1 = {}
L17_1 = "Death"
L18_1 = "Damaged"
L19_1 = "Birth"
L20_1 = "atk"
L16_1[1] = L17_1
L16_1[2] = L18_1
L16_1[3] = L19_1
L16_1[4] = L20_1
L13_1(L14_1, L15_1, L16_1)
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroBlock_ult
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L3_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
  L14_1 = override_method
  L15_1 = L13_1.calc_gs
  L16_1 = L4_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.calc_events_multiplier = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroBlock_atk2
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.create_projectile
  L17_1 = L5_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.create_projectile = L15_1
  L15_1 = override_method
  L16_1 = L14_1.calc_gs
  L17_1 = L6_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.calc_events_multiplier = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroBlock_atk3
if L15_1 then
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L7_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroBlock_atk5
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
  L17_1 = override_method
  L18_1 = L16_1.calc_gs
  L19_1 = L12_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.calc_gs = L17_1
end

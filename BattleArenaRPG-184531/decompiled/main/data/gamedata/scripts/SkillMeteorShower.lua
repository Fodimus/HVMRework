local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 0.5
L1_1 = 200
L2_1 = 0.5
L3_1 = 120

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L4_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.affected_enemies
  if not L2_2 then
    return
  end
  L2_2 = A0_2.unit
  L3_2 = ipairs
  L4_2 = A0_2.affected_enemies
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L2_2.position
    L8_2 = L8_2[1]
    L9_2 = L7_2.position
    L9_2 = L9_2[1]
    if L8_2 > L9_2 then
      L8_2 = -1
      if L8_2 then
        goto lbl_20
      end
    end
    L8_2 = 1
    ::lbl_20::
    L9_2 = {}
    L11_2 = A0_2
    L10_2 = A0_2.get_arg0
    L10_2 = L10_2(L11_2)
    L9_2.amount = L10_2
    L10_2 = Constants
    L10_2 = L10_2.damage_type
    L10_2 = L10_2.holy
    L9_2.damage_type = L10_2
    L9_2.field = "hp"
    L9_2.source = L2_2
    L11_2 = L7_2
    L10_2 = L7_2.take_damage
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L11_2 = L7_2
      L10_2 = L7_2.is_stable
      L10_2 = L10_2(L11_2)
      if not L10_2 then
        L11_2 = L7_2
        L10_2 = L7_2.hurt
        L10_2(L11_2)
        L11_2 = L7_2
        L10_2 = L7_2.knock_up
        L12_2 = L2_1
        L13_2 = Engine
        L13_2 = L13_2.vec_mult
        L14_2 = {}
        L15_2 = L8_2
        L16_2 = 0
        L14_2[1] = L15_2
        L14_2[2] = L16_2
        L15_2 = L3_1
        L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2, L15_2)
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L6_2 = false
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L2_2.position
    L6_2 = L6_2[1]
    L7_2 = L4_2.position
    L7_2 = L7_2[1]
    if L6_2 > L7_2 then
      L6_2 = -1
      if L6_2 then
        goto lbl_21
      end
    end
    L6_2 = 1
    ::lbl_21::
    L7_2 = L2_2.battle
    L7_2 = L7_2.delegate
    if L7_2 then
      L7_2 = {}
      L8_2 = Defs
      L8_2 = L8_2.effects
      L8_2 = L8_2.by_name
      L8_2 = L8_2.SkillMeteorShower_effect
      L7_2.def = L8_2
      L7_2.dir = L6_2
      L8_2 = L4_2.position
      L7_2.origin = L8_2
      L8_2 = L2_2.battle
      L8_2 = L8_2.delegate
      L9_2 = L8_2
      L8_2 = L8_2.add_effect
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
    L7_2 = {}
    A0_2.affected_enemies = L7_2
    L7_2 = ipairs
    L8_2 = L3_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = Engine
      L12_2 = L12_2.calc_distance_linear
      L13_2 = L11_2.position
      L14_2 = L4_2.position
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L1_1
      if L12_2 <= L13_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A0_2.affected_enemies
        L15_2 = L11_2
        L13_2(L14_2, L15_2)
      end
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.SkillMeteorShower_effect
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.apply_start_change
L12_1 = L5_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_change = L10_1
L9_1 = relic
L9_1.cast_after_death = true
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0
L12_1.name = "apply"
L12_1.on_start = L7_1
L13_1 = {}
L13_1.time = 0.3
L13_1.name = "knockback"
L13_1.on_start = L6_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1
L9_1.stages = L10_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 3
L1_1 = 200

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.search_camp_targets
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
  L5_2 = {}
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = common
  L3_2 = L3_2.remove
  L4_2 = L2_2
  L5_2 = A1_2.unit
  L3_2(L4_2, L5_2)
  if L2_2 then
    L3_2 = #L2_2
    if 0 < L3_2 then
      A1_2.cast_after_death = true
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A2_2.unit
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = A0_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = Engine
    L2_3 = L2_3.calc_distance_linear
    L3_3 = A0_3.position
    L4_3 = L3_2.position
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = Engine
    L3_3 = L3_3.calc_distance_linear
    L4_3 = A1_3.position
    L5_3 = L3_2.position
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L2_3 < L3_3
    return L4_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = assert
  L6_2 = A2_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.buff
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.shader_light_blue
  L6_2.effect = L7_2
  L6_2.effect_name = "shader_light_blue"
  L8_2 = A2_2
  L7_2 = A2_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.time = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L0_1
    if A1_2 == L10_2 then
      break
    end
    L10_2 = Engine
    L10_2 = L10_2.calc_distance_linear
    L11_2 = L9_2.position
    L12_2 = L3_2.position
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L1_1
    if L10_2 <= L11_2 then
      L12_2 = L9_2
      L11_2 = L9_2.is_has_uncontrol_buff_effect
      L11_2 = L11_2(L12_2)
      if not L11_2 then
        L11_2 = Buff
        L11_2 = L11_2.create
        L12_2 = L4_2
        L13_2 = L9_2
        L14_2 = L3_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L13_2 = A2_2
        L12_2 = A2_2.apply_buff
        L14_2 = L9_2
        L15_2 = L11_2
        L12_2(L13_2, L14_2, L15_2)
        A1_2 = A1_2 + 1
      end
    end
  end
  return A1_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = #L3_2
  if L4_2 == 0 then
    return
  end
  L4_2 = {}
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.config
    L11_2 = L11_2.is_summoned
    if not L11_2 then
      L11_2 = L10_2.def
      L11_2 = L11_2.unit_type
      L12_2 = Constants
      L12_2 = L12_2.unit_type
      L12_2 = L12_2.hero
      if L11_2 == L12_2 then
        L11_2 = #L4_2
        L11_2 = L11_2 + 1
        L4_2[L11_2] = L10_2
    end
    else
      L11_2 = #L5_2
      L11_2 = L11_2 + 1
      L5_2[L11_2] = L10_2
    end
  end
  L6_2 = L3_1
  L7_2 = L4_2
  L8_2 = 0
  L9_2 = A0_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L0_1
  if L6_2 < L7_2 then
    L7_2 = L3_1
    L8_2 = L5_2
    L9_2 = L6_2
    L10_2 = A0_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L7_2 = L2_2.battle
  L7_2 = L7_2.delegate
  if L7_2 then
    L7_2 = L2_2.battle
    L7_2 = L7_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.add_effect
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.HeroFrozenHeart_epic_6_Sp3_Explosion
    L9_2.def = L10_2
    L10_2 = L2_2.position
    L9_2.origin = L10_2
    L7_2(L8_2, L9_2)
  end
end

function L5_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroFrozenHeart_epic_6_Sp3_Explosion
  L3_2(L4_2, L5_2)
end

L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.on_die
L9_1 = L2_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.on_die = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = relic
L6_1.dead_units_count = 0
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "activate"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1

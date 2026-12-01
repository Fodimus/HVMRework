local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 3
L1_1 = 200
L2_1 = 0.4
L3_1 = 200

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.check_alive_ally
  L2_2 = L2_2(L3_2)
  if L2_2 then
    A1_2.cast_after_death = true
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L3_2 = L3_2.delegate
  if L3_2 then
    L3_2 = L2_2.battle
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.HeroPredator_sp1_explosion
    L5_2.def = L6_2
    L6_2 = L2_2.position
    L5_2.origin = L6_2
    L3_2(L4_2, L5_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = false
  L6_2.is_boss = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = #L3_2
  if L4_2 == 0 then
    return
  end
  L4_2 = {}
  L5_2 = Constants
  L5_2 = L5_2.damage_type
  L5_2 = L5_2.holy
  L4_2.damage_type = L5_2
  L4_2.field = "hp"
  L4_2.source = L2_2
  L6_2 = A0_2
  L5_2 = A0_2.get_arg0
  L5_2 = L5_2(L6_2)
  L4_2.amount = L5_2
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L3_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = Engine
    L2_3 = L2_3.calc_distance_linear
    L3_3 = A0_3.position
    L4_3 = L2_2.position
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = Engine
    L3_3 = L3_3.calc_distance_linear
    L4_3 = A1_3.position
    L5_3 = L2_2.position
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L2_3 < L3_3
    return L4_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = L3_2 or L7_2
  if not L3_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L0_1
    if L5_2 == L11_2 then
      break
    end
    L12_2 = L10_2
    L11_2 = L10_2.take_damage
    L13_2 = L4_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2 = Buff
      L11_2 = L11_2.create
      L12_2 = A0_2.def
      L12_2 = L12_2.skill
      L12_2 = L12_2.buff
      L13_2 = L10_2
      L14_2 = L2_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L13_2 = L10_2
      L12_2 = L10_2.add_buff
      L14_2 = L11_2
      L15_2 = L2_2
      L12_2(L13_2, L14_2, L15_2)
      L12_2 = Engine
      L12_2 = L12_2.calc_distance_linear
      L13_2 = L10_2.position
      L14_2 = L2_2.position
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L2_2.position
      L13_2 = L13_2[1]
      L14_2 = L10_2.position
      L14_2 = L14_2[1]
      if L13_2 > L14_2 then
        L13_2 = -1
        if L13_2 then
          goto lbl_86
        end
      end
      L13_2 = 1
      ::lbl_86::
      L15_2 = L10_2
      L14_2 = L10_2.hurt
      L14_2(L15_2)
      L14_2 = L3_1
      L15_2 = L1_1
      if L12_2 > L15_2 then
        L14_2 = L14_2 * 0.5
      end
      L16_2 = L10_2
      L15_2 = L10_2.knock_up
      L17_2 = L2_1
      L18_2 = {}
      L19_2 = L13_2 * L14_2
      L20_2 = 0
      L18_2[1] = L19_2
      L18_2[2] = L20_2
      L15_2(L16_2, L17_2, L18_2)
    end
    L5_2 = L5_2 + 1
  end
end

function L6_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroPredator_sp1_explosion
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.on_die
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.on_die = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L7_1.dead_units_count = 0
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "activate"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 15

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_summoned = true
  L5_2.is_boss = true
  L6_2 = Constants
  L6_2 = L6_2.unit_type
  L6_2 = L6_2.hero
  L5_2.unit_type = L6_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2[1]
  if L3_2 then
    L3_2 = ipairs
    L4_2 = L2_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.def
      L8_2 = L8_2.role
      L9_2 = Constants
      L9_2 = L9_2.unit_role
      L9_2 = L9_2.killer
      if L8_2 == L9_2 then
        return L7_2
      end
    end
    L3_2 = L2_2[1]
    return L3_2
  else
    L4_2 = A0_2
    L3_2 = A0_2.search_camp_targets
    L5_2 = L1_2.opp_camp
    L6_2 = {}
    L6_2.enchanted = true
    L6_2.is_boss = true
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.get_random_target
    L6_2 = L3_2
    return L4_2(L5_2, L6_2)
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L2_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L5_2 = L2_2
    L4_2 = L2_2.is_stable
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = L2_2.battle
      L4_2 = L4_2.delegate
      if L4_2 then
        L6_2 = L4_2
        L5_2 = L4_2.add_effect
        L7_2 = {}
        L8_2 = Defs
        L8_2 = L8_2.effects
        L8_2 = L8_2.by_name
        L8_2 = L8_2.HeroScorpion_teleport_start
        L7_2.def = L8_2
        L8_2 = L2_2.position
        L7_2.origin = L8_2
        L5_2(L6_2, L7_2)
      end
      L6_2 = L2_2
      L5_2 = L2_2.set_position_near_target
      L7_2 = L3_2
      L8_2 = 65
      L9_2 = 1
      L10_2 = 100
      L11_2 = 1
      L12_2 = L2_2.direction
      L12_2 = -L12_2
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      if L4_2 then
        L6_2 = L4_2
        L5_2 = L4_2.add_effect
        L7_2 = {}
        L8_2 = Defs
        L8_2 = L8_2.effects
        L8_2 = L8_2.by_name
        L8_2 = L8_2.HeroScorpion_teleport_end
        L7_2.def = L8_2
        L8_2 = L2_2.position
        L7_2.origin = L8_2
        L5_2(L6_2, L7_2)
      end
    end
    L5_2 = A0_2
    L4_2 = A0_2.search_camp_targets
    L6_2 = L2_2.opp_camp
    L7_2 = {}
    L7_2.enchanted = true
    L7_2.is_boss = true
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = ipairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = Engine
      L10_2 = L10_2.calc_distance_sq
      L11_2 = L9_2.position
      L12_2 = L2_2.position
      L10_2 = L10_2(L11_2, L12_2)
      L10_2 = L10_2 ^ 0.5
      L11_2 = A0_2.def
      L11_2 = L11_2.skill
      L11_2 = L11_2.script_args
      L11_2 = L11_2[1]
      if L10_2 < L11_2 then
        L11_2 = common
        L11_2 = L11_2.wraptable
        L12_2 = assert
        L13_2 = A0_2.def
        L13_2 = L13_2.skill
        L13_2 = L13_2.buff
        L12_2 = L12_2(L13_2)
        L13_2 = {}
        L15_2 = A0_2
        L14_2 = A0_2.get_arg0
        L14_2 = L14_2(L15_2)
        L13_2.time = L14_2
        L11_2 = L11_2(L12_2, L13_2)
        L13_2 = L9_2
        L12_2 = L9_2.add_buff
        L14_2 = L11_2
        L15_2 = L2_2
        L12_2(L13_2, L14_2, L15_2)
        L13_2 = L3_2
        L12_2 = L3_2.add_effect
        L14_2 = {}
        L15_2 = Defs
        L15_2 = L15_2.effects
        L15_2 = L15_2.by_name
        L15_2 = L15_2.HeroSpy_sp1_goal
        L14_2.def = L15_2
        L14_2.external = true
        L12_2(L13_2, L14_2)
      end
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroScorpion_teleport_start
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroScorpion_teleport_end
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSpy_sp1_goal
  L3_2(L4_2, L5_2)
end

L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.update
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.update = L6_1
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "activate"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1

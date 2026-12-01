local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = A1_2.relic_def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  if L3_2 > L4_2 then
    L3_2 = A1_2.triggered_counter
    L4_2 = A1_2._limit
    if L3_2 < L4_2 then
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.self_camp
  L5_2 = {}
  L5_2.summoned_check = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  if not L5_2 then
    return
  end
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = A1_2.relic_def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L8_2 = {}
  L10_2 = A1_2
  L9_2 = A1_2.get_arg0
  L9_2 = L9_2(L10_2)
  L9_2 = L9_2 * 0.01
  L8_2.HEAL_MOD = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.foreach_alive_unit
  L9_2 = L3_2.self_camp
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
  for L10_2 in L7_2, L8_2, L9_2 do
    L11_2 = Buff
    L11_2 = L11_2.create
    L12_2 = L6_2
    L13_2 = L10_2
    L14_2 = L5_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L13_2 = L10_2
    L12_2 = L10_2.add_buff
    L14_2 = L11_2
    L15_2 = L5_2
    L12_2(L13_2, L14_2, L15_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroMechanic_epic_2_pasv2_area
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L3_1 = he_relic
L4_1 = override_method
L5_1 = he_relic
L5_1 = L5_1.preload_resources
L6_1 = L2_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.preload_resources = L4_1
L3_1 = he_relic
L4_1 = override_method
L5_1 = he_relic
L5_1 = L5_1.update
L6_1 = L0_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.update = L4_1
L3_1 = he_relic
L4_1 = override_method
L5_1 = he_relic
L5_1 = L5_1.apply
L6_1 = L1_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.apply = L4_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.self_camp
  if L4_2 ~= L5_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A1_2.active_in_battle
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
      end
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L2_2.battle
  L4_2 = L2_2.direction
  L5_2 = L2_2.position
  L5_2 = L5_2[1]
  L5_2 = L4_2 * L5_2
  L6_2 = L2_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L8_2 = L2_2.opp_camp
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = Engine
    L10_2 = L10_2.calc_distance_sq
    L11_2 = L9_2.position
    L12_2 = L2_2.position
    L10_2 = L10_2(L11_2, L12_2)
    L10_2 = L10_2 ^ 0.5
    L11_2 = L9_2.position
    L11_2 = L11_2[1]
    L11_2 = L11_2 * L4_2
    if L5_2 < L11_2 then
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
        L12_2 = Buff
        L12_2 = L12_2.create
        L13_2 = L11_2
        L14_2 = L9_2
        L15_2 = L2_2
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L14_2 = L9_2
        L13_2 = L9_2.add_buff
        L15_2 = L12_2
        L16_2 = L2_2
        L13_2(L14_2, L15_2, L16_2)
      end
    end
  end
  L6_2 = L3_2.delegate
  if L6_2 then
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.DarknessShine
    L6_2.def = L7_2
    L7_2 = {}
    L8_2 = L2_2.position
    L8_2 = L8_2[1]
    L9_2 = L4_2 * 150
    L8_2 = L8_2 + L9_2
    L9_2 = L2_2.position
    L9_2 = L9_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L6_2.origin = L7_2
    L7_2 = L3_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.add_effect
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Hydra_sp2_explosion
  L3_2(L4_2, L5_2)
end

L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.preload_resources
L6_1 = L2_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.preload_resources = L4_1
L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.on_unit_die
L6_1 = L0_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.on_unit_die = L4_1
L3_1 = relic
L3_1.dead_units_count = 0
L3_1 = relic
L4_1 = {}
L5_1 = {}
L5_1.time = 0.5
L5_1.name = "wait"
L6_1 = {}
L6_1.time = 0
L6_1.name = "activate"
L6_1.on_start = L1_1
L4_1[1] = L5_1
L4_1[2] = L6_1
L3_1.stages = L4_1

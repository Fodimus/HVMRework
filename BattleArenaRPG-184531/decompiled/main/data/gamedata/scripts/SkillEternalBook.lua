local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 5

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.unit
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.get_arg0
      L2_2 = L2_2(L3_2)
      L3_2 = L1_2.attribs
      L3_2 = L3_2.HP
      L2_2 = L2_2 * L3_2
      L2_2 = L2_2 / 100
      L4_2 = A0_2
      L3_2 = A0_2.do_heal
      L5_2 = L1_2
      L6_2 = L2_2
      L7_2 = "hp"
      L8_2 = L1_2
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
      L3_2 = {}
      L4_2 = Defs
      L4_2 = L4_2.effects
      L4_2 = L4_2.by_name
      L4_2 = L4_2.heal_plus
      L3_2.def = L4_2
      L3_2.external = true
      L5_2 = L1_2
      L4_2 = L1_2.add_effect
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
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
      if L4_2 then
        L4_2 = A1_2.triggered_counter
        L5_2 = L0_1
        if L4_2 < L5_2 then
          L4_2 = L1_1
          L5_2 = A1_2
          L4_2(L5_2)
          L4_2 = A1_2.triggered_counter
          L4_2 = L4_2 + 1
          A1_2.triggered_counter = L4_2
        end
      end
      L4_2 = A1_2.active_in_battle
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
        L4_2 = A1_2.active_in_battle
        if L4_2 then
          A1_2.triggered_counter = 1
        end
      end
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L1_1
  L4_2 = A0_2
  L3_2(L4_2)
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
  L5_2 = L5_2.Leech_aura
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
L7_1 = L7_1.on_unit_die
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.on_unit_die = L6_1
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

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = 0.5

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = A1_2.active_in_battle
  if not L4_2 then
    L4_2 = L3_2.relic_ban
    if not L4_2 then
      L4_2 = ipairs
      L6_2 = L3_2
      L5_2 = L3_2.get_affected_camp
      L7_2 = L3_2.self_camp
      L5_2 = L5_2(L6_2, L7_2)
      if not L5_2 then
        L5_2 = {}
      end
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L8_2.hp
        L10_2 = L8_2.attribs
        L10_2 = L10_2.HP
        L9_2 = L9_2 / L10_2
        L10_2 = L0_1
        if L9_2 <= L10_2 and L8_2 ~= L3_2 then
          L11_2 = A1_2
          L10_2 = A1_2.activate
          L10_2(L11_2)
          L10_2 = A1_2.active_in_battle
          if L10_2 then
            A1_2.triggered_unit = L8_2
          end
          break
        end
      end
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_arg0
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.unit
  L4_2 = A0_2.triggered_unit
  if L3_2 then
    L6_2 = L3_2
    L5_2 = L3_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = {}
      L6_2 = Defs
      L6_2 = L6_2.effects
      L6_2 = L6_2.by_name
      L6_2 = L6_2.ForestPriestess_spheres_green
      L5_2.def = L6_2
      L5_2.external = true
      L7_2 = L4_2
      L6_2 = L4_2.add_effect
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
      L7_2 = A0_2
      L6_2 = A0_2.do_heal
      L8_2 = L4_2
      L9_2 = L2_2
      L10_2 = "hp"
      L11_2 = L3_2
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.ForestPriestess_spheres_green
  L3_2(L4_2, L5_2)
end

L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.update
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.update = L5_1
L4_1 = relic
L5_1 = {}
L6_1 = {}
L6_1.time = 0.5
L6_1.name = "wait"
L7_1 = {}
L7_1.time = 0
L7_1.name = "apply"
L7_1.on_start = L2_1
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1.stages = L5_1

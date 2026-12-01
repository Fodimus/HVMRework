local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = 170

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.self_camp
  L4_2 = A1_2.unit
  L4_2 = L4_2.opp_camp
  if L3_2 == L4_2 then
    L3_2 = A2_2.config
    L3_2 = L3_2.is_summoned
    if not L3_2 then
      L3_2 = A2_2.position
      A1_2.start_position = L3_2
      A1_2.origin_target = A2_2
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.start_position
  if L2_2 then
    L3_2 = A0_2.unit
    L3_2 = L3_2.battle
    L4_2 = L3_2.delegate
    if L4_2 then
      L4_2 = {}
      L5_2 = Defs
      L5_2 = L5_2.effects
      L5_2 = L5_2.by_name
      L5_2 = L5_2.Destroyer_rocket_explosion_point140
      L4_2.def = L5_2
      L4_2.origin = L2_2
      L5_2 = L3_2.delegate
      L6_2 = L5_2
      L5_2 = L5_2.add_effect
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    end
    L5_2 = A0_2
    L4_2 = A0_2.search_all_targets
    L6_2 = A0_2.unit
    L6_2 = L6_2.opp_camp
    L7_2 = {}
    L7_2.enchanted = true
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = ipairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = Engine
      L10_2 = L10_2.calc_distance_linear
      L11_2 = L9_2.position
      L12_2 = L2_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L0_1
      if L10_2 <= L11_2 then
        L11_2 = A0_2.origin_target
        if L9_2 ~= L11_2 then
          L11_2 = {}
          L12_2 = Constants
          L12_2 = L12_2.damage_type
          L12_2 = L12_2.magic
          L11_2.damage_type = L12_2
          L11_2.field = "hp"
          L12_2 = A0_2.unit
          L11_2.source = L12_2
          L13_2 = A0_2
          L12_2 = A0_2.get_arg0
          L12_2 = L12_2(L13_2)
          L11_2.amount = L12_2
          L13_2 = A0_2
          L12_2 = A0_2.do_damage
          L14_2 = L9_2
          L15_2 = L11_2
          L12_2(L13_2, L14_2, L15_2)
        end
      end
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
  L5_2 = L5_2.Destroyer_rocket_explosion_point140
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
L6_1 = L6_1.on_unit_die
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.on_unit_die = L5_1
L4_1 = relic
L5_1 = {}
L6_1 = {}
L6_1.time = 0.5
L6_1.name = "wait"
L7_1 = {}
L7_1.time = 0
L7_1.name = "activate"
L7_1.on_start = L2_1
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1.stages = L5_1

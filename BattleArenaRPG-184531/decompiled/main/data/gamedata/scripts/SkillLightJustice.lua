local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = 200

function L1_1(A0_2, A1_2)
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

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L5_2 = L2_2
  L4_2 = L2_2.check_alive_ally
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.check_alive_opponent
  L5_2 = L5_2(L6_2)
  if not L4_2 or not L5_2 then
    return
  end
  L6_2 = {}
  L7_2 = L2_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.foreach_alive_unit
  L9_2 = L2_2.self_camp
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
  for L10_2 in L7_2, L8_2, L9_2 do
    L11_2 = false
    L12_2 = ipairs
    L13_2 = L10_2.buff_list
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L16_2.def
      L17_2 = L17_2.id
      if L17_2 ~= 30 then
        L17_2 = L16_2.def
        L17_2 = L17_2.id
        if L17_2 ~= 373 then
          L17_2 = L16_2.def
          L17_2 = L17_2.id
          if L17_2 ~= 406 then
            goto lbl_36
          end
        end
      end
      L11_2 = true
      ::lbl_36::
    end
    L12_2 = L10_2.config
    L12_2 = L12_2.relic_untargetable
    if not L12_2 then
      L12_2 = L10_2.config
      L12_2 = L12_2.is_summoned
      if not L12_2 and not L11_2 then
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L6_2
        L14_2 = L10_2
        L12_2(L13_2, L14_2)
      end
    end
  end
  L7_2 = #L6_2
  if L7_2 == 0 then
    return
  end
  L8_2 = A0_2
  L7_2 = A0_2.get_random_target
  L9_2 = L6_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L10_2 = A0_2
  L9_2 = A0_2.do_heal
  L11_2 = L7_2
  L12_2 = L7_2.attribs
  L12_2 = L12_2.HP
  L13_2 = "hp"
  L14_2 = L2_2
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L10_2 = L7_2
  L9_2 = L7_2.add_effect
  L11_2 = {}
  L12_2 = Defs
  L12_2 = L12_2.effects
  L12_2 = L12_2.by_name
  L12_2 = L12_2.heal_plus
  L11_2.def = L12_2
  L9_2(L10_2, L11_2)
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
  L11_2 = L2_2
  L10_2 = L2_2.get_affected_camp
  L12_2 = L2_2.opp_camp
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = ipairs
  L12_2 = L10_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = Engine
    L16_2 = L16_2.calc_distance_sq
    L17_2 = L15_2.position
    L18_2 = L7_2.position
    L16_2 = L16_2(L17_2, L18_2)
    L16_2 = L16_2 ^ 0.5
    L17_2 = L0_1
    if L16_2 < L17_2 then
      L18_2 = L15_2
      L17_2 = L15_2.take_damage
      L19_2 = L9_2
      L17_2 = L17_2(L18_2, L19_2)
      if L17_2 then
        L19_2 = L15_2
        L18_2 = L15_2.add_effect
        L20_2 = {}
        L21_2 = Defs
        L21_2 = L21_2.effects
        L21_2 = L21_2.by_name
        L21_2 = L21_2.Flame_sp1
        L20_2.def = L21_2
        L18_2(L19_2, L20_2)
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
  L5_2 = L5_2.Flame_sp1
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.heal_plus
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
L6_1 = L6_1.on_die
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.on_die = L5_1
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

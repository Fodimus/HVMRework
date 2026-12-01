local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.self_camp
  L4_2 = A2_2.self_camp
  if L3_2 ~= L4_2 then
    L3_2 = relic
    L3_2 = L3_2.active_in_battle
    if not L3_2 then
      L3_2 = relic
      L3_2.trigger_unit = A2_2
      L3_2 = relic
      L4_2 = L3_2
      L3_2 = L3_2.activate
      L3_2(L4_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.handle_unit_ult_casting_event
    L5_2 = L0_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.handle_unit_ult_casting_event = L3_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.trigger_unit
  if L3_2 then
    L3_2 = {}
    L4_2 = Constants
    L4_2 = L4_2.damage_type
    L4_2 = L4_2.holy
    L3_2.damage_type = L4_2
    L3_2.field = "hp"
    L3_2.source = L2_2
    L4_2 = A0_2.trigger_unit
    L4_2 = L4_2.hp
    L6_2 = A0_2
    L5_2 = A0_2.get_arg0
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2 * L5_2
    L4_2 = L4_2 * 0.01
    L3_2.amount = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.do_damage
    L6_2 = A0_2.trigger_unit
    L7_2 = L3_2
    L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 then
      L6_2 = A0_2.trigger_unit
      L7_2 = L6_2
      L6_2 = L6_2.add_effect
      L8_2 = {}
      L9_2 = Defs
      L9_2 = L9_2.effects
      L9_2 = L9_2.by_name
      L9_2 = L9_2.BossHeroShaman_ring
      L8_2.def = L9_2
      L8_2.external = true
      L8_2.loop_off = true
      L6_2(L7_2, L8_2)
      if L5_2 and 0 < L5_2 then
        L7_2 = A0_2
        L6_2 = A0_2.do_heal
        L8_2 = L2_2
        L9_2 = L5_2
        L10_2 = "hp"
        L11_2 = L2_2
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
        L7_2 = L2_2
        L6_2 = L2_2.add_effect
        L8_2 = {}
        L9_2 = Defs
        L9_2 = L9_2.effects
        L9_2 = L9_2.by_name
        L9_2 = L9_2.heal_plus
        L8_2.def = L9_2
        L8_2.external = true
        L6_2(L7_2, L8_2)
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
  L5_2 = L5_2.BossHeroShaman_ring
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
L6_1 = L6_1.apply_start_change
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.apply_start_change = L5_1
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

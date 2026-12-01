local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  if L2_2 then
    L2_2 = relic
    L2_2 = L2_2.active_in_battle
    if not L2_2 then
      L2_2 = relic
      L3_2 = L2_2
      L2_2 = L2_2.activate
      L2_2(L3_2)
      return
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    L4_2 = override_method
    L5_2 = L2_2.manual_skill
    L5_2 = L5_2.finish
    L6_2 = L0_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.delay_target
  if L3_2 then
    L3_2 = relic
    L3_2 = L3_2.delay_target
    L4_2 = L3_2
    L3_2 = L3_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.HeroAngel_explosion_atk2
    L5_2.def = L6_2
    L3_2(L4_2, L5_2)
    L3_2 = relic
    L4_2 = L3_2
    L3_2 = L3_2.search_all_targets
    L5_2 = A1_2.opp_camp
    L6_2 = {}
    L6_2.enchanted = true
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = {}
    L5_2 = Constants
    L5_2 = L5_2.damage_type
    L5_2 = L5_2.holy
    L4_2.damage_type = L5_2
    L4_2.field = "hp"
    L4_2.source = A1_2
    L5_2 = relic
    L6_2 = L5_2
    L5_2 = L5_2.get_arg0
    L5_2 = L5_2(L6_2)
    L4_2.amount = L5_2
    L5_2 = ipairs
    L6_2 = L3_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = Engine
      L10_2 = L10_2.calc_distance_sq
      L11_2 = L9_2.position
      L12_2 = relic
      L12_2 = L12_2.delay_target
      L12_2 = L12_2.position
      L10_2 = L10_2(L11_2, L12_2)
      L10_2 = L10_2 ^ 0.5
      L11_2 = relic
      L11_2 = L11_2.def
      L11_2 = L11_2.skill
      L11_2 = L11_2.script_args
      L11_2 = L11_2[2]
      if L10_2 < L11_2 then
        L11_2 = relic
        L12_2 = L11_2
        L11_2 = L11_2.do_damage
        L13_2 = L9_2
        L14_2 = L4_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
    L5_2 = relic
    L5_2.delay_target = nil
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.p_relic
  L3_2 = A1_2.unit
  L2_2.delay_target = L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.do_delay_damage
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L6_2 = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = #L3_2
  if L4_2 == 0 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = Buff
  L6_2 = L6_2.create
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L8_2 = L4_2
  L9_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L6_2.p_relic = A0_2
  L7_2 = override_method
  L8_2 = L6_2.on_removed
  L9_2 = L3_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_removed = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L2_2
  L7_2(L8_2, L9_2, L10_2)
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
  L5_2 = L5_2.HeroAngel_explosion_atk2
  L3_2(L4_2, L5_2)
end

L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.apply_start_change
L9_1 = L1_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply_start_change = L7_1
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

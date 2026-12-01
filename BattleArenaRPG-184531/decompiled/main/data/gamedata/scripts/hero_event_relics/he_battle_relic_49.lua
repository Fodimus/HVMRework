local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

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

function L1_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2
  L5_2 = A4_2.field
  if not L5_2 then
    L5_2 = "hp"
  end
  if L5_2 == "hp" and 0 < A2_2 then
    L6_2 = A1_2.bonus_dmg
    A2_2 = A2_2 + L6_2
  end
  return A2_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
  L7_2 = A1_2
  L6_2 = A1_2.get_affected_camp
  L8_2 = L5_2.opp_camp
  L9_2 = {}
  L9_2.enchanted = true
  L9_2.is_summoned = true
  L9_2.is_boss = true
  L10_2 = Constants
  L10_2 = L10_2.unit_type
  L10_2 = L10_2.hero
  L9_2.unit_type = L10_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = A1_2
  L7_2 = A1_2.get_random_target
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L9_2 = A1_2
    L8_2 = A1_2.get_affected_camp
    L10_2 = L5_2.opp_camp
    L11_2 = {}
    L11_2.enchanted = true
    L11_2.is_summoned = true
    L11_2.is_boss = true
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = A1_2
    L9_2 = A1_2.get_random_target
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L7_2 = L9_2
  end
  if L7_2 then
    L8_2 = Buff
    L8_2 = L8_2.create
    L9_2 = A1_2.relic_def
    L9_2 = L9_2.skill
    L9_2 = L9_2.buff
    L10_2 = L7_2
    L11_2 = L5_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = A1_2
    L9_2 = A1_2.get_arg0
    L9_2 = L9_2(L10_2)
    L8_2.bonus_dmg = L9_2
    L9_2 = override_method
    L10_2 = L8_2.on_count_damaged
    L11_2 = L1_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.on_count_damaged = L9_2
    L10_2 = L7_2
    L9_2 = L7_2.add_buff
    L11_2 = L8_2
    L12_2 = L5_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if L9_2 then
      L10_2 = L7_2
      L9_2 = L7_2.add_effect
      L11_2 = {}
      L12_2 = Defs
      L12_2 = L12_2.effects
      L12_2 = L12_2.by_name
      L12_2 = L12_2.Dawn_grenade_explosion
      L11_2.def = L12_2
      L11_2.external = true
      L9_2(L10_2, L11_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Damnation_mark
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Dawn_grenade_explosion
  L3_2(L4_2, L5_2)
end

L4_1 = he_relic
L5_1 = override_method
L6_1 = he_relic
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = he_relic
L5_1 = override_method
L6_1 = he_relic
L6_1 = L6_1.update
L7_1 = L0_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.update = L5_1
L4_1 = he_relic
L5_1 = override_method
L6_1 = he_relic
L6_1 = L6_1.apply
L7_1 = L2_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.apply = L5_1

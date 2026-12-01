local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = {}
  L3_2 = Constants
  L3_2 = L3_2.damage_type
  L3_2 = L3_2.holy
  L2_2.damage_type = L3_2
  L2_2.field = "hp"
  L3_2 = A0_2.source
  L2_2.source = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_arg0
  L3_2 = L3_2(L4_2)
  L2_2.amount = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.do_damage
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.HeroBear_sp2_goal
    L5_2.def = L6_2
    L5_2.external = true
    L3_2(L4_2, L5_2)
  end
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  return L3_2(L4_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.opp_camp
  L5_2 = {}
  L5_2.summoned_check = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L5_2 = table
  L5_2 = L5_2.remove
  L6_2 = L2_2
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = L0_1
  L6_2 = A1_2
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = A1_2.relic_def
    L5_2 = L5_2.skill
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L6_2 = 1
    L7_2 = L5_2
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L11_2 = A1_2
      L10_2 = A1_2.get_random_target
      L12_2 = L2_2
      L10_2, L11_2 = L10_2(L11_2, L12_2)
      if not L10_2 then
        return
      end
      L12_2 = table
      L12_2 = L12_2.remove
      L13_2 = L2_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
      L12_2 = L0_1
      L13_2 = A1_2
      L14_2 = L10_2
      L12_2(L13_2, L14_2)
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A1_2
    L4_2 = A1_2.activate
    L4_2(L5_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroBear_sp2_goal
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
L6_1 = L6_1.on_unit_die
L7_1 = L2_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.on_unit_die = L5_1
L4_1 = he_relic
L5_1 = override_method
L6_1 = he_relic
L6_1 = L6_1.apply
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.apply = L5_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 10
L1_1 = 3

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.opp_camp
  L4_2 = {}
  L4_2.summoned_check = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L2_2[L7_2] = true
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_affected_camp
  L5_2 = A0_2.opp_camp
  L6_2 = {}
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = common
  L4_2 = L4_2.filter
  L5_2 = L3_2
  
  function L6_2(A0_3)
    local L1_3
    L1_3 = L2_2[A0_3]
    L1_3 = not L1_3
    return L1_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = nil
  L5_2 = nil
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.holy
  L6_2.damage_type = L7_2
  L6_2.field = "hp"
  L7_2 = A0_2.source
  L6_2.source = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.amount = L7_2
  L7_2 = 1
  L8_2 = L1_1
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L1_2[1]
    if L11_2 then
      L12_2 = A0_2
      L11_2 = A0_2.get_random_target
      L13_2 = L1_2
      L11_2, L12_2 = L11_2(L12_2, L13_2)
      L5_2 = L12_2
      L4_2 = L11_2
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = L1_2
      L13_2 = L5_2
      L11_2(L12_2, L13_2)
    else
      L12_2 = A0_2
      L11_2 = A0_2.get_random_target
      L13_2 = L3_2
      L11_2, L12_2 = L11_2(L12_2, L13_2)
      L5_2 = L12_2
      L4_2 = L11_2
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = L3_2
      L13_2 = L5_2
      L11_2(L12_2, L13_2)
    end
    if not L4_2 then
      return
    else
      L12_2 = A0_2
      L11_2 = A0_2.do_damage
      L13_2 = L4_2
      L14_2 = L6_2
      L11_2(L12_2, L13_2, L14_2)
      L12_2 = L4_2
      L11_2 = L4_2.add_effect
      L13_2 = {}
      L14_2 = Defs
      L14_2 = L14_2.effects
      L14_2 = L14_2.by_name
      L14_2 = L14_2.hit
      L13_2.def = L14_2
      L13_2.external = true
      L11_2(L12_2, L13_2)
    end
  end
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.self_camp
  L4_2 = {}
  L4_2.summoned_check = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L2_2[L7_2] = true
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_affected_camp
  L5_2 = A0_2.self_camp
  L6_2 = {}
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = common
  L4_2 = L4_2.filter
  L5_2 = L3_2
  
  function L6_2(A0_3)
    local L1_3
    L1_3 = L2_2[A0_3]
    L1_3 = not L1_3
    return L1_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = nil
  L5_2 = nil
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = A0_2.relic_def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L8_2 = {}
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2 = L9_2(L10_2)
  L8_2.shield_value = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 1
  L8_2 = L1_1
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L1_2[1]
    if L11_2 then
      L12_2 = A0_2
      L11_2 = A0_2.get_random_target
      L13_2 = L1_2
      L11_2, L12_2 = L11_2(L12_2, L13_2)
      L5_2 = L12_2
      L4_2 = L11_2
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = L1_2
      L13_2 = L5_2
      L11_2(L12_2, L13_2)
    else
      L12_2 = A0_2
      L11_2 = A0_2.get_random_target
      L13_2 = L3_2
      L11_2, L12_2 = L11_2(L12_2, L13_2)
      L5_2 = L12_2
      L4_2 = L11_2
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = L3_2
      L13_2 = L5_2
      L11_2(L12_2, L13_2)
    end
    if not L4_2 then
      return
    else
      L11_2 = Buff
      L11_2 = L11_2.create
      L12_2 = L6_2
      L13_2 = L4_2
      L14_2 = A0_2.source
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L13_2 = L4_2
      L12_2 = L4_2.add_buff
      L14_2 = L11_2
      L15_2 = A0_2.source
      L12_2(L13_2, L14_2, L15_2)
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.battle
  L3_2 = L2_2.delegate
  if L3_2 then
    L3_2 = {}
    L4_2 = Defs
    L4_2 = L4_2.effects
    L4_2 = L4_2.by_name
    L4_2 = L4_2.GnomeBerserk_explosion2_ult
    L3_2.def = L4_2
    L4_2 = {}
    L5_2 = L2_2.stage_rect
    L5_2 = L5_2.maxX
    L5_2 = L5_2 * 0.5
    L6_2 = 0
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.origin = L4_2
    L4_2 = L2_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
  L3_2 = L2_1
  L4_2 = A1_2
  L3_2(L4_2)
  L3_2 = L3_1
  L4_2 = A1_2
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = L0_1
  if L3_2 > L4_2 then
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.GnomeBerserk_explosion2_ult
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.hit
  L3_2(L4_2, L5_2)
end

L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.update
L10_1 = L5_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.apply
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply = L8_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 15

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.self_camp
  L4_2 = {}
  L4_2.summoned_check = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_random_target
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  if not L4_2 then
    return
  end
  L5_2 = L4_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = L4_2.opp_camp
  L7_2 = -L7_2
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L10_2 = L8_2
    L9_2 = L8_2.remove_negative_buffs
    L9_2(L10_2)
    L9_2 = common
    L9_2 = L9_2.wraptable
    L10_2 = assert
    L11_2 = A0_2.relic_def
    L11_2 = L11_2.skill
    L11_2 = L11_2.buff
    L10_2 = L10_2(L11_2)
    L11_2 = {}
    L12_2 = L8_2.attribs
    L12_2 = L12_2.PHYSICAL_DAMAGE
    L14_2 = A0_2
    L13_2 = A0_2.get_arg0
    L13_2 = L13_2(L14_2)
    L12_2 = L12_2 * L13_2
    L12_2 = L12_2 * 0.01
    L11_2.PHYSICAL_DAMAGE = L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = Buff
    L10_2 = L10_2.create
    L11_2 = L9_2
    L12_2 = L8_2
    L13_2 = L4_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L12_2 = L8_2
    L11_2 = L8_2.add_buff
    L13_2 = L10_2
    L14_2 = L4_2
    L11_2(L12_2, L13_2, L14_2)
    L12_2 = L8_2
    L11_2 = L8_2.add_effect
    L13_2 = {}
    L14_2 = Defs
    L14_2 = L14_2.effects
    L14_2 = L14_2.by_name
    L14_2 = L14_2.AccFang_hit
    L13_2.def = L14_2
    L13_2.external = true
    L11_2(L12_2, L13_2)
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.tick_time = 0
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = L0_1
  if L3_2 > L4_2 then
    L3_2 = A1_2.active_in_battle
    if L3_2 then
      L3_2 = L1_1
      L4_2 = A1_2
      L3_2(L4_2)
    else
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
    end
    L3_2 = A1_2.tick_time
    L4_2 = L0_1
    L3_2 = L3_2 - L4_2
    A1_2.tick_time = L3_2
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = Constants
  L4_2 = L4_2.camp
  L4_2 = L4_2.both
  L5_2 = {}
  L5_2.summoned_check = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L7_2 = L5_2
  L6_2 = L5_2.is_alive
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    return
  end
  L6_2 = L1_1
  L7_2 = A1_2
  L6_2(L7_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.AccFang_hit
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2._limit = nil
end

L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.preload_resources
L10_1 = L5_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.apply_start_changes
L10_1 = L2_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply_start_changes = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.update
L10_1 = L3_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.put_in_battle
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.put_in_battle = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.apply
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply = L8_1

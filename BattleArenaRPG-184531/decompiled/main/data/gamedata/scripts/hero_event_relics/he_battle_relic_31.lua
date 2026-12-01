local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 31
L1_1 = 15

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = common
  L2_2 = L2_2.wraptable
  L3_2 = Defs
  L3_2 = L3_2.buffs
  L3_2 = L3_2.by_id
  L4_2 = L0_1
  L3_2 = L3_2[L4_2]
  L4_2 = {}
  L5_2 = A1_2.relic_def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L4_2.time = L5_2
  L6_2 = A1_2
  L5_2 = A1_2.get_arg0
  L5_2 = L5_2(L6_2)
  L4_2.shield_value = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_affected_camp
  L5_2 = A1_2.self_camp
  L6_2 = {}
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = L2_2
    L11_2 = L8_2
    L12_2 = A1_2.source
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = L8_2
    L10_2 = L8_2.add_buff
    L12_2 = L9_2
    L13_2 = A1_2.source
    L10_2(L11_2, L12_2, L13_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = L1_1
  if L3_2 > L4_2 then
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2._limit = nil
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Druid_shield
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.MonsBug_explosion
  L3_2(L4_2, L5_2)
end

L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.update
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.apply
L9_1 = L2_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply = L7_1
L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.put_in_battle
L9_1 = L4_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.put_in_battle = L7_1

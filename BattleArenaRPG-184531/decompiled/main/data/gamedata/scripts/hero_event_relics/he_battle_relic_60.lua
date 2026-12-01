local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.self_camp
  L4_2 = A2_2.self_camp
  if L3_2 ~= L4_2 then
    L3_2 = he_relic
    L3_2 = L3_2.active_in_battle
    if not L3_2 then
      L3_2 = he_relic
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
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
  if L5_2 then
    L6_2 = override_method
    L7_2 = L5_2.handle_unit_ult_casting_event
    L8_2 = L0_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.handle_unit_ult_casting_event = L6_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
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
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L7_2 = A1_2
  L6_2 = A1_2.get_affected_camp
  L8_2 = L5_2.opp_camp
  L8_2 = -L8_2
  L9_2 = {}
  L9_2.summoned_check = true
  L9_2.enchanted = true
  L9_2.is_boss = true
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = assert
  L9_2 = A1_2.relic_def
  L9_2 = L9_2.skill
  L9_2 = L9_2.buff
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L11_2 = A1_2
  L10_2 = A1_2.get_arg0
  L10_2 = L10_2(L11_2)
  L9_2.shield_value = L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L9_2 = A1_2.relic_def
  L9_2 = L9_2.skill
  L9_2 = L9_2.script_args
  L9_2 = L9_2[1]
  L8_2 = L8_2[L9_2]
  L9_2 = ipairs
  L10_2 = L6_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = Buff
    L14_2 = L14_2.create
    L15_2 = L7_2
    L16_2 = L13_2
    L17_2 = L5_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L16_2 = L13_2
    L15_2 = L13_2.add_buff
    L17_2 = L14_2
    L18_2 = L5_2
    L15_2(L16_2, L17_2, L18_2)
    L15_2 = Buff
    L15_2 = L15_2.create
    L16_2 = L8_2
    L17_2 = L13_2
    L18_2 = L5_2
    L15_2 = L15_2(L16_2, L17_2, L18_2)
    L14_2 = L15_2
    L16_2 = L13_2
    L15_2 = L13_2.add_buff
    L17_2 = L14_2
    L18_2 = L5_2
    L15_2(L16_2, L17_2, L18_2)
    L16_2 = L13_2
    L15_2 = L13_2.add_effect
    L17_2 = {}
    L18_2 = Defs
    L18_2 = L18_2.effects
    L18_2 = L18_2.by_name
    L18_2 = L18_2.HeroHorus_aura_atk3
    L17_2.def = L18_2
    L17_2.external = true
    L17_2.loop_off = true
    L15_2(L16_2, L17_2)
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
  L5_2 = L5_2.HeroHorus_aura_atk3
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Lightning_sp2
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
L6_1 = L6_1.apply_start_changes
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.apply_start_changes = L5_1
L4_1 = he_relic
L5_1 = override_method
L6_1 = he_relic
L6_1 = L6_1.apply
L7_1 = L2_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.apply = L5_1

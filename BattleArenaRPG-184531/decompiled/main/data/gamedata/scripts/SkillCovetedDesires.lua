local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 3

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.def
  L2_2 = L2_2.role
  L3_2 = 3
  L4_2 = Constants
  L4_2 = L4_2.unit_role
  L4_2 = L4_2.killer
  if L2_2 ~= L4_2 then
    L4_2 = Constants
    L4_2 = L4_2.unit_role
    L4_2 = L4_2.support
    if L2_2 ~= L4_2 then
      goto lbl_62
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.search_camp_targets
  L6_2 = L1_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L7_2.is_boss = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = {}
  L6_2 = Constants
  L6_2 = L6_2.damage_type
  L6_2 = L6_2.holy
  L5_2.damage_type = L6_2
  L5_2.field = "hp"
  L5_2.source = L1_2
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.amount = L6_2
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = L3_2
  L8_2 = #L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 1
  L8_2 = L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = A0_2
    L11_2 = A0_2.get_random_target
    L13_2 = L4_2
    L11_2, L12_2 = L11_2(L12_2, L13_2)
    L14_2 = A0_2
    L13_2 = A0_2.do_damage
    L15_2 = L11_2
    L16_2 = L5_2
    L13_2(L14_2, L15_2, L16_2)
    L14_2 = L11_2
    L13_2 = L11_2.add_effect
    L15_2 = {}
    L16_2 = Defs
    L16_2 = L16_2.effects
    L16_2 = L16_2.by_name
    L16_2 = L16_2.HeroElemental_rare_1_ult_exp
    L15_2.def = L16_2
    L13_2(L14_2, L15_2)
    L13_2 = table
    L13_2 = L13_2.remove
    L14_2 = L4_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  goto lbl_109
  ::lbl_62::
  L4_2 = Constants
  L4_2 = L4_2.unit_role
  L4_2 = L4_2.doctor
  if L2_2 ~= L4_2 then
    L4_2 = Constants
    L4_2 = L4_2.unit_role
    L4_2 = L4_2.tank
    if L2_2 ~= L4_2 then
      goto lbl_109
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.search_all_targets
  L6_2 = L1_2.opp_camp
  L6_2 = -L6_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = L3_2
  L7_2 = #L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 1
  L7_2 = L5_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L11_2 = A0_2
    L10_2 = A0_2.get_random_target
    L12_2 = L4_2
    L10_2, L11_2 = L10_2(L11_2, L12_2)
    L13_2 = A0_2
    L12_2 = A0_2.do_heal
    L14_2 = L10_2
    L16_2 = A0_2
    L15_2 = A0_2.get_arg0
    L15_2 = L15_2(L16_2)
    L16_2 = "hp"
    L17_2 = L1_2
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
    L13_2 = L10_2
    L12_2 = L10_2.add_effect
    L14_2 = {}
    L15_2 = Defs
    L15_2 = L15_2.effects
    L15_2 = L15_2.by_name
    L15_2 = L15_2.HeroElemental_epic_1_atk3_exp
    L14_2.def = L15_2
    L12_2(L13_2, L14_2)
    L12_2 = table
    L12_2 = L12_2.remove
    L13_2 = L4_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  ::lbl_109::
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  L2_2 = L2_2.active_in_battle
  if not L2_2 then
    L2_2 = relic
    L3_2 = L2_2
    L2_2 = L2_2.activate
    L2_2(L3_2)
    L2_2 = relic
    L2_2.trigger_counter = 1
    return
  end
  L2_2 = relic
  L2_2 = L2_2.trigger_counter
  L3_2 = L0_1
  if L2_2 >= L3_2 then
    return
  end
  L2_2 = L1_1
  L3_2 = relic
  L2_2(L3_2)
  L2_2 = relic
  L3_2 = relic
  L3_2 = L3_2.trigger_counter
  L3_2 = L3_2 + 1
  L2_2.trigger_counter = L3_2
end

function L3_1(A0_2, A1_2)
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
    L6_2 = L2_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L1_1
  L4_2 = A0_2
  L3_2(L4_2)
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
  L5_2 = L5_2.HeroElemental_rare_1_ult_exp
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroElemental_epic_1_atk3_exp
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
L9_1 = L3_1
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

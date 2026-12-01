local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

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

function L2_1(A0_2, A1_2, A2_2)
  return A2_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A4_2.field
  if not L5_2 then
    L5_2 = "hp"
  end
  if L5_2 ~= "hp" then
    return A2_2
  end
  L6_2 = A1_2.unit
  if 0 < A2_2 then
    L7_2 = 1
    if L7_2 then
      goto lbl_15
    end
  end
  L7_2 = 0
  ::lbl_15::
  L8_2 = A1_2.shield
  L8_2 = L8_2 - L7_2
  A1_2.shield = L8_2
  L8_2 = A1_2.shield
  if L8_2 <= 0 then
    L9_2 = L6_2
    L8_2 = L6_2.remove_buff
    L10_2 = A1_2
    L8_2(L9_2, L10_2)
    return L7_2
  end
  return L7_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L5_2 = -L5_2
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L5_2 = L5_2[L6_2]
  L6_2 = {}
  L6_2.name = "SkillReaperFeather_uncontrol"
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L6_2.time = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 ~= L2_2 then
      L11_2 = L9_2
      L10_2 = L9_2.add_effect
      L12_2 = {}
      L13_2 = Defs
      L13_2 = L13_2.effects
      L13_2 = L13_2.by_name
      L13_2 = L13_2.HeroBard_epic_5_sp1_goal
      L12_2.def = L13_2
      L12_2.loop_off = true
      L10_2(L11_2, L12_2)
      L10_2 = common
      L10_2 = L10_2.wraptable
      L11_2 = assert
      L12_2 = A0_2.def
      L12_2 = L12_2.skill
      L12_2 = L12_2.buff
      L11_2 = L11_2(L12_2)
      L12_2 = {}
      L14_2 = A0_2
      L13_2 = A0_2.get_arg0
      L13_2 = L13_2(L14_2)
      L12_2.shield_value = L13_2
      L12_2.not_need_mod = true
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = Buff
      L11_2 = L11_2.create
      L12_2 = L10_2
      L13_2 = L9_2
      L14_2 = L2_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = override_method
      L13_2 = L11_2.on_count_damaged
      L14_2 = L3_1
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.on_count_damaged = L12_2
      L12_2 = override_method
      L13_2 = L11_2.on_damaged
      L14_2 = L2_1
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.on_damaged = L12_2
      L13_2 = A0_2
      L12_2 = A0_2.apply_buff
      L14_2 = L9_2
      L15_2 = L11_2
      L12_2(L13_2, L14_2, L15_2)
      L12_2 = Buff
      L12_2 = L12_2.create
      L13_2 = L4_2
      L14_2 = L9_2
      L15_2 = L2_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L11_2 = L12_2
      L13_2 = A0_2
      L12_2 = A0_2.apply_buff
      L14_2 = L9_2
      L15_2 = L11_2
      L12_2(L13_2, L14_2, L15_2)
    end
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroBard_epic_5_sp1_goal
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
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

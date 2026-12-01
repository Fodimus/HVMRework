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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.trigger_unit
  L4_2 = L3_2
  L3_2 = L3_2.remove_invincibility_buff
  L3_2(L4_2)
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = assert
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.time = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.search_camp_targets
  L6_2 = A0_2.unit
  L6_2 = L6_2.opp_camp
  L7_2 = {}
  L7_2.enchanted = true
  L7_2.is_summoned = true
  L7_2.is_boss = true
  L8_2 = Constants
  L8_2 = L8_2.unit_type
  L8_2 = L8_2.hero
  L7_2.unit_type = L8_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2[1]
  if not L5_2 then
    return
  end
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Engine
    L10_2 = L10_2.calc_distance_sq
    L11_2 = L9_2.position
    L12_2 = A0_2.trigger_unit
    L12_2 = L12_2.position
    L10_2 = L10_2(L11_2, L12_2)
    L10_2 = L10_2 ^ 0.5
    L11_2 = A0_2.def
    L11_2 = L11_2.skill
    L11_2 = L11_2.script_args
    L11_2 = L11_2[1]
    if L10_2 < L11_2 then
      L11_2 = Buff
      L11_2 = L11_2.create
      L12_2 = L3_2
      L13_2 = L9_2
      L14_2 = L2_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L13_2 = L9_2
      L12_2 = L9_2.add_buff
      L14_2 = L11_2
      L15_2 = L2_2
      L12_2(L13_2, L14_2, L15_2)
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
  L5_2 = L5_2.HeroApprentice_sp3_aura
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

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    if L8_2 ~= L2_2 then
      L10_2 = L8_2
      L9_2 = L8_2.add_effect
      L11_2 = {}
      L12_2 = Defs
      L12_2 = L12_2.effects
      L12_2 = L12_2.by_name
      L12_2 = L12_2.HeroBard_epic_5_sp1_goal
      L11_2.def = L12_2
      L11_2.loop_off = true
      L9_2(L10_2, L11_2)
      L9_2 = common
      L9_2 = L9_2.wraptable
      L10_2 = assert
      L11_2 = A0_2.def
      L11_2 = L11_2.skill
      L11_2 = L11_2.buff
      L10_2 = L10_2(L11_2)
      L11_2 = {}
      L13_2 = A0_2
      L12_2 = A0_2.get_arg0
      L12_2 = L12_2(L13_2)
      L11_2.shield_value = L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = Buff
      L10_2 = L10_2.create
      L11_2 = L9_2
      L12_2 = L8_2
      L13_2 = L2_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L12_2 = A0_2
      L11_2 = A0_2.apply_buff
      L13_2 = L8_2
      L14_2 = L10_2
      L11_2(L12_2, L13_2, L14_2)
      L11_2 = Buff
      L11_2 = L11_2.create
      L12_2 = Defs
      L12_2 = L12_2.buffs
      L12_2 = L12_2.by_id
      L13_2 = A0_2.def
      L13_2 = L13_2.skill
      L13_2 = L13_2.script_args
      L13_2 = L13_2[2]
      L12_2 = L12_2[L13_2]
      L13_2 = L8_2
      L14_2 = L2_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L10_2 = L11_2
      L12_2 = A0_2
      L11_2 = A0_2.apply_buff
      L13_2 = L8_2
      L14_2 = L10_2
      L11_2(L12_2, L13_2, L14_2)
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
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

L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.preload_resources
L6_1 = L2_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.preload_resources = L4_1
L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.update
L6_1 = L0_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.update = L4_1
L3_1 = relic
L4_1 = {}
L5_1 = {}
L5_1.time = 0.5
L5_1.name = "wait"
L6_1 = {}
L6_1.time = 0
L6_1.name = "activate"
L6_1.on_start = L1_1
L4_1[1] = L5_1
L4_1[2] = L6_1
L3_1.stages = L4_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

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
  L5_2 = relic
  L5_2 = L5_2.def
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

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.caster
  L4_2 = A1_2.unit
  L4_2 = L4_2.mp
  if 0 < L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.take_heal
      L6_2 = A1_2.unit
      L6_2 = L6_2.mp
      L7_2 = "mp"
      L8_2 = L3_2
      L4_2(L5_2, L6_2, L7_2, L8_2)
      L4_2 = A1_2.unit
      L4_2.mp = 0
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = assert
  L8_2 = A0_2.def
  L8_2 = L8_2.skill
  L8_2 = L8_2.buff
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2 = L9_2(L10_2)
  L8_2.time = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = Buff
  L7_2 = L7_2.create
  L8_2 = L6_2
  L9_2 = L4_2
  L10_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.update
  L10_2 = L1_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L9_2 = L4_2
  L8_2 = L4_2.add_buff
  L10_2 = L7_2
  L11_2 = L2_2
  L8_2(L9_2, L10_2, L11_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroHeartbreaker_heart
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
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
L6_1 = L6_1.update
L7_1 = L0_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.update = L5_1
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

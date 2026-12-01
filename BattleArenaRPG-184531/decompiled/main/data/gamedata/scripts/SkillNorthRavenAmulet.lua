local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = {}
L1_1 = "stun"
L2_1 = "immoblilize"
L3_1 = "silence"
L4_1 = "disarm"
L5_1 = "enchanted"
L0_1[1] = L1_1
L0_1[2] = L2_1
L0_1[3] = L3_1
L0_1[4] = L4_1
L0_1[5] = L5_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_boss = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  L4_2 = L1_2.battle
  L4_2 = L4_2.rand
  L5_2 = 1
  L6_2 = L3_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = A0_2
    L9_2 = A0_2.get_random_target
    L11_2 = L2_2
    L9_2, L10_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L12_2 = L9_2
      L11_2 = L9_2.is_alive
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L12_2 = L4_2
        L11_2 = L4_2.random
        L13_2 = 1
        L14_2 = 5
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L12_2 = common
        L12_2 = L12_2.wraptable
        L13_2 = assert
        L14_2 = A0_2.def
        L14_2 = L14_2.skill
        L14_2 = L14_2.buff
        L13_2 = L13_2(L14_2)
        L14_2 = {}
        L15_2 = {}
        L16_2 = L0_1[L11_2]
        L15_2[1] = L16_2
        L14_2.control_effects = L15_2
        L16_2 = A0_2
        L15_2 = A0_2.get_arg0
        L15_2 = L15_2(L16_2)
        L14_2.time = L15_2
        L14_2.not_need_mod = true
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = Buff
        L13_2 = L13_2.create
        L14_2 = L12_2
        L15_2 = L9_2
        L16_2 = L1_2
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L15_2 = L9_2
        L14_2 = L9_2.add_buff
        L16_2 = L13_2
        L17_2 = L1_2
        L14_2(L15_2, L16_2, L17_2)
      end
    end
    L11_2 = table
    L11_2 = L11_2.remove
    L12_2 = L2_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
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
  L5_2 = A1_2.tick_time
  if L5_2 then
    L5_2 = A1_2.tick_time
    L5_2 = L5_2 + A2_2
    A1_2.tick_time = L5_2
    L5_2 = A1_2.tick_time
    L6_2 = A1_2.def
    L6_2 = L6_2.skill
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    if L5_2 >= L6_2 then
      L5_2 = A1_2.unit
      L6_2 = L5_2
      L5_2 = L5_2.is_alive
      L5_2 = L5_2(L6_2)
      if not L5_2 then
        A1_2.update_all_time = false
        return
      else
        L5_2 = L1_1
        L6_2 = A1_2
        L5_2(L6_2)
      end
      L5_2 = A1_2.tick_time
      L6_2 = A1_2.def
      L6_2 = L6_2.skill
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L5_2 = L5_2 - L6_2
      A1_2.tick_time = L5_2
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.tick_time = 0
  L2_2 = L1_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroDeathAngel_epic_2_sp2_goal
  L3_2(L4_2, L5_2)
end

L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.update
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.update = L6_1
L5_1 = relic
L5_1.update_all_time = true
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "apply"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1

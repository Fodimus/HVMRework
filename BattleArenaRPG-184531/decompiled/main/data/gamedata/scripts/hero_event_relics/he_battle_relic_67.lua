local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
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
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L6_2 = A0_2
  L5_2 = A0_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L8_2 = {}
  L8_2.enchanted = true
  L8_2.is_boss = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2.relic_def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[2]
  L7_2 = L4_2.battle
  L7_2 = L7_2.rand
  L8_2 = 1
  L9_2 = L6_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = A0_2
    L12_2 = A0_2.get_random_target
    L14_2 = L5_2
    L12_2, L13_2 = L12_2(L13_2, L14_2)
    if L12_2 then
      L15_2 = L12_2
      L14_2 = L12_2.is_alive
      L14_2 = L14_2(L15_2)
      if L14_2 then
        L15_2 = L7_2
        L14_2 = L7_2.random
        L16_2 = 1
        L17_2 = 5
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        L15_2 = common
        L15_2 = L15_2.wraptable
        L16_2 = assert
        L17_2 = A0_2.relic_def
        L17_2 = L17_2.skill
        L17_2 = L17_2.buff
        L16_2 = L16_2(L17_2)
        L17_2 = {}
        L18_2 = {}
        L19_2 = L0_1[L14_2]
        L18_2[1] = L19_2
        L17_2.control_effects = L18_2
        L19_2 = A0_2
        L18_2 = A0_2.get_arg0
        L18_2 = L18_2(L19_2)
        L17_2.time = L18_2
        L17_2.not_need_mod = true
        L15_2 = L15_2(L16_2, L17_2)
        L16_2 = Buff
        L16_2 = L16_2.create
        L17_2 = L15_2
        L18_2 = L12_2
        L19_2 = L4_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        L18_2 = L12_2
        L17_2 = L12_2.add_buff
        L19_2 = L16_2
        L20_2 = L4_2
        L17_2(L18_2, L19_2, L20_2)
      end
    end
    L14_2 = table
    L14_2 = L14_2.remove
    L15_2 = L5_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  if L3_2 then
    L3_2 = A1_2.tick_time
    L4_2 = A1_2.relic_def
    L4_2 = L4_2.skill
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    if L3_2 >= L4_2 then
      L3_2 = L1_1
      L4_2 = A1_2
      L3_2(L4_2)
      L3_2 = A1_2.tick_time
      L4_2 = A1_2.relic_def
      L4_2 = L4_2.skill
      L4_2 = L4_2.script_args
      L4_2 = L4_2[1]
      L3_2 = L3_2 - L4_2
      A1_2.tick_time = L3_2
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.tick_time = 0
  L2_2 = L1_1
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroDeathAngel_epic_2_sp2_goal
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.limit = nil
end

L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.preload_resources
L9_1 = L4_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.update
L9_1 = L2_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
L6_1 = he_relic
L6_1.update_all_time = true
L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.apply
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply = L7_1
L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.put_in_battle
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.put_in_battle = L7_1

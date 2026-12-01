local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 2

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = relic
    L4_2 = L4_2.should_trigger_relic
    if not L4_2 then
      L4_2 = relic
      L4_2 = L4_2.active_in_battle
      if not L4_2 then
        goto lbl_18
      end
    end
    L4_2 = true
    do return L4_2 end
    ::lbl_18::
    L4_2 = A2_2
    L5_2 = A2_2.is_a
    if L5_2 then
      L5_2 = A2_2.is_a
      L6_2 = Buff
      L5_2 = L5_2[L6_2]
      if L5_2 then
        goto lbl_33
      end
    end
    L5_2 = Buff
    L6_2 = A2_2
    L7_2 = A1_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L5_2
    ::lbl_33::
    L6_2 = L4_2
    L5_2 = L4_2.has_negative_controll_effect
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
    L5_2 = true
    return L5_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.add_buff
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
    A1_2.active_in_battle = false
  end
end

function L3_1(A0_2, A1_2)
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
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = common
  L4_2 = L4_2.filter
  L5_2 = L3_2
  
  function L6_2(A0_3)
    local L1_3, L2_3
    L2_3 = A0_3
    L1_3 = A0_3.is_invulnerable
    L1_3 = L1_3(L2_3)
    L1_3 = not L1_3
    return L1_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = assert
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.buff
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.time = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L0_1
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = A0_2
    L9_2 = A0_2.get_random_target
    L11_2 = L3_2
    L9_2, L10_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L11_2 = Buff
      L11_2 = L11_2.create
      L12_2 = L4_2
      L13_2 = L9_2
      L14_2 = L2_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L13_2 = L9_2
      L12_2 = L9_2.add_buff
      L14_2 = L11_2
      L15_2 = L2_2
      L12_2(L13_2, L14_2, L15_2)
      L13_2 = L9_2
      L12_2 = L9_2.add_effect
      L14_2 = {}
      L15_2 = Defs
      L15_2 = L15_2.effects
      L15_2 = L15_2.by_name
      L15_2 = L15_2.HeroCyberGirl_sp2_goal
      L14_2.def = L15_2
      L14_2.external = true
      L12_2(L13_2, L14_2)
      L12_2 = table
      L12_2 = L12_2.remove
      L13_2 = L3_2
      L14_2 = L10_2
      L12_2(L13_2, L14_2)
    end
  end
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
  L5_2 = L5_2.HeroCyberGirl_sp2_goal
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
L7_1 = L7_1.apply_start_change
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply_start_change = L6_1
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "activate"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1

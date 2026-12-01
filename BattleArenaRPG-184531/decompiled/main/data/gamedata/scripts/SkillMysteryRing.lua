local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 3

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L4_2 = -L4_2
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_summoned = true
  L5_2.is_boss = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = common
  L3_2 = L3_2.remove
  L4_2 = L2_2
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.buff
  L5_2 = L1_2
  L4_2 = L1_2.is_alive
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = Buff
    L4_2 = L4_2.create
    L5_2 = L3_2
    L6_2 = L1_2
    L7_2 = L1_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = L1_2
    L5_2 = L1_2.add_buff
    L7_2 = L4_2
    L8_2 = L1_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L4_2 = 1
  L5_2 = L0_1
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_random_target
    L10_2 = L2_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L10_2 = Buff
      L10_2 = L10_2.create
      L11_2 = L3_2
      L12_2 = L8_2
      L13_2 = L1_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L12_2 = L8_2
      L11_2 = L8_2.add_buff
      L13_2 = L10_2
      L14_2 = L1_2
      L11_2(L12_2, L13_2, L14_2)
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = L2_2
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
    end
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = relic
    L4_2 = L4_2.triggered_counter
    L5_2 = relic
    L6_2 = L5_2
    L5_2 = L5_2.get_arg0
    L5_2 = L5_2(L6_2)
    if not (L4_2 >= L5_2) then
      L5_2 = A1_2
      L4_2 = A1_2.is_has_uncontrol_buff_effect
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        goto lbl_21
      end
    end
    L4_2 = true
    do return L4_2 end
    ::lbl_21::
    L4_2 = A2_2
    L5_2 = A2_2.is_a
    if L5_2 then
      L5_2 = A2_2.is_a
      L6_2 = Buff
      L5_2 = L5_2[L6_2]
      if L5_2 then
        goto lbl_36
      end
    end
    L5_2 = Buff
    L6_2 = A2_2
    L7_2 = A1_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L5_2
    ::lbl_36::
    L6_2 = L4_2
    L5_2 = L4_2.has_negative_controll_effect
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = relic
      L5_2.should_trigger_relic = true
    end
    L5_2 = true
    return L5_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    A1_2.triggered_counter = 0
    L3_2 = override_method
    L4_2 = L2_2.add_buff
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
    A1_2.should_trigger_relic = false
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = A1_2.should_trigger_relic
  if L4_2 then
    L4_2 = A1_2.active_in_battle
    if L4_2 then
      L4_2 = A1_2.triggered_counter
      L6_2 = A1_2
      L5_2 = A1_2.get_arg0
      L5_2 = L5_2(L6_2)
      if L4_2 < L5_2 then
        L4_2 = A1_2.triggered_counter
        L4_2 = L4_2 + 1
        A1_2.triggered_counter = L4_2
        A1_2.should_trigger_relic = false
        L4_2 = L1_1
        L5_2 = A1_2
        L4_2(L5_2)
      end
    end
  end
  L4_2 = A1_2.should_trigger_relic
  if L4_2 then
    L4_2 = A1_2.active_in_battle
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.activate
      L4_2(L5_2)
      L4_2 = A1_2.active_in_battle
      if L4_2 then
        A1_2.triggered_counter = 1
        A1_2.should_trigger_relic = false
      end
    end
  end
end

function L5_1(A0_2, A1_2)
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

function L6_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Vampire_aura
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.update
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.apply_start_change
L10_1 = L3_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply_start_change = L8_1
L7_1 = relic
L7_1.update_all_time = true
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "activate"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1

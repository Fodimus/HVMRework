local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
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
    L5_2 = L5_2.def
    L5_2 = L5_2.skill
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    if L4_2 >= L5_2 then
      L4_2 = true
      return L4_2
    end
    L4_2 = A2_2
    L5_2 = A2_2.is_a
    if L5_2 then
      L5_2 = A2_2.is_a
      L6_2 = Buff
      L5_2 = L5_2[L6_2]
      if L5_2 then
        goto lbl_34
      end
    end
    L5_2 = Buff
    L6_2 = A2_2
    L7_2 = A1_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L5_2
    ::lbl_34::
    L6_2 = L4_2
    L5_2 = L4_2.has_negative_controll_effect
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = relic
      L6_2 = relic
      L6_2 = L6_2.need_cast
      L6_2 = L6_2 + 1
      L5_2.need_cast = L6_2
    end
    L5_2 = true
    return L5_2
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = {}
    A1_2.control_effects = L3_2
    A1_2.triggered_counter = 0
    A1_2.tick_time = 0
    A1_2.need_cast = 0
    A1_2.can_trigger = true
    L3_2 = override_method
    L4_2 = L2_2.add_buff
    L5_2 = L0_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
  L3_2 = math
  L3_2 = L3_2.min
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L5_2 = #L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 1
  L5_2 = L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_random_target
    L10_2 = L2_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L11_2 = L8_2
      L10_2 = L8_2.is_alive
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L10_2 = Buff
        L10_2 = L10_2.create
        L11_2 = A0_2.def
        L11_2 = L11_2.skill
        L11_2 = L11_2.buff
        L12_2 = L8_2
        L13_2 = L1_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L12_2 = L8_2
        L11_2 = L8_2.add_buff
        L13_2 = L10_2
        L14_2 = L1_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
    L10_2 = table
    L10_2 = L10_2.remove
    L11_2 = L2_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A1_2.triggered_counter
    L6_2 = A1_2
    L5_2 = A1_2.get_arg0
    L5_2 = L5_2(L6_2)
    if not (L4_2 >= L5_2) then
      goto lbl_17
    end
  end
  A1_2.update_all_time = nil
  do return end
  ::lbl_17::
  L4_2 = A1_2.can_trigger
  if L4_2 then
    L4_2 = A1_2.active_in_battle
    if L4_2 then
      L4_2 = A1_2.can_trigger
      if L4_2 then
        L4_2 = A1_2.need_cast
        if 0 < L4_2 then
          L4_2 = L2_1
          L5_2 = A1_2
          L4_2(L5_2)
          L4_2 = A1_2.need_cast
          L4_2 = L4_2 - 1
          A1_2.need_cast = L4_2
          L4_2 = A1_2.triggered_counter
          L4_2 = L4_2 + 1
          A1_2.triggered_counter = L4_2
          A1_2.tick_time = 0
          A1_2.can_trigger = nil
        end
      end
    end
    L4_2 = A1_2.need_cast
    if 0 < L4_2 then
      L4_2 = A1_2.active_in_battle
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
        L4_2 = A1_2.active_in_battle
        if L4_2 then
          L4_2 = A1_2.need_cast
          L4_2 = L4_2 - 1
          A1_2.need_cast = L4_2
          A1_2.triggered_counter = 1
          A1_2.tick_time = 0
          A1_2.can_trigger = nil
        end
      end
    end
  else
    L4_2 = A1_2.tick_time
    if L4_2 then
      L4_2 = A1_2.can_trigger
      if not L4_2 then
        L4_2 = A1_2.tick_time
        L4_2 = L4_2 + A2_2
        A1_2.tick_time = L4_2
        L4_2 = A1_2.tick_time
        L5_2 = A1_2.def
        L5_2 = L5_2.skill
        L5_2 = L5_2.script_args
        L5_2 = L5_2[2]
        if L4_2 >= L5_2 then
          A1_2.can_trigger = true
          A1_2.tick_time = 0
        end
      end
    end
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
  L3_2 = L2_1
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
  L5_2 = L5_2.HeroApprentice_epic_5_sp3_aura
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
L8_1 = L8_1.update
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.apply_start_change
L9_1 = L1_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply_start_change = L7_1
L6_1 = relic
L6_1.update_all_time = true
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

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 3

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 1
    L4_2.time = 0.5
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.funnel_effect_202
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.funnel_effect_202
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
  end
  L2_2 = A1_2.source_relic
  L2_2.in_effect = false
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_summoned = true
  L5_2.is_boss = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = assert
    L7_2 = A0_2.def
    L7_2 = L7_2.skill
    L7_2 = L7_2.buff
    L6_2 = L6_2(L7_2)
    L7_2 = {}
    L9_2 = A0_2
    L8_2 = A0_2.get_arg0
    L8_2 = L8_2(L9_2)
    L7_2.time = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = L3_2
    L9_2 = L1_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L6_2.source_relic = A0_2
    L7_2 = L3_2.delegate
    if L7_2 then
      L7_2 = L3_2.delegate
      L8_2 = L7_2
      L7_2 = L7_2.make_visible
      L9_2 = {}
      L9_2.alpha = 0
      L9_2.time = 0.5
      L7_2(L8_2, L9_2)
    end
    L8_2 = L3_2
    L7_2 = L3_2.add_hide_hp
    L7_2(L8_2)
    L7_2 = L3_2.battle
    L7_2 = L7_2.delegate
    if L7_2 then
      L7_2 = L3_2.battle
      L7_2 = L7_2.delegate
      L8_2 = L7_2
      L7_2 = L7_2.add_effect
      L9_2 = {}
      L10_2 = Defs
      L10_2 = L10_2.effects
      L10_2 = L10_2.by_name
      L10_2 = L10_2.Owl_funnel
      L9_2.def = L10_2
      L10_2 = L3_2.position
      L9_2.origin = L10_2
      L10_2 = L3_2.direction
      L9_2.dir = L10_2
      L7_2 = L7_2(L8_2, L9_2)
      L3_2.funnel_effect_202 = L7_2
    end
    L7_2 = override_method
    L8_2 = L6_2.on_removed
    L9_2 = L1_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.on_removed = L7_2
    A0_2.in_effect = true
    L8_2 = L3_2
    L7_2 = L3_2.add_buff
    L9_2 = L6_2
    L10_2 = L1_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = relic
    L4_2 = L4_2.triggered_counter
    L5_2 = L0_1
    if not (L4_2 >= L5_2) then
      L5_2 = A1_2
      L4_2 = A1_2.is_has_uncontrol_buff_effect
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        goto lbl_19
      end
    end
    L4_2 = true
    do return L4_2 end
    ::lbl_19::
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
      L5_2.should_trigger_relic = true
    end
    L5_2 = true
    return L5_2
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    A1_2.triggered_counter = 0
    L3_2 = override_method
    L4_2 = L2_2.add_buff
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
    A1_2.should_trigger_relic = false
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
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
      L5_2 = L0_1
      if L4_2 < L5_2 then
        L4_2 = A1_2.in_effect
        if not L4_2 then
          L4_2 = A1_2.triggered_counter
          L4_2 = L4_2 + 1
          A1_2.triggered_counter = L4_2
          L4_2 = L2_1
          L5_2 = A1_2
          L4_2(L5_2)
        end
        A1_2.should_trigger_relic = false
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

function L6_1(A0_2, A1_2)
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

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroSeaLord_ult_splash
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Owl_funnel
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.update
L11_1 = L5_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.apply_start_change
L11_1 = L4_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L8_1.update_all_time = true
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1

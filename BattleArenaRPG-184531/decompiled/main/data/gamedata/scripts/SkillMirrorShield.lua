local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 3

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = false
  L5_2.is_summoned = false
  L5_2.is_boss = false
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L6_2 = L3_2
  L5_2 = L3_2.is_invulnerable
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L3_2
    L5_2 = L3_2.add_invulnerable_popup
    L5_2(L6_2)
    return
  end
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = assert
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.buff
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L7_2.not_need_mod = true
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
  L7_2 = L5_2.time
  L6_2.timer = L7_2
  L8_2 = L3_2
  L7_2 = L3_2.add_buff
  L9_2 = L6_2
  L10_2 = L1_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = L1_2
  L7_2 = L1_2.add_effect
  L9_2 = {}
  L10_2 = Defs
  L10_2 = L10_2.effects
  L10_2 = L10_2.by_name
  L10_2 = L10_2.HeroDemonRobot_Sp3_Explosion
  L9_2.def = L10_2
  L9_2.external = true
  L7_2(L8_2, L9_2)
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
    L5_2 = L0_1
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
        goto lbl_30
      end
    end
    L5_2 = Buff
    L6_2 = A2_2
    L7_2 = A1_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L5_2
    ::lbl_30::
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
    A1_2.init_tick = true
  end
end

function L4_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroDemonRobot_Sp3_Explosion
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

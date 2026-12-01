local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = 0.93333

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.action_loop = false
  A0_2.action_name = A1_2
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = 0
  L4_2 = A0_2.action_elapsed
  L5_2 = A0_2.action_duration
  L4_2 = L4_2 - L5_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.action_elapsed = L2_2
  A0_2.action_duration = 0
  L2_2 = A0_2.delegate
  if L2_2 and A1_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.do_action
    L4_2 = A1_2
    L5_2 = false
    L2_2(L3_2, L4_2, L5_2)
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = {}
    L3_2 = A1_2.unit
    L3_2 = L3_2.position
    L3_2 = L3_2[1]
    L4_2 = A1_2.unit
    L4_2 = L4_2.position
    L4_2 = L4_2[2]
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    L3_2 = {}
    L4_2 = Defs
    L4_2 = L4_2.effects
    L4_2 = L4_2.by_name
    L4_2 = L4_2.HeroCrowbar_epic_4_sp3_goal
    L3_2.def = L4_2
    L3_2.origin = L2_2
    L4_2 = A1_2.unit
    L4_2 = L4_2.battle
    L4_2 = L4_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
  L2_2 = A1_2.unit
  L2_2 = L2_2.def
  L2_2 = L2_2.skelet
  if L2_2 then
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.change_unit_skeleton
    L5_2 = 1
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.reset_action
    L3_2(L4_2)
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.do_idle
    L3_2(L4_2)
  end
  L3_2 = A1_2.unit
  L3_2 = L3_2.delegate
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.make_visible
    L5_2 = {}
    L5_2.alpha = 1
    L5_2.time = 0.3
    L3_2(L4_2, L5_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.appear_finish
  if not L3_2 then
    L3_2 = A1_2.all_time
    if L3_2 then
      L3_2 = A1_2.timer
      L4_2 = A1_2.all_time
      L5_2 = L0_1
      L4_2 = L4_2 - L5_2
      if L3_2 <= L4_2 then
        A1_2.appear_finish = true
        L3_2 = A1_2.unit
        L4_2 = L3_2
        L3_2 = L3_2.do_idle
        L3_2(L4_2)
      end
    end
  end
  L3_2 = A1_2.timer
  if A2_2 >= L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.delegate
    if L3_2 then
      L3_2 = A1_2.unit
      L3_2 = L3_2.delegate
      L4_2 = L3_2
      L3_2 = L3_2.make_visible
      L5_2 = {}
      L5_2.alpha = 0
      L5_2.time = 0.1
      L3_2(L4_2, L5_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.add_effect
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroCrowbar_epic_4_sp3_goal
  L4_2.def = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.is_alive
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = A0_2.current_skill
  if L1_2 then
    L1_2 = A0_2.current_skill
    L2_2 = L1_2
    L1_2 = L1_2.interrupt
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.set_action
  L3_2 = "Idle"
  L4_2 = false
  L5_2 = true
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.change_state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.idle
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.walk_velocity = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_velocity
  L1_2(L2_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L5_1
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = Buff
  L2_2 = L2_2.create
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.buff
  L4_2 = A1_2
  L5_2 = A0_2.unit
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = override_method
  L4_2 = L2_2.on_removed
  L5_2 = L2_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.on_removed = L3_2
  L3_2 = override_method
  L4_2 = L2_2.on_added
  L5_2 = L4_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.on_added = L3_2
  L3_2 = override_method
  L4_2 = L2_2.update
  L5_2 = L3_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.update = L3_2
  L3_2 = L2_2.timer
  L2_2.all_time = L3_2
  L2_2.is_hex_buff = true
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.change_unit_skeleton
    L5_2 = 1
    L6_2 = "MonsSkeletFighter"
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = L1_1
    L4_2 = A1_2
    L5_2 = "Birth"
    L6_2 = false
    L7_2 = true
    L3_2(L4_2, L5_2, L6_2, L7_2)
  end
  L4_2 = A1_2
  L3_2 = A1_2.add_buff
  L5_2 = L2_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
  L5_2.is_summoned = true
  L5_2.is_boss = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  else
    L5_2 = table
    L5_2 = L5_2.remove
    L6_2 = L2_2
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = {}
  L6_2 = Constants
  L6_2 = L6_2.damage_type
  L6_2 = L6_2.holy
  L5_2.damage_type = L6_2
  L5_2.field = "hp"
  L5_2.source = L1_2
  L6_2 = L1_2.attribs
  L6_2 = L6_2.HP
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 * L7_2
  L6_2 = L6_2 * 0.01
  L5_2.amount = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.do_damage
  L8_2 = L3_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L7_2 = L3_2
    L6_2 = L3_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = L6_1
      L7_2 = A0_2
      L8_2 = L3_2
      L6_2(L7_2, L8_2)
    end
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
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
    if not (L4_2 >= L5_2) then
      L5_2 = A1_2
      L4_2 = A1_2.is_has_uncontrol_buff_effect
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        goto lbl_23
      end
    end
    L4_2 = true
    do return L4_2 end
    ::lbl_23::
    L4_2 = A2_2
    L5_2 = A2_2.is_a
    if L5_2 then
      L5_2 = A2_2.is_a
      L6_2 = Buff
      L5_2 = L5_2[L6_2]
      if L5_2 then
        goto lbl_38
      end
    end
    L5_2 = Buff
    L6_2 = A2_2
    L7_2 = A1_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L5_2
    ::lbl_38::
    L6_2 = L4_2
    L5_2 = L4_2.has_negative_controll_effect
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = relic
      L6_2 = relic
      L6_2 = L6_2.should_trigger_relic
      L6_2 = L6_2 + 1
      L5_2.should_trigger_relic = L6_2
    end
    L5_2 = true
    return L5_2
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    A1_2.triggered_counter = 0
    L3_2 = override_method
    L4_2 = L2_2.add_buff
    L5_2 = L8_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
    A1_2.should_trigger_relic = 0
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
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
    L5_2 = A1_2.def
    L5_2 = L5_2.skill
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    if not (L4_2 >= L5_2) then
      goto lbl_19
    end
  end
  A1_2.update_all_time = nil
  do return end
  ::lbl_19::
  L4_2 = A1_2.cd_time
  if L4_2 then
    L4_2 = A1_2.cd_time
    L4_2 = L4_2 + A2_2
    A1_2.cd_time = L4_2
    L4_2 = A1_2.cd_time
    L5_2 = A1_2.def
    L5_2 = L5_2.skill
    L5_2 = L5_2.script_args
    L5_2 = L5_2[2]
    if L4_2 >= L5_2 then
      A1_2.cast_ready = true
      A1_2.cd_time = nil
    end
  end
  L4_2 = A1_2.should_trigger_relic
  if 0 < L4_2 then
    L4_2 = A1_2.active_in_battle
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.activate
      L4_2(L5_2)
      L4_2 = A1_2.active_in_battle
      if L4_2 then
        L4_2 = A1_2.should_trigger_relic
        L4_2 = L4_2 - 1
        A1_2.should_trigger_relic = L4_2
        A1_2.triggered_counter = 1
        A1_2.cast_ready = false
        A1_2.cd_time = 0
      end
    else
      L4_2 = A1_2.cast_ready
      if L4_2 then
        L4_2 = L7_1
        L5_2 = A1_2
        L4_2(L5_2)
        L4_2 = A1_2.triggered_counter
        L4_2 = L4_2 + 1
        A1_2.triggered_counter = L4_2
        L4_2 = A1_2.should_trigger_relic
        L4_2 = L4_2 - 1
        A1_2.should_trigger_relic = L4_2
        A1_2.cast_ready = false
        A1_2.cd_time = 0
      end
    end
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L7_1
  L4_2 = A0_2
  L3_2(L4_2)
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_skelet
  L5_2 = "MonsSkeletFighter"
  L6_2 = {}
  L7_2 = "Birth"
  L8_2 = "Damaged"
  L9_2 = "Death"
  L10_2 = "Move"
  L11_2 = "Idle"
  L12_2 = "atk"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroCrowbar_epic_4_sp3_goal
  L3_2(L4_2, L5_2)
end

L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.preload_resources
L16_1 = L12_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.preload_resources = L14_1
L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.update
L16_1 = L10_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.update = L14_1
L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.apply_start_change
L16_1 = L9_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.apply_start_change = L14_1
L13_1 = relic
L13_1.update_all_time = true
L13_1 = relic
L14_1 = {}
L15_1 = {}
L15_1.time = 0.5
L15_1.name = "wait"
L16_1 = {}
L16_1.time = 0
L16_1.name = "activate"
L16_1.on_start = L11_1
L14_1[1] = L15_1
L14_1[2] = L16_1
L13_1.stages = L14_1

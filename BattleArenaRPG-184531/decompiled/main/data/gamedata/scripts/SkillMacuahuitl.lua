local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1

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
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = relic
      L6_2 = L6_2.control_effects
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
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
    L3_2 = override_method
    L4_2 = L2_2.add_buff
    L5_2 = L0_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L3_1(A0_2, A1_2, ...)
  local L2_2
  L2_2 = true
  return L2_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 == L5_2 then
    L5_2 = A1_2
    L4_2 = A1_2.check_alive_ally
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L6_2 = A1_2
      L5_2 = A1_2.do_die
      L5_2(L6_2)
    end
  end
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  L2_2.id = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_arg0
  L3_2 = L3_2(L4_2)
  L2_2.level = L3_2
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[3]
  L2_2.stars = L3_2
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[4]
  L2_2.rank = L3_2
  L3_2 = {}
  L3_2.is_monster = true
  L4_2 = L1_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.hp_mod = L4_2
  L4_2 = L1_2.config
  L4_2 = L4_2.dps_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.dps_mod = L4_2
  L4_2 = Unit
  L4_2 = L4_2.create
  L5_2 = L2_2
  L6_2 = L1_2.self_camp
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L1_2.direction
  L4_2.direction = L5_2
  L5_2 = override_method
  L6_2 = L4_2.on_end_battle
  L7_2 = L2_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_end_battle = L5_2
  L5_2 = override_method
  L6_2 = L4_2.is_force_target
  L7_2 = L3_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_force_target = L5_2
  L5_2 = override_method
  L6_2 = L4_2.handle_unit_die_event
  L7_2 = L4_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.handle_unit_die_event = L5_2
  L5_2 = Unit
  L6_2 = L5_2
  L5_2 = L5_2.get_position_near_target
  L7_2 = L1_2.position
  L8_2 = L1_2.direction
  L9_2 = 70
  L10_2 = 0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L6_2 = L1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.summon_unit
  L8_2 = L4_2
  L9_2 = L5_2
  L10_2 = L1_2
  L11_2 = "Idle"
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
  L4_2 = A1_2.active_in_battle
  if L4_2 then
    L4_2 = A1_2.control_effects
    L4_2 = #L4_2
    L5_2 = 1
    L6_2 = -1
    for L7_2 = L4_2, L5_2, L6_2 do
      L8_2 = A1_2.triggered_counter
      L9_2 = A1_2.def
      L9_2 = L9_2.skill
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      if L8_2 < L9_2 then
        L8_2 = L5_1
        L9_2 = A1_2
        L8_2(L9_2)
        L8_2 = table
        L8_2 = L8_2.remove
        L9_2 = A1_2.control_effects
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
        L8_2 = A1_2.triggered_counter
        L8_2 = L8_2 + 1
        A1_2.triggered_counter = L8_2
      else
        return
      end
    end
  end
  L4_2 = A1_2.control_effects
  L4_2 = L4_2[1]
  if L4_2 then
    L4_2 = A1_2.active_in_battle
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.activate
      L4_2(L5_2)
      L4_2 = A1_2.active_in_battle
      if L4_2 then
        A1_2.triggered_counter = 1
      end
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.control_effects
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = L5_1
    L4_2 = A0_2
    L3_2(L4_2)
  end
  L3_2 = table
  L3_2 = L3_2.remove
  L4_2 = A0_2.control_effects
  L5_2 = 1
  L3_2(L4_2, L5_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_unit
  L5_2 = A1_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L6_2 = {}
  L7_2 = "Death"
  L8_2 = "Damaged"
  L9_2 = "Idle"
  L10_2 = "Move"
  L11_2 = "atk"
  L12_2 = "atk2"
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
  L5_2 = L5_2.SkillDecayCurse_effect
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.update
L12_1 = L6_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.update = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.apply_start_change
L12_1 = L1_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_change = L10_1
L9_1 = relic
L9_1.update_all_time = true
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0
L12_1.name = "activate"
L12_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.stages = L10_1

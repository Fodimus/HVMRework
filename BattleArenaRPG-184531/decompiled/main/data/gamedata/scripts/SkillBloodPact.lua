local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 4004

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.action_loop = true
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
    L5_2 = true
    L2_2(L3_2, L4_2, L5_2)
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.do_idle
  L3_2(L4_2)
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.must_unit_die
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.is_valid
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_16
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  do return end
  goto lbl_105
  ::lbl_16::
  L4_2 = A1_2.active_in_battle
  if not L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.activate
    L4_2(L5_2)
    A1_2.trigger_count = 1
  else
    L4_2 = A1_2.trigger_count
    if L4_2 < 2 then
      L4_2 = A1_2.trigger_count
      L4_2 = L4_2 + 1
      A1_2.trigger_count = L4_2
    else
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      L4_2(L5_2, L6_2)
      return
    end
  end
  L5_2 = L3_2
  L4_2 = L3_2.change_state
  L6_2 = Constants
  L6_2 = L6_2.unit_state
  L6_2 = L6_2.dying
  L4_2(L5_2, L6_2)
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.walk_velocity = L4_2
  L3_2.mp = 0
  L5_2 = L3_2
  L4_2 = L3_2.set_hp
  L6_2 = L3_2.attribs
  L6_2 = L6_2.HP
  L6_2 = L6_2 * 0.01
  L8_2 = A1_2
  L7_2 = A1_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 * L7_2
  L4_2(L5_2, L6_2)
  L3_2.can_cast_manual = false
  L3_2.disable_cast_manual_reason = "die"
  L5_2 = L3_2
  L4_2 = L3_2.remove_all_buffs
  L4_2(L5_2)
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = L0_1
  L4_2 = L4_2[L5_2]
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = L4_2
  L7_2 = L3_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = override_method
  L7_2 = L5_2.on_removed
  L8_2 = L2_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_removed = L6_2
  L6_2 = override_method
  L7_2 = L5_2.is_conflict_with_unctontrolable
  L8_2 = L3_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.is_conflict_with_unctontrolable = L6_2
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L3_2
  L6_2 = L3_2.change_state
  L8_2 = Constants
  L8_2 = L8_2.unit_state
  L8_2 = L8_2.birth
  L6_2(L7_2, L8_2)
  L6_2 = L1_1
  L7_2 = L3_2
  L8_2 = "Idle"
  L6_2(L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.do_summon
  L8_2 = "Idle"
  L6_2(L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_info_popup
  L8_2 = {}
  L8_2.field = "cure"
  L8_2.key = "battle.popup.resurrection"
  L6_2(L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.remove_buff_by_id
  L8_2 = L0_1
  L6_2(L7_2, L8_2)
  L6_2 = true
  do return L6_2 end
  ::lbl_105::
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
  L5_2 = L5_2.blue_magick_fog
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Mark_death
  L3_2(L4_2, L5_2)
end

L6_1 = relic
L6_1.trigger_counter = 0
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
L8_1 = L8_1.revival_hero
L9_1 = L4_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.revival_hero = L7_1
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L7_1[1] = L8_1
L6_1.stages = L7_1

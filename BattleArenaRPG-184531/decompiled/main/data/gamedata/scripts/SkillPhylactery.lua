local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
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
      L5_2 = A1_2
      L4_2 = A1_2.do_die
      L4_2(L5_2)
    end
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.battle
  L3_2 = {}
  L4_2 = L1_2.proto
  L4_2 = L4_2.id
  L3_2.id = L4_2
  L4_2 = L1_2.level
  L3_2.level = L4_2
  L4_2 = L1_2.stars
  L3_2.stars = L4_2
  L4_2 = L1_2.rank
  L3_2.rank = L4_2
  L4_2 = L1_2.active_skin
  L3_2.active_skin = L4_2
  L4_2 = L1_2.proto
  L4_2 = L4_2.equip
  L3_2.equip = L4_2
  L4_2 = L1_2.proto
  L4_2 = L4_2.skills
  if not L4_2 then
    L4_2 = {}
  end
  L3_2.skills = L4_2
  L4_2 = L1_2.proto
  L4_2 = L4_2.selected_at
  L3_2.selected_at = L4_2
  L4_2 = {}
  L4_2.is_monster = true
  L5_2 = L1_2.config
  L5_2 = L5_2.hp_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.hp_mod = L5_2
  L5_2 = L1_2.config
  L5_2 = L5_2.dps_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.dps_mod = L5_2
  L5_2 = Unit
  L6_2 = L5_2
  L5_2 = L5_2.get_position_near_target
  L7_2 = L1_2.position
  L8_2 = L1_2.direction
  L9_2 = 70
  L10_2 = 0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  if not L5_2 then
    L6_2 = nil
    return L6_2
  end
  L6_2 = {}
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.shader_blue
  L6_2.def = L7_2
  L6_2.unremovable_effect = true
  L6_2.external = true
  L7_2 = Unit
  L7_2 = L7_2.create
  L8_2 = L3_2
  L9_2 = L1_2.self_camp
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.on_end_battle
  L10_2 = L0_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_end_battle = L8_2
  L8_2 = L1_2.self_camp
  L7_2.direction = L8_2
  L8_2 = override_method
  L9_2 = L7_2.handle_unit_die_event
  L10_2 = L1_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.handle_unit_die_event = L8_2
  L9_2 = L2_2
  L8_2 = L2_2.summon_unit
  L10_2 = L7_2
  L11_2 = L5_2
  L12_2 = L1_2
  L13_2 = "Idle"
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L9_2 = L7_2
  L8_2 = L7_2.add_effect
  L10_2 = L6_2
  L8_2(L9_2, L10_2)
  L7_2.manual_skill = nil
  L9_2 = L7_2
  L8_2 = L7_2.add_must_die
  L10_2 = {}
  L10_2.caster = L1_2
  L8_2(L9_2, L10_2)
  L9_2 = L7_2
  L8_2 = L7_2.set_hp
  L10_2 = L1_2.attribs
  L10_2 = L10_2.HP
  L10_2 = L10_2 * 0.01
  L12_2 = A0_2
  L11_2 = A0_2.get_arg0
  L11_2 = L11_2(L12_2)
  L10_2 = L10_2 * L11_2
  L8_2(L9_2, L10_2)
  return L7_2
end

L3_1 = 4004

function L4_1(A0_2, A1_2)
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

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.do_idle
  L3_2(L4_2)
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2)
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
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  do return end
  goto lbl_122
  ::lbl_16::
  L4_2 = A1_2.active_in_battle
  if not L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.activate
    L4_2(L5_2)
    A1_2.trigger_count = 1
  else
    L4_2 = A1_2.trigger_count
    L5_2 = A1_2.def
    L5_2 = L5_2.skill
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    if L4_2 < L5_2 then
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
  L5_2 = L3_1
  L4_2 = L4_2[L5_2]
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = L4_2
  L7_2 = L3_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = override_method
  L7_2 = L5_2.on_removed
  L8_2 = L5_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_removed = L6_2
  L6_2 = override_method
  L7_2 = L5_2.is_conflict_with_unctontrolable
  L8_2 = L6_1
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
  L6_2 = L4_1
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
  L8_2 = L3_1
  L6_2(L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_effect
  L8_2 = {}
  L9_2 = Defs
  L9_2 = L9_2.effects
  L9_2 = L9_2.by_name
  L9_2 = L9_2.PetEye_goal_green
  L8_2.def = L9_2
  L8_2.external = true
  L8_2.loop_off = true
  L6_2(L7_2, L8_2)
  L6_2 = L2_1
  L7_2 = A1_2
  L6_2(L7_2)
  L6_2 = true
  do return L6_2 end
  ::lbl_122::
end

function L8_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.PetEye_goal_green
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L9_1.trigger_counter = 0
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
L11_1 = L11_1.revival_hero
L12_1 = L7_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.revival_hero = L10_1
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L10_1[1] = L11_1
L9_1.stages = L10_1

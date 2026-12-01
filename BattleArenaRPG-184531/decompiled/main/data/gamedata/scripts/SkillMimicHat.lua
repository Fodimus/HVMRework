local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, ...)
  local L2_2
  L2_2 = true
  return L2_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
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

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.tick_time
  if L3_2 then
    L3_2 = A1_2.tick_time
    L3_2 = L3_2 + A2_2
    A1_2.tick_time = L3_2
    L3_2 = A1_2.tick_time
    L4_2 = A1_2.life_time
    if L3_2 >= L4_2 then
      A1_2.tick_time = nil
      L4_2 = A1_2
      L3_2 = A1_2.do_die
      L3_2(L4_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = A0_2.battle
  L6_2 = L0_1.get_ideal_bot
  L7_2 = A1_2.proto
  L7_2 = L7_2.id
  L8_2 = A0_2.level
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = A1_2.proto
  L8_2 = L8_2.id
  L7_2.id = L8_2
  L8_2 = A1_2.level
  L7_2.level = L8_2
  L8_2 = A1_2.stars
  L7_2.stars = L8_2
  L8_2 = A1_2.rank
  L7_2.rank = L8_2
  L8_2 = A0_2.active_skin
  L7_2.active_skin = L8_2
  L8_2 = L6_2.equip
  L7_2.equip = L8_2
  L8_2 = L6_2.skills
  L7_2.skills = L8_2
  L8_2 = A1_2.proto
  L8_2 = L8_2.selected_at
  L7_2.selected_at = L8_2
  L8_2 = {}
  L8_2.is_monster = true
  L9_2 = A0_2.config
  L9_2 = L9_2.hp_mod
  if not L9_2 then
    L9_2 = 1
  end
  L8_2.hp_mod = L9_2
  L9_2 = A1_2.config
  L9_2 = L9_2.dps_mod
  if not L9_2 then
    L9_2 = 1
  end
  L8_2.dps_mod = L9_2
  L9_2 = Unit
  L10_2 = L9_2
  L9_2 = L9_2.get_position_near_target
  L11_2 = A1_2.position
  L12_2 = A1_2.direction
  L13_2 = A3_2
  L14_2 = A4_2
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  if not L9_2 then
    L10_2 = nil
    return L10_2
  end
  L10_2 = {}
  L11_2 = Defs
  L11_2 = L11_2.effects
  L11_2 = L11_2.by_name
  L11_2 = L11_2.shader_blue
  L10_2.def = L11_2
  L10_2.unremovable_effect = true
  L10_2.external = true
  L11_2 = Unit
  L11_2 = L11_2.create
  L12_2 = L7_2
  L13_2 = A0_2.self_camp
  L14_2 = L8_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = override_method
  L13_2 = L11_2.on_end_battle
  L14_2 = L2_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.on_end_battle = L12_2
  L12_2 = A0_2.self_camp
  L11_2.direction = L12_2
  L12_2 = override_method
  L13_2 = L11_2.handle_unit_die_event
  L14_2 = L3_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.handle_unit_die_event = L12_2
  L12_2 = override_method
  L13_2 = L11_2.is_force_target
  L14_2 = L1_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.is_force_target = L12_2
  L12_2 = override_method
  L13_2 = L11_2.update
  L14_2 = L4_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.update = L12_2
  L13_2 = L5_2
  L12_2 = L5_2.summon_unit
  L14_2 = L11_2
  L15_2 = L9_2
  L16_2 = A0_2
  L17_2 = "Idle"
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L13_2 = L11_2
  L12_2 = L11_2.add_effect
  L14_2 = L10_2
  L12_2(L13_2, L14_2)
  L13_2 = A2_2
  L12_2 = A2_2.get_arg0
  L12_2 = L12_2(L13_2)
  L11_2.life_time = L12_2
  L11_2.tick_time = 0
  L11_2.manual_skill = nil
  L13_2 = L11_2
  L12_2 = L11_2.add_must_die
  L14_2 = {}
  L14_2.caster = A2_2
  L12_2(L13_2, L14_2)
  return L11_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
    L5_2 = ipairs
    L6_2 = L4_2.def
    L6_2 = L6_2.control_effects
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      if L9_2 == "stun" then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = relic
        L11_2 = L11_2.control_effects
        L12_2 = L4_2
        L10_2(L11_2, L12_2)
      end
    end
    L5_2 = true
    return L5_2
  end
end

function L7_1(A0_2, A1_2)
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
    L5_2 = L6_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.add_buff = L3_2
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
        L4_2 = table
        L4_2 = L4_2.remove
        L5_2 = A1_2.control_effects
        L6_2 = 1
        L4_2(L5_2, L6_2)
        A1_2.triggered_counter = 1
        A1_2.cast_ready = false
        A1_2.cd_time = 0
      end
    else
      L4_2 = A1_2.cast_ready
      if L4_2 then
        L4_2 = L5_1
        L5_2 = L3_2
        L6_2 = L3_2
        L7_2 = A1_2
        L8_2 = 50
        L9_2 = A1_2.triggered_counter
        L9_2 = 30 * L9_2
        L9_2 = 30 - L9_2
        L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
        L4_2 = A1_2.triggered_counter
        L4_2 = L4_2 + 1
        A1_2.triggered_counter = L4_2
        L4_2 = table
        L4_2 = L4_2.remove
        L5_2 = A1_2.control_effects
        L6_2 = 1
        L4_2(L5_2, L6_2)
        A1_2.cast_ready = false
        A1_2.cd_time = 0
      end
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  A0_2.update_all_time = true
  L3_2 = L5_1
  L4_2 = L2_2
  L5_2 = L2_2
  L6_2 = A0_2
  L7_2 = 50
  L8_2 = 30
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

function L10_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.shader_blue
  L3_2(L4_2, L5_2)
end

L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.preload_resources
L14_1 = L10_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.preload_resources = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.update
L14_1 = L8_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.update = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.apply_start_change
L14_1 = L7_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.apply_start_change = L12_1
L11_1 = relic
L11_1.update_all_time = true
L11_1 = relic
L12_1 = {}
L13_1 = {}
L13_1.time = 0.5
L13_1.name = "wait"
L14_1 = {}
L14_1.time = 0
L14_1.name = "activate"
L14_1.on_start = L9_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.stages = L12_1

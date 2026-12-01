local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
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

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.tick_time
  if L3_2 then
    L3_2 = A1_2.source_relic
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
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_summoned = true
  L5_2.is_boss = true
  L6_2 = Constants
  L6_2 = L6_2.unit_type
  L6_2 = L6_2.hero
  L5_2.unit_type = L6_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L5_2 = L1_2.battle
  L6_2 = {}
  L7_2 = L3_2.proto
  L7_2 = L7_2.id
  L6_2.id = L7_2
  L7_2 = L3_2.level
  L6_2.level = L7_2
  L7_2 = L3_2.stars
  L6_2.stars = L7_2
  L7_2 = L3_2.rank
  L6_2.rank = L7_2
  L7_2 = L3_2.active_skin
  L6_2.active_skin = L7_2
  L7_2 = L3_2.proto
  L7_2 = L7_2.equip
  L6_2.equip = L7_2
  L7_2 = L3_2.proto
  L7_2 = L7_2.skills
  if not L7_2 then
    L7_2 = {}
  end
  L6_2.skills = L7_2
  L7_2 = L3_2.proto
  L7_2 = L7_2.selected_at
  L6_2.selected_at = L7_2
  L7_2 = L3_2.config
  L7_2 = L7_2.hp_mod
  if not L7_2 then
    L7_2 = 1
  end
  L8_2 = {}
  L8_2.is_monster = true
  L8_2.hp_mod = L7_2
  L9_2 = L3_2.config
  L9_2 = L9_2.dps_mod
  if not L9_2 then
    L9_2 = 1
  end
  L8_2.dps_mod = L9_2
  L9_2 = L3_2.config
  L9_2 = L9_2.estimate_skill
  if not L9_2 then
    L9_2 = L6_2.skills
    L9_2 = L9_2[1]
    L9_2 = not L9_2
  end
  L8_2.estimate_skill = L9_2
  L9_2 = Unit
  L10_2 = L9_2
  L9_2 = L9_2.get_position_near_target
  L11_2 = L1_2.position
  L12_2 = L1_2.direction
  L13_2 = 70
  L14_2 = 0
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  if not L9_2 then
    return
  end
  L10_2 = {}
  L11_2 = Defs
  L11_2 = L11_2.effects
  L11_2 = L11_2.by_name
  L11_2 = L11_2.shader_purple
  L10_2.def = L11_2
  L10_2.unremovable_effect = true
  L10_2.external = true
  L11_2 = Unit
  L11_2 = L11_2.create
  L12_2 = L6_2
  L13_2 = L1_2.self_camp
  L14_2 = L8_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = L1_2.self_camp
  L11_2.direction = L12_2
  L12_2 = override_method
  L13_2 = L11_2.update
  L14_2 = L2_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.update = L12_2
  L11_2.source_relic = A0_2
  L12_2 = override_method
  L13_2 = L11_2.on_end_battle
  L14_2 = L1_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.on_end_battle = L12_2
  L12_2 = override_method
  L13_2 = L11_2.handle_unit_die_event
  L14_2 = L0_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.handle_unit_die_event = L12_2
  L13_2 = L5_2
  L12_2 = L5_2.summon_unit
  L14_2 = L11_2
  L15_2 = L9_2
  L16_2 = L1_2
  L17_2 = "Idle"
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L13_2 = L11_2
  L12_2 = L11_2.add_effect
  L14_2 = L10_2
  L12_2(L13_2, L14_2)
  L13_2 = L11_2
  L12_2 = L11_2.add_effect
  L14_2 = {}
  L15_2 = Defs
  L15_2 = L15_2.effects
  L15_2 = L15_2.by_name
  L15_2 = L15_2.HeroCthulhu_sp2_goal
  L14_2.def = L15_2
  L12_2(L13_2, L14_2)
  L12_2 = A0_2.def
  L12_2 = L12_2.skill
  L12_2 = L12_2.script_args
  L12_2 = L12_2[2]
  L11_2.life_time = L12_2
  L11_2.tick_time = 0
  L11_2.manual_skill = nil
  L13_2 = L11_2
  L12_2 = L11_2.add_must_die
  L14_2 = {}
  L14_2.caster = A0_2
  L12_2(L13_2, L14_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = A1_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  if L3_2 > L4_2 then
    L3_2 = A1_2.triggered_counter
    L5_2 = A1_2
    L4_2 = A1_2.get_arg0
    L4_2 = L4_2(L5_2)
    if L3_2 >= L4_2 then
      A1_2.update_all_time = false
      return
    end
    L3_2 = A1_2.active_in_battle
    if L3_2 then
      L3_2 = L3_1
      L4_2 = A1_2
      L3_2(L4_2)
      L3_2 = A1_2.triggered_counter
      L3_2 = L3_2 + 1
      A1_2.triggered_counter = L3_2
    else
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
      A1_2.triggered_counter = 1
    end
    L3_2 = A1_2.tick_time
    L4_2 = A1_2.def
    L4_2 = L4_2.skill
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    L3_2 = L3_2 - L4_2
    A1_2.tick_time = L3_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L3_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroCthulhu_sp2_goal
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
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
L7_1.update_all_time = true
L7_1 = relic
L7_1.triggered_counter = 0
L7_1 = relic
L7_1.tick_time = 0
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

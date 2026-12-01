local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = A1_2.relic_def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  if L3_2 > L4_2 then
    L3_2 = A1_2.triggered_counter
    L4_2 = A1_2._limit
    if L3_2 < L4_2 then
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.aura_affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.timer
  if L3_2 then
    L3_2 = A1_2.timer
    L3_2 = L3_2 - A2_2
    A1_2.timer = L3_2
    L3_2 = A1_2.timer
    if L3_2 <= 0 then
      A1_2.timer = nil
      L4_2 = A1_2
      L3_2 = A1_2.do_die
      L3_2(L4_2)
      return
    end
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.foreach_alive_unit
    L5_2 = A1_2.opp_camp
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = Engine
      L7_2 = L7_2.calc_distance_sq
      L8_2 = L6_2.position
      L9_2 = A1_2.position
      L7_2 = L7_2(L8_2, L9_2)
      L7_2 = L7_2 ^ 0.5
      L8_2 = A1_2.aura_aoe
      if L7_2 < L8_2 then
        L8_2 = A1_2.aura_affected_unit
        L8_2 = L8_2[L6_2]
        if not L8_2 then
          L8_2 = common
          L8_2 = L8_2.wraptable
          L9_2 = assert
          L10_2 = he_relic
          L10_2 = L10_2.relic_def
          L10_2 = L10_2.skill
          L10_2 = L10_2.buff
          L9_2 = L9_2(L10_2)
          L10_2 = {}
          L11_2 = he_relic
          L12_2 = L11_2
          L11_2 = L11_2.get_arg0
          L11_2 = L11_2(L12_2)
          L10_2.time = L11_2
          L10_2.not_need_mod = true
          L8_2 = L8_2(L9_2, L10_2)
          L9_2 = Buff
          L9_2 = L9_2.create
          L10_2 = L8_2
          L11_2 = L6_2
          L12_2 = A1_2
          L9_2 = L9_2(L10_2, L11_2, L12_2)
          L10_2 = override_method
          L11_2 = L9_2.on_added
          L12_2 = L1_1
          L10_2 = L10_2(L11_2, L12_2)
          L9_2.on_added = L10_2
          L11_2 = L6_2
          L10_2 = L6_2.add_buff
          L12_2 = L9_2
          L13_2 = A1_2
          L10_2(L11_2, L12_2, L13_2)
        end
      end
    end
  end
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
      L6_2 = A1_2
      L5_2 = A1_2.do_die
      L5_2(L6_2)
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2
  L2_2 = A0_2.get_affected_camp
  L4_2 = A0_2.self_camp
  L5_2 = {}
  L5_2.summoned_check = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  if not L5_2 then
    return
  end
  L6_2 = L5_2.battle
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
  L8_2 = A1_2.active_skin
  L7_2.active_skin = L8_2
  L8_2 = A1_2.proto
  L8_2 = L8_2.equip
  L7_2.equip = L8_2
  L8_2 = A1_2.proto
  L8_2 = L8_2.skills
  if not L8_2 then
    L8_2 = {}
  end
  L7_2.skills = L8_2
  L8_2 = A1_2.proto
  L8_2 = L8_2.selected_at
  L7_2.selected_at = L8_2
  L8_2 = {}
  L8_2.is_monster = true
  L9_2 = A1_2.config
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
  L9_2 = A1_2.config
  L9_2 = L9_2.estimate_skill
  if not L9_2 then
    L9_2 = L7_2.skills
    L9_2 = L9_2[1]
    L9_2 = not L9_2
  end
  L8_2.estimate_skill = L9_2
  L9_2 = Unit
  L10_2 = L9_2
  L9_2 = L9_2.get_position_near_target
  L11_2 = A1_2.position
  L12_2 = A1_2.direction
  L13_2 = 70
  L14_2 = 0
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  if not L9_2 then
    L10_2 = nil
    return L10_2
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
  L12_2 = L7_2
  L13_2 = L5_2.self_camp
  L14_2 = L8_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = override_method
  L13_2 = L11_2.on_end_battle
  L14_2 = L4_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.on_end_battle = L12_2
  L12_2 = L5_2.self_camp
  L11_2.direction = L12_2
  L12_2 = override_method
  L13_2 = L11_2.handle_unit_die_event
  L14_2 = L3_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.handle_unit_die_event = L12_2
  L12_2 = override_method
  L13_2 = L11_2.update
  L14_2 = L2_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.update = L12_2
  L12_2 = A0_2.relic_def
  L12_2 = L12_2.skill
  L12_2 = L12_2.script_args
  L12_2 = L12_2[2]
  L11_2.timer = L12_2
  L11_2.manual_skill = nil
  L12_2 = {}
  L11_2.aura_affected_unit = L12_2
  L12_2 = A0_2.relic_def
  L12_2 = L12_2.skill
  L12_2 = L12_2.script_args
  L12_2 = L12_2[3]
  L11_2.aura_aoe = L12_2
  L13_2 = L6_2
  L12_2 = L6_2.summon_unit
  L14_2 = L11_2
  L15_2 = L9_2
  L16_2 = L5_2
  L17_2 = "Idle"
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L13_2 = L11_2
  L12_2 = L11_2.add_effect
  L14_2 = {}
  L15_2 = Defs
  L15_2 = L15_2.effects
  L15_2 = L15_2.by_name
  L15_2 = L15_2.Werewolf_aura
  L14_2.def = L15_2
  L12_2(L13_2, L14_2)
  L13_2 = L11_2
  L12_2 = L11_2.add_effect
  L14_2 = L10_2
  L12_2(L13_2, L14_2)
  L13_2 = L11_2
  L12_2 = L11_2.add_must_die
  L14_2 = {}
  L14_2.caster = A0_2
  L12_2(L13_2, L14_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.self_camp
  L5_2 = {}
  L5_2.summoned_check = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L6_2 = {}
  L8_2 = L5_2
  L7_2 = L5_2.get_affected_camp
  L9_2 = L5_2.self_camp
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.def
    L13_2 = L13_2.role
    L14_2 = Constants
    L14_2 = L14_2.unit_role
    L14_2 = L14_2.killer
    if L13_2 == L14_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L6_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L8_2 = nil
  L9_2 = L6_2[1]
  if L9_2 then
    L10_2 = A1_2
    L9_2 = A1_2.get_random_target
    L11_2 = L6_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2 = L9_2
  else
    L10_2 = A1_2
    L9_2 = A1_2.get_random_target
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2 = L9_2
  end
  if L8_2 then
    L9_2 = A1_2.active_in_battle
    if not L9_2 then
      L9_2 = L5_1
      L10_2 = A1_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
      A1_2.active_in_battle = true
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Werewolf_aura
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Harpy_smoke
  L3_2(L4_2, L5_2)
end

L8_1 = he_relic
L9_1 = override_method
L10_1 = he_relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = he_relic
L9_1 = override_method
L10_1 = he_relic
L10_1 = L10_1.update
L11_1 = L0_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
L8_1 = he_relic
L9_1 = override_method
L10_1 = he_relic
L10_1 = L10_1.apply
L11_1 = L6_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply = L9_1

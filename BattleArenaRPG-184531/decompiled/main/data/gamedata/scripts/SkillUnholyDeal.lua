local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = 1
L1_1 = 6

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.deactivate
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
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

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L3_2 = {}
  L4_2 = A1_2.proto
  L4_2 = L4_2.id
  L3_2.id = L4_2
  L4_2 = A1_2.level
  L3_2.level = L4_2
  L4_2 = A1_2.stars
  L3_2.stars = L4_2
  L4_2 = A1_2.rank
  L3_2.rank = L4_2
  L4_2 = A1_2.active_skin
  L3_2.active_skin = L4_2
  L4_2 = A1_2.proto
  L4_2 = L4_2.equip
  L3_2.equip = L4_2
  L4_2 = A1_2.proto
  L4_2 = L4_2.skills
  if not L4_2 then
    L4_2 = {}
  end
  L3_2.skills = L4_2
  L4_2 = A1_2.proto
  L4_2 = L4_2.selected_at
  L3_2.selected_at = L4_2
  L4_2 = A1_2.proto
  L4_2 = L4_2.runes
  L3_2.runes = L4_2
  L4_2 = {}
  L4_2.is_monster = true
  L5_2 = A1_2.config
  L5_2 = L5_2.hp_mod
  if not L5_2 then
    L5_2 = 1
  end
  L5_2 = L5_2 * 0.5
  L4_2.hp_mod = L5_2
  L5_2 = A1_2.config
  L5_2 = L5_2.dps_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.dps_mod = L5_2
  L5_2 = A1_2.config
  L5_2 = L5_2.estimate_skill
  if not L5_2 then
    L5_2 = L3_2.skills
    L5_2 = L5_2[1]
    L5_2 = not L5_2
  end
  L4_2.estimate_skill = L5_2
  L5_2 = Unit
  L6_2 = L5_2
  L5_2 = L5_2.get_position_near_target
  L7_2 = L2_2.position
  L8_2 = L2_2.direction
  L9_2 = 80
  L10_2 = 0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  if not L5_2 then
    return
  end
  L6_2 = {}
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.shader_red
  L6_2.def = L7_2
  L6_2.unremovable_effect = true
  L6_2.external = true
  L7_2 = Unit
  L7_2 = L7_2.create
  L8_2 = L3_2
  L9_2 = L2_2.self_camp
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.on_end_battle
  L10_2 = L3_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_end_battle = L8_2
  L8_2 = L2_2.self_camp
  L7_2.direction = L8_2
  L8_2 = override_method
  L9_2 = L7_2.handle_unit_die_event
  L10_2 = L4_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.handle_unit_die_event = L8_2
  L8_2 = L2_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.summon_unit
  L10_2 = L7_2
  L11_2 = L5_2
  L12_2 = L2_2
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
  L10_2.caster = A0_2
  L8_2(L9_2, L10_2)
  L8_2 = {}
  L9_2 = Constants
  L9_2 = L9_2.damage_type
  L9_2 = L9_2.holy
  L8_2.damage_type = L9_2
  L8_2.field = "hp"
  L8_2.source = A1_2
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2 = L9_2(L10_2)
  L8_2.amount = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.do_damage
  L11_2 = L2_2
  L12_2 = L8_2
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = L2_2
  L9_2 = L2_2.add_effect
  L11_2 = {}
  L12_2 = Defs
  L12_2 = L12_2.effects
  L12_2 = L12_2.by_name
  L12_2 = L12_2.HeroDeathAngel_epic_3_sp2_goal
  L11_2.def = L12_2
  L9_2(L10_2, L11_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.active_in_battle
  if L3_2 then
    L3_2 = A1_2.to_summon
    if L3_2 then
      L3_2 = A1_2.to_summon
      L3_2 = #L3_2
      if 0 < L3_2 then
        L3_2 = A1_2.tick_time
        L3_2 = L3_2 + A2_2
        A1_2.tick_time = L3_2
        L3_2 = A1_2.tick_time
        L4_2 = L0_1
        if L3_2 > L4_2 then
          L3_2 = L5_1
          L4_2 = A1_2
          L5_2 = A1_2.to_summon
          L5_2 = L5_2[1]
          L3_2(L4_2, L5_2)
          L3_2 = table
          L3_2 = L3_2.remove
          L4_2 = A1_2.to_summon
          L5_2 = 1
          L3_2(L4_2, L5_2)
          L3_2 = A1_2.tick_time
          L4_2 = L0_1
          L3_2 = L3_2 - L4_2
          A1_2.tick_time = L3_2
          L3_2 = A1_2.triggered_counter
          L4_2 = L1_1
          if L3_2 >= L4_2 then
            A1_2.update_all_time = false
            return
          end
        end
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.opp_camp
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = #L1_2
  L2_2 = L2_2 == 0
  return L2_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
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
  L4_2 = A2_2.def
  L4_2 = L4_2.unit_type
  L5_2 = Constants
  L5_2 = L5_2.unit_type
  L5_2 = L5_2.hero
  L4_2 = A2_2.config
  L4_2 = L4_2.is_boss
  L4_2 = A2_2.config
  L4_2 = L4_2.is_summoned
  L4_2 = A2_2.config
  L4_2 = L4_2.relic_untargetable
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.unit
  L5_2 = L5_2.self_camp
  L4_2 = L7_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2 == L5_2 and L4_2
  if L4_2 then
    L5_2 = A1_2.active_in_battle
    if L5_2 then
      L5_2 = A1_2.triggered_counter
      L6_2 = L1_1
      if L5_2 < L6_2 then
        L5_2 = table
        L5_2 = L5_2.insert
        L6_2 = A1_2.to_summon
        L7_2 = A2_2
        L5_2(L6_2, L7_2)
        L5_2 = A1_2.triggered_counter
        L5_2 = L5_2 + 1
        A1_2.triggered_counter = L5_2
      end
    else
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = A1_2.to_summon
      L7_2 = A2_2
      L5_2(L6_2, L7_2)
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
      L5_2 = A1_2.active_in_battle
      if L5_2 then
        A1_2.triggered_counter = 1
      end
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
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
  L5_2 = L5_2.HeroDeathAngel_epic_3_sp2_goal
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
L13_1 = L13_1.on_unit_die
L14_1 = L8_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.on_unit_die = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.on_die
L14_1 = L2_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.on_die = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.update
L14_1 = L6_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.update = L12_1
L11_1 = relic
L11_1.tick_time = 1
L11_1 = relic
L12_1 = {}
L11_1.to_summon = L12_1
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

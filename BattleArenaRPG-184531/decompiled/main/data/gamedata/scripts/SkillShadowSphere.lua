local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A1_2
  L3_2 = A1_2.is_invulnerable
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.add_invulnerable_popup
    L3_2(L4_2)
    return
  end
  L3_2 = A1_2.SkillShadowSphere_summon
  if L3_2 then
    L3_2 = A1_2.SkillShadowSphere_summon
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.SkillShadowSphere_summon
      L4_2 = L3_2
      L3_2 = L3_2.take_damage
      L5_2 = A2_2
      L3_2(L4_2, L5_2)
      L3_2 = 0
      L4_2 = false
      return L3_2, L4_2
  end
  else
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L3_2 = 0
    end
    return L3_2
  end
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
      L6_2 = A1_2
      L5_2 = A1_2.do_die
      L5_2(L6_2)
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L3_1(A0_2, A1_2, A2_2)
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
        L3_2 = A1_2.source_relic
        L3_2.need_trigger = true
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

function L4_1(A0_2, A1_2, ...)
  local L2_2
  L2_2 = true
  return L2_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.need_trigger
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = relic
      L4_2 = L3_2
      L3_2 = L3_2.search_all_targets
      L5_2 = A1_2.opp_camp
      L6_2 = {}
      L6_2.enchanted = true
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L4_2 = {}
      L5_2 = Constants
      L5_2 = L5_2.damage_type
      L5_2 = L5_2.holy
      L4_2.damage_type = L5_2
      L4_2.field = "hp"
      L4_2.source = A1_2
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.get_arg0
      L5_2 = L5_2(L6_2)
      L4_2.amount = L5_2
      L5_2 = ipairs
      L6_2 = L3_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = Engine
        L10_2 = L10_2.calc_distance_sq
        L11_2 = L9_2.position
        L12_2 = A1_2.position
        L10_2 = L10_2(L11_2, L12_2)
        L10_2 = L10_2 ^ 0.5
        L11_2 = relic
        L11_2 = L11_2.def
        L11_2 = L11_2.skill
        L11_2 = L11_2.script_args
        L11_2 = L11_2[3]
        if L10_2 < L11_2 then
          L11_2 = relic
          L12_2 = L11_2
          L11_2 = L11_2.do_damage
          L13_2 = L9_2
          L14_2 = L4_2
          L11_2(L12_2, L13_2, L14_2)
        end
      end
      L5_2 = relic
      L5_2.need_trigger = nil
    end
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.config
  L4_2 = L4_2.summoner
  L4_2.SkillShadowSphere_summon = nil
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.unit
  L1_2.SkillShadowSphere_summon = nil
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
  L4_2 = L1_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L4_2 = L4_2 * 0.6
  L5_2 = {}
  L5_2.is_monster = true
  L5_2.hp_mod = L4_2
  L6_2 = L1_2.config
  L6_2 = L6_2.dps_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.dps_mod = L6_2
  L6_2 = Unit
  L7_2 = L6_2
  L6_2 = L6_2.get_position_near_target
  L8_2 = L1_2.position
  L9_2 = L1_2.direction
  L10_2 = 70
  L11_2 = 0
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  if not L6_2 then
    return
  end
  L7_2 = {}
  L8_2 = Defs
  L8_2 = L8_2.effects
  L8_2 = L8_2.by_name
  L8_2 = L8_2.shader_purple
  L7_2.def = L8_2
  L7_2.unremovable_effect = true
  L7_2.external = true
  L8_2 = Unit
  L8_2 = L8_2.create
  L9_2 = L3_2
  L10_2 = L1_2.self_camp
  L11_2 = L5_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = L1_2.self_camp
  L8_2.direction = L9_2
  L9_2 = override_method
  L10_2 = L8_2.do_die
  L11_2 = L6_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.do_die = L9_2
  L9_2 = override_method
  L10_2 = L8_2.update
  L11_2 = L3_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.update = L9_2
  L8_2.source_relic = A0_2
  L9_2 = override_method
  L10_2 = L8_2.is_force_target
  L11_2 = L4_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.is_force_target = L9_2
  L9_2 = override_method
  L10_2 = L8_2.on_end_battle
  L11_2 = L2_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.on_end_battle = L9_2
  L9_2 = override_method
  L10_2 = L8_2.handle_unit_die_event
  L11_2 = L1_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.handle_unit_die_event = L9_2
  L10_2 = L2_2
  L9_2 = L2_2.summon_unit
  L11_2 = L8_2
  L12_2 = L6_2
  L13_2 = L1_2
  L14_2 = "Idle"
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L1_2.SkillShadowSphere_summon = L8_2
  L10_2 = L8_2
  L9_2 = L8_2.add_effect
  L11_2 = L7_2
  L9_2(L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.add_effect
  L11_2 = {}
  L12_2 = Defs
  L12_2 = L12_2.effects
  L12_2 = L12_2.by_name
  L12_2 = L12_2.HeroCthulhu_sp2_goal
  L11_2.def = L12_2
  L9_2(L10_2, L11_2)
  L9_2 = A0_2.def
  L9_2 = L9_2.skill
  L9_2 = L9_2.script_args
  L9_2 = L9_2[2]
  L8_2.life_time = L9_2
  L8_2.tick_time = 0
  L8_2.manual_skill = nil
  L10_2 = L8_2
  L9_2 = L8_2.add_must_die
  L11_2 = {}
  L11_2.caster = A0_2
  L9_2(L10_2, L11_2)
end

function L8_1(A0_2, A1_2, A2_2)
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
    L3_2 = A1_2.active_in_battle
    if L3_2 then
      L3_2 = L7_1
      L4_2 = A1_2
      L3_2(L4_2)
    else
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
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

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.do_delay_damage
    L5_2 = L5_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
    L3_2 = override_method
    L4_2 = L2_2.take_damage
    L5_2 = L0_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.take_damage = L3_2
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L7_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2, A2_2)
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

L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.preload_resources
L15_1 = L11_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.preload_resources = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.apply_start_change
L15_1 = L9_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.apply_start_change = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.update
L15_1 = L8_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.update = L13_1
L12_1 = relic
L12_1.update_all_time = true
L12_1 = relic
L12_1.tick_time = 0
L12_1 = relic
L13_1 = {}
L14_1 = {}
L14_1.time = 0.5
L14_1.name = "wait"
L15_1 = {}
L15_1.time = 0
L15_1.name = "activate"
L15_1.on_start = L10_1
L13_1[1] = L14_1
L13_1[2] = L15_1
L12_1.stages = L13_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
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
          L10_2 = relic
          L10_2 = L10_2.def
          L10_2 = L10_2.skill
          L10_2 = L10_2.buff
          L9_2 = L9_2(L10_2)
          L10_2 = {}
          L11_2 = relic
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L4_2 = {}
  L5_2 = A1_2.proto
  L5_2 = L5_2.id
  L4_2.id = L5_2
  L5_2 = A1_2.level
  L4_2.level = L5_2
  L5_2 = A1_2.stars
  L4_2.stars = L5_2
  L5_2 = A1_2.rank
  L4_2.rank = L5_2
  L5_2 = A1_2.active_skin
  L4_2.active_skin = L5_2
  L5_2 = A1_2.proto
  L5_2 = L5_2.equip
  L4_2.equip = L5_2
  L5_2 = A1_2.proto
  L5_2 = L5_2.skills
  if not L5_2 then
    L5_2 = {}
  end
  L4_2.skills = L5_2
  L5_2 = A1_2.proto
  L5_2 = L5_2.selected_at
  L4_2.selected_at = L5_2
  L5_2 = {}
  L5_2.is_monster = true
  L6_2 = A1_2.config
  L6_2 = L6_2.hp_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.hp_mod = L6_2
  L6_2 = A1_2.config
  L6_2 = L6_2.dps_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.dps_mod = L6_2
  L6_2 = A1_2.config
  L6_2 = L6_2.estimate_skill
  if not L6_2 then
    L6_2 = L4_2.skills
    L6_2 = L6_2[1]
    L6_2 = not L6_2
  end
  L5_2.estimate_skill = L6_2
  L6_2 = Unit
  L7_2 = L6_2
  L6_2 = L6_2.get_position_near_target
  L8_2 = A1_2.position
  L9_2 = A1_2.direction
  L10_2 = 70
  L11_2 = 0
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  if not L6_2 then
    L7_2 = nil
    return L7_2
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
  L9_2 = L4_2
  L10_2 = L2_2.self_camp
  L11_2 = L5_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = override_method
  L10_2 = L8_2.on_end_battle
  L11_2 = L4_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.on_end_battle = L9_2
  L9_2 = L2_2.self_camp
  L8_2.direction = L9_2
  L9_2 = override_method
  L10_2 = L8_2.handle_unit_die_event
  L11_2 = L3_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.handle_unit_die_event = L9_2
  L9_2 = override_method
  L10_2 = L8_2.update
  L11_2 = L2_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.update = L9_2
  L9_2 = A0_2.def
  L9_2 = L9_2.skill
  L9_2 = L9_2.script_args
  L9_2 = L9_2[2]
  L8_2.timer = L9_2
  L8_2.manual_skill = nil
  L9_2 = {}
  L8_2.aura_affected_unit = L9_2
  L9_2 = A0_2.def
  L9_2 = L9_2.skill
  L9_2 = L9_2.script_args
  L9_2 = L9_2[3]
  L8_2.aura_aoe = L9_2
  L10_2 = L3_2
  L9_2 = L3_2.summon_unit
  L11_2 = L8_2
  L12_2 = L6_2
  L13_2 = L2_2
  L14_2 = "Idle"
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L10_2 = L8_2
  L9_2 = L8_2.add_effect
  L11_2 = {}
  L12_2 = Defs
  L12_2 = L12_2.effects
  L12_2 = L12_2.by_name
  L12_2 = L12_2.Werewolf_aura
  L11_2.def = L12_2
  L9_2(L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.add_effect
  L11_2 = L7_2
  L9_2(L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.add_must_die
  L11_2 = {}
  L11_2.caster = A0_2
  L9_2(L10_2, L11_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  L5_2 = L2_2
  L4_2 = L2_2.get_affected_camp
  L6_2 = L2_2.self_camp
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.def
    L10_2 = L10_2.role
    L11_2 = Constants
    L11_2 = L11_2.unit_role
    L11_2 = L11_2.killer
    if L10_2 == L11_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = nil
  L6_2 = L3_2[1]
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  else
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  end
  if L5_2 then
    L6_2 = L5_1
    L7_2 = A0_2
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Werewolf_aura
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Harpy_smoke
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.update
L11_1 = L0_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)
L1_1 = 576

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.search_camp_targets
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
  L5_2 = {}
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = common
  L3_2 = L3_2.remove
  L4_2 = L2_2
  L5_2 = A1_2.unit
  L3_2(L4_2, L5_2)
  if L2_2 then
    L3_2 = #L2_2
    if 0 < L3_2 then
      A1_2.cast_after_death = true
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
    end
  end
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

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.tick_time
  if L3_2 then
    L3_2 = A1_2.tick_time
    L3_2 = L3_2 + A2_2
    A1_2.tick_time = L3_2
    L3_2 = A1_2.tick_time
    L4_2 = A1_2.life_time
    if L3_2 >= L4_2 then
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

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2.unit
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.battle
  L6_2 = L0_1.get_ideal_bot
  L7_2 = A1_2
  L8_2 = L3_2.level
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L7_2.id = A1_2
  L8_2 = L3_2.level
  L7_2.level = L8_2
  L8_2 = L3_2.stars
  L7_2.stars = L8_2
  L8_2 = L3_2.rank
  L7_2.rank = L8_2
  L8_2 = L6_2.equip
  L7_2.equip = L8_2
  L8_2 = L6_2.skills
  L7_2.skills = L8_2
  L8_2 = L3_2.proto
  L8_2 = L8_2.selected_at
  L7_2.selected_at = L8_2
  L8_2 = {}
  L8_2.is_monster = true
  L9_2 = L3_2.config
  L9_2 = L9_2.hp_mod
  if not L9_2 then
    L9_2 = 1
  end
  L8_2.hp_mod = L9_2
  L9_2 = L3_2.config
  L9_2 = L9_2.dps_mod
  if not L9_2 then
    L9_2 = 1
  end
  L8_2.dps_mod = L9_2
  L9_2 = Unit
  L10_2 = L9_2
  L9_2 = L9_2.get_position_near_target
  L11_2 = L3_2.position
  L12_2 = L3_2.direction
  L13_2 = A2_2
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
  L13_2 = L3_2.self_camp
  L14_2 = L8_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = L11_2.skelet_scale
  L12_2 = L12_2 * 1.2
  L11_2.skelet_scale = L12_2
  L12_2 = override_method
  L13_2 = L11_2.on_end_battle
  L14_2 = L3_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.on_end_battle = L12_2
  L12_2 = L3_2.self_camp
  L11_2.direction = L12_2
  L12_2 = override_method
  L13_2 = L11_2.handle_unit_die_event
  L14_2 = L4_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.handle_unit_die_event = L12_2
  L12_2 = override_method
  L13_2 = L11_2.update
  L14_2 = L5_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.update = L12_2
  L13_2 = L5_2
  L12_2 = L5_2.summon_unit
  L14_2 = L11_2
  L15_2 = L9_2
  L16_2 = L3_2
  L17_2 = "Idle"
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L13_2 = L11_2
  L12_2 = L11_2.add_effect
  L14_2 = L10_2
  L12_2(L13_2, L14_2)
  L11_2.life_time = L4_2
  L11_2.tick_time = 0
  L11_2.manual_skill = nil
  L13_2 = L11_2
  L12_2 = L11_2.add_must_die
  L14_2 = {}
  L14_2.caster = A0_2
  L12_2(L13_2, L14_2)
  return L11_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1
  L3_2 = A0_2
  L4_2 = L1_1
  L5_2 = 0
  L2_2(L3_2, L4_2, L5_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_skelet
  L5_2 = "HeroSamuraiDemon"
  L6_2 = {}
  L7_2 = "Death"
  L8_2 = "Move"
  L9_2 = "Damaged"
  L10_2 = "Idle"
  L11_2 = "atk"
  L12_2 = "atk2"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L3_2(L4_2, L5_2, L6_2)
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
L11_1 = L11_1.on_die
L12_1 = L2_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.on_die = L10_1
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

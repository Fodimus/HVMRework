local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)
L1_1 = 567
L2_1 = 0.1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L2_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L5_2.cast_after_death = true
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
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

function L7_1(A0_2, A1_2, A2_2)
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

function L8_1(A0_2, A1_2, ...)
  local L2_2
  L2_2 = true
  return L2_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L2_2 = A0_2.get_arg0
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.unit
  L4_2 = L3_2.battle
  L5_2 = L0_1.get_ideal_bot
  L6_2 = A1_2
  L7_2 = L3_2.level
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L6_2.id = A1_2
  L7_2 = L3_2.level
  L6_2.level = L7_2
  L7_2 = L3_2.stars
  L6_2.stars = L7_2
  L7_2 = L3_2.rank
  L6_2.rank = L7_2
  L7_2 = L5_2.equip
  L6_2.equip = L7_2
  L7_2 = L5_2.skills
  L6_2.skills = L7_2
  L7_2 = L3_2.proto
  L7_2 = L7_2.selected_at
  L6_2.selected_at = L7_2
  L7_2 = {}
  L7_2.is_monster = true
  L8_2 = L3_2.config
  L8_2 = L8_2.hp_mod
  if not L8_2 then
    L8_2 = 1
  end
  L7_2.hp_mod = L8_2
  L8_2 = L3_2.config
  L8_2 = L8_2.dps_mod
  if not L8_2 then
    L8_2 = 1
  end
  L7_2.dps_mod = L8_2
  L8_2 = {}
  L9_2 = L4_2.stage_rect
  L9_2 = L9_2.maxX
  L9_2 = L9_2 * 0.5
  L10_2 = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = {}
  L10_2 = Defs
  L10_2 = L10_2.effects
  L10_2 = L10_2.by_name
  L10_2 = L10_2.shader_gold
  L9_2.def = L10_2
  L9_2.unremovable_effect = true
  L9_2.external = true
  L10_2 = Unit
  L10_2 = L10_2.create
  L11_2 = L6_2
  L12_2 = L3_2.self_camp
  L13_2 = L7_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = L10_2.skelet_scale
  L11_2 = L11_2 * 1.2
  L10_2.skelet_scale = L11_2
  L11_2 = override_method
  L12_2 = L10_2.on_end_battle
  L13_2 = L5_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.on_end_battle = L11_2
  L11_2 = L3_2.self_camp
  L10_2.direction = L11_2
  L11_2 = override_method
  L12_2 = L10_2.handle_unit_die_event
  L13_2 = L6_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.handle_unit_die_event = L11_2
  L11_2 = override_method
  L12_2 = L10_2.update
  L13_2 = L7_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.update = L11_2
  L11_2 = override_method
  L12_2 = L10_2.is_force_target
  L13_2 = L8_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.is_force_target = L11_2
  L12_2 = L4_2
  L11_2 = L4_2.summon_unit
  L13_2 = L10_2
  L14_2 = L8_2
  L15_2 = L3_2
  L16_2 = "Idle"
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  L12_2 = L10_2
  L11_2 = L10_2.add_effect
  L13_2 = L9_2
  L11_2(L12_2, L13_2)
  L10_2.life_time = L2_2
  L10_2.tick_time = 0
  L10_2.manual_skill = nil
  L12_2 = L10_2
  L11_2 = L10_2.add_must_die
  L13_2 = {}
  L13_2.caster = A0_2
  L11_2(L12_2, L13_2)
  return L10_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.check_alive_ally
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.check_alive_opponent
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.is_alive
  L5_2 = L5_2(L6_2)
  if not L5_2 and not L3_2 then
    return
  end
  if not L4_2 then
    return
  end
  L5_2 = L9_1
  L6_2 = A0_2
  L7_2 = L1_1
  L5_2(L6_2, L7_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_skelet
  L5_2 = "HeroSunKnight"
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
L15_1 = L4_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.apply_start_change = L13_1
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

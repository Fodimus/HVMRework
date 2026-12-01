local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)
L1_1 = 634
L2_1 = 5851

function L3_1(A0_2, A1_2, A2_2)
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

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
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

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.tick_time
  if L3_2 then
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

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.self_camp
  L4_2 = {}
  L4_2.summoned_check = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_random_target
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  if not L4_2 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_arg0
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.battle
  L7_2 = L0_1.get_ideal_bot
  L8_2 = L1_1
  L9_2 = L4_2.level
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L1_1
  L8_2.id = L9_2
  L9_2 = L4_2.level
  L8_2.level = L9_2
  L9_2 = L4_2.stars
  L8_2.stars = L9_2
  L9_2 = L4_2.rank
  L8_2.rank = L9_2
  L9_2 = L2_1
  L8_2.active_skin = L9_2
  L9_2 = L7_2.equip
  L8_2.equip = L9_2
  L9_2 = L7_2.skills
  L8_2.skills = L9_2
  L9_2 = L4_2.proto
  L9_2 = L9_2.selected_at
  L8_2.selected_at = L9_2
  L9_2 = {}
  L9_2.is_monster = true
  L10_2 = L4_2.config
  L10_2 = L10_2.hp_mod
  if not L10_2 then
    L10_2 = 1
  end
  L9_2.hp_mod = L10_2
  L10_2 = L4_2.config
  L10_2 = L10_2.dps_mod
  if not L10_2 then
    L10_2 = 1
  end
  L9_2.dps_mod = L10_2
  L10_2 = Unit
  L11_2 = L10_2
  L10_2 = L10_2.get_position_near_target
  L12_2 = L4_2.position
  L13_2 = L4_2.direction
  L14_2 = -70
  L15_2 = 0
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  if not L10_2 then
    L11_2 = nil
    return L11_2
  end
  L11_2 = Unit
  L11_2 = L11_2.create
  L12_2 = L8_2
  L13_2 = L4_2.self_camp
  L14_2 = L9_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = L4_2.self_camp
  L11_2.direction = L12_2
  L12_2 = override_method
  L13_2 = L11_2.on_end_battle
  L14_2 = L4_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.on_end_battle = L12_2
  L12_2 = override_method
  L13_2 = L11_2.handle_unit_die_event
  L14_2 = L5_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.handle_unit_die_event = L12_2
  L12_2 = override_method
  L13_2 = L11_2.update
  L14_2 = L6_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.update = L12_2
  L13_2 = L6_2
  L12_2 = L6_2.summon_unit
  L14_2 = L11_2
  L15_2 = L10_2
  L16_2 = L4_2
  L17_2 = "Idle"
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L11_2.life_time = L5_2
  L11_2.tick_time = 0
  L11_2.manual_skill = nil
  L13_2 = L11_2
  L12_2 = L11_2.add_must_die
  L14_2 = {}
  L14_2.caster = A0_2
  L12_2(L13_2, L14_2)
  L12_2 = {}
  L13_2 = Defs
  L13_2 = L13_2.effects
  L13_2 = L13_2.by_name
  L13_2 = L13_2.HeroHorus_ult
  L12_2.def = L13_2
  L12_2.unremovable_effect = true
  L12_2.external = true
  L14_2 = L11_2
  L13_2 = L11_2.add_effect
  L15_2 = L12_2
  L13_2(L14_2, L15_2)
  return L11_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L6_2 = L7_1
  L7_2 = A1_2
  L6_2(L7_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = Defs
  L3_2 = L3_2.skins
  L3_2 = L3_2.by_id
  L4_2 = L2_1
  L3_2 = L3_2[L4_2]
  L5_2 = A1_2
  L4_2 = A1_2.get_affected_camp
  L6_2 = A1_2.self_camp
  L7_2 = {}
  L7_2.summoned_check = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2
  L5_2 = A1_2.get_random_target
  L7_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if L3_2 and L5_2 then
    L8_2 = L5_2
    L7_2 = L5_2.register_additional_skelet
    L9_2 = L3_2.skelet
    L10_2 = {}
    L11_2 = "Death"
    L12_2 = "Damaged"
    L13_2 = "Move"
    L14_2 = "Idle"
    L15_2 = "atk"
    L16_2 = "atk2"
    L17_2 = "atk3"
    L18_2 = "ult"
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L10_2[3] = L13_2
    L10_2[4] = L14_2
    L10_2[5] = L15_2
    L10_2[6] = L16_2
    L10_2[7] = L17_2
    L10_2[8] = L18_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L8_2 = A2_2
  L7_2 = A2_2.load_effect
  L9_2 = Defs
  L9_2 = L9_2.effects
  L9_2 = L9_2.by_name
  L9_2 = L9_2.HeroHorus_ult
  L7_2(L8_2, L9_2)
end

L10_1 = he_relic
L11_1 = override_method
L12_1 = he_relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = he_relic
L11_1 = override_method
L12_1 = he_relic
L12_1 = L12_1.update
L13_1 = L3_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.update = L11_1
L10_1 = he_relic
L11_1 = override_method
L12_1 = he_relic
L12_1 = L12_1.apply
L13_1 = L8_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply = L11_1

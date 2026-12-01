local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.check_alive_ally
  L2_2 = L2_2(L3_2)
  if L2_2 then
    A1_2.cast_after_death = true
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
  end
end

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_all_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = #L2_2
  L3_2 = 0 < L3_2
  return L3_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.direction
  if L2_2 == 1 then
    L2_2 = {}
    L3_2 = A1_2.stage_rect
    L3_2 = L3_2.minX
    L3_2 = L3_2 - 70
    L4_2 = A0_2.position
    L4_2 = L4_2[2]
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    if L2_2 then
      goto lbl_20
    end
  end
  L2_2 = {}
  L3_2 = A1_2.stage_rect
  L3_2 = L3_2.maxX
  L3_2 = L3_2 + 70
  L4_2 = A0_2.position
  L4_2 = L4_2[2]
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  ::lbl_20::
  return L2_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.handle_unit_die_event_for_summon
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L3_2.id = 14901
  L4_2 = A0_2 or L4_2
  if not A0_2 then
    L4_2 = 1
  end
  L3_2.level = L4_2
  L4_2 = A1_2.stars
  L3_2.stars = L4_2
  L4_2 = A1_2.rank
  L3_2.rank = L4_2
  L4_2 = {}
  L4_2.is_monster = true
  L4_2.estimate_rank = true
  L4_2.estimate_skill = true
  L5_2 = A1_2.config
  L5_2 = L5_2.hp_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.hp_mod = L5_2
  L5_2 = A1_2.config
  L5_2 = L5_2.dps_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.dps_mod = L5_2
  L5_2 = L2_1
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = Unit
  L6_2 = L6_2.create
  L7_2 = L3_2
  L8_2 = A1_2.self_camp
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A1_2.direction
  L6_2.direction = L7_2
  L8_2 = L6_2
  L7_2 = L6_2.set_mp
  L9_2 = 1000
  L7_2(L8_2, L9_2)
  L8_2 = A2_2
  L7_2 = A2_2.summon_unit
  L9_2 = L6_2
  L10_2 = L5_2
  L11_2 = A1_2
  L12_2 = "Move"
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = override_method
  L8_2 = L6_2.handle_unit_die_event
  L9_2 = L3_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.handle_unit_die_event = L7_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L3_2 = L1_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L4_1
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.unit
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_skelet
  L5_2 = "BossShipGuard"
  L6_2 = {}
  L7_2 = "Birth"
  L8_2 = "Death"
  L9_2 = "Move"
  L10_2 = "Damaged"
  L11_2 = "Idle"
  L12_2 = "atk"
  L13_2 = "atk2"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L6_2[7] = L13_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.BossShipGuard_explosion
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.on_die
L10_1 = L0_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.on_die = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L7_1.dead_units_count = 0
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

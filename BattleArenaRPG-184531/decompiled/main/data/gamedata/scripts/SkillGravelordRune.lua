local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 0.2
L2_1 = 2

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.relic_affected_units
  if L3_2 then
    L5_2 = L4_2[A2_2]
    if not L5_2 then
      L4_2[A2_2] = true
      L5_2 = A1_2.source_relic
      L6_2 = L5_2
      L5_2 = L5_2.do_damage
      L7_2 = A2_2
      L8_2 = A1_2.dmg_data
      L5_2(L6_2, L7_2, L8_2)
    end
  end
  return L3_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.relic_affected_units
  L3_2 = #L3_2
  L4_2 = L2_2.mp
  L4_2 = L4_2 * L3_2
  L5_2 = L1_1
  L4_2 = L4_2 * L5_2
  L5_2 = A1_2.source_relic
  L6_2 = L5_2
  L5_2 = L5_2.do_heal
  L7_2 = L2_2
  L8_2 = L4_2 or L8_2
  if not L4_2 then
    L8_2 = 0
  end
  L9_2 = "mp"
  L10_2 = L2_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.unit
  L2_2 = common
  L2_2 = L2_2.copy
  L3_2 = L1_2.position
  L2_2 = L2_2(L3_2)
  L3_2 = "HeroDeathKnight_epic_7#animation_HeroDeathKnight_epic_7_Sp1_horses"
  L4_2 = {}
  L5_2 = L1_2.opp_camp
  L4_2.affected_camp = L5_2
  L4_2.effect = L3_2
  L4_2.interval = 0.1
  L4_2.time = 3
  L5_2 = {}
  L6_2 = L2_2[1]
  L7_2 = L1_2.direction
  L7_2 = L7_2 * 300
  L6_2 = L6_2 - L7_2
  L7_2 = -15
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2.effect_scale = 0.1
  L4_2.z = 5
  L5_2 = {}
  L6_2 = Constants
  L6_2 = L6_2.damage_type
  L6_2 = L6_2.holy
  L5_2.damage_type = L6_2
  L5_2.field = "hp"
  L5_2.source = L1_2
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.amount = L6_2
  L6_2 = L1_2.direction
  if L6_2 == -1 then
    L4_2.reflection = true
  else
    L4_2.reflection = false
  end
  L6_2 = {}
  L7_2 = L1_2.direction
  L6_2.direction = L7_2
  L7_2 = {}
  L8_2 = L1_2.direction
  L8_2 = L8_2 * 400
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.velocity = L7_2
  L7_2 = {}
  L8_2 = L2_2[1]
  L9_2 = L1_2.direction
  L9_2 = L9_2 * 500
  L8_2 = L8_2 + L9_2
  L9_2 = -15
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.end_position = L7_2
  L6_2.aoe = 80
  L6_2.step = 0
  L6_2.dmg_data = L5_2
  L7_2 = L0_1.create
  L8_2 = L1_2
  L9_2 = L4_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = {}
  L7_2.relic_affected_units = L8_2
  L7_2.source_relic = A0_2
  L8_2 = override_method
  L9_2 = L7_2.take_effect_on
  L10_2 = L3_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.take_effect_on = L8_2
  L8_2 = override_method
  L9_2 = L7_2.terminate
  L10_2 = L4_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.terminate = L8_2
  L8_2 = L1_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.add_area
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  if L3_2 then
    L3_2 = relic
    L3_2 = L3_2.timer
    if L3_2 < 0 then
      L3_2 = relic
      L3_2 = L3_2.need_cast
      if 0 < L3_2 then
        L3_2 = A1_2.battle
        L4_2 = L3_2
        L3_2 = L3_2.is_finished
        L3_2 = L3_2(L4_2)
        if not L3_2 then
          L3_2 = L5_1
          L4_2 = relic
          L3_2(L4_2)
          L3_2 = relic
          L4_2 = relic
          L4_2 = L4_2.need_cast
          L4_2 = L4_2 - 1
          L3_2.need_cast = L4_2
          L3_2 = relic
          L4_2 = L2_1
          L3_2.timer = L4_2
        end
      end
    else
      L3_2 = relic
      L4_2 = relic
      L4_2 = L4_2.timer
      L4_2 = L4_2 - A2_2
      L3_2.timer = L4_2
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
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
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.self_camp
  if L4_2 ~= L5_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A1_2.active_in_battle
      if L4_2 then
        L4_2 = A1_2.triggered_counter
        L5_2 = A1_2.def
        L5_2 = L5_2.skill
        L5_2 = L5_2.script_args
        L5_2 = L5_2[1]
        if L4_2 < L5_2 then
          L4_2 = A1_2.triggered_counter
          L4_2 = L4_2 + 1
          A1_2.triggered_counter = L4_2
          L4_2 = A1_2.need_cast
          L4_2 = L4_2 + 1
          A1_2.need_cast = L4_2
        end
      end
      L4_2 = A1_2.active_in_battle
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
        L4_2 = A1_2.active_in_battle
        if L4_2 then
          L4_2 = override_method
          L5_2 = L3_2.do_delay_damage
          L6_2 = L6_1
          L4_2 = L4_2(L5_2, L6_2)
          L3_2.do_delay_damage = L4_2
          A1_2.triggered_counter = 1
          A1_2.need_cast = 0
          L4_2 = L2_1
          A1_2.timer = L4_2
        end
      end
    end
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L5_1
  L4_2 = A0_2
  L3_2(L4_2)
end

function L9_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroDeathKnight_epic_7_Sp1_horses
  L3_2(L4_2, L5_2)
end

L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.on_unit_die
L13_1 = L7_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.on_unit_die = L11_1
L10_1 = relic
L10_1.dead_units_count = 0
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "activate"
L13_1.on_start = L8_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1

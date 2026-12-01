local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = 4
L1_1 = 500
L2_1 = 0.007
L3_1 = 300
L4_1 = -15
L5_1 = -100
L6_1 = 900
L7_1 = 800
L8_1 = require
L9_1 = "model.battle.area"
L8_1 = L8_1(L9_1)
L9_1 = 39

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.source_relic
  L2_2.cast_ready = true
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L3_1
  L3_2 = L2_1
  L2_2 = L2_2 / L3_2
  L3_2 = A1_2.start_x
  L4_2 = A1_2.position
  L4_2 = L4_2[1]
  L5_2 = L1_1
  L6_2 = A1_2.direction
  L5_2 = L5_2 * L6_2
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2.start_x
  L4_2 = L4_2 - L5_2
  L4_2 = L4_2 * L2_2
  L3_2 = L3_2 + L4_2
  L4_2 = {}
  L5_2 = L3_2
  L6_2 = A1_2.position
  L6_2 = L6_2[2]
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = A1_2.affect_camp
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L8_2.buff_effects
    L9_2 = L9_2.untargetable
    if L9_2 then
    else
      L9_2 = Engine
      L9_2 = L9_2.calc_distance_linear
      L10_2 = L8_2.position
      L11_2 = L4_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 < 50 then
        L10_2 = A1_2.wave_affected_units
        L10_2 = L10_2[L8_2]
        if not L10_2 then
          L10_2 = Buff
          L10_2 = L10_2.create
          L11_2 = Defs
          L11_2 = L11_2.buffs
          L11_2 = L11_2.by_id
          L12_2 = L9_1
          L11_2 = L11_2[L12_2]
          L12_2 = L8_2
          L13_2 = A1_2.unit
          L10_2 = L10_2(L11_2, L12_2, L13_2)
          L12_2 = L8_2
          L11_2 = L8_2.add_buff
          L13_2 = L10_2
          L14_2 = L8_2
          L11_2(L12_2, L13_2, L14_2)
          L11_2 = A1_2.source_relic
          L12_2 = L11_2
          L11_2 = L11_2.do_damage
          L13_2 = L8_2
          L14_2 = A1_2.dmg_data
          L11_2(L12_2, L13_2, L14_2)
          L11_2 = A1_2.wave_affected_units
          L11_2[L8_2] = true
        end
      end
    end
  end
end

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.self_camp
  L3_2 = L4_1
  if L2_2 == 1 then
    L4_2 = L5_1
    if L4_2 then
      goto lbl_10
    end
  end
  L4_2 = L6_1
  ::lbl_10::
  L5_2 = {}
  L6_2 = L1_1
  L6_2 = L6_2 * L2_2
  L6_2 = L4_2 + L6_2
  L7_2 = L3_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = L1_2.opp_camp
  L6_2.affected_camp = L7_2
  L6_2.effect = "HeroBlue_epic_1#animation_HeroBlue_epic_1_sp1_wave"
  L6_2.interval = 0.1
  L6_2.time = 3
  L6_2.position = L5_2
  L6_2.effect_scale = 0.1
  L6_2.z = 5
  L7_2 = L2_2 == -1
  L6_2.reflection = L7_2
  L7_2 = {}
  L8_2 = Constants
  L8_2 = L8_2.damage_type
  L8_2 = L8_2.holy
  L7_2.damage_type = L8_2
  L7_2.field = "hp"
  L7_2.source = L1_2
  L9_2 = A0_2
  L8_2 = A0_2.get_arg0
  L8_2 = L8_2(L9_2)
  L7_2.amount = L8_2
  L8_2 = {}
  L8_2.direction = L2_2
  L9_2 = {}
  L10_2 = L2_1
  L10_2 = L2_2 * L10_2
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.velocity = L9_2
  L9_2 = {}
  L10_2 = L7_1
  L10_2 = L10_2 * L2_2
  L10_2 = L4_2 + L10_2
  L11_2 = L3_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.end_position = L9_2
  L8_2.start_x = L4_2
  L8_2.caster = L1_2
  L8_2.dmg_data = L7_2
  L8_2.source_relic = A0_2
  L9_2 = L8_1.create
  L10_2 = L1_2
  L11_2 = L6_2
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = {}
  L9_2.wave_affected_units = L10_2
  L10_2 = override_method
  L11_2 = L9_2.terminate
  L12_2 = L10_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.terminate = L10_2
  L10_2 = override_method
  L11_2 = L9_2.take_effect_at
  L12_2 = L11_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.take_effect_at = L10_2
  L10_2 = L1_2.battle
  L11_2 = L10_2
  L10_2 = L10_2.add_area
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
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
        L5_2 = L0_1
        if L4_2 < L5_2 then
          L4_2 = A1_2.need_cast
          L4_2 = L4_2 + 1
          A1_2.need_cast = L4_2
          L4_2 = A1_2.triggered_counter
          L4_2 = L4_2 + 1
          A1_2.triggered_counter = L4_2
        end
      end
      L4_2 = A1_2.active_in_battle
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
        L4_2 = A1_2.active_in_battle
        if L4_2 then
          A1_2.update_all_time = true
          A1_2.triggered_counter = 1
          A1_2.need_cast = 0
          A1_2.cast_ready = false
        end
      end
    end
  end
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.cast_ready
  if L3_2 then
    L3_2 = A1_2.need_cast
    if 0 < L3_2 then
      L3_2 = L12_1
      L4_2 = A1_2
      L3_2(L4_2)
      A1_2.cast_ready = false
      L3_2 = A1_2.need_cast
      L3_2 = L3_2 - 1
      A1_2.need_cast = L3_2
      L3_2 = A1_2.triggered_counter
      L4_2 = L0_1
      if L3_2 >= L4_2 then
        A1_2.update_all_time = false
      end
    end
  end
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L12_1
  L4_2 = A0_2
  L3_2(L4_2)
end

function L16_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroExorcist_smoke
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Ghost_explosion
  L3_2(L4_2, L5_2)
end

L17_1 = relic
L18_1 = override_method
L19_1 = relic
L19_1 = L19_1.preload_resources
L20_1 = L16_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.preload_resources = L18_1
L17_1 = relic
L18_1 = override_method
L19_1 = relic
L19_1 = L19_1.on_unit_die
L20_1 = L13_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.on_unit_die = L18_1
L17_1 = relic
L18_1 = override_method
L19_1 = relic
L19_1 = L19_1.update
L20_1 = L14_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.update = L18_1
L17_1 = relic
L17_1.dead_units_count = 0
L17_1 = relic
L18_1 = {}
L19_1 = {}
L19_1.time = 0.5
L19_1.name = "wait"
L20_1 = {}
L20_1.time = 0
L20_1.name = "activate"
L20_1.on_start = L15_1
L18_1[1] = L19_1
L18_1[2] = L20_1
L17_1.stages = L18_1

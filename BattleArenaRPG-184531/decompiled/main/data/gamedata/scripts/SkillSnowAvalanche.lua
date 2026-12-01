local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 30
L2_1 = 27

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2.tick
  L5_2 = L3_2.tick_interval
  L4_2 = L4_2 * L5_2
  L5_2 = L1_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.velocity
  L2_2 = L2_2[1]
  if L2_2 == 0 then
    L2_2 = A1_2.skillult_affected_units
    L3_2 = pairs
    L4_2 = L2_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = L6_2
      L8_2 = L6_2.take_damage
      L10_2 = A1_2.damage
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L10_2 = L6_2
        L9_2 = L6_2.add_effect
        L11_2 = {}
        L12_2 = Defs
        L12_2 = L12_2.effects
        L12_2 = L12_2.by_name
        L12_2 = L12_2.hit_snd_magic_dmg_3
        L11_2.def = L12_2
        L9_2(L10_2, L11_2)
        L9_2 = A1_2.buff_def
        if L9_2 then
          L9_2 = Buff
          L9_2 = L9_2.create
          L10_2 = A1_2.buff_def
          L11_2 = L6_2
          L12_2 = A1_2.unit
          L9_2 = L9_2(L10_2, L11_2, L12_2)
          L11_2 = L6_2
          L10_2 = L6_2.add_buff
          L12_2 = L9_2
          L13_2 = A1_2.unit
          L10_2(L11_2, L12_2, L13_2)
        end
      end
    end
    L3_2 = math
    L3_2 = L3_2.huge
    A1_2.interval = L3_2
  else
    L2_2 = A0_2
    L3_2 = A1_2
    L2_2(L3_2)
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.skillult_affected_units
  if L3_2 then
    L5_2 = L4_2[A2_2]
    if not L5_2 then
      L4_2[A2_2] = true
    end
  end
  return L3_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if L3_2 <= 0 then
    return
  end
  L3_2 = A1_2.velocity
  L3_2 = L3_2[1]
  if L3_2 == 0 then
    return
  end
  L3_2 = A1_2.skillult_affected_units
  L4_2 = pairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L7_2
    L9_2 = L7_2.is_stable
    L9_2 = L9_2(L10_2)
    if not L9_2 then
      L10_2 = L7_2
      L9_2 = L7_2.knock_up
      L11_2 = 0.1
      L12_2 = {}
      L13_2 = A1_2.direction
      L14_2 = L2_1
      L13_2 = L13_2 * L14_2
      L14_2 = 0
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L9_2(L10_2, L11_2, L12_2)
    end
  end
  L4_2 = A1_2.time
  if L4_2 < 0.5 then
    L4_2 = A1_2.velocity
    L4_2[1] = 0
    L4_2 = A1_2.delegate
    if L4_2 then
      L4_2 = A1_2.delegate
      L5_2 = L4_2
      L4_2 = L4_2.do_action
      L6_2 = "End"
      L7_2 = false
      L4_2(L5_2, L6_2, L7_2)
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  A1_2.skillult_affected_units = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L3_2 = A0_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.check_alive_opponent
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = {}
  L5_2 = L2_2.battle
  L5_2 = L5_2.stage_rect
  L5_2 = L5_2.maxX
  L6_2 = L2_2.battle
  L6_2 = L6_2.stage_rect
  L6_2 = L6_2.minX
  L5_2 = L5_2 + L6_2
  L6_2 = L2_2.self_camp
  L6_2 = 1 - L6_2
  L5_2 = L5_2 * L6_2
  L5_2 = L5_2 / 2
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = {}
  L6_2 = L2_2.battle
  L6_2 = L6_2.stage_rect
  L6_2 = L6_2.maxX
  L7_2 = L2_2.battle
  L7_2 = L7_2.stage_rect
  L7_2 = L7_2.minX
  L6_2 = L6_2 + L7_2
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = A0_2.unit
  L7_2 = L7_2.opp_camp
  L6_2.affected_camp = L7_2
  L6_2.interval = 0
  L6_2.time = 2.2
  L6_2.position = L4_2
  L6_2.effect_scale = 0.21
  L6_2.effect = "effects_common#animation_snow_ball"
  L6_2.z = 2
  L7_2 = {}
  L8_2 = Constants
  L8_2 = L8_2.damage_type
  L8_2 = L8_2.holy
  L7_2.damage_type = L8_2
  L7_2.field = "hp"
  L8_2 = A0_2.unit
  L7_2.source = L8_2
  L9_2 = A0_2
  L8_2 = A0_2.get_arg0
  L8_2 = L8_2(L9_2)
  L7_2.amount = L8_2
  L8_2 = {}
  L8_2.damage = L7_2
  L9_2 = A0_2.def
  L9_2 = L9_2.skill
  L9_2 = L9_2.buff
  L8_2.buff_def = L9_2
  L9_2 = Defs
  L9_2 = L9_2.buffs
  L9_2 = L9_2.by_id
  L9_2 = L9_2[4026]
  L8_2.buff_knock_def = L9_2
  L9_2 = {}
  L10_2 = L2_2.self_camp
  L10_2 = L10_2 * 400
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.velocity = L9_2
  L8_2.start_position = L4_2
  L8_2.end_position = L5_2
  L8_2.caster = L2_2
  L8_2.aoe = 100
  L9_2 = L2_2.direction
  L8_2.direction = L9_2
  L8_2.step = 0
  L8_2.need_freeze = true
  L9_2 = L0_1.create
  L10_2 = A0_2.unit
  L11_2 = L6_2
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = override_method
  L11_2 = L9_2.take_effect_on
  L12_2 = L5_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.take_effect_on = L10_2
  L10_2 = override_method
  L11_2 = L9_2.take_effect_at
  L12_2 = L4_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.take_effect_at = L10_2
  L10_2 = override_method
  L11_2 = L9_2.terminate
  L12_2 = L7_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.terminate = L10_2
  L10_2 = override_method
  L11_2 = L9_2.update
  L12_2 = L6_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.update = L10_2
  L10_2 = {}
  L9_2.skillult_affected_units = L10_2
  L10_2 = A0_2.unit
  L10_2 = L10_2.battle
  L11_2 = L10_2
  L10_2 = L10_2.add_area
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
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
  L5_2 = L5_2.hit
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Snow_ball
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
L12_1 = L12_1.update
L13_1 = L3_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.update = L11_1
L10_1 = relic
L10_1.update_all_time = true
L10_1 = relic
L10_1.cast_after_death = true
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

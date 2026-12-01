local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 3

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.affected_units
    L4_2 = L4_2[A2_2]
    if not L4_2 then
      L4_2 = A1_2.unit
      L5_2 = A1_2.affected_units
      L5_2[A2_2] = true
      L6_2 = A2_2
      L5_2 = A2_2.add_effect
      L7_2 = {}
      L8_2 = Defs
      L8_2 = L8_2.effects
      L8_2 = L8_2.by_name
      L8_2 = L8_2.hit_snd_magic_dmg_3
      L7_2.def = L8_2
      L5_2(L6_2, L7_2)
      L5_2 = Buff
      L5_2 = L5_2.create
      L6_2 = A1_2.buff
      L7_2 = A2_2
      L8_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L7_2 = A2_2
      L6_2 = A2_2.add_buff
      L8_2 = L5_2
      L9_2 = L4_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
  return L3_2
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L3_2 = L1_2.battle
  L3_2 = L3_2.stage_rect
  L3_2 = L3_2.maxX
  L3_2 = L3_2 * 0.5
  L4_2 = L1_2.battle
  L4_2 = L4_2.stage_rect
  L4_2 = L4_2.maxY
  L4_2 = L4_2 * 0.5
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = {}
  L4_2 = L1_2.opp_camp
  L3_2.affected_camp = L4_2
  L3_2.interval = 0.1
  L3_2.time = 3
  L4_2 = {}
  L5_2 = L2_2[1]
  L6_2 = L1_2.direction
  L6_2 = L6_2 * 500
  L5_2 = L5_2 - L6_2
  L6_2 = -15
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.position = L4_2
  L3_2.effect = "HeroBarbarian#animation_HeroBarbarian_phantom_ult"
  L3_2.effect_scale = 0.1
  L3_2.z = 5
  L4_2 = L1_2.direction
  if L4_2 == -1 then
    L3_2.reflection = true
  else
    L3_2.reflection = false
  end
  L4_2 = {}
  L5_2 = L1_2.direction
  L4_2.direction = L5_2
  L5_2 = {}
  L6_2 = L1_2.direction
  L6_2 = L6_2 * 410
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.velocity = L5_2
  L5_2 = {}
  L6_2 = L2_2[1]
  L7_2 = L1_2.direction
  L7_2 = L7_2 * 500
  L6_2 = L6_2 + L7_2
  L7_2 = -15
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.end_position = L5_2
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L4_2.buff = L5_2
  L4_2.aoe = 80
  L4_2.step = 0
  L4_2.caster = L1_2
  L5_2 = L0_1.create
  L6_2 = L1_2
  L7_2 = L3_2
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = {}
  L5_2.affected_units = L6_2
  L6_2 = override_method
  L7_2 = L5_2.take_effect_on
  L8_2 = L2_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.take_effect_on = L6_2
  L6_2 = L1_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.add_area
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  A0_2.can_trigger = false
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.self_camp
  L4_2 = A2_2.self_camp
  if L3_2 ~= L4_2 then
    L3_2 = relic
    if L3_2 then
      L3_2 = relic
      L3_2 = L3_2.active_in_battle
      if not L3_2 then
        L3_2 = relic
        L4_2 = L3_2
        L3_2 = L3_2.activate
        L3_2(L4_2)
        L3_2 = relic
        L3_2.trigger_counter = 1
      end
    end
    L3_2 = relic
    L3_2 = L3_2.trigger_counter
    L4_2 = relic
    L5_2 = L4_2
    L4_2 = L4_2.get_arg0
    L4_2 = L4_2(L5_2)
    if L3_2 >= L4_2 then
      L3_2 = A0_2
      L4_2 = A1_2
      L5_2 = A2_2
      L3_2(L4_2, L5_2)
      return
    end
    L3_2 = relic
    L3_2 = L3_2.can_trigger
    if L3_2 then
      L3_2 = L3_1
      L4_2 = relic
      L3_2(L4_2)
      L3_2 = relic
      L4_2 = relic
      L4_2 = L4_2.trigger_counter
      L4_2 = L4_2 + 1
      L3_2.trigger_counter = L4_2
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.handle_unit_ult_casting_event
    L5_2 = L4_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.handle_unit_ult_casting_event = L3_2
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.active_in_battle
  if L3_2 then
    L3_2 = A1_2.trigger_counter
    L5_2 = A1_2
    L4_2 = A1_2.get_arg0
    L4_2 = L4_2(L5_2)
    if L3_2 >= L4_2 then
      A1_2.update_all_time = false
      return
    end
  end
  L3_2 = A1_2.tick_time
  if L3_2 then
    L3_2 = A1_2.can_trigger
    if not L3_2 then
      L3_2 = A1_2.tick_time
      L3_2 = L3_2 + A2_2
      A1_2.tick_time = L3_2
      L3_2 = A1_2.tick_time
      L4_2 = L1_1
      if L3_2 >= L4_2 then
        A1_2.can_trigger = true
        A1_2.tick_time = 0
      end
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L3_1
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.update_all_time = true
  A0_2.tick_time = 0
end

function L8_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroBarbarian_phantom_ult
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroJackVlad_sp3
  L3_2(L4_2, L5_2)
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
L11_1 = L11_1.apply_start_change
L12_1 = L5_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply_start_change = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.update
L12_1 = L6_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.update = L10_1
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

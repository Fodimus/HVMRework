local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = relic
  L5_2 = L5_2.active_in_battle
  if not L5_2 then
    L5_2 = A1_2.manually_casting
    if L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.cast_manual_skill
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.cast_manual_skill = L3_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = A1_2.affect_camp
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = L5_2.buff_effects
    L6_2 = L6_2.untargetable
    if L6_2 then
    else
      L6_2 = Engine
      L6_2 = L6_2.calc_distance_linear
      L7_2 = L5_2.position
      L8_2 = A1_2.position
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = A1_2.aoe
      if L6_2 < L7_2 then
        L8_2 = A1_2
        L7_2 = A1_2.take_effect_on
        L9_2 = L5_2
        L7_2(L8_2, L9_2)
      end
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.is_element_in_table
    L5_2 = A1_2.targets
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = table
      L4_2 = L4_2.insert
      L5_2 = A1_2.targets
      L6_2 = A2_2
      L4_2(L5_2, L6_2)
      L5_2 = A2_2
      L4_2 = A2_2.take_damage
      L6_2 = A1_2.damage
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.unit
      L5_2 = 40
      L6_2 = {}
      L7_2 = 1
      L8_2 = 0
      L6_2[1] = L7_2
      L6_2[2] = L8_2
      L7_2 = A2_2.position
      L7_2 = L7_2[1]
      L8_2 = L4_2.position
      L8_2 = L8_2[1]
      if L7_2 == L8_2 then
        L7_2 = Engine
        L7_2 = L7_2.vec_normalize
        L8_2 = {}
        L9_2 = L4_2.direction
        L10_2 = 0
        L8_2[1] = L9_2
        L8_2[2] = L10_2
        L7_2 = L7_2(L8_2)
        L6_2 = L7_2
      else
        L7_2 = Engine
        L7_2 = L7_2.vec_normalize
        L8_2 = Engine
        L8_2 = L8_2.vec_comp_mult
        L9_2 = {}
        L10_2 = 1
        L11_2 = 0
        L9_2[1] = L10_2
        L9_2[2] = L11_2
        L10_2 = Engine
        L10_2 = L10_2.vec_sub
        L11_2 = A2_2.position
        L12_2 = L4_2.position
        L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
        L8_2, L9_2, L10_2, L11_2, L12_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
        L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
        L6_2 = L7_2
      end
      L8_2 = A2_2
      L7_2 = A2_2.hurt
      L7_2(L8_2)
      L8_2 = A2_2
      L7_2 = A2_2.knock_up
      L9_2 = 0.1
      L10_2 = Engine
      L10_2 = L10_2.vec_mult
      L11_2 = L6_2
      L12_2 = L5_2
      L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L3_2 = A0_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = {}
  L5_2 = L3_2.position
  L5_2 = L5_2[1]
  L6_2 = L3_2.direction
  L6_2 = 50 * L6_2
  L5_2 = L5_2 + L6_2
  L6_2 = L3_2.position
  L6_2 = L6_2[2]
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = {}
  L6_2 = L3_2.position
  L6_2 = L6_2[1]
  L7_2 = L3_2.direction
  L7_2 = 600 * L7_2
  L6_2 = L6_2 + L7_2
  L7_2 = L3_2.position
  L7_2 = L7_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = L3_2.opp_camp
  L6_2.affected_camp = L7_2
  L6_2.position = L4_2
  L6_2.effect = "BossForestGuard#animation_BossForestGuard_tornado"
  L6_2.interval = 0
  L6_2.time = 4
  L7_2 = {}
  L8_2 = Constants
  L8_2 = L8_2.damage_type
  L8_2 = L8_2.holy
  L7_2.damage_type = L8_2
  L7_2.field = "hp"
  L7_2.source = L3_2
  L9_2 = A0_2
  L8_2 = A0_2.get_arg0
  L8_2 = L8_2(L9_2)
  L7_2.amount = L8_2
  L8_2 = {}
  L9_2 = {}
  L10_2 = L3_2.direction
  L10_2 = 250 * L10_2
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.velocity = L9_2
  L8_2.start_position = L4_2
  L8_2.end_position = L5_2
  L8_2.aoe = 30
  L8_2.start_damage = 0
  L8_2.damage = L7_2
  L9_2 = L0_1.create
  L10_2 = L3_2
  L11_2 = L6_2
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = override_method
  L11_2 = L9_2.take_effect_at
  L12_2 = L3_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.take_effect_at = L10_2
  L10_2 = override_method
  L11_2 = L9_2.take_effect_on
  L12_2 = L4_1
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.take_effect_on = L10_2
  L10_2 = {}
  L9_2.targets = L10_2
  L11_2 = L2_2
  L10_2 = L2_2.add_area
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
end

function L6_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.BossForestGuard_tornado
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.apply_start_change
L10_1 = L2_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply_start_change = L8_1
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

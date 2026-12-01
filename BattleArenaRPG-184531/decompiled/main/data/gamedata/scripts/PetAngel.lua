local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = 4141
L2_1 = require
L3_1 = "model.battle.buffs.retract"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.caster
    L4_2 = L4_2.skills
    L4_2 = L4_2.PetAngel_atk
    if L4_2 then
      L6_2 = L4_2
      L5_2 = L4_2.take_effect_on
      L7_2 = A2_2
      L8_2 = A1_2.caster
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster
  L3_2 = L2_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.affect_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = Engine
    L7_2 = L7_2.calc_distance_sq
    L8_2 = L6_2.position
    L9_2 = A1_2.position
    L7_2 = L7_2(L8_2, L9_2)
    L7_2 = L7_2 ^ 0.5
    L8_2 = A1_2.aoe
    if L7_2 < L8_2 then
      L8_2 = L2_1.create
      L9_2 = Defs
      L9_2 = L9_2.buffs
      L9_2 = L9_2.by_id
      L10_2 = L1_1
      L9_2 = L9_2[L10_2]
      L10_2 = L6_2
      L11_2 = L2_2
      L12_2 = 70
      L13_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      L10_2 = L6_2
      L9_2 = L6_2.add_buff
      L11_2 = L8_2
      L12_2 = L2_2
      L9_2(L10_2, L11_2, L12_2)
    end
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L6_2 = A1_2
  L5_2 = A1_2.select_target
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = 1
    L7_2 = common
    L7_2 = L7_2.copy
    L8_2 = L5_2.position
    L7_2 = L7_2(L8_2)
    L8_2 = {}
    L10_2 = A1_2
    L9_2 = A1_2.affected_camp
    L9_2 = L9_2(L10_2)
    L8_2.affected_camp = L9_2
    L8_2.position = L7_2
    L8_2.effect = "PetAngel#animation_PetAngel_goal"
    L8_2.effect_scale = 0.18
    L8_2.z = -999
    L8_2.interval = 0.7
    L8_2.time = L6_2
    L9_2 = {}
    L9_2.caster = L4_2
    L10_2 = A1_2.def
    L10_2 = L10_2.aoe_radius
    L9_2.aoe = L10_2
    L10_2 = L0_1.create
    L11_2 = L4_2
    L12_2 = L8_2
    L13_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = override_method
    L12_2 = L10_2.take_effect_on
    L13_2 = L3_1
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.take_effect_on = L11_2
    L11_2 = override_method
    L12_2 = L10_2.on_battle_add
    L13_2 = L4_1
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.on_battle_add = L11_2
    L11_2 = L4_2.battle
    L12_2 = L11_2
    L11_2 = L11_2.add_area
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
end

L6_1 = pet
L6_1 = L6_1.skills
L6_1 = L6_1.PetAngel_atk
if L6_1 then
  L7_1 = override_method
  L8_1 = L6_1.take_effect_at
  L9_1 = L5_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.take_effect_at = L7_1
end

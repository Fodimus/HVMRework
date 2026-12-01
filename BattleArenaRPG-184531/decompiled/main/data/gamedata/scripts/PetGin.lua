local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 3001
L1_1 = require
L2_1 = "model.battle.buffs.retract"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.area"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.take_effect_at
  L2_2(L3_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.skill_attack
    if L4_2 then
      L4_2 = A1_2.skill_attack
      L5_2 = L4_2
      L4_2 = L4_2.take_effect_on
      L6_2 = A2_2
      L4_2(L5_2, L6_2)
    end
  end
  return L3_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  if L5_2 then
    L6_2 = {}
    L7_2 = L4_2.opp_camp
    L6_2.affected_camp = L7_2
    L7_2 = common
    L7_2 = L7_2.copy
    L8_2 = L5_2.position
    L7_2 = L7_2(L8_2)
    L6_2.position = L7_2
    L6_2.effect = "BossForestGuard#animation_BossForestGuard_tornado"
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L7_2 = L7_2 + 1
    L6_2.interval = L7_2
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L6_2.time = L7_2
    L7_2 = L4_2.direction
    L7_2 = L7_2 == -1
    L6_2.reflection = L7_2
    L7_2 = {}
    L7_2.caster = L4_2
    L8_2 = L4_2.support_skills
    L8_2 = L8_2.PetGin_atk3
    L7_2.skill_attack = L8_2
    L8_2 = A1_2.def
    L8_2 = L8_2.aoe_radius
    L7_2.aoe = L8_2
    L8_2 = L2_1.create
    L9_2 = L4_2
    L10_2 = L6_2
    L11_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = override_method
    L10_2 = L8_2.terminate
    L11_2 = L3_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.terminate = L9_2
    L9_2 = override_method
    L10_2 = L8_2.take_effect_on
    L11_2 = L4_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.take_effect_on = L9_2
    L9_2 = L4_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.add_area
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2(L7_2, L8_2, L9_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.target
  L6_2 = A1_2
  L5_2 = A1_2.base_take_effect_on
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    if L4_2 then
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L8_2 = L0_1
      L7_2 = L7_2[L8_2]
      L8_2 = {}
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      L8_2.time = L9_2
      L8_2.effect_name = "HeroLich_Sp1_Ring"
      L9_2 = Defs
      L9_2 = L9_2.effects
      L9_2 = L9_2.by_name
      L9_2 = L9_2.HeroLich_Sp1_Ring
      L8_2.effect = L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L1_1.create
      L8_2 = L6_2
      L9_2 = A2_2
      L10_2 = A1_2.unit
      L11_2 = 70
      L12_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      L9_2 = A2_2
      L8_2 = A2_2.add_buff
      L10_2 = L7_2
      L11_2 = A1_2.unit
      L8_2(L9_2, L10_2, L11_2)
    end
    L6_2 = A1_2.unit
    L6_2 = L6_2.support_skills
    L6_2 = L6_2.PetGin_atk2
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_on
      L9_2 = A2_2
      L10_2 = A3_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
end

L7_1 = pet
L7_1 = L7_1.skills
L7_1 = L7_1.PetGin_atk
if L7_1 then
  L9_1 = L7_1
  L8_1 = L7_1.register_additional_effect
  L10_1 = Defs
  L10_1 = L10_1.effects
  L10_1 = L10_1.by_name
  L10_1 = L10_1.BossForestGuard_tornado
  L8_1(L9_1, L10_1)
  L9_1 = L7_1
  L8_1 = L7_1.register_additional_effect
  L10_1 = Defs
  L10_1 = L10_1.effects
  L10_1 = L10_1.by_name
  L10_1 = L10_1.HeroLich_Sp1_Ring
  L8_1(L9_1, L10_1)
  L9_1 = L7_1
  L8_1 = L7_1.register_additional_buff
  L10_1 = L0_1
  L8_1(L9_1, L10_1)
  L8_1 = override_method
  L9_1 = L7_1.take_effect_at
  L10_1 = L5_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_at = L8_1
  L8_1 = override_method
  L9_1 = L7_1.take_effect_on
  L10_1 = L6_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_on = L8_1
end

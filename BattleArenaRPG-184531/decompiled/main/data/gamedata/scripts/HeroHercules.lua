local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.skills
  L1_2 = L1_2.HeroHercules_atk4
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.take_effect_on
    L4_2 = A0_2
    L5_2 = A0_2
    L2_2(L3_2, L4_2, L5_2)
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = A1_2.target
    if L5_2 then
      L7_2 = L4_2
      L6_2 = L4_2.set_position_near_target
      L8_2 = L5_2
      L9_2 = 70
      L10_2 = 1
      L11_2 = 140
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    end
    L6_2 = A1_2.unit
    L7_2 = L6_2
    L6_2 = L6_2.remove_buff_by_id
    L8_2 = L0_1
    L6_2(L7_2, L8_2)
  else
    L5_2 = A1_2.target
    L6_2 = nil
    if L5_2 then
      L6_2 = L5_2.position
    end
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = L6_2
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.attack_counter
  if L2_2 == 5 then
    L2_2 = L2_1
    L3_2 = A1_2.unit
    L2_2(L3_2)
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A1_2.attack_counter
    if L6_2 == 2 then
      L6_2 = 393
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L7_2 = L7_2[L6_2]
      L9_2 = A2_2
      L8_2 = A2_2.add_buff
      L10_2 = L7_2
      L11_2 = A1_2.unit
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = A1_2.unit
      L8_2 = L8_2.skills
      L8_2 = L8_2.HeroHercules_atk5
      if L8_2 then
        L10_2 = L8_2
        L9_2 = L8_2.take_effect_on
        L11_2 = A2_2
        L12_2 = A1_2.unit
        L9_2(L10_2, L11_2, L12_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.projectile
  if L4_2 then
    L4_2 = A1_2.projectile
    L5_2 = L4_2
    L4_2 = L4_2.update
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.def
  A1_2.init_def = L5_2
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = A1_2
    L5_2 = A1_2.create_projectile
    L5_2 = L5_2(L6_2)
    A1_2.projectile = L5_2
    L5_2 = A1_2.projectile
    L6_2 = L4_2.direction
    L5_2.direction = L6_2
    L5_2 = A1_2.projectile
    L6_2 = common
    L6_2 = L6_2.copy
    L7_2 = L4_2.position
    L6_2 = L6_2(L7_2)
    L5_2.position = L6_2
    L5_2 = A1_2.projectile
    L6_2 = {}
    L7_2 = L4_2.direction
    L7_2 = 1000 * L7_2
    L8_2 = 0
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.velocity = L6_2
  else
    L5_2 = A1_2.def
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L5_2
    L9_2 = {}
    L9_2.knock_back = L6_2
    L10_2 = Constants
    L10_2 = L10_2.damage_type
    L10_2 = L10_2.unknown
    L9_2.damage_type = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    A1_2.def = L7_2
    L7_2 = A1_2.projectile
    if L7_2 then
      L7_2 = A1_2.projectile
      L8_2 = L4_2.direction
      L8_2 = -L8_2
      L7_2.direction = L8_2
      L7_2 = A1_2.projectile
      L8_2 = {}
      L9_2 = L4_2.direction
      L9_2 = -1000 * L9_2
      L10_2 = 0
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L7_2.velocity = L8_2
      L7_2 = A1_2.projectile
      L8_2 = {}
      L7_2.affect_times = L8_2
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.projectile = nil
  L2_2 = A1_2.init_def
  if L2_2 then
    L2_2 = A1_2.init_def
    A1_2.def = L2_2
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = 100
  L4_2 = 393
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L6_2 = L5_2.time
  L7_2 = 10 * L6_2
  L7_2 = L7_2 - 1
  L7_2 = L7_2 * 0.04
  L6_2 = 1 + L7_2
  L7_2 = A1_2.level
  L7_2 = L7_2 * L3_2
  L7_2 = L7_2 * L6_2
  L2_2 = L2_2 + L7_2
  return L2_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 0
  L4_2 = A1_2
  L3_2 = A1_2.gs_by_damage_type
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 + L3_2
  L4_2 = A1_2
  L3_2 = A1_2.gs_by_knock
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 + L3_2
  L3_2 = 1.5
  L4_2 = 6
  L6_2 = A1_2
  L5_2 = A1_2.calc_skill_portion
  L5_2 = L5_2(L6_2)
  L6_2 = L2_2 * L3_2
  L6_2 = L6_2 * L5_2
  L2_2 = L6_2 * L4_2
  return L2_2
end

L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroHercules_ult
L14_1 = L12_1
L13_1 = L12_1.register_additional_buff
L15_1 = L0_1
L13_1(L14_1, L15_1)
L14_1 = L12_1
L13_1 = L12_1.register_additional_buff
L15_1 = 393
L13_1(L14_1, L15_1)
L13_1 = override_method
L14_1 = L12_1.start
L15_1 = L3_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.start = L13_1
L13_1 = override_method
L14_1 = L12_1.take_effect_at
L15_1 = L4_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.take_effect_at = L13_1
L13_1 = override_method
L14_1 = L12_1.finish
L15_1 = L5_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.finish = L13_1
L13_1 = override_method
L14_1 = L12_1.take_effect_on
L15_1 = L6_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.take_effect_on = L13_1
L13_1 = override_method
L14_1 = L12_1.calc_gs
L15_1 = L10_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.calc_gs = L13_1
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroHercules_atk3
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.take_effect_at
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_at = L14_1
  L14_1 = override_method
  L15_1 = L13_1.update
  L16_1 = L7_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.update = L14_1
  L14_1 = override_method
  L15_1 = L13_1.finish
  L16_1 = L9_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.finish = L14_1
  L14_1 = override_method
  L15_1 = L13_1.calc_gs
  L16_1 = L11_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.calc_gs = L14_1
end

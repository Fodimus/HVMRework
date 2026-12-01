local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2
  L3_2 = A1_2.calc_add_value
  L3_2 = L3_2(L4_2)
  L5_2 = A1_2
  L4_2 = A1_2.get_buff_params
  L6_2 = A1_2.buff_def
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = A1_2.buff_def
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.create
  L7_2 = L5_2
  L8_2 = A2_2
  L9_2 = A1_2.unit
  L10_2 = A2_2.direction
  return L6_2(L7_2, L8_2, L9_2, L10_2)
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.unit
  L2_2 = A0_2.caster
  L4_2 = L1_2
  L3_2 = L1_2.get_affected_camp
  L5_2 = L1_2.self_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Engine
    L9_2 = L9_2.calc_distance_linear
    L10_2 = L8_2.position
    L11_2 = L1_2.position
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = A0_2.damage_dist
    if L9_2 <= L10_2 and L8_2 ~= L1_2 then
      L10_2 = {}
      L11_2 = Constants
      L11_2 = L11_2.damage_type
      L11_2 = L11_2.magic
      L10_2.damage_type = L11_2
      L10_2.field = "hp"
      L10_2.source = L2_2
      L11_2 = A0_2.power
      L10_2.amount = L11_2
      L12_2 = L8_2
      L11_2 = L8_2.take_damage
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  L4_2 = A1_2.attack_interval
  if L3_2 >= L4_2 then
    L3_2 = L2_1
    L4_2 = A1_2
    L3_2(L4_2)
    L3_2 = A1_2.attack_timer
    L4_2 = A1_2.attack_interval
    L3_2 = L3_2 - L4_2
    A1_2.attack_timer = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A2_2
  L4_2 = A2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A2_2
  L4_2 = A2_2.is_invulnerable
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A2_2.delegate
    if L4_2 then
      L5_2 = A2_2
      L4_2 = A2_2.add_invulnerable_popup
      L4_2(L5_2)
    end
    L4_2 = false
    return L4_2
  end
  L4_2 = A3_2 or L4_2
  if not A3_2 then
    L4_2 = A1_2.unit
  end
  L5_2 = A1_2.def
  L5_2 = L5_2.buff_id
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[2]
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[3]
  L8_2 = A1_2.unit
  L8_2 = L8_2.skills
  L8_2 = L8_2.PetGhost_atk
  L9_2 = L8_2.buff_def
  L10_2 = common
  L10_2 = L10_2.wraptable
  L11_2 = Defs
  L11_2 = L11_2.buffs
  L11_2 = L11_2.by_id
  L11_2 = L11_2[L5_2]
  L12_2 = {}
  L13_2 = L9_2.time
  L12_2.time = L13_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = Buff
  L11_2 = L11_2.create
  L12_2 = L10_2
  L13_2 = A2_2
  L14_2 = L4_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L11_2.attack_timer = 0
  L11_2.attack_interval = L6_2
  L13_2 = A1_2
  L12_2 = A1_2.power
  L14_2 = A2_2
  L15_2 = A3_2
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L11_2.power = L12_2
  L11_2.damage_dist = L7_2
  L12_2 = override_method
  L13_2 = L11_2.update
  L14_2 = L3_1
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.update = L12_2
  L13_2 = A2_2
  L12_2 = A2_2.add_buff
  L14_2 = L11_2
  L15_2 = L4_2
  L12_2(L13_2, L14_2, L15_2)
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.unit
  L2_2 = A0_2.caster
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.self_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2[1]
  if not L4_2 then
    return
  end
  L4_2 = L1_2.battle
  L4_2 = L4_2.rand
  L6_2 = L4_2
  L5_2 = L4_2.random
  L7_2 = 1
  L8_2 = #L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L3_2[L5_2]
  L8_2 = L1_2
  L7_2 = L1_2.take_damage
  L9_2 = {}
  L10_2 = Constants
  L10_2 = L10_2.damage_type
  L10_2 = L10_2.holy
  L9_2.damage_type = L10_2
  L9_2.field = "hp"
  L9_2.source = L2_2
  L10_2 = A0_2.power
  L9_2.amount = L10_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 and 0 < L7_2 then
    L9_2 = L6_2
    L8_2 = L6_2.take_heal
    L10_2 = L7_2
    L11_2 = "hp"
    L12_2 = L2_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  L4_2 = A1_2.attack_interval
  if L3_2 >= L4_2 then
    L3_2 = L5_1
    L4_2 = A1_2
    L3_2(L4_2)
    L3_2 = A1_2.attack_timer
    L4_2 = A1_2.attack_interval
    L3_2 = L3_2 - L4_2
    A1_2.attack_timer = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A2_2
  L4_2 = A2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A2_2
  L4_2 = A2_2.is_invulnerable
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A2_2.delegate
    if L4_2 then
      L5_2 = A2_2
      L4_2 = A2_2.add_invulnerable_popup
      L4_2(L5_2)
    end
    L4_2 = false
    return L4_2
  end
  L4_2 = A3_2 or L4_2
  if not A3_2 then
    L4_2 = A1_2.unit
  end
  L5_2 = A1_2.def
  L5_2 = L5_2.buff_id
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.PetGhost_atk
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L8_2 = L6_2.buff_def
  L9_2 = common
  L9_2 = L9_2.wraptable
  L10_2 = Defs
  L10_2 = L10_2.buffs
  L10_2 = L10_2.by_id
  L10_2 = L10_2[L5_2]
  L11_2 = {}
  L12_2 = L8_2.time
  L11_2.time = L12_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = Buff
  L10_2 = L10_2.create
  L11_2 = L9_2
  L12_2 = A2_2
  L13_2 = L4_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L10_2.attack_timer = 0
  L10_2.attack_interval = L7_2
  L12_2 = A1_2
  L11_2 = A1_2.power
  L13_2 = A2_2
  L14_2 = A3_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L10_2.power = L11_2
  L11_2 = override_method
  L12_2 = L10_2.update
  L13_2 = L6_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.update = L11_2
  L12_2 = A2_2
  L11_2 = A2_2.add_buff
  L13_2 = L10_2
  L14_2 = L4_2
  L11_2(L12_2, L13_2, L14_2)
end

L8_1 = pet
L8_1 = L8_1.skills
L8_1 = L8_1.PetGhost_atk
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.create_buff
  L11_1 = L1_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_buff = L9_1
end
L9_1 = pet
L9_1 = L9_1.support_skills
L9_1 = L9_1.PetGhost_atk2
if L9_1 then
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L4_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
end
L10_1 = pet
L10_1 = L10_1.support_skills
L10_1 = L10_1.PetGhost_atk3
if L10_1 then
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L7_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
end

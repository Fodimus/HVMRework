local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2
  L3_2 = A1_2.select_force_target
  L3_2 = L3_2(L4_2)
  if L3_2 then
    return L3_2
  end
  L4_2 = A1_2.unit
  L5_2 = L4_2.buff_effects
  L5_2 = L5_2.enchanted
  L6_2 = {}
  L7_2 = A1_2.unit
  L7_2 = L7_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.foreach_alive_unit
  L10_2 = A1_2
  L9_2 = A1_2.affected_camp
  L9_2, L10_2, L11_2, L12_2, L13_2 = L9_2(L10_2)
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  for L10_2 in L7_2, L8_2, L9_2 do
    if L5_2 and L10_2 == L4_2 then
    else
      L11_2 = L10_2.buff_effects
      L11_2 = L11_2.untargetable
      if not L11_2 then
        L11_2 = Engine
        L11_2 = L11_2.calc_distance_sq
        L12_2 = A1_2.unit
        L12_2 = L12_2.position
        L13_2 = L10_2.position
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = #L6_2
        L12_2 = L12_2 + 1
        L13_2 = {}
        L13_2.dist = L11_2
        L13_2.unit = L10_2
        L6_2[L12_2] = L13_2
      end
    end
  end
  L7_2 = #L6_2
  if L7_2 < 1 then
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = L3_2
    L7_2(L8_2, L9_2)
    return
  end
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L6_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.dist
    L3_3 = A1_3.dist
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = math
  L7_2 = L7_2.ceil
  L8_2 = #L6_2
  L8_2 = L8_2 / 2
  L7_2 = L7_2(L8_2)
  L8_2 = L6_2[L7_2]
  if not L8_2 then
    L7_2 = 1
  end
  L8_2 = L6_2[L7_2]
  L8_2 = L8_2.unit
  A1_2.target = L8_2
  L8_2 = A1_2.target
  return L8_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.add_projectile
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = nil
  return L3_2
end

L2_1 = hero
L2_1 = L2_1.skills
L2_1 = L2_1.HeroPanda_atk2
if L2_1 then
  L3_1 = override_method
  L4_1 = L2_1.select_target
  L5_1 = L0_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.select_target = L3_1
  L3_1 = override_method
  L4_1 = L2_1.create_projectile
  L5_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.create_projectile = L3_1
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L4_2 = L4_2.delegate
  if L4_2 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.battle
    L4_2 = L4_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.Panda_explosion
    L6_2.def = L7_2
    L7_2 = A1_2.target
    L7_2 = L7_2.position
    L6_2.origin = L7_2
    L7_2 = A1_2.unit
    L7_2 = L7_2.direction
    L6_2.dir = L7_2
    L4_2(L5_2, L6_2)
  end
end

L4_1 = hero
L4_1 = L4_1.skills
L4_1 = L4_1.HeroPanda_atk
if L4_1 then
  L6_1 = L4_1
  L5_1 = L4_1.register_additional_effect
  L7_1 = Defs
  L7_1 = L7_1.effects
  L7_1 = L7_1.by_name
  L7_1 = L7_1.Panda_explosion
  L5_1(L6_1, L7_1)
  L5_1 = override_method
  L6_1 = L4_1.take_effect_at
  L7_1 = L3_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.take_effect_at = L5_1
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroPanda_atk5
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.take_effect_on
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.buff_def
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L4_2 = L4_2 / 100
  L5_2 = A2_2.attribs
  L5_2 = L5_2.MAGIC_RESISTANCE
  L5_2 = -1 * L5_2
  L5_2 = L5_2 * L4_2
  L5_2 = L5_2 - 0.1
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = L3_2
  L8_2 = {}
  L8_2.MAGIC_RESISTANCE = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  A1_2.buff_def = L6_2
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  A1_2.buff_def = L3_2
  return L6_2
end

L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroPanda_ult
if L7_1 then
  L8_1 = override_method
  L9_1 = L7_1.take_effect_on
  L10_1 = L5_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_on = L8_1
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroPanda_atk5
if L7_1 and L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.create_buff
  L11_1 = L6_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_buff = L9_1
end

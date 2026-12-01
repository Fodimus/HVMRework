local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = 70

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.skill
  L2_2 = L2_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[2]
  L3_2 = {}
  L4_2 = math
  L4_2 = L4_2.huge
  L5_2 = math
  L5_2 = L5_2.huge
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = nil
  L5_2 = A1_2.skill
  L5_2 = L5_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = A1_2.skill
  L8_2 = L7_2
  L7_2 = L7_2.target_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2(L8_2)
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = A1_2.source
    if L8_2 == L9_2 then
    else
      L9_2 = L8_2.buff_effects
      L9_2 = L9_2.untargetable
      if L9_2 then
      else
        L9_2 = A1_2.affect_times
        L9_2 = L9_2[L8_2]
        if not L9_2 then
          L9_2 = 0
        end
        L10_2 = L3_2[1]
        if L9_2 > L10_2 then
        else
          L10_2 = Engine
          L10_2 = L10_2.calc_distance_linear
          L11_2 = L8_2.position
          L12_2 = A1_2.source
          L12_2 = L12_2.position
          L10_2 = L10_2(L11_2, L12_2)
          L11_2 = L0_1
          L10_2 = L10_2 - L11_2
          L11_2 = L3_2[2]
          if L10_2 > L11_2 then
          else
            L11_2 = A1_2.skill
            L11_2 = L11_2.min_range
            if L10_2 > L11_2 and L2_2 > L10_2 then
              L4_2 = L8_2
              L11_2 = {}
              L12_2 = L9_2
              L13_2 = L10_2
              L11_2[1] = L12_2
              L11_2[2] = L13_2
              L3_2 = L11_2
            end
          end
        end
      end
    end
  end
  return L4_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = override_method
  L4_2 = L2_2.find_next_target
  L5_2 = L1_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.find_next_target = L3_2
  return L2_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = 0
  L5_2 = A1_2.unit
  L5_2 = L5_2.override_atk
  if L5_2 then
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L6_2 = A1_2.unit
    L6_2 = L6_2.override_atk
    L4_2 = L5_2 * L6_2
  end
  L5_2 = A1_2.def
  L6_2 = L5_2.plus_mul
  L7_2 = A1_2.unit
  L7_2 = L7_2.attribs
  L8_2 = L5_2.plus_attr
  L7_2 = L7_2[L8_2]
  if not L7_2 then
    L7_2 = 0
  end
  L8_2 = L6_2 * L7_2
  L9_2 = L5_2.base_value
  L8_2 = L8_2 + L9_2
  L8_2 = L8_2 + L4_2
  L9_2 = L8_2
  L10_2 = 1
  return L9_2, L10_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.skills
  L4_2 = L4_2.HeroDarkwing_atk
  L5_2 = A1_2.unit
  L5_2 = L5_2.override_atk
  if not L5_2 and L4_2 then
    L5_2 = override_method
    L6_2 = L4_2.power
    L7_2 = L3_1
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.power = L5_2
    L5_2 = A1_2.unit
    L5_2.override_atk = 1
  else
    L5_2 = A1_2.unit
    L6_2 = A1_2.unit
    L6_2 = L6_2.override_atk
    L6_2 = L6_2 + 1
    L5_2.override_atk = L6_2
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.attack_counter
  if L3_2 == 1 then
    L4_2 = A1_2.unit
    L5_2 = 250
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L5_2]
    L8_2 = L4_2
    L7_2 = L4_2.add_buff
    L9_2 = L6_2
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = 249
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L7_2 = A2_2
  L6_2 = A2_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.buff_def
  L2_2 = L2_2.PHYSICAL_DAMAGE
  L3_2 = A1_2.level
  L4_2 = L3_2 / 20
  L4_2 = 10 + L4_2
  L5_2 = L2_2 * L4_2
  return L5_2
end

L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroDarkwing_ult
if L9_1 then
  L10_1 = override_method
  L11_1 = L9_1.create_chain
  L12_1 = L2_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.create_chain = L10_1
  L10_1 = override_method
  L11_1 = L9_1.calc_track_multiplier
  L12_1 = L7_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.calc_track_multiplier = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroDarkwing_atk3
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_buff
  L13_1 = 249
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L6_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroDarkwing_atk2
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_buff
  L14_1 = 250
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.start
  L14_1 = L4_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.start = L12_1
  L12_1 = override_method
  L13_1 = L11_1.calc_gs
  L14_1 = L8_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.calc_gs = L12_1
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L5_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
end

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A1_2.unit
  L4_2 = A1_2.caster
  L5_2 = L4_2.abilities
  L5_2 = L5_2.HeroMaltael_ult
  L6_2 = L4_2.buff_effects
  L6_2 = L6_2.enchanted
  L7_2 = L4_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.foreach_alive_unit
  L10_2 = L5_2
  L9_2 = L5_2.affected_camp
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L9_2(L10_2)
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  for L10_2 in L7_2, L8_2, L9_2 do
    L11_2 = L10_2.buff_effects
    L11_2 = L11_2.untargetable
    if L11_2 then
    elseif L6_2 and L10_2 == L4_2 then
    else
      L11_2 = Engine
      L11_2 = L11_2.vec_sub
      L12_2 = L10_2.position
      L13_2 = L3_2.position
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L11_2[1]
      L13_2 = L4_2.direction
      L12_2 = L12_2 * L13_2
      L11_2[1] = L12_2
      L12_2 = L5_2.test_point_in_shape
      L13_2 = L11_2
      L12_2 = L12_2(L13_2)
      if L12_2 then
        L12_2 = common
        L12_2 = L12_2.is_element_in_table
        L13_2 = L4_2.affected_list
        L14_2 = L10_2
        L12_2 = L12_2(L13_2, L14_2)
        if not L12_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L4_2.affected_list
          L14_2 = L10_2
          L12_2(L13_2, L14_2)
          L12_2 = 384
          L13_2 = Defs
          L13_2 = L13_2.buffs
          L13_2 = L13_2.by_id
          L13_2 = L13_2[L12_2]
          L15_2 = L10_2
          L14_2 = L10_2.add_buff
          L16_2 = L13_2
          L17_2 = A1_2.caster
          L14_2(L15_2, L16_2, L17_2)
        end
      end
    end
  end
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L7_2(L8_2, L9_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_buff_by_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2.timer = 0
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 1
  L3_2 = A1_2.caster
  L3_2 = L3_2.affected_list
  L3_2 = #L3_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A1_2.caster
    L6_2 = L6_2.affected_list
    L6_2 = L6_2[L5_2]
    L8_2 = L6_2
    L7_2 = L6_2.is_alive
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = L1_1
      L8_2 = L6_2
      L9_2 = 384
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = A1_2.caster
  L3_2 = {}
  L2_2.affected_list = L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = {}
  L4_2.affected_list = L5_2
  L5_2 = A1_2.target
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L6_2 = L6_2[383]
  L7_2 = Buff
  L7_2 = L7_2.create
  L8_2 = L6_2
  L9_2 = L5_2
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.on_removed
  L10_2 = L2_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_removed = L8_2
  L8_2 = override_method
  L9_2 = L7_2.update
  L10_2 = L0_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L9_2 = L5_2
  L8_2 = L5_2.add_buff
  L10_2 = L7_2
  L11_2 = L4_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = A3_2
  L8_2(L9_2, L10_2, L11_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.unit
  L5_2 = common
  L5_2 = L5_2.is_element_in_table
  L6_2 = L4_2.affected_list
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = L4_2.affected_list
    L7_2 = A2_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

L5_1 = ability
L6_1 = L5_1
L5_1 = L5_1.register_additional_buff
L7_1 = 383
L5_1(L6_1, L7_1)
L5_1 = ability
L6_1 = L5_1
L5_1 = L5_1.register_additional_buff
L7_1 = 384
L5_1(L6_1, L7_1)
L5_1 = ability
L6_1 = override_method
L7_1 = ability
L7_1 = L7_1.take_effect_at
L8_1 = L3_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.take_effect_at = L6_1
L5_1 = ability
L6_1 = override_method
L7_1 = ability
L7_1 = L7_1.take_effect_on
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.take_effect_on = L6_1

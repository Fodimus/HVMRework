local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A1_2.unit
  L4_2 = A1_2.caster
  L5_2 = L4_2.skills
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroMaltael_atk5
  L3_2 = 1
  L4_2 = A1_2.caster
  L4_2 = L4_2.affected_list
  L4_2 = #L4_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A1_2.caster
    L7_2 = L7_2.affected_list
    L7_2 = L7_2[L6_2]
    L9_2 = L7_2
    L8_2 = L7_2.is_alive
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = L1_1
      L9_2 = L7_2
      L10_2 = 384
      L8_2(L9_2, L10_2)
      if L2_2 then
        L8_2 = L1_1
        L9_2 = L7_2
        L10_2 = 385
        L8_2(L9_2, L10_2)
      end
    end
  end
  L3_2 = A1_2.caster
  L4_2 = {}
  L3_2.affected_list = L4_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = {}
  L4_2.affected_list = L5_2
  L5_2 = A1_2.manual_target
  if not L5_2 then
    L5_2 = A1_2.target
  end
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
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
  L5_2 = A1_2.unit
  L5_2 = L5_2.skills
  L5_2 = L5_2.HeroMaltael_atk5
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.take_effect_on
    L8_2 = A2_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2(L7_2, L8_2, L9_2)
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 and L5_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L6_2 = L5_2 * L6_2
    L6_2 = L6_2 / 100
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.heal_plus
    L8_2 = A1_2.unit
    L9_2 = L8_2
    L8_2 = L8_2.take_heal
    L10_2 = L6_2
    L11_2 = "hp"
    L12_2 = A1_2.unit
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroMaltael_ult
L9_1 = L7_1
L8_1 = L7_1.register_additional_buff
L10_1 = 383
L8_1(L9_1, L10_1)
L8_1 = override_method
L9_1 = L7_1.take_effect_at
L10_1 = L3_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.take_effect_at = L8_1
L8_1 = override_method
L9_1 = L7_1.take_effect_on
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.take_effect_on = L8_1
L8_1 = override_method
L9_1 = L7_1.calc_events_multiplier
L10_1 = L5_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.calc_events_multiplier = L8_1
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroMaltael_atk2
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.take_effect_on
  L11_1 = L6_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_on = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroMaltael_atk3
if L9_1 then
  L10_1 = override_method
  L11_1 = L9_1.calc_events_multiplier
  L12_1 = L5_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.calc_events_multiplier = L10_1
end

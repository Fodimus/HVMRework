local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = 0.32
  L5_2 = A2_2.hp
  L6_2 = A2_2.attribs
  L6_2 = L6_2.HP
  L5_2 = L5_2 / L6_2
  L6_2 = A1_2.def
  if L4_2 > L5_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L6_2
    L9_2 = {}
    L9_2.knock_up = 0.5
    L9_2.no_dodge = true
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L10_2 = L10_2.Insidious_hit_big
    L9_2.impact_effect = L10_2
    L10_2 = L6_2.base_value
    L10_2 = L10_2 * 3
    L9_2.base_value = L10_2
    L10_2 = L6_2.plus_mul
    L10_2 = L10_2 * 3
    L9_2.plus_mul = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    A1_2.def = L7_2
  end
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
  A1_2.def = L6_2
  if L7_2 then
    L10_2 = A2_2
    L9_2 = A2_2.is_alive
    L9_2 = L9_2(L10_2)
    if not L9_2 then
      L9_2 = A2_2.config
      L9_2 = L9_2.is_summoned
      if not L9_2 then
        L9_2 = A1_2.unit
        L10_2 = L9_2
        L9_2 = L9_2.take_heal
        L11_2 = 300
        L12_2 = "mp"
        L13_2 = A1_2.unit
        L9_2(L10_2, L11_2, L12_2, L13_2)
      end
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A1_2.target
    if L3_2 then
      L4_2 = L3_2.hp
      L5_2 = L3_2.attribs
      L5_2 = L5_2.HP
      L4_2 = L4_2 / L5_2
      L5_2 = L4_2 <= 0.31
      return L5_2
    end
  end
  return L2_2
end

function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.def
  L1_2 = L1_2.script_args
  L1_2 = L1_2[3]
  if 0 < L1_2 then
    L2_2 = A0_2.cast_count
    if L1_2 > L2_2 then
      L2_2 = A0_2.cast_count
      L2_2 = L2_2 + 1
      A0_2.cast_count = L2_2
      L2_2 = true
      return L2_2
  end
  elseif 0 < L1_2 then
    L2_2 = A0_2.cast_count
    if L1_2 <= L2_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = true
  return L2_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroInsidious_atk4
  if L3_2 then
    L4_2 = A1_2.attribs
    L4_2 = L4_2.HP
    L5_2 = L3_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L4_2 = L4_2 * L5_2
    L4_2 = L4_2 / 100
    L5_2 = A1_2.hp
    if L4_2 > L5_2 then
      L5_2 = A1_2.skill5_buff
      if not L5_2 then
        L5_2 = L2_1
        L6_2 = L3_2
        L5_2 = L5_2(L6_2)
        if L5_2 then
          L6_2 = L3_2
          L5_2 = L3_2.take_effect_on
          L7_2 = A1_2
          L8_2 = A1_2
          L5_2(L6_2, L7_2, L8_2)
          A1_2.skill5_buff = true
      end
    end
    else
      L5_2 = A1_2.skill5_buff
      if L5_2 then
        L5_2 = ipairs
        L6_2 = A1_2.buff_list
        L5_2, L6_2, L7_2 = L5_2(L6_2)
        for L8_2, L9_2 in L5_2, L6_2, L7_2 do
          L10_2 = L9_2.def
          L10_2 = L10_2.id
          if L10_2 == 266 then
            return
          end
        end
        A1_2.skill5_buff = false
      end
    end
  end
end

L4_1 = hero
L4_1 = L4_1.skills
L4_1 = L4_1.HeroInsidious_ult
L6_1 = L4_1
L5_1 = L4_1.register_additional_effect
L7_1 = Defs
L7_1 = L7_1.effects
L7_1 = L7_1.by_name
L7_1 = L7_1.Insidious_hit_big
L5_1(L6_1, L7_1)
L5_1 = override_method
L6_1 = L4_1.take_effect_on
L7_1 = L0_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.take_effect_on = L5_1
L5_1 = override_method
L6_1 = L4_1.will_cast
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.will_cast = L5_1
L5_1 = hero
L5_1 = L5_1.skills
L5_1 = L5_1.HeroInsidious_atk4
if L5_1 then
  L6_1 = hero
  L6_1.skill5_buff = false
  L6_1 = hero
  L7_1 = override_method
  L8_1 = hero
  L8_1 = L8_1.update
  L9_1 = L3_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.update = L7_1
  L5_1.cast_count = 0
end

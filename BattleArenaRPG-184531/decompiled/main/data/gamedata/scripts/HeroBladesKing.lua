local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroBladesKing_ult
  L4_2 = L2_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L7_2 = L3_2
  L6_2 = L3_2.affected_camp
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.HeroBladesKing_shield_effect
    if L8_2 then
      L8_2 = L7_2.HeroBladesKing_shield_effect
      L9_2 = L8_2
      L8_2 = L8_2.destroy
      L8_2(L9_2)
      L7_2.HeroBladesKing_shield_effect = nil
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L0_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = A1_2.unit
  L5_2 = A2_2.HeroBladesKing_shield_effect
  if not L5_2 then
    L6_2 = A2_2
    L5_2 = A2_2.add_effect
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.Druid_shield
    L7_2.def = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    A2_2.HeroBladesKing_shield_effect = L5_2
  end
  return L3_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.unit
  if A2_2 ~= L4_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  if not A3_2 then
    A3_2 = A1_2.unit
  end
  L4_2 = assert
  L5_2 = A3_2
  L4_2(L5_2)
  L4_2 = assert
  L5_2 = A2_2
  L4_2(L5_2)
  L5_2 = A2_2
  L4_2 = A2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A1_2.def
  L5_2 = L4_2.impact_effect
  if L5_2 then
    L5_2 = {}
    L6_2 = L4_2.impact_effect
    L5_2.def = L6_2
    L5_2.external = true
    L5_2.shader_finish = true
    L6_2 = A1_2.need_effect_reflection
    L5_2.reflection = L6_2
    L7_2 = A2_2
    L6_2 = A2_2.add_effect
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = A2_2
  L5_2 = A2_2.is_alive
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = A1_2.buff_def
    if L5_2 then
      L6_2 = A2_2
      L5_2 = A2_2.add_buff
      L8_2 = A1_2
      L7_2 = A1_2.create_buff
      L9_2 = A2_2
      L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
      L5_2(L6_2, L7_2, L8_2, L9_2)
    end
  end
  L5_2 = true
  L6_2 = 0
  return L5_2, L6_2
end

function L3_1(A0_2)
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
  end
  L2_2 = false
  return L2_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroBladesKing_atk4
  L4_2 = L4_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[4]
  L5_2 = A1_2.unit
  L6_2 = L5_2
  L5_2 = L5_2.take_heal
  L7_2 = L4_2
  L8_2 = "hp"
  L9_2 = A1_2.unit
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = L3_2
  L5_2 = L3_2.show_skill
  L7_2 = A1_2.unit
  L7_2 = L7_2.skills
  L7_2 = L7_2.HeroBladesKing_atk4
  L7_2 = L7_2.def
  L7_2 = L7_2.id
  L5_2(L6_2, L7_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroBladesKing_atk4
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
        L5_2 = L3_1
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
          if L10_2 == 318 then
            return
          end
        end
        A1_2.skill5_buff = false
      end
    end
  end
end

L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.HeroBladesKing_ult
if L6_1 then
  L8_1 = L6_1
  L7_1 = L6_1.register_additional_effect
  L9_1 = Defs
  L9_1 = L9_1.effects
  L9_1 = L9_1.by_name
  L9_1 = L9_1.Druid_shield
  L7_1(L8_1, L9_1)
  L7_1 = override_method
  L8_1 = L6_1.take_effect_on
  L9_1 = L2_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.take_effect_on = L7_1
  L7_1 = override_method
  L8_1 = L6_1.create_buff
  L9_1 = L1_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.create_buff = L7_1
end
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroBladesKing_atk4
if L7_1 then
  L8_1 = hero
  L8_1.skill5_buff = false
  L8_1 = hero
  L9_1 = override_method
  L10_1 = hero
  L10_1 = L10_1.update
  L11_1 = L5_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.update = L9_1
  L8_1 = override_method
  L9_1 = L7_1.take_effect_on
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_on = L8_1
  L7_1.cast_count = 0
end

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  A2_2.is_damage_reflection = true
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = nil
  L5_2 = A1_2.is_damage_reflection
  if L5_2 then
    L5_2 = A1_2.damage_reflection_amount
    if not L5_2 then
      L5_2 = 0
    end
    L5_2 = L5_2 + L3_2
    A1_2.damage_reflection_amount = L5_2
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster
  L3_2 = L2_2.damage_reflection_amount
  if L3_2 then
    L3_2 = L2_2.damage_reflection_amount
    if 0 < L3_2 then
      L2_2.is_damage_reflection = false
      L4_2 = L2_2
      L3_2 = L2_2.get_affected_camp
      L5_2 = L2_2.opp_camp
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L4_2 = #L3_2
        if 0 < L4_2 then
          L4_2 = L2_2.skills
          L4_2 = L4_2.HeroArchmage_atk3
          L5_2 = {}
          L6_2 = L2_2.damage_reflection_amount
          L7_2 = #L3_2
          L6_2 = L6_2 / L7_2
          L7_2 = L4_2.def
          L7_2 = L7_2.script_args
          L7_2 = L7_2[1]
          L6_2 = L6_2 * L7_2
          L6_2 = L6_2 / 100
          L5_2.amount = L6_2
          L6_2 = Constants
          L6_2 = L6_2.damage_type
          L6_2 = L6_2.holy
          L5_2.damage_type = L6_2
          L5_2.field = "hp"
          L5_2.source = L2_2
          L6_2 = ipairs
          L7_2 = L3_2
          L6_2, L7_2, L8_2 = L6_2(L7_2)
          for L9_2, L10_2 in L6_2, L7_2, L8_2 do
            L11_2 = table
            L11_2 = L11_2.insert
            L12_2 = L2_2.reflection_damage
            L13_2 = {}
            L13_2.target = L10_2
            L13_2.dmg_data = L5_2
            L11_2(L12_2, L13_2)
          end
          L2_2.damage_reflection_amount = 0
          L2_2.is_damage_reflection = false
        end
      end
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed_damage
  L6_2 = L2_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed_damage = L4_2
  return L3_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroArchmage_atk4
  if A3_2 and A3_2 == "hp" and L5_2 and A4_2 and A4_2 ~= A1_2 then
    A1_2.heal_source = A4_2
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2.unit
  L5_2 = L5_2.skills
  L5_2 = L5_2.HeroArchmage_atk5
  if L3_2 and L5_2 then
    L6_2 = L5_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[2]
    L8_2 = L5_2
    L7_2 = L5_2.check_level
    L9_2 = A2_2
    L10_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L8_2 = L5_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[1]
      L10_2 = A2_2
      L9_2 = A2_2.take_damage
      L11_2 = {}
      L11_2.amount = L8_2
      L12_2 = Constants
      L12_2 = L12_2.damage_type
      L12_2 = L12_2.holy
      L11_2.damage_type = L12_2
      L11_2.field = "mp"
      L12_2 = A1_2.unit
      L11_2.source = L12_2
      L9_2(L10_2, L11_2)
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 / 2
  return L2_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = A1_2.unit
  L3_2 = L3_2.attribs_gs
  L3_2 = L3_2.ENERGY_SUPPLY
  L4_2 = A1_2.buff_def
  L4_2 = L4_2.ENERGY_SUPPLY
  L5_2 = A1_2.buff_def
  L5_2 = L5_2.time
  L4_2 = L4_2 * L5_2
  L3_2 = L3_2 + L4_2
  L2_2 = L2_2 * L3_2
  return L2_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroArchmage_atk3
  L3_2 = A1_2.def
  L3_2 = L3_2.base_value
  L4_2 = 40
  L5_2 = L2_2.level
  L5_2 = L5_2 - 1
  L5_2 = 30 * L5_2
  L5_2 = L3_2 + L5_2
  L6_2 = L2_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L5_2 = L5_2 * L6_2
  L5_2 = L5_2 / 100
  L5_2 = L5_2 * L4_2
  return L5_2
end

function L9_1()
  local L0_2, L1_2
  L0_2 = 3
  return L0_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.reflection_damage
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = ipairs
      L4_2 = A1_2.reflection_damage
      if not L4_2 then
        L4_2 = {}
      end
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.target
        if L8_2 then
          L8_2 = L7_2.target
          if L8_2 ~= A1_2 then
            L8_2 = L7_2.target
            L9_2 = L8_2
            L8_2 = L8_2.is_alive
            L8_2 = L8_2(L9_2)
            if L8_2 then
              L8_2 = L7_2.target
              L9_2 = L8_2
              L8_2 = L8_2.take_damage
              L10_2 = L7_2.dmg_data
              L8_2(L9_2, L10_2)
            end
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.reflection_damage = L3_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroArchmage_atk4
  L4_2 = A1_2.heal_source
  if L4_2 then
    L4_2 = A1_2.heal_source
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.heal_source
      L5_2 = L4_2
      L4_2 = L4_2.take_heal
      L6_2 = L3_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L7_2 = "hp"
      L8_2 = A1_2
      L4_2(L5_2, L6_2, L7_2, L8_2)
      L4_2 = A1_2.heal_source
      L5_2 = L4_2
      L4_2 = L4_2.take_heal
      L6_2 = L3_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[3]
      L7_2 = "mp"
      L8_2 = A1_2
      L4_2(L5_2, L6_2, L7_2, L8_2)
      A1_2.heal_source = nil
    end
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroArchmage_atk4
  L3_2 = L2_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[3]
  L4_2 = 10
  L5_2 = A1_2.unit
  L5_2 = L5_2.attribs_gs
  L5_2 = L5_2.HEAL
  L5_2 = L5_2 * L3_2
  L5_2 = L5_2 * L4_2
  return L5_2
end

function L12_1()
  local L0_2, L1_2
  L0_2 = 1
  return L0_2
end

L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroArchmage_ult
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
  L14_1 = override_method
  L15_1 = L13_1.calc_aoe_multiplier
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.calc_aoe_multiplier = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroArchmage_atk2
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.calc_gs
  L17_1 = L7_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.calc_gs = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroArchmage_atk3
if L15_1 then
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L0_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
  L16_1 = override_method
  L17_1 = L15_1.gs_by_damage_type
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.gs_by_damage_type = L16_1
  L16_1 = override_method
  L17_1 = L15_1.calc_events_multiplier
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.calc_events_multiplier = L16_1
  L16_1 = override_method
  L17_1 = L15_1.create_buff
  L18_1 = L3_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.create_buff = L16_1
  L16_1 = hero
  L17_1 = override_method
  L18_1 = hero
  L18_1 = L18_1.take_damage
  L19_1 = L1_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_damage = L17_1
  L16_1 = hero
  L17_1 = override_method
  L18_1 = hero
  L18_1 = L18_1.take_heal
  L19_1 = L4_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_heal = L17_1
  L16_1 = hero
  L17_1 = {}
  L16_1.reflection_damage = L17_1
  L16_1 = hero
  L17_1 = override_method
  L18_1 = hero
  L18_1 = L18_1.do_delay_damage
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.do_delay_damage = L17_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroArchmage_atk4
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.gs_by_damage_type
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.gs_by_damage_type = L17_1
  L17_1 = override_method
  L18_1 = L16_1.calc_events_multiplier
  L19_1 = L12_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.calc_events_multiplier = L17_1
end

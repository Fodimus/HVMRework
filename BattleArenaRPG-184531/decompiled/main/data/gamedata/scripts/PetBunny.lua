local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 1
    L4_2.time = 0.5
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.funnel_effect
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.funnel_effect
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.delayed_actions
  if not L2_2 then
    L2_2 = A1_2.caster
    L3_2 = {}
    L2_2.delayed_actions = L3_2
  end
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.caster
  L3_2 = L3_2.delayed_actions
  L4_2 = 1
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
  L3_2 = A1_2.delayed_actions
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = A1_2.delayed_actions
      L3_2 = #L3_2
      L4_2 = L3_2
      L5_2 = 1
      L6_2 = -1
      for L7_2 = L4_2, L5_2, L6_2 do
        L8_2 = A1_2.delayed_actions
        L8_2 = L8_2[L7_2]
        L9_2 = {}
        L10_2 = L8_2.power
        L9_2.amount = L10_2
        L10_2 = Constants
        L10_2 = L10_2.damage_type
        L10_2 = L10_2.magic
        L9_2.damage_type = L10_2
        L9_2.field = "hp"
        L10_2 = L8_2.caster
        L9_2.source = L10_2
        L10_2 = L8_2.unit
        L11_2 = L10_2
        L10_2 = L10_2.take_damage
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
        L10_2 = A1_2.delayed_actions
        L10_2[L7_2] = nil
      end
      A1_2.delayed_actions = nil
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.delegate
  if L4_2 then
    L4_2 = A2_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.make_visible
    L6_2 = {}
    L6_2.alpha = 0
    L6_2.time = 0.5
    L4_2(L5_2, L6_2)
  end
  L5_2 = A2_2
  L4_2 = A2_2.add_hide_hp
  L4_2(L5_2)
  L4_2 = A2_2.battle
  L4_2 = L4_2.delegate
  if L4_2 then
    L4_2 = A2_2.battle
    L4_2 = L4_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.HeroLuna_sp4_hole
    L6_2.def = L7_2
    L7_2 = A2_2.position
    L6_2.origin = L7_2
    L7_2 = A2_2.direction
    L6_2.dir = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    A2_2.funnel_effect = L4_2
  end
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L3_2.power = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L0_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed_damage
  L6_2 = L1_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed_damage = L4_2
  return L3_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L6_2 = L5_2[1]
  if not L6_2 then
    return
  end
  L6_2 = L4_2.battle
  L6_2 = L6_2.rand
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L9_2 = #L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 1
  L9_2 = L7_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L6_2
    L12_2 = L6_2.random
    L14_2 = 1
    L15_2 = #L5_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = L5_2[L12_2]
    L15_2 = A1_2
    L14_2 = A1_2.base_take_effect_on
    L16_2 = L13_2
    L17_2 = A3_2
    L14_2(L15_2, L16_2, L17_2)
    L14_2 = table
    L14_2 = L14_2.remove
    L15_2 = L5_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  L8_2 = L5_2[1]
  if L8_2 then
    L8_2 = L4_2.support_skills
    L8_2 = L8_2.PetBunny_atk2
    if L8_2 then
      L9_2 = ipairs
      L10_2 = L5_2
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L15_2 = L8_2
        L14_2 = L8_2.take_effect_on
        L16_2 = L13_2
        L17_2 = A3_2
        L14_2(L15_2, L16_2, L17_2)
      end
    end
    L9_2 = L4_2.support_skills
    L9_2 = L9_2.PetBunny_atk3
    if L9_2 then
      L10_2 = ipairs
      L11_2 = L5_2
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L16_2 = L9_2
        L15_2 = L9_2.take_effect_on
        L17_2 = L14_2
        L18_2 = A3_2
        L15_2(L16_2, L17_2, L18_2)
      end
    end
  end
end

L5_1 = pet
L5_1 = L5_1.skills
L5_1 = L5_1.PetBunny_atk
if L5_1 then
  L6_1 = {}
  L5_1.affected_unit = L6_1
  L7_1 = L5_1
  L6_1 = L5_1.register_additional_effect
  L8_1 = Defs
  L8_1 = L8_1.effects
  L8_1 = L8_1.by_name
  L8_1 = L8_1.HeroLuna_sp4_hole
  L6_1(L7_1, L8_1)
  L6_1 = pet
  L7_1 = override_method
  L8_1 = pet
  L8_1 = L8_1.do_delay_damage
  L9_1 = L2_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.do_delay_damage = L7_1
  L6_1 = override_method
  L7_1 = L5_1.take_effect_at
  L8_1 = L4_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.take_effect_at = L6_1
  L6_1 = override_method
  L7_1 = L5_1.create_buff
  L8_1 = L3_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.create_buff = L6_1
end

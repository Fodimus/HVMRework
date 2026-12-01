local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.support_skills
  L4_2 = L4_2.PetSkull_atk3
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_on
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 0
    L4_2.time = 0.5
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.add_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L3_2 = A1_2.unit
    L3_2 = L3_2.battle
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.PetSkull_funnel
    L5_2.def = L6_2
    L6_2 = A1_2.unit
    L6_2 = L6_2.position
    L5_2.origin = L6_2
    L6_2 = A1_2.unit
    L6_2 = L6_2.direction
    L5_2.dir = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.funnel_effect = L3_2
  end
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.PetSkull_atk
  L3_2 = L2_2.affected_unit
  L3_2 = L3_2 + 1
  L2_2.affected_unit = L3_2
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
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
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L3_2 = A1_2.unit
    L3_2 = L3_2.battle
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.PetSkull_funnel
    L5_2.def = L6_2
    L6_2 = A1_2.unit
    L6_2 = L6_2.position
    L5_2.origin = L6_2
    L6_2 = A1_2.unit
    L6_2 = L6_2.direction
    L5_2.dir = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.funnel_effect = L3_2
  end
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.PetSkull_atk
  L3_2 = L2_2.affected_unit
  L3_2 = L3_2 - 1
  L2_2.affected_unit = L3_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L3_1(A0_2, A1_2)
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
  L5_2 = A1_2.unit
  L5_2 = L5_2.position
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
  L3_2 = A1_2.delayed_actions
  if L3_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.PetSkull_atk
    L3_2 = L3_2.affected_unit
    if not (0 < L3_2) then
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
          L9_2 = A1_2.support_skills
          L9_2 = L9_2.PetSkull_atk2
          if L9_2 then
            L11_2 = L9_2
            L10_2 = L9_2.take_effect_at
            L12_2 = L8_2
            L13_2 = A1_2
            L10_2(L11_2, L12_2, L13_2)
          end
          L10_2 = A1_2.delayed_actions
          L10_2[L7_2] = nil
        end
        A1_2.delayed_actions = nil
      end
    end
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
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
    L15_2 = L13_2
    L14_2 = L13_2.is_alive
    L14_2 = L14_2(L15_2)
    if L14_2 then
      L14_2 = Buff
      L14_2 = L14_2.create
      L15_2 = Defs
      L15_2 = L15_2.buffs
      L15_2 = L15_2.by_id
      L16_2 = A1_2.def
      L16_2 = L16_2.script_args
      L16_2 = L16_2[2]
      L15_2 = L15_2[L16_2]
      L16_2 = L13_2
      L17_2 = L4_2
      L18_2 = 70
      L19_2 = A1_2
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
      L15_2 = override_method
      L16_2 = L14_2.on_removed
      L17_2 = L2_1
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.on_removed = L15_2
      L15_2 = override_method
      L16_2 = L14_2.on_added
      L17_2 = L1_1
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.on_added = L15_2
      L15_2 = override_method
      L16_2 = L14_2.on_removed_damage
      L17_2 = L3_1
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.on_removed_damage = L15_2
      L16_2 = L13_2
      L15_2 = L13_2.add_buff
      L17_2 = L14_2
      L18_2 = L4_2
      L15_2(L16_2, L17_2, L18_2)
    end
    L14_2 = table
    L14_2 = L14_2.remove
    L15_2 = L5_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
end

L6_1 = pet
L6_1 = L6_1.skills
L6_1 = L6_1.PetSkull_atk
if L6_1 then
  L7_1 = pet
  L8_1 = override_method
  L9_1 = pet
  L9_1 = L9_1.do_delay_damage
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.do_delay_damage = L8_1
  L6_1.affected_unit = 0
  L8_1 = L6_1
  L7_1 = L6_1.register_additional_effect
  L9_1 = Defs
  L9_1 = L9_1.effects
  L9_1 = L9_1.by_name
  L9_1 = L9_1.PetSkull_funnel
  L7_1(L8_1, L9_1)
  L7_1 = override_method
  L8_1 = L6_1.take_effect_at
  L9_1 = L5_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.take_effect_at = L7_1
end
L7_1 = pet
L7_1 = L7_1.support_skills
L7_1 = L7_1.PetSkull_atk2
if L7_1 then
  L8_1 = override_method
  L9_1 = L7_1.take_effect_on
  L10_1 = L0_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_on = L8_1
end

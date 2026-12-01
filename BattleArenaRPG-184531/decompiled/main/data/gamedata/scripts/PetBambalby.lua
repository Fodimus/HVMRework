local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = 521

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster
  L3_2 = {}
  L2_2.slow_list = L3_2
  L2_2 = A1_2.caster
  L3_2 = A1_2.unit
  L2_2.cast_PetBambalby_atk2 = L3_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster
  L2_2.cast_PetBambalby_atk2 = nil
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.timer
  if 0 <= L2_2 then
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = A1_2.caster
    L3_2 = L3_2.reflection_damage
    L4_2 = {}
    L5_2 = A1_2.caster
    L5_2 = L5_2.support_skills
    L5_2 = L5_2.PetBambalby_atk3
    L4_2.skill = L5_2
    L5_2 = A1_2.unit
    L5_2 = L5_2.position
    L4_2.position = L5_2
    L2_2(L3_2, L4_2)
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  L4_2 = A1_2.attack_interval
  if L3_2 >= L4_2 then
    L3_2 = A1_2.attack_timer
    L4_2 = A1_2.attack_interval
    L3_2 = L3_2 - L4_2
    A1_2.attack_timer = L3_2
    L3_2 = A1_2.caster
    L4_2 = A1_2.unit
    L5_2 = L3_2.support_skills
    L5_2 = L5_2.PetBambalby_atk2
    L7_2 = L5_2
    L6_2 = L5_2.take_effect_at
    L8_2 = L4_2.position
    L6_2(L7_2, L8_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.support_skills
  L4_2 = L4_2.PetBambalby_atk2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 then
    L5_2.attack_timer = 0
    L6_2 = L4_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L5_2.attack_interval = L6_2
    L6_2 = override_method
    L7_2 = L5_2.update
    L8_2 = L4_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.update = L6_2
    L6_2 = override_method
    L7_2 = L5_2.on_removed
    L8_2 = L2_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.on_removed = L6_2
    L6_2 = override_method
    L7_2 = L5_2.on_added
    L8_2 = L1_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.on_added = L6_2
  end
  L6_2 = L3_2.support_skills
  L6_2 = L6_2.PetBambalby_atk3
  if L6_2 then
    L7_2 = override_method
    L8_2 = L5_2.on_removed_damage
    L9_2 = L3_1
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.on_removed_damage = L7_2
  end
  return L5_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  return L4_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.support_skills
  L2_2 = L2_2.PetBambalby_atk2
  L4_2 = A1_2
  L3_2 = A1_2.get_affected_camp
  L5_2 = A1_2.opp_camp
  L6_2 = nil
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.slow_list
    L9_2 = L9_2[L8_2]
    if not L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.is_invulnerable
      L9_2 = L9_2(L10_2)
      if not L9_2 then
        L9_2 = Engine
        L9_2 = L9_2.calc_distance_linear
        L10_2 = A1_2.position
        L11_2 = L8_2.position
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = L2_2.def
        L10_2 = L10_2.aoe_radius
        if L9_2 <= L10_2 then
          L10_2 = Buff
          L10_2 = L10_2.create
          L11_2 = Defs
          L11_2 = L11_2.buffs
          L11_2 = L11_2.by_id
          L12_2 = L0_1
          L11_2 = L11_2[L12_2]
          L12_2 = L8_2
          L13_2 = A0_2
          L10_2 = L10_2(L11_2, L12_2, L13_2)
          L12_2 = L8_2
          L11_2 = L8_2.add_buff
          L13_2 = L10_2
          L14_2 = A0_2
          L11_2(L12_2, L13_2, L14_2)
          L11_2 = A0_2.slow_list
          L11_2[L8_2] = true
        end
      end
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.cast_PetBambalby_atk2
  if L3_2 then
    L3_2 = A1_2.slow_list
    if L3_2 then
      L3_2 = L7_1
      L4_2 = A1_2
      L5_2 = A1_2.cast_PetBambalby_atk2
      L3_2(L4_2, L5_2)
  end
  else
    L3_2 = A1_2.slow_list
    if L3_2 then
      L3_2 = pairs
      L4_2 = A1_2.slow_list
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L9_2 = L6_2
        L8_2 = L6_2.remove_buff_by_id
        L10_2 = L0_1
        L8_2(L9_2, L10_2)
      end
      A1_2.slow_list = nil
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L9_1(A0_2, A1_2, A2_2)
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
        L8_2 = L7_2.skill
        if L8_2 then
          L8_2 = L7_2.position
          if L8_2 then
            L8_2 = L7_2.skill
            L9_2 = L8_2
            L8_2 = L8_2.take_effect_at
            L10_2 = L7_2.position
            L8_2(L9_2, L10_2)
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.reflection_damage = L3_2
end

L10_1 = pet
L10_1 = L10_1.skills
L10_1 = L10_1.PetBambalby_atk
L11_1 = pet
L11_1 = L11_1.support_skills
L11_1 = L11_1.PetBambalby_atk2
L12_1 = pet
L12_1 = L12_1.support_skills
L12_1 = L12_1.PetBambalby_atk3
if L10_1 and (L11_1 or L12_1) then
  L13_1 = override_method
  L14_1 = L10_1.create_buff
  L15_1 = L5_1
  L13_1 = L13_1(L14_1, L15_1)
  L10_1.create_buff = L13_1
  L13_1 = override_method
  L14_1 = L10_1.take_effect_on
  L15_1 = L6_1
  L13_1 = L13_1(L14_1, L15_1)
  L10_1.take_effect_on = L13_1
  if L12_1 then
    L13_1 = pet
    L14_1 = {}
    L13_1.reflection_damage = L14_1
    L13_1 = pet
    L14_1 = override_method
    L15_1 = pet
    L15_1 = L15_1.do_delay_damage
    L16_1 = L9_1
    L14_1 = L14_1(L15_1, L16_1)
    L13_1.do_delay_damage = L14_1
  end
end
if L11_1 then
  L14_1 = L11_1
  L13_1 = L11_1.register_additional_buff
  L15_1 = L0_1
  L13_1(L14_1, L15_1)
  L13_1 = pet
  L14_1 = override_method
  L15_1 = pet
  L15_1 = L15_1.update
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.update = L14_1
end

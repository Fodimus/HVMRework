local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 6

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.unit
  L4_2 = {}
  L3_2.support_targets = L4_2
  L4_2 = {}
  L3_2.support_targets_list = L4_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L6_2 = A1_2
  L5_2 = A1_2.affected_camp
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L4_2 = L3_2[1]
  if not L4_2 then
    return
  end
  L4_2 = L2_2.battle
  L4_2 = L4_2.rand
  L5_2 = 1
  L6_2 = 2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = L4_2
    L9_2 = L4_2.random
    L11_2 = 1
    L12_2 = #L3_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = L3_2[L9_2]
    L11_2 = table
    L11_2 = L11_2.remove
    L12_2 = L3_2
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
    L11_2 = A0_2
    L12_2 = A1_2
    L11_2 = L11_2(L12_2)
    L13_2 = L11_2
    L12_2 = L11_2.enable_track
    L14_2 = L10_2
    L12_2(L13_2, L14_2)
    L12_2 = L2_2.battle
    L13_2 = L12_2
    L12_2 = L12_2.add_projectile
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L12_2 = L3_2[1]
    if not L12_2 then
      return
    end
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A1_2.unit
    L6_2 = L5_2.support_skills
    L6_2 = L6_2.PetGoblin_atk2
    if L6_2 and A2_2 then
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_at
      L9_2 = A2_2.position
      L7_2(L8_2, L9_2)
    end
    L7_2 = L5_2.support_skills
    L7_2 = L7_2.PetGoblin_atk3
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.take_effect_on
      L10_2 = A2_2
      L11_2 = A3_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A1_2.unit
    L6_2 = L5_2.support_targets
    L6_2 = L6_2[A2_2]
    if not L6_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L5_2.support_targets_list
      L8_2 = A2_2
      L6_2(L7_2, L8_2)
    end
    L6_2 = L5_2.support_targets
    L6_2[A2_2] = true
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L5_2 = ipairs
  L6_2 = L4_2.support_targets_list
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Buff
    L10_2 = L10_2.check_add_buff
    L11_2 = L4_2.battle
    L11_2 = L11_2.rand
    L12_2 = A1_2.buff_def
    L13_2 = A1_2.level
    L14_2 = L9_2
    L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    if L10_2 then
      L13_2 = L9_2
      L12_2 = L9_2.add_buff
      L15_2 = A1_2
      L14_2 = A1_2.create_buff
      L16_2 = L9_2
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = L4_2
      L12_2(L13_2, L14_2, L15_2)
      L12_2 = common
      L12_2 = L12_2.wraptable
      L13_2 = Defs
      L13_2 = L13_2.buffs
      L13_2 = L13_2.by_id
      L14_2 = L0_1
      L13_2 = L13_2[L14_2]
      L14_2 = {}
      L15_2 = A1_2.def
      L15_2 = L15_2.script_args
      L15_2 = L15_2[2]
      L14_2.time = L15_2
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = Buff
      L13_2 = L13_2.create
      L14_2 = L12_2
      L15_2 = L9_2
      L16_2 = L4_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L15_2 = L9_2
      L14_2 = L9_2.add_buff
      L16_2 = L13_2
      L17_2 = L4_2
      L14_2(L15_2, L16_2, L17_2)
    end
  end
end

L6_1 = pet
L6_1 = L6_1.skills
L6_1 = L6_1.PetGoblin_atk
if L6_1 then
  L7_1 = override_method
  L8_1 = L6_1.create_projectile
  L9_1 = L2_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.create_projectile = L7_1
  L7_1 = override_method
  L8_1 = L6_1.take_effect_on
  L9_1 = L3_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.take_effect_on = L7_1
  L7_1 = override_method
  L8_1 = L6_1.start
  L9_1 = L1_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.start = L7_1
end
L7_1 = pet
L7_1 = L7_1.support_skills
L7_1 = L7_1.PetGoblin_atk2
if L7_1 then
  L8_1 = override_method
  L9_1 = L7_1.take_effect_on
  L10_1 = L4_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_on = L8_1
end
L8_1 = pet
L8_1 = L8_1.support_skills
L8_1 = L8_1.PetGoblin_atk3
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.take_effect_on
  L11_1 = L5_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_on = L9_1
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_buff
  L11_1 = L0_1
  L9_1(L10_1, L11_1)
end

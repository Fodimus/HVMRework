local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)
L1_1 = 445

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.unit
  L5_2 = {}
  A1_2.sp_effects_list = L5_2
  L5_2 = {}
  A1_2.fear_applyed = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L5_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A0_3.attribs
    L2_3 = L2_3.MAGIC_STRENGTH
    if not L2_3 then
      L2_3 = 0
    end
    L3_3 = A1_3.attribs
    L3_3 = L3_3.MAGIC_STRENGTH
    if not L3_3 then
      L3_3 = 0
    end
    L5_3 = A0_3
    L4_3 = A0_3.is_invulnerable
    L4_3 = L4_3(L5_3)
    if L4_3 then
      L5_3 = A1_3
      L4_3 = A1_3.is_invulnerable
      L4_3 = L4_3(L5_3)
      if L4_3 then
        L4_3 = L2_3 > L3_3
        return L4_3
    end
    else
      L5_3 = A0_3
      L4_3 = A0_3.is_invulnerable
      L4_3 = L4_3(L5_3)
      if not L4_3 then
        L5_3 = A1_3
        L4_3 = A1_3.is_invulnerable
        L4_3 = L4_3(L5_3)
        if not L4_3 then
          goto lbl_38
        end
      end
      L5_3 = A0_3
      L4_3 = A0_3.is_invulnerable
      L4_3 = L4_3(L5_3)
      L4_3 = not L4_3
      do return L4_3 end
      goto lbl_43
      ::lbl_38::
      L4_3 = L2_3 > L3_3
      return L4_3
    end
    ::lbl_43::
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = A1_2.sp_effects_list
    L11_2[L10_2] = L9_2
  end
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A1_2
    L11_2 = A1_2.take_effect_on
    L13_2 = L10_2
    L14_2 = L4_2
    L11_2(L12_2, L13_2, L14_2)
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.master
  if L2_2 then
    L2_2 = A1_2.master
    L2_2 = L2_2.fear_applyed
    if L2_2 then
      L2_2 = A1_2.master
      L2_2 = L2_2.fear_applyed
      L3_2 = A1_2.unit
      L2_2[L3_2] = A1_2
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.master
  if L2_2 then
    L2_2 = A1_2.master
    L2_2 = L2_2.fear_applyed
    if L2_2 then
      L2_2 = A1_2.master
      L2_2 = L2_2.fear_applyed
      L3_2 = A1_2.unit
      L2_2[L3_2] = nil
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.support_skill
  if L2_2 then
    L2_2 = A1_2.support_skill
    L3_2 = L2_2
    L2_2 = L2_2.take_effect_at
    L4_2 = A1_2.unit
    L4_2 = L4_2.position
    L5_2 = A1_2.caster
    L2_2(L3_2, L4_2, L5_2)
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L6_2 = A1_2.unit
  L8_2 = A1_2
  L7_2 = A1_2.base_take_effect_on
  L9_2 = A2_2
  L10_2 = A3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = A1_2.sp_effects_list
  if not L8_2 then
    L8_2 = {}
  end
  L8_2 = L8_2[A2_2]
  if L7_2 then
    L10_2 = A2_2
    L9_2 = A2_2.is_alive
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L9_2 = A2_2.sentinel_island_boss
      if L9_2 then
        L10_2 = A2_2
        L9_2 = A2_2.add_immune_popup
        L9_2(L10_2)
      elseif L8_2 and L4_2 >= L8_2 then
        L9_2 = common
        L9_2 = L9_2.wraptable
        L10_2 = Defs
        L10_2 = L10_2.buffs
        L10_2 = L10_2.by_id
        L11_2 = L1_1
        L10_2 = L10_2[L11_2]
        L11_2 = {}
        L11_2.time = L5_2
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = L0_1.create
        L11_2 = L9_2
        L12_2 = A2_2
        L13_2 = L6_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L10_2.master = A1_2
        L11_2 = override_method
        L12_2 = L10_2.on_added
        L13_2 = L3_1
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.on_added = L11_2
        L11_2 = override_method
        L12_2 = L10_2.on_removed
        L13_2 = L4_1
        L11_2 = L11_2(L12_2, L13_2)
        L10_2.on_removed = L11_2
        L11_2 = L6_2.support_skills
        L11_2 = L11_2.PetPhobos_atk3
        if L11_2 then
          L10_2.support_skill = L11_2
          L12_2 = override_method
          L13_2 = L10_2.on_removed_damage
          L14_2 = L5_1
          L12_2 = L12_2(L13_2, L14_2)
          L10_2.on_removed_damage = L12_2
        end
        L13_2 = A2_2
        L12_2 = A2_2.add_buff
        L14_2 = L10_2
        L15_2 = L6_2
        L12_2(L13_2, L14_2, L15_2)
      end
      L9_2 = L6_2.support_skills
      L9_2 = L9_2.PetPhobos_atk2
      if L9_2 then
        L11_2 = L9_2
        L10_2 = L9_2.take_effect_on
        L12_2 = A2_2
        L13_2 = A3_2
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.PetPhobos_atk
  L5_2 = L4_2.fear_applyed
  if L5_2 then
    L5_2 = L4_2.fear_applyed
    L5_2 = L5_2[A2_2]
    if L5_2 then
      L5_2 = A1_2.def
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = L5_2
      L8_2 = {}
      L9_2 = Constants
      L9_2 = L9_2.damage_type
      L9_2 = L9_2.holy
      L8_2.damage_type = L9_2
      L6_2 = L6_2(L7_2, L8_2)
      A1_2.def = L6_2
      L6_2 = A0_2
      L7_2 = A1_2
      L8_2 = A2_2
      L9_2 = A3_2
      L6_2(L7_2, L8_2, L9_2)
      A1_2.def = L5_2
  end
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L8_1 = pet
L8_1 = L8_1.skills
L8_1 = L8_1.PetPhobos_atk
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.take_effect_at
  L11_1 = L2_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_at = L9_1
  L9_1 = override_method
  L10_1 = L8_1.take_effect_on
  L11_1 = L6_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_on = L9_1
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_buff
  L11_1 = L1_1
  L9_1(L10_1, L11_1)
end
L9_1 = pet
L9_1 = L9_1.support_skills
L9_1 = L9_1.PetPhobos_atk2
if L9_1 then
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L7_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
end

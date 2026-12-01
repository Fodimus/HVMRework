local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = 10
L1_1 = 514

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.is_alive
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A1_2.support_1
    if L2_2 then
      L2_2 = table
      L2_2 = L2_2.insert
      L3_2 = A1_2.caster
      L3_2 = L3_2.reflection_damage
      L4_2 = {}
      L5_2 = A1_2.support_1
      L4_2.skill = L5_2
      L5_2 = A1_2.unit
      L4_2.target = L5_2
      L2_2(L3_2, L4_2)
    end
    L2_2 = A1_2.support_2
    if L2_2 then
      L2_2 = table
      L2_2 = L2_2.insert
      L3_2 = A1_2.caster
      L3_2 = L3_2.reflection_damage
      L4_2 = {}
      L5_2 = A1_2.support_2
      L4_2.skill = L5_2
      L5_2 = A1_2.unit
      L4_2.target = L5_2
      L2_2(L3_2, L4_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A1_2.unit
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L8_2 = L0_1
      L7_2 = L7_2[L8_2]
      L8_2 = {}
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      L8_2.time = L9_2
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[2]
      L8_2.MAGIC_SPEEDER = L9_2
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[3]
      L8_2.HEALTH_SUPPLY = L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = Buff
      L7_2 = L7_2.create
      L8_2 = L6_2
      L9_2 = A2_2
      L10_2 = L5_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L8_2 = L5_2.support_skills
      L8_2 = L8_2.PetPenguin_atk2
      L9_2 = L5_2.support_skills
      L9_2 = L9_2.PetPenguin_atk3
      if L8_2 or L9_2 then
        L7_2.support_1 = L8_2
        L7_2.support_2 = L9_2
        L10_2 = override_method
        L11_2 = L7_2.on_removed_damage
        L12_2 = L2_1
        L10_2 = L10_2(L11_2, L12_2)
        L7_2.on_removed_damage = L10_2
      end
      L11_2 = A2_2
      L10_2 = A2_2.add_buff
      L12_2 = L7_2
      L13_2 = L5_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
  return L4_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
          L8_2 = L7_2.target
          if L8_2 then
            L8_2 = L7_2.target
            L9_2 = L8_2
            L8_2 = L8_2.is_alive
            L8_2 = L8_2(L9_2)
            if L8_2 then
              L8_2 = L7_2.skill
              L9_2 = L8_2
              L8_2 = L8_2.take_effect_on
              L10_2 = L7_2.target
              L11_2 = A1_2
              L8_2(L9_2, L10_2, L11_2)
            end
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.reflection_damage = L3_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A1_2.unit
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L8_2 = L1_1
      L7_2 = L7_2[L8_2]
      L8_2 = {}
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[1]
      L8_2.time = L9_2
      L9_2 = A1_2.def
      L9_2 = L9_2.script_args
      L9_2 = L9_2[2]
      L8_2.PHYSICAL_ARMOR = L9_2
      L8_2.effect_name = "HeroSeaWolf_shield"
      L9_2 = Defs
      L9_2 = L9_2.effects
      L9_2 = L9_2.by_name
      L9_2 = L9_2.HeroSeaWolf_shield
      L8_2.effect = L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = Buff
      L7_2 = L7_2.create
      L8_2 = L6_2
      L9_2 = A2_2
      L10_2 = L5_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = A2_2
      L8_2 = A2_2.add_buff
      L10_2 = L7_2
      L11_2 = L5_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

L6_1 = pet
L6_1 = L6_1.skills
L6_1 = L6_1.PetPenguin_atk
if L6_1 then
  L7_1 = override_method
  L8_1 = L6_1.take_effect_on
  L9_1 = L3_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.take_effect_on = L7_1
end
L7_1 = pet
L7_1 = L7_1.support_skills
L7_1 = L7_1.PetPenguin_atk2
L8_1 = pet
L8_1 = L8_1.support_skills
L8_1 = L8_1.PetPenguin_atk3
if L7_1 or L8_1 then
  L9_1 = pet
  L10_1 = {}
  L9_1.reflection_damage = L10_1
  L9_1 = pet
  L10_1 = override_method
  L11_1 = pet
  L11_1 = L11_1.do_delay_damage
  L12_1 = L4_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.do_delay_damage = L10_1
  if L8_1 then
    L9_1 = override_method
    L10_1 = L8_1.take_effect_on
    L11_1 = L5_1
    L9_1 = L9_1(L10_1, L11_1)
    L8_1.take_effect_on = L9_1
    L10_1 = L8_1
    L9_1 = L8_1.register_additional_effect
    L11_1 = Defs
    L11_1 = L11_1.effects
    L11_1 = L11_1.by_name
    L11_1 = L11_1.HeroSeaWolf_shield
    L9_1(L10_1, L11_1)
  end
end

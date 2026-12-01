local L0_33451, L2_33453 = require, "model.battle.buffs.fear"
L0_33451 = L0_33451(L2_33453)

function L2_33453(A0_33457, A1_33458, A2_33459, A3_33460)
  local L4_33461, L5_33462 = A1_33458.base_take_effect_on, A1_33458, A2_33459
  local L6_33463 = A2_33459, A3_33460
  L4_33461 = L4_33461(L5_33462, L6_33463, A3_33460)
  if L4_33461 then
    L5_33462 = A1_33458.unit
    L6_33463 = Defs
    L6_33463 = L6_33463.buffs
    L6_33463 = L6_33463.by_id
    local L6_33463, L7_33464 = L6_33463[A1_33458.def.script_args[1]], A1_33458.def.script_args[1]
    L7_33464 = L0_33451.create
    L7_33464 = L7_33464(L6_33463, A2_33459, A1_33458.unit, A2_33459.direction)
    local L8_33465 = A2_33459.add_buff, A2_33459, L7_33464
    L8_33465(A2_33459, L7_33464, L5_33462)
    L8_33465 = L5_33462.support_skills
    L8_33465 = L8_33465.PetBadWolf_atk2
    if L8_33465 then
      local L9_33466 = L8_33465.take_effect_on, L8_33465, A2_33459
      L9_33466(L8_33465, A2_33459, A3_33460)
    end
    L9_33466 = L5_33462.support_skills
    L9_33466 = L9_33466.PetBadWolf_atk3
    if L9_33466 then
      if common.is_element_in_table(A2_33459.def.tags, "elf") then
        L9_33466:take_effect_on(A2_33459, A3_33460)
      else
        local L10_33467, L11_33468 = A2_33459.add_buff, A2_33459
        local L14_33471 = L9_33466:create_buff(A2_33459)
        L10_33467(L11_33468, L14_33471, L5_33462)
        local L13_33470 = L5_33462
      end
    end
  end
  return L4_33461
end

if pet.skills.PetBadWolf_atk then
  local L3_33454 = pet.skills.PetBadWolf_atk, pet.skills.PetBadWolf_atk.register_additional_effect, pet.skills.PetBadWolf_atk, Defs
  pet.skills.PetBadWolf_atk:register_additional_effect(Defs.effects.by_name.HeroJackVlad_sp3)
  local L4_33455 = override_method, L3_33454.take_effect_on, L2_33453
  local L4_33455, L5_33456 = L4_33455(L3_33454.take_effect_on, L2_33453), L3_33454.take_effect_on
  L3_33454.take_effect_on = L4_33455
end

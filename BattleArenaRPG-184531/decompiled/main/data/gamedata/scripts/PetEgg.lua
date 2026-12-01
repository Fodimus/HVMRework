if pet.skills.PetEgg_atk then
  pet.skills.PetEgg_atk.take_effect_on = override_method(pet.skills.PetEgg_atk.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_) then
        if _ARG_1_.unit.support_skills.PetEgg_atk2 then
        end
        if _ARG_1_.unit.support_skills.PetEgg_atk3 and _ARG_2_.def.role == Constants.unit_role.doctor then
        end
      end
      return (_ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_))
    end
  end)
end

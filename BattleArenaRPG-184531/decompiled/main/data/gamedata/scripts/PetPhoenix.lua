if pet.skills.PetPhoenix_atk then
  pet.skills.PetPhoenix_atk.take_effect_on = override_method(pet.skills.PetPhoenix_atk.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_) then
        if _ARG_1_.unit.support_skills.PetPhoenix_atk2 and _ARG_2_ then
        end
        if _ARG_1_.unit.support_skills.PetPhoenix_atk3 and _ARG_2_ then
        end
      end
    end
  end)
end

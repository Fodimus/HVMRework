if pet.skills.PetStarCat_atk then
  pet.skills.PetStarCat_atk.take_effect_at = override_method(pet.skills.PetStarCat_atk.take_effect_at, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
    end
  end)
  pet.skills.PetStarCat_atk.take_effect_on = override_method(pet.skills.PetStarCat_atk.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_) and _ARG_1_.unit.support_skills.PetStarCat_atk2 then
      end
      return (_ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_))
    end
  end)
end

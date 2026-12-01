if pet.skills.PetHooligan_atk then
  pet.skills.PetHooligan_atk.create_projectile = override_method(pet.skills.PetHooligan_atk.create_projectile, function(_ARG_0_, _ARG_1_)
    do
    end
  end)
end
if pet.support_skills.PetHooligan_atk2 then
  pet.support_skills.PetHooligan_atk2.take_effect_on = override_method(pet.support_skills.PetHooligan_atk2.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_) then
      end
      return (_ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_))
    end
  end)
end

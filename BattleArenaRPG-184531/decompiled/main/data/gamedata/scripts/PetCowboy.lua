if pet.skills.PetCowboy_atk then
  pet.skills.PetCowboy_atk.power = override_method(pet.skills.PetCowboy_atk.power, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_3_.def.role == Constants.unit_role.killer then
      end
      return _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_) * 2, _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
    end
  end)
end

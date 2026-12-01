if pet.skills.PetSpirit_atk then
  pet.skills.PetSpirit_atk.start = override_method(pet.skills.PetSpirit_atk.start, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_)
      if not _ARG_1_.unit:get_affected_camp(_ARG_1_:affected_camp())[1] then
        return
      end
      if #_ARG_1_.unit:get_affected_camp(_ARG_1_:affected_camp()) > 1 then
        _ARG_1_.enchanced = true
      end
    end
  end)
  pet.skills.PetSpirit_atk.power = override_method(pet.skills.PetSpirit_atk.power, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_3_.def.role == Constants.unit_role.killer and _ARG_1_.enchanced then
      end
      return _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_) * 2, _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
    end
  end)
end

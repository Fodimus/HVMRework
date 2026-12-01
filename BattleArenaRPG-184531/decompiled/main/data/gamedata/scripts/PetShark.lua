if pet.skills.PetShark_atk then
  pet.skills.PetShark_atk.take_effect_on = override_method(pet.skills.PetShark_atk.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_) then
        if _ARG_1_.unit.support_skills.PetShark_atk2 and _ARG_2_.def.role == Constants.unit_role.killer then
        end
        if _ARG_1_.unit.support_skills.PetShark_atk3 then
        end
      end
      return (_ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_))
    end
  end)
end

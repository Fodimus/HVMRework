if pet.skills.PetOwl_atk then
  pet.skills.PetOwl_atk.affected_unit = {}
  pet.skills.PetOwl_atk.take_effect_on = override_method(pet.skills.PetOwl_atk.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_) then
        if _ARG_1_.unit.support_skills.PetOwl_atk2 and _ARG_2_.hp / _ARG_2_.attribs.HP <= _ARG_1_.unit.support_skills.PetOwl_atk2.def.script_args[1] then
        end
        if _ARG_1_.unit.support_skills.PetOwl_atk3 and _ARG_2_.def.role == Constants.unit_role.doctor then
        end
      end
      return (_ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_))
    end
  end)
end

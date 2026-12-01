if pet.skills.PetGiant_atk then
  pet.skills.PetGiant_atk.take_effect_on = override_method(pet.skills.PetGiant_atk.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_) then
        if _ARG_1_.unit.support_skills.PetGiant_atk2 then
          if _ARG_2_.def.role == Constants.unit_role.killer then
          end
        end
        if _ARG_1_.unit.support_skills.PetGiant_atk3 then
          if _ARG_2_.hp / _ARG_2_.attribs.HP < _ARG_1_.unit.support_skills.PetGiant_atk3.def.script_args[1] then
          end
        end
      end
      return (_ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_))
    end
  end)
end

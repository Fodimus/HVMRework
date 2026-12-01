if pet.skills.PetBlackCat_atk then
  pet.skills.PetBlackCat_atk.take_effect_on = override_method(pet.skills.PetBlackCat_atk.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_) then
        if _ARG_1_.unit.support_skills.PetBlackCat_atk2 and _ARG_2_.def.role == Constants.unit_role.tank then
        end
        if _ARG_1_.unit.support_skills.PetBlackCat_atk3 and _ARG_2_.hp / _ARG_2_.attribs.HP < _ARG_1_.unit.support_skills.PetBlackCat_atk3.def.script_args[1] then
        end
      end
      return (_ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_))
    end
  end)
  pet.skills.PetBlackCat_atk.preload_resources = override_method(pet.skills.PetBlackCat_atk.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_)
      _ARG_2_:load_effect(Defs.effects.by_name.PetBlackCat_goal)
    end
  end)
end

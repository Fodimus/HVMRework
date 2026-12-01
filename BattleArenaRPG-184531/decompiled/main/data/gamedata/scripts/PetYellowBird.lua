if pet.skills.PetYellowBird_atk then
  pet.skills.PetYellowBird_atk.take_effect_on = override_method(pet.skills.PetYellowBird_atk.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_) and _ARG_1_.unit.support_skills.PetYellowBird_atk2 then
      end
    end
  end)
end
if pet.support_skills.PetYellowBird_atk3 then
  pet.skills.PetYellowBird_atk.take_effect_at = override_method(pet.skills.PetYellowBird_atk.take_effect_at, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
      if _ARG_1_.unit.support_skills.PetYellowBird_atk3 then
        if not _ARG_1_.unit.support_skills.PetYellowBird_atk3:select_target() or not _ARG_1_.unit.support_skills.PetYellowBird_atk3:select_target():is_alive() then
          return
        end
      end
    end
  end)
end

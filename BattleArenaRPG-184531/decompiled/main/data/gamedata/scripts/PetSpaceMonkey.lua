if pet.skills.PetSpaceMonkey_atk then
  pet.skills.PetSpaceMonkey_atk.take_effect_on = override_method(pet.skills.PetSpaceMonkey_atk.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_2_.self_camp == _ARG_1_.unit.opp_camp then
        if _ARG_1_.unit.support_skills.PetSpaceMonkey_atk2 then
        end
        if _ARG_1_.unit.support_skills.PetSpaceMonkey_atk3 then
        end
      else
        if _ARG_1_.unit.support_skills.PetSpaceMonkey_atk2 then
        end
        if _ARG_1_.unit.support_skills.PetSpaceMonkey_atk3 then
        end
      end
    end
  end)
end

if pet.support_skills.PetRedDragon_atk3 then
  pet.support_skills.PetRedDragon_atk3.take_effect_on = override_method(pet.support_skills.PetRedDragon_atk3.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if not _ARG_2_:is_alive() then
        return false
      end
      if _ARG_2_:is_invulnerable() then
        if _ARG_2_.delegate then
          _ARG_2_:add_invulnerable_popup()
        end
        return false
      end
      _ARG_2_:remove_positive_buffs()
      _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_)
    end
  end)
end

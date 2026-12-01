if pet.skills.PetPlane_atk then
  pet.skills.PetPlane_atk.create_projectile = override_method(pet.skills.PetPlane_atk.create_projectile, function(_ARG_0_, _ARG_1_)
    do
      if _ARG_1_.target and _ARG_1_.target:is_alive() then
        _ARG_0_(_ARG_1_).my_target = _ARG_1_.target
      end
    end
  end)
end

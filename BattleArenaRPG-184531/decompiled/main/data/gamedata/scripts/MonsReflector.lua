if hero.skills.MonsReflector_atk2 then
  hero.skills.MonsReflector_atk2.create_projectile = override_method(hero.skills.MonsReflector_atk2.create_projectile, function(_ARG_0_, _ARG_1_)
    do
      _ARG_0_(_ARG_1_).velocity = Engine.vec_mult(Engine.vec_sub(_ARG_1_.target.position, _ARG_1_.unit.position), 1 / ((-_ARG_0_(_ARG_1_).z_speed - (_ARG_0_(_ARG_1_).z_speed ^ 2 - 4 * (0.5 * _ARG_1_.def.tile_gravity) * _ARG_0_(_ARG_1_).height) ^ 0.5) / (2 * (0.5 * _ARG_1_.def.tile_gravity))))
      return nil
    end
  end)
end

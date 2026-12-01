if hero.skills.MonsOrcBowman_atk then
  hero.skills.MonsOrcBowman_atk.create_projectile = override_method(hero.skills.MonsOrcBowman_atk.create_projectile, function(_ARG_0_, _ARG_1_)
    do
      _ARG_0_(_ARG_1_).velocity = Engine.vec_mult(Engine.vec_sub({
        _ARG_1_.target.position[1],
        _ARG_1_.target.position[2]
      }, _ARG_1_.unit.position), 1 / ((-_ARG_0_(_ARG_1_).z_speed - (_ARG_0_(_ARG_1_).z_speed ^ 2 - 4 * (0.5 * _ARG_1_.def.tile_gravity) * _ARG_0_(_ARG_1_).height) ^ 0.5) / (2 * (0.5 * _ARG_1_.def.tile_gravity))))
      return nil
    end
  end)
end

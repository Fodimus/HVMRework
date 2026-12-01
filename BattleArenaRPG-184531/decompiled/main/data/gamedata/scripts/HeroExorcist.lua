if hero.skills.HeroExorcist_atk3 then
  hero.skills.HeroExorcist_atk3.take_effect_on = override_method(hero.skills.HeroExorcist_atk3.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if _ARG_0_(_ARG_1_, _ARG_2_) then
      end
      return (_ARG_0_(_ARG_1_, _ARG_2_))
    end
  end)
  hero.skills.HeroExorcist_atk3.gs_by_damage_type = override_method(hero.skills.HeroExorcist_atk3.gs_by_damage_type, function(_ARG_0_, _ARG_1_)
    do
      return _ARG_0_(_ARG_1_) + _ARG_1_.unit.skills.HeroExorcist_atk3.def.script_args[1] * 40
    end
  end)
end
if hero.skills.HeroExorcist_atk4 then
  hero.skills.HeroExorcist_atk4.create_projectile = override_method(hero.skills.HeroExorcist_atk4.create_projectile, function(_ARG_0_, _ARG_1_)
    do
      _ARG_0_(_ARG_1_).z_speed = _ARG_1_.def.tile_speed_xy * -_ARG_0_(_ARG_1_).height / Engine.calc_distance_sq(_ARG_0_(_ARG_1_).position, _ARG_1_.target.position) ^ 0.5
      return nil
    end
  end)
end

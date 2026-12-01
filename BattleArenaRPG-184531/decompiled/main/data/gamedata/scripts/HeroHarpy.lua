if hero.skills.HeroHarpy_ult then
  hero.skills.HeroHarpy_ult.create_projectile = override_method(hero.skills.HeroHarpy_ult.create_projectile, function(_ARG_0_, _ARG_1_)
    do
      _ARG_0_(_ARG_1_).z_speed = _ARG_1_.def.tile_speed_xy * -_ARG_0_(_ARG_1_).height / Engine.calc_distance_sq(_ARG_0_(_ARG_1_).position, _ARG_1_.target.position) ^ 0.5
      return nil
    end
  end)
  hero.skills.HeroHarpy_ult.create_buff = override_method(hero.skills.HeroHarpy_ult.create_buff, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if hero.skills.HeroHarpy_pasv3 then
      end
      _ARG_1_.buff_def = common.wraptable(_ARG_1_.buff_def, {
        HEALTH_SUPPLY = _ARG_1_.buff_def.HEALTH_SUPPLY - hero.skills.HeroHarpy_pasv3.def.base_value
      })
      _ARG_1_.buff_def = _ARG_1_.buff_def, _ARG_1_.buff_def.HEALTH_SUPPLY - hero.skills.HeroHarpy_pasv3.def.base_value, _ARG_0_(_ARG_1_, _ARG_2_)
      return (_ARG_0_(_ARG_1_, _ARG_2_))
    end
  end)
end
if hero.skills.HeroHarpy_atk2 then
  hero.skills.HeroHarpy_atk2.create_buff = override_method(hero.skills.HeroHarpy_atk2.create_buff, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if hero.skills.HeroHarpy_pasv3 then
      end
      _ARG_1_.buff_def = common.wraptable(_ARG_1_.buff_def, {
        HEALTH_SUPPLY = _ARG_1_.buff_def.HEALTH_SUPPLY - hero.skills.HeroHarpy_pasv3.def.base_value
      })
      _ARG_1_.buff_def = _ARG_1_.buff_def, _ARG_1_.buff_def.HEALTH_SUPPLY - hero.skills.HeroHarpy_pasv3.def.base_value, _ARG_0_(_ARG_1_, _ARG_2_)
      return (_ARG_0_(_ARG_1_, _ARG_2_))
    end
  end)
end

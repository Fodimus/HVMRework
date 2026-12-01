hero.skills.HeroSpaceMarine_ult.create_projectile = override_method(hero.skills.HeroSpaceMarine_ult.create_projectile, function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_(_ARG_1_).velocity = {
      Engine.vec_sub(_ARG_1_.target and _ARG_1_.target.position or _ARG_1_.manual_position, _ARG_0_(_ARG_1_).position)[1] * 0.75,
      0
    }
    _ARG_0_(_ARG_1_).z_speed = Engine.vec_sub(_ARG_1_.target and _ARG_1_.target.position or _ARG_1_.manual_position, _ARG_0_(_ARG_1_).position)[1] * 0.75 * (1.8333333333333333 * _ARG_1_.unit.direction)
    _ARG_0_(_ARG_1_).tile_gravity = -2 * (Engine.vec_sub(_ARG_1_.target and _ARG_1_.target.position or _ARG_1_.manual_position, _ARG_0_(_ARG_1_).position)[1] * 0.75) * (Engine.vec_sub(_ARG_1_.target and _ARG_1_.target.position or _ARG_1_.manual_position, _ARG_0_(_ARG_1_).position)[1] * 0.75) / Engine.vec_sub(_ARG_1_.target and _ARG_1_.target.position or _ARG_1_.manual_position, _ARG_0_(_ARG_1_).position)[1] / Engine.vec_sub(_ARG_1_.target and _ARG_1_.target.position or _ARG_1_.manual_position, _ARG_0_(_ARG_1_).position)[1] * (_ARG_0_(_ARG_1_).height + 1.8333333333333333 * _ARG_1_.unit.direction * Engine.vec_sub(_ARG_1_.target and _ARG_1_.target.position or _ARG_1_.manual_position, _ARG_0_(_ARG_1_).position)[1])
    _ARG_0_(_ARG_1_).track_target = _ARG_1_.target
    return (_ARG_0_(_ARG_1_))
  end
end)
if hero.skills.HeroSpaceMarine_atk3 then
  hero.skills.HeroSpaceMarine_atk3.create_projectile = override_method(hero.skills.HeroSpaceMarine_atk3.create_projectile, function(_ARG_0_, _ARG_1_)
    do
      _ARG_0_(_ARG_1_).velocity = {
        Engine.vec_sub(_ARG_1_.target and _ARG_1_.target.position or _ARG_1_.manual_position, _ARG_0_(_ARG_1_).position)[1] * 0.75,
        0
      }
      _ARG_0_(_ARG_1_).z_speed = Engine.vec_sub(_ARG_1_.target and _ARG_1_.target.position or _ARG_1_.manual_position, _ARG_0_(_ARG_1_).position)[1] * 0.75 * (1.8333333333333333 * _ARG_1_.unit.direction)
      _ARG_0_(_ARG_1_).tile_gravity = -2 * (Engine.vec_sub(_ARG_1_.target and _ARG_1_.target.position or _ARG_1_.manual_position, _ARG_0_(_ARG_1_).position)[1] * 0.75) * (Engine.vec_sub(_ARG_1_.target and _ARG_1_.target.position or _ARG_1_.manual_position, _ARG_0_(_ARG_1_).position)[1] * 0.75) / Engine.vec_sub(_ARG_1_.target and _ARG_1_.target.position or _ARG_1_.manual_position, _ARG_0_(_ARG_1_).position)[1] / Engine.vec_sub(_ARG_1_.target and _ARG_1_.target.position or _ARG_1_.manual_position, _ARG_0_(_ARG_1_).position)[1] * (_ARG_0_(_ARG_1_).height + 1.8333333333333333 * _ARG_1_.unit.direction * Engine.vec_sub(_ARG_1_.target and _ARG_1_.target.position or _ARG_1_.manual_position, _ARG_0_(_ARG_1_).position)[1])
      _ARG_0_(_ARG_1_).track_target = _ARG_1_.target
      return (_ARG_0_(_ARG_1_))
    end
  end)
end
if hero.skills.HeroSpaceMarine_atk5 and hero.skills.HeroSpaceMarine_ult then
  hero.skills.HeroSpaceMarine_ult.take_effect_on = override_method(hero.skills.HeroSpaceMarine_ult.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
      if _ARG_1_.unit.skills.HeroSpaceMarine_atk5 then
      end
    end
  end)
end

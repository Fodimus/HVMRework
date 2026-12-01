hero.on_end_battle = override_method(hero.on_end_battle, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_1_:do_die()
  end
end)
hero.handle_unit_die_event = override_method(hero.handle_unit_die_event, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
    if _ARG_2_.self_camp == _ARG_1_.self_camp and not _ARG_1_:check_alive_ally() then
      _ARG_1_:do_die()
    end
  end
end)
if hero.skills.MonsHeroBug_atk2 then
  hero.skills.MonsHeroBug_atk2.create_projectile = override_method(hero.skills.MonsHeroBug_atk2.create_projectile, function(_ARG_0_, _ARG_1_)
    do
      _ARG_0_(_ARG_1_).velocity = Engine.vec_mult(Engine.vec_sub(_ARG_1_.target.position, _ARG_1_.unit.position), 1 / ((-_ARG_0_(_ARG_1_).z_speed - (_ARG_0_(_ARG_1_).z_speed ^ 2 - 4 * (0.5 * _ARG_1_.def.tile_gravity) * _ARG_0_(_ARG_1_).height) ^ 0.5) / (2 * (0.5 * _ARG_1_.def.tile_gravity))))
      return nil
    end
  end)
end

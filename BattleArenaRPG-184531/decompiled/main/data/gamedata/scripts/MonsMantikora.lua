hero.update = override_method(hero.update, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    if not _ARG_1_.shield_effect and _ARG_1_:is_alive() then
      _ARG_1_.shield_effect = _ARG_1_:add_effect({
        def = Defs.effects.by_name.Shield_magic
      })
    end
  end
end)
hero.do_die = override_method(hero.do_die, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
    if _ARG_1_.shield_effect then
      _ARG_1_.shield_effect:destroy()
      _ARG_1_.shield_effect = nil
    end
  end
end)
if hero.skills.MonsMantikora_atk then
  hero.skills.MonsMantikora_atk.create_projectile = override_method(hero.skills.MonsMantikora_atk.create_projectile, function(_ARG_0_, _ARG_1_)
    do
      _ARG_0_(_ARG_1_).z_speed = _ARG_1_.def.tile_speed_xy * -_ARG_0_(_ARG_1_).height / Engine.calc_distance_sq(_ARG_0_(_ARG_1_).position, _ARG_1_.target.position) ^ 0.5
      return nil
    end
  end)
end

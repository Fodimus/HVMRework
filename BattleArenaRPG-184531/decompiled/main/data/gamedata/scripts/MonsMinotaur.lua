hero.update = override_method(hero.update, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    if not _ARG_1_.shield_effect and _ARG_1_:is_alive() then
      _ARG_1_.shield_effect = _ARG_1_:add_effect({
        def = Defs.effects.by_name.Shield_physic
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

he_relic.on_unit_die = override_method(he_relic.on_unit_die, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    if _ARG_2_.def.unit_type == Constants.unit_type.hero and not _ARG_1_.target then
      _ARG_1_.target = _ARG_2_
    end
  end
end)
he_relic.preload_resources = override_method(he_relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_2_:load_effect(Defs.effects.by_name.HeroLizard_epic_1_sp3_goal)
  end
end)
he_relic.put_in_battle = override_method(he_relic.put_in_battle, function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_(_ARG_1_)
    _ARG_1_.dead_units_count = 0
  end
end)
he_relic.apply = override_method(he_relic.apply, function(_ARG_0_, _ARG_1_)
  do
    if _ARG_1_.target and _ARG_1_.target:is_alive() then
      return
    end
  end
end)

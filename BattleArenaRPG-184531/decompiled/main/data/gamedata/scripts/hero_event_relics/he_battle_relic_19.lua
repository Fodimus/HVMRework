he_relic.preload_resources = override_method(he_relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_2_:load_effect(Defs.effects.by_name.HeroYaga_atk_goal)
  end
end)
he_relic.on_unit_die = override_method(he_relic.on_unit_die, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    if _ARG_0_(_ARG_1_, _ARG_2_) then
    end
  end
end)
he_relic.apply = override_method(he_relic.apply, function(_ARG_0_, _ARG_1_)
  do
    if not _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.opp_camp, {}))) or not _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.opp_camp, {}))):is_alive() then
      return
    end
  end
end)
he_relic.put_in_battle = override_method(he_relic.put_in_battle, function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_(_ARG_1_)
    _ARG_1_._limit = 3
  end
end)

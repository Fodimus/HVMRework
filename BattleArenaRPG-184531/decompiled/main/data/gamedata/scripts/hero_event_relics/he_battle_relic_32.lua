he_relic.preload_resources = override_method(he_relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_2_:load_effect(Defs.effects.by_name.HeroAlice_sp2_goal)
    _ARG_2_:load_effect(Defs.effects.by_name.stun)
    _ARG_2_:load_effect(Defs.effects.by_name.Druid_smoke_buff1011)
  end
end)
he_relic.on_unit_die = override_method(he_relic.on_unit_die, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    if _ARG_0_(_ARG_1_, _ARG_2_) then
      _ARG_1_.dead_units_count = _ARG_1_.dead_units_count + 1
      if _ARG_1_.dead_units_count == 2 then
      end
    end
  end
end)
he_relic.apply = override_method(he_relic.apply, function(_ARG_0_, _ARG_1_)
  do
    if _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.opp_camp, {}))) then
    end
  end
end)
he_relic.put_in_battle = override_method(he_relic.put_in_battle, function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_(_ARG_1_)
    _ARG_1_.dead_units_count = 0
  end
end)

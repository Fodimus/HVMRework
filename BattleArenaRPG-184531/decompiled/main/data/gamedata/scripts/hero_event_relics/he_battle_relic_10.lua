he_relic.preload_resources = override_method(he_relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_2_:load_effect(Defs.effects.by_name.GnomeBerserk_blade)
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
  end
end)
he_relic.put_in_battle = override_method(he_relic.put_in_battle, function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_(_ARG_1_)
    _ARG_1_._limit = nil
  end
end)

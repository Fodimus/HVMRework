he_relic.preload_resources = override_method(he_relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_2_:load_effect(Defs.effects.by_name.HeroPrincess_epic_4_sp3_ice)
  end
end)
he_relic.on_unit_ult_casting = override_method(he_relic.on_unit_ult_casting, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    if not _ARG_0_(_ARG_1_) then
      return
    end
    _ARG_1_:activate()
    _ARG_1_.trigger_unit = _ARG_2_
  end
end)
he_relic.apply = override_method(he_relic.apply, function(_ARG_0_, _ARG_1_)
  do
    if _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.opp_camp, {summoned_check = true}))) then
    end
  end
end)

he_relic.preload_resources = override_method(he_relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_2_:load_effect(Defs.effects.by_name.atk_HeroVampire_explosion)
  end
end)
he_relic.on_unit_die = override_method(he_relic.on_unit_die, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    if _ARG_2_.self_camp == _ARG_1_.self_camp and _ARG_2_.def.unit_type == Constants.unit_type.hero and not _ARG_2_.config.is_summoned then
    end
  end
end)
he_relic.apply = override_method(he_relic.apply, function(_ARG_0_, _ARG_1_)
  do
    if not _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.self_camp, {summoned_check = true}))) then
      return
    end
  end
end)

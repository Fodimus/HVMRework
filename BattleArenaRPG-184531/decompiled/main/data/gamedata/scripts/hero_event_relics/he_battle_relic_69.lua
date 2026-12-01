he_relic.preload_resources = override_method(he_relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_2_:load_effect(Defs.effects.by_name.HeroGraverobber_epic_1_sp1_goal)
    _ARG_2_:load_effect(Defs.effects.by_name.HeroHeartbreaker_heart)
    _ARG_2_:load_effect(Defs.effects.by_name.HeroMoonWitch_ring)
  end
end)
he_relic.update = override_method(he_relic.update, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    if _ARG_1_.tick_time > _ARG_1_.relic_def.skill.script_args[1] and _ARG_1_.triggered_counter < _ARG_1_._limit then
      _ARG_1_:activate()
    end
  end
end)
he_relic.apply = override_method(he_relic.apply, function(_ARG_0_, _ARG_1_)
  do
    if not _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.self_camp, {summoned_check = true}))) or not _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.self_camp, {summoned_check = true}))):is_alive() then
      return
    end
    if _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.self_camp, {summoned_check = true}))).opp_camp, {
      enchanted = true,
      is_summoned = true,
      is_boss = true,
      unit_type = Constants.unit_type.hero
    }))) then
    end
  end
end)

he_relic.preload_resources = override_method(he_relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_2_:load_effect(Defs.effects.by_name.HeroEagle_epic_2_sp1_goal)
  end
end)
he_relic.update = override_method(he_relic.update, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    if _ARG_1_.tick_time > _ARG_1_.relic_tick_time then
      _ARG_1_:activate()
    end
  end
end)
he_relic.apply = override_method(he_relic.apply, function(_ARG_0_, _ARG_1_)
  do
    if _ARG_1_:get_affected_camp(_ARG_1_.opp_camp, {summoned_check = true})[1] then
    else
    end
    if _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.opp_camp, {summoned_check = true}))) and _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.opp_camp, {summoned_check = true}))).mp > 0 then
      if _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.opp_camp, {summoned_check = true}))):take_damage({
        amount = _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.opp_camp, {summoned_check = true}))).attribs.MP,
        damage_type = Constants.damage_type.holy,
        field = "mp",
        source = _ARG_1_.source
      }) and 0 < _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.opp_camp, {summoned_check = true}))):take_damage({
        amount = _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.opp_camp, {summoned_check = true}))).attribs.MP,
        damage_type = Constants.damage_type.holy,
        field = "mp",
        source = _ARG_1_.source
      }) and _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.self_camp, {summoned_check = true}))) then
      end
      return true
    end
    return false
  end
end)
he_relic.put_in_battle = override_method(he_relic.put_in_battle, function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_(_ARG_1_)
    _ARG_1_.relic_tick_time = _ARG_1_:get_arg0()
    _ARG_1_._limit = nil
  end
end)

he_relic.put_in_battle = override_method(he_relic.put_in_battle, function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_(_ARG_1_)
    _ARG_1_._limit = nil
  end
end)
he_relic.preload_resources = override_method(he_relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_2_:load_effect(Defs.effects.by_name.HeroCaptain_sp1_goal)
  end
end)
he_relic.update = override_method(he_relic.update, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    if _ARG_1_.relic_def.skill.script_args[1] < _ARG_1_.tick_time then
      if _ARG_1_.active_in_battle then
      else
      end
      _ARG_1_.tick_time = _ARG_1_.tick_time - _ARG_1_.relic_def.skill.script_args[1]
    end
  end
end)
he_relic.update_all_time = true
he_relic.tick_time = 0
he_relic.apply = override_method(he_relic.apply, function(_ARG_0_, _ARG_1_)
  do
    if not _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.self_camp, {summoned_check = true}))) or not _ARG_1_:get_random_target((_ARG_1_:get_affected_camp(_ARG_1_.self_camp, {summoned_check = true}))):is_alive() then
      return
    end
  end
end)

relic.preload_resources = override_method(relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.yellow_glow)
  end
end)
relic.on_die = override_method(relic.on_die, function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_(_ARG_1_)
    if _ARG_1_.unit:check_alive_ally() then
      _ARG_1_.cast_after_death = true
    end
  end
end)
relic.stages = {
  {time = 0.5, name = "wait"},
  {
    time = 0,
    name = "activate",
    on_start = function(_ARG_0_, _ARG_1_)
      do
        _ARG_0_.update_all_time = true
        _ARG_0_.tick_time = 0
        _ARG_0_.triggered_clones = {}
      end
    end
  }
}

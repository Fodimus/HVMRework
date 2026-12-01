relic.on_die = override_method(relic.on_die, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    if _ARG_2_ and _ARG_2_.config and _ARG_2_.config.is_summoned then
      _ARG_2_ = _ARG_2_.config.summoner
    end
    _ARG_1_.effect_target = _ARG_2_
    _ARG_1_.cast_after_death = true
    _ARG_1_:activate()
  end
end)
relic.preload_resources = override_method(relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.Dawn_ult_explosion_1)
  end
end)
relic.stages = {
  {time = 0.5, name = "wait"},
  {
    time = 0.6,
    name = "animation",
    on_start = function(_ARG_0_, _ARG_1_)
      do
        if not _ARG_0_.effect_target or not _ARG_0_.effect_target:is_alive() then
          return
        end
      end
    end
  },
  {
    time = 0,
    name = "activate",
    on_start = function(_ARG_0_, _ARG_1_)
      do
      end
    end
  }
}

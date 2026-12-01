relic.preload_resources = override_method(relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.yellow_magic_sharp_circle)
  end
end)
relic.update = override_method(relic.update, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
  end
end)
relic.stages = {
  {time = 0.5, name = "wait"},
  {
    time = 0,
    name = "apply",
    on_start = function(_ARG_0_, _ARG_1_)
      do
      end
    end
  }
}

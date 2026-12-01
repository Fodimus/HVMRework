relic.preload_resources = override_method(relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_1_.unit:register_additional_skelet("MonsMinotaur_Relic", {
      "Damaged",
      "Death",
      "Move",
      "Idle",
      "atk",
      "ult"
    })
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.Shield_physic)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.HeroHeartbreaker_heart)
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
    name = "activate",
    on_start = function(_ARG_0_, _ARG_1_)
      do
        if not _ARG_0_.unit:is_alive() and not _ARG_0_.unit:check_alive_ally() then
          return
        end
        if not _ARG_0_.unit:check_alive_opponent() then
          return
        end
      end
    end
  }
}

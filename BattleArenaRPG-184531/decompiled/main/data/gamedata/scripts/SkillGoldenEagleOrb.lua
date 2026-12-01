relic.preload_resources = override_method(relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.Druid_explosion)
    _ARG_1_.unit:register_additional_skelet("HeroGryphon", {
      "Death",
      "Damaged",
      "Move",
      "Idle",
      "atk",
      "atk2",
      "atk3",
      "ult"
    })
  end
end)
relic.on_unit_die = override_method(relic.on_unit_die, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    if _ARG_1_.active_in_battle then
      return
    end
  end
end)
relic.cast_after_death = true
relic.stages = {
  {time = 0.5, name = "wait"},
  {
    time = 0,
    name = "activate",
    on_start = function(_ARG_0_, _ARG_1_)
      do
        if _ARG_0_.unit:check_alive_ally(true) then
        end
      end
    end
  }
}

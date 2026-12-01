relic.preload_resources = override_method(relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_1_.unit:register_additional_skelet("HeroUndead", {
      "Death",
      "Move",
      "Damaged",
      "Idle",
      "atk",
      "atk2"
    })
    _ARG_0_(_ARG_1_, _ARG_2_)
  end
end)
relic.update = override_method(relic.update, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    if not _ARG_1_.battle_initial_time then
      _ARG_1_.battle_initial_time = _ARG_1_.unit.battle.time + _ARG_2_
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

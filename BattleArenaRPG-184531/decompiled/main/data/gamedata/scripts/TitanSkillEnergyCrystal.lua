relic.preload_resources = override_method(relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.BossForestGuard_explosion)
  end
end)
relic.update = override_method(relic.update, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    if not _ARG_1_.battle_initial_time then
      _ARG_1_.battle_initial_time = _ARG_1_.unit.battle.time + _ARG_2_
    end
    if _ARG_1_.tick_time then
      _ARG_1_.tick_time = _ARG_1_.tick_time + _ARG_2_
      if _ARG_1_.def.skill.script_args[1] <= _ARG_1_.tick_time then
        if not _ARG_1_.unit:is_alive() then
          _ARG_1_.update_all_time = false
          return
        else
        end
        _ARG_1_.tick_time = _ARG_1_.tick_time - _ARG_1_.def.skill.script_args[1]
      end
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
        if not _ARG_0_.unit:is_alive() then
          return
        end
        _ARG_0_.update_all_time = true
        _ARG_0_.tick_time = 0
      end
    end
  }
}

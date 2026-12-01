relic.preload_resources = override_method(relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.Lightning_sp2)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.HeroGerda_meteor_explosion)
  end
end)
relic.on_unit_die = override_method(relic.on_unit_die, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    if _ARG_2_.self_camp == _ARG_1_.unit.self_camp and not _ARG_2_.config.is_summoned then
      _ARG_1_.dead_units_count = _ARG_1_.dead_units_count + 1
      if _ARG_1_.dead_units_count == _ARG_1_.def.skill.script_args[1] then
        _ARG_1_:activate()
      end
    end
  end
end)
relic.dead_units_count = 0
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
      end
    end
  }
}

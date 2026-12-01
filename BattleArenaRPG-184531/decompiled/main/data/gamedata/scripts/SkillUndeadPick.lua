relic.on_unit_die = override_method(relic.on_unit_die, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    if not _ARG_1_.unit:is_alive() then
      return
    end
    if _ARG_2_.self_camp == _ARG_1_.unit.opp_camp and _ARG_2_.def.unit_type == Constants.unit_type.hero and not _ARG_2_.config.is_summoned and not _ARG_1_.active_in_battle then
      _ARG_1_.target = _ARG_2_
    end
  end
end)
relic.preload_resources = override_method(relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.HeroLizard_epic_1_sp3_goal)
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
      end
    end
  }
}

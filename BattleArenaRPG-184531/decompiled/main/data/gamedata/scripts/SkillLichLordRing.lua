relic.preload_resources = override_method(relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.atk_HeroVampire_explosion)
  end
end)
relic.on_unit_die = override_method(relic.on_unit_die, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    if _ARG_2_.def.unit_type == Constants.unit_type.hero and not _ARG_2_.config.is_boss and not _ARG_2_.config.is_boss and not _ARG_2_.config.is_summoned and not _ARG_2_.config.relic_untargetable and _ARG_2_.self_camp ~= _ARG_1_.unit.self_camp then
      _ARG_1_.triggered_unit = _ARG_2_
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
        if not _ARG_0_.unit or not _ARG_0_.unit:is_alive() then
          return
        end
      end
    end
  }
}

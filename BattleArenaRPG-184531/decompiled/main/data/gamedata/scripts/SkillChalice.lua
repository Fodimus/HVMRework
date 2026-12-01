relic.preload_resources = override_method(relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.HeroApprentice_epic_5_sp3_aura)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.HeroHeartbreaker_heart)
  end
end)
relic.on_die = override_method(relic.on_die, function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_(_ARG_1_)
    _ARG_1_.cast_after_death = true
    _ARG_1_:activate()
  end
end)
relic.stages = {
  {time = 0.5, name = "wait"},
  {
    time = 0,
    name = "activate",
    on_start = function(_ARG_0_, _ARG_1_)
      do
        if not _ARG_0_:search_camp_targets(_ARG_0_.unit.opp_camp, {
          enchanted = true,
          is_summoned = true,
          is_boss = true,
          unit_type = Constants.unit_type.hero
        })[1] then
          return
        end
      end
    end
  }
}

relic.preload_resources = override_method(relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.HeroGraverobber_epic_1_sp1_goal)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.HeroHeartbreaker_heart)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.HeroMoonWitch_ring)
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
        if not _ARG_0_.unit:is_alive() then
          return
        end
        if _ARG_0_:get_random_target((_ARG_0_:search_camp_targets(_ARG_0_.unit.opp_camp, {
          enchanted = true,
          is_summoned = true,
          is_boss = true,
          unit_type = Constants.unit_type.hero
        }))) then
        end
      end
    end
  }
}

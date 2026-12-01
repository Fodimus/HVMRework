relic.preload_resources = override_method(relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_1_.unit:register_additional_skelet("MonsBug", {
      "Appear",
      "Disappear",
      "Damaged",
      "Death",
      "Move",
      "Idle",
      "atk",
      "atk2"
    })
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.MonsBug_explosion)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.MonsBug_explosion2)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.animation_MonsBug_bullet)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.animation_MonsBug_bullet2)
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
        if not _ARG_0_:get_random_target((_ARG_0_:search_all_targets(_ARG_0_.unit.opp_camp))) then
          return
        end
        if _ARG_0_:get_random_target((_ARG_0_:search_all_targets(_ARG_0_.unit.opp_camp))):is_invulnerable() then
          return
        end
        if _ARG_0_:get_random_target((_ARG_0_:search_all_targets(_ARG_0_.unit.opp_camp))).buff_effects.uncontrollable then
          return
        end
        if _ARG_0_:get_random_target((_ARG_0_:search_all_targets(_ARG_0_.unit.opp_camp))):is_force_target(_ARG_0_.unit.position) then
          return
        end
      end
    end
  }
}

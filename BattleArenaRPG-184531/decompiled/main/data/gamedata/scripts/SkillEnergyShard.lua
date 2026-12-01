relic.on_unit_die = override_method(relic.on_unit_die, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    if _ARG_2_.self_camp == _ARG_1_.unit.self_camp and not _ARG_2_.config.is_summoned then
      _ARG_1_:activate()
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
        if _ARG_0_.unit and _ARG_0_.unit:is_alive() then
          if (_ARG_0_.unit.manual_skill or _ARG_0_.unit.manual_custom_skill):can_cast_with_target(_ARG_0_.unit.ai_target, _ARG_0_.unit:get_manual_skill_select_type() ~= Constants.skill_target_select_type.unit) then
          else
          end
        end
      end
    end
  }
}

relic.preload_resources = override_method(relic.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.Shield_physic)
    _ARG_1_.unit:register_additional_effect(Defs.effects.by_name.Fairy_flame)
  end
end)
relic.update = override_method(relic.update, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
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
        if _ARG_0_.unit and _ARG_0_.unit:is_alive() then
          Buff.create(common.wraptable(assert(_ARG_0_.def.skill.buff), {
            shield_value = _ARG_0_:get_arg0(),
            shield_type = Constants.shield_type.phisical,
            effect = Defs.effects.by_name.Shield_physic,
            effect_name = "Shield_physic",
            not_need_mod = true
          }), _ARG_0_.unit, _ARG_0_.unit).timer = common.wraptable(assert(_ARG_0_.def.skill.buff), {
            shield_value = _ARG_0_:get_arg0(),
            shield_type = Constants.shield_type.phisical,
            effect = Defs.effects.by_name.Shield_physic,
            effect_name = "Shield_physic",
            not_need_mod = true
          }).time
        end
      end
    end
  }
}

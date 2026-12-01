hero.on_end_battle = override_method(hero.on_end_battle, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_1_:do_die()
  end
end)
hero.handle_unit_die_event = override_method(hero.handle_unit_die_event, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
    if _ARG_2_.self_camp == _ARG_1_.self_camp and not _ARG_1_:check_alive_ally() then
      _ARG_1_:do_die()
    end
  end
end)
if hero.skills.MonsWolf_HeroWolf_atk then
  hero.skills.MonsWolf_HeroWolf_atk.select_target = override_method(hero.skills.MonsWolf_HeroWolf_atk.select_target, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if _ARG_1_.unit.target and _ARG_1_.unit.target:is_alive() then
        _ARG_1_.target = _ARG_1_.unit.target
        return _ARG_1_.target
      else
        _ARG_0_(_ARG_1_, _ARG_2_)
      end
    end
  end)
  hero.skills.MonsWolf_HeroWolf_atk.take_effect_on = override_method(hero.skills.MonsWolf_HeroWolf_atk.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      _ARG_1_.times = (_ARG_1_.times or 0) + 1
      if _ARG_0_(_ARG_1_, _ARG_2_) and _ARG_2_ and _ARG_2_:is_alive() and _ARG_1_.unit.need_cast_atk4 and _ARG_1_.def.script_args[1] < _ARG_1_.times then
        _ARG_1_.times = 0
      end
      return _ARG_0_(_ARG_1_, _ARG_2_)
    end
  end)
end

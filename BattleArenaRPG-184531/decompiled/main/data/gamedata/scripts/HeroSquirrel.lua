if hero.skills.HeroSquirrel_atk3 then
  hero.skills.HeroSquirrel_atk3.start = override_method(hero.skills.HeroSquirrel_atk3.start, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_)
    end
  end)
end
if hero.skills.HeroSquirrel_ult then
  hero.skills.HeroSquirrel_ult.take_effect_on = override_method(hero.skills.HeroSquirrel_ult.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
    end
  end)
  hero.skills.HeroSquirrel_ult.take_effect_at = override_method(hero.skills.HeroSquirrel_ult.take_effect_at, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_.unit.skills.HeroSquirrel_atk5 then
        if (_ARG_1_.unit.skills.HeroSquirrel_atk5.atk5_count or 0) < _ARG_1_.unit.skills.HeroSquirrel_atk5.def.script_args[2] then
          _ARG_1_.unit.skills.HeroSquirrel_atk5.atk5_count = (_ARG_1_.unit.skills.HeroSquirrel_atk5.atk5_count or 0) + 1
          _ARG_1_.unit.skills.HeroSquirrel_atk5.can_buff_cast = true
        else
          _ARG_1_.unit.skills.HeroSquirrel_atk5.can_buff_cast = false
        end
      end
    end
  end)
end
if hero.skills.HeroSquirrel_ult and hero.skills.HeroSquirrel_atk5 then
  hero.skills.HeroSquirrel_atk5.create_buff = override_method(hero.skills.HeroSquirrel_atk5.create_buff, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      _ARG_1_.buff_def = common.wraptable(_ARG_1_.buff_def, {
        MAGIC_STRENGTH = -1 * _ARG_2_.attribs.MAGIC_STRENGTH * (_ARG_1_.def.script_args[1] / 100) - 0.1
      })
      _ARG_1_.buff_def = _ARG_1_.buff_def, _ARG_1_.def.script_args[1] / 100, -1 * _ARG_2_.attribs.MAGIC_STRENGTH * (_ARG_1_.def.script_args[1] / 100) - 0.1, _ARG_0_(_ARG_1_, _ARG_2_)
      return (_ARG_0_(_ARG_1_, _ARG_2_))
    end
  end)
end

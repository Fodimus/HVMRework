if hero.skills.HeroFamily_atk3 then
  hero.skills.HeroFamily_atk3.take_effect_on = override_method(hero.skills.HeroFamily_atk3.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if _ARG_2_ == _ARG_1_.target then
        _ARG_2_:add_effect({
          def = Defs.effects.by_name.HeroFamily_sp3_goal
        })
      end
      _ARG_0_(_ARG_1_, _ARG_2_)
    end
  end)
end
if hero.skills.HeroFamily_pasv2 then
  hero.skills.HeroFamily_ult.power = override_method(hero.skills.HeroFamily_ult.power, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_.unit.skills.HeroFamily_pasv2 then
      end
      return _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_) + _ARG_1_.unit.skills.HeroFamily_pasv2.def.script_args[1], _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
    end
  end)
  hero.skills.HeroFamily_ult.take_effect_on = override_method(hero.skills.HeroFamily_ult.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_) then
      end
      return _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
    end
  end)
end

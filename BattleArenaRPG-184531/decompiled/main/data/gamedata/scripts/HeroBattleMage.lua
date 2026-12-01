if hero.skills.HeroBattleMage_ult then
  hero.skills.HeroBattleMage_ult.take_effect_on = override_method(hero.skills.HeroBattleMage_ult.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
    end
  end)
  hero.skills.HeroBattleMage_ult.power = override_method(hero.skills.HeroBattleMage_ult.power, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if _ARG_1_.unit.skills.HeroBattleMage_pasv2 then
      end
      return _ARG_0_(_ARG_1_) + _ARG_1_.unit.skills.HeroBattleMage_pasv2.def.script_args[1]
    end
  end)
  hero.skills.HeroBattleMage_ult.calc_gs = override_method(hero.skills.HeroBattleMage_ult.calc_gs, function(_ARG_0_, _ARG_1_)
    do
      return _ARG_0_(_ARG_1_) * 1.5
    end
  end)
end
if hero.skills.HeroBattleMage_atk3 then
  hero.skills.HeroBattleMage_atk3.calc_gs = override_method(hero.skills.HeroBattleMage_atk3.calc_gs, function(_ARG_0_, _ARG_1_)
    do
      return _ARG_0_(_ARG_1_) + -_ARG_1_.buff_def.MAGICAL_IMMUNE * _ARG_1_.unit.attribs_gs.MAGICAL_IMMUNE
    end
  end)
end

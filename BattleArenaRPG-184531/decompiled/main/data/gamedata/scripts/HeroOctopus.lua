hero.skills.HeroOctopus_ult.start = override_method(hero.skills.HeroOctopus_ult.start, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    _ARG_1_.target_list = {}
  end
end)
hero.skills.HeroOctopus_ult.take_effect_on = override_method(hero.skills.HeroOctopus_ult.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_)
    table.insert(_ARG_1_.target_list, _ARG_1_.target)
  end
end)
if hero.skills.HeroOctopus_pasv2 then
  hero.skills.HeroOctopus_ult.power = override_method(hero.skills.HeroOctopus_ult.power, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      return _ARG_0_(_ARG_1_) + _ARG_1_.unit.skills.HeroOctopus_pasv2.def.base_value
    end
  end)
end

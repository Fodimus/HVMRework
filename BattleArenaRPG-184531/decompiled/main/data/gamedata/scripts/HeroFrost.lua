hero.skills.HeroFrost_ult.take_effect_on = override_method(hero.skills.HeroFrost_ult.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    if _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_) then
      if _ARG_1_.unit.skills.HeroFrost_pasv2 then
      end
    end
  end
end)

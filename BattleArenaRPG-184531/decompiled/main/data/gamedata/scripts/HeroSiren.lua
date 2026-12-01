if hero.skills.HeroSiren_atk3 then
  hero.skills.HeroSiren_atk3.take_effect_on = override_method(hero.skills.HeroSiren_atk3.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_)
    end
  end)
  hero.skills.HeroSiren_atk3.calc_gs = override_method(hero.skills.HeroSiren_atk3.calc_gs, function(_ARG_0_, _ARG_1_)
    do
      return -_ARG_1_.buff_def.PHYSICAL_DAMAGE * _ARG_1_.unit.attribs_gs.PHYSICAL_DAMAGE
    end
  end)
end
if hero.skills.HeroSiren_atk2 then
  hero.skills.HeroSiren_atk2.start = override_method(hero.skills.HeroSiren_atk2.start, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_)
    end
  end)
end
if hero.skills.HeroSiren_ult then
  hero.skills.HeroSiren_ult.take_effect_on = override_method(hero.skills.HeroSiren_ult.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_)
      if _ARG_1_.unit.skills.HeroSiren_pasv2 and _ARG_2_ and _ARG_2_:is_alive() then
        if _ARG_1_.unit.skills.HeroSiren_pasv2:check_level(_ARG_2_, _ARG_1_.unit.skills.HeroSiren_pasv2.def.script_args[2]) then
        else
        end
      end
    end
  end)
  hero.skills.HeroSiren_ult.take_effect_at = override_method(hero.skills.HeroSiren_ult.take_effect_at, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_.attack_counter == 1 and _ARG_1_.unit.skills.HeroSiren_pasv2 then
      end
    end
  end)
end

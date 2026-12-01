if hero.skills.HeroJupiter_atk5 then
  hero.take_damage = override_method(hero.take_damage, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if hero.skills.HeroJupiter_atk5 and _ARG_2_.damage_type == Constants.damage_type.phisical and hero.skills.HeroJupiter_atk5.upgrade_count < hero.skills.HeroJupiter_atk5.max_count then
        hero.skills.HeroJupiter_atk5.upgrade_count = (hero.skills.HeroJupiter_atk5.upgrade_count or 0) + 1
      end
      return _ARG_0_(_ARG_1_, _ARG_2_) or 0, nil
    end
  end)
  hero.skills.HeroJupiter_atk5.upgrade_count = 0
  hero.skills.HeroJupiter_atk5.max_count = hero.skills.HeroJupiter_atk5.def.script_args[1] or 1
end

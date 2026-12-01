if hero.skills.HeroHorn_atk2 then
  hero.skills.HeroHorn_atk2.create_projectile = override_method(hero.skills.HeroHorn_atk2.create_projectile, function(_ARG_0_, _ARG_1_)
    do
      return nil
    end
  end)
end

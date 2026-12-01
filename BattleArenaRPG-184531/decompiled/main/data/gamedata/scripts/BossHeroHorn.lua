hero.company_boss = true
if hero.skills.BossHeroHorn_ult then
  hero.skills.BossHeroHorn_ult.take_effect_at = override_method(hero.skills.BossHeroHorn_ult.take_effect_at, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
      if _ARG_1_.unit.battle.delegate then
        _ARG_1_.unit.battle.delegate:add_effect({
          def = Defs.effects.by_name.BossHorn_lava,
          origin = {400, 0},
          dir = _ARG_1_.unit.direction
        })
      end
    end
  end)
end
if hero.skills.BossHeroHorn_atk2 then
  hero.skills.BossHeroHorn_atk2.create_projectile = override_method(hero.skills.BossHeroHorn_atk2.create_projectile, function(_ARG_0_, _ARG_1_)
    do
      return nil
    end
  end)
end
if hero.skills.BossHeroHorn_atk3 then
  hero.skills.BossHeroHorn_atk3.take_effect_on = override_method(hero.skills.BossHeroHorn_atk3.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_) then
      end
    end
  end)
end

hero.skills.HeroRanger_ZombieBomb_atk.start = override_method(hero.skills.HeroRanger_ZombieBomb_atk.start, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
  end
end)
hero.skills.HeroRanger_ZombieBomb_atk.do_attack = override_method(hero.skills.HeroRanger_ZombieBomb_atk.do_attack, function(_ARG_0_, _ARG_1_)
  do
    _ARG_1_.unit.explode = true
  end
end)
hero.skills.HeroRanger_ZombieBomb_atk.take_effect_on = override_method(hero.skills.HeroRanger_ZombieBomb_atk.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    if _ARG_2_ and (_ARG_2_ == _ARG_1_.unit.config.summoner or _ARG_2_ == _ARG_1_.unit) then
      return
    end
    if _ARG_1_.unit.config.summoner and _ARG_1_.unit.config.summoner.skills.HeroRanger_atk3 then
      if _ARG_1_.unit.config.summoner.skills.HeroRanger_atk3:take_effect_on(_ARG_2_) and _ARG_1_.unit.config.summoner.skills.HeroRanger_pasv then
      end
      return _ARG_1_.unit.config.summoner.skills.HeroRanger_atk3:take_effect_on(_ARG_2_)
    else
    end
  end
end)
hero.disable_any_manual_casting = override_method(hero.disable_any_manual_casting, function(_ARG_0_, _ARG_1_)
  do
    return false
  end
end)
hero.do_die = override_method(hero.do_die, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    if _ARG_1_.skills.HeroRanger_ZombieBomb_atk and not _ARG_1_.atk_triggered then
      _ARG_1_.atk_triggered = true
    end
  end
end)
hero.on_end_battle = override_method(hero.on_end_battle, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_1_:do_die()
  end
end)

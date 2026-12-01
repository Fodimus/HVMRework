hero.skills.MonsSkeletExplosiveSnow_atk.start = override_method(hero.skills.MonsSkeletExplosiveSnow_atk.start, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
  end
end)
hero.skills.MonsSkeletExplosiveSnow_atk.take_effect_at = override_method(hero.skills.MonsSkeletExplosiveSnow_atk.take_effect_at, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
    _ARG_1_.unit.explode = true
  end
end)
hero.disable_any_manual_casting = override_method(hero.disable_any_manual_casting, function(_ARG_0_, _ARG_1_)
  do
    return false
  end
end)
hero.set_action = override_method(hero.set_action, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_, _ARG_4_)
  do
    if _ARG_1_.explode and _ARG_2_ == "Death" then
      _ARG_2_ = "Death2"
    end
    _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_, _ARG_4_)
  end
end)

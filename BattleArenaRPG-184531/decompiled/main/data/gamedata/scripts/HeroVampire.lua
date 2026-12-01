if hero.skills.HeroVampire_atk2 then
  hero.skills.HeroVampire_atk2.create_projectile = override_method(hero.skills.HeroVampire_atk2.create_projectile, function(_ARG_0_, _ARG_1_)
    do
      return (_ARG_0_(_ARG_1_))
    end
  end)
end
hero.skills.HeroVampire_ult.do_attack = override_method(hero.skills.HeroVampire_ult.do_attack, function(_ARG_0_, _ARG_1_)
  do
    if _ARG_1_:check_level(_ARG_1_.target, 20) and not _ARG_1_.target:is_stable() then
      _ARG_1_.unit.position = {
        _ARG_1_.target.position[1],
        _ARG_1_.target.position[2]
      }, {
        _ARG_1_.unit.position[1],
        _ARG_1_.unit.position[2]
      }, _ARG_1_.unit
      _ARG_1_.unit.direction = _ARG_1_.unit.direction * -1
      _ARG_1_.target.position, _ARG_1_.target.direction = {
        _ARG_1_.unit.position[1],
        _ARG_1_.unit.position[2]
      }, _ARG_1_.target.direction * -1
      if _ARG_1_.unit.skills.HeroVampire_pasv2 then
      end
    else
    end
  end
end)
hero.skills.HeroVampire_ult.create_projectile = override_method(hero.skills.HeroVampire_ult.create_projectile, function(_ARG_0_, _ARG_1_)
  do
    return (_ARG_0_(_ARG_1_))
  end
end)
hero.skills.HeroVampire_ult.start = override_method(hero.skills.HeroVampire_ult.start, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    if _ARG_3_ then
      _ARG_1_.manual_position = _ARG_3_
      _ARG_1_.manual_target = _ARG_2_
    end
    _ARG_1_.casting = true
    _ARG_1_.target = _ARG_2_
    _ARG_1_:select_target(_ARG_2_)
    _ARG_1_.cd_remaining = _ARG_1_.def.cd
    _ARG_1_.unit.global_cd = _ARG_1_.def.global_cd
    _ARG_1_.attack_counter = 0
    _ARG_1_:start_phase(1)
    _ARG_1_.paused = false
    _ARG_1_.unit.global_cd = _ARG_1_.def.global_cd
  end
end)
hero.skills.HeroVampire_ult.calc_gs = override_method(hero.skills.HeroVampire_ult.calc_gs, function(_ARG_0_, _ARG_1_)
  do
    return _ARG_1_.level * 100
  end
end)
if hero.skills.HeroVampire_ult and hero.skills.HeroVampire_pasv2 then
  hero.skills.HeroVampire_ult.power = override_method(hero.skills.HeroVampire_ult.power, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_.unit.skills.HeroVampire_pasv2 then
      end
      return _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_) + _ARG_1_.unit.skills.HeroVampire_pasv2.def.script_args[1], _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
    end
  end)
end

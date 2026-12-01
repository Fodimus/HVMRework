hero.do_die = override_method(hero.do_die, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    if _ARG_1_.target and _ARG_1_.target:is_alive() then
      _ARG_1_.target.walk_velocity = {0, 0}
    end
  end
end)
if hero.skills.HeroIronFist_ult then
  hero.skills.HeroIronFist_ult.take_effect_at = override_method(hero.skills.HeroIronFist_ult.take_effect_at, function(_ARG_0_, _ARG_1_)
    do
      if _ARG_1_.attack_counter == 1 then
        if not _ARG_1_:check_level(_ARG_1_.target, _ARG_1_.def.script_args[3]) then
          return
        end
        _ARG_1_.unit.target = _ARG_1_.target
        Buff.create(Defs.buffs.by_id[65], _ARG_1_.target, _ARG_1_.unit).def = common.wraptable(Buff.create(Defs.buffs.by_id[65], _ARG_1_.target, _ARG_1_.unit).def, {
          HEALTH_SUPPLY = _ARG_1_.def.script_args[2]
        })
        if not _ARG_1_.target:is_stable() then
          if 90 > math.abs(_ARG_1_.unit.position[1] - _ARG_1_.target.position[1]) then
            _ARG_1_.target.walk_velocity[1] = 0
          else
            _ARG_1_.target.walk_velocity[1] = (_ARG_1_.unit.position[1] - _ARG_1_.target.position[1] + 90 * _ARG_1_.unit.direction) / 1.2, (_ARG_1_.unit.position[2] - _ARG_1_.target.position[2]) / 1.2, _ARG_1_.target.walk_velocity
          end
          _ARG_1_.target.walk_velocity[2] = (_ARG_1_.unit.position[2] - _ARG_1_.target.position[2]) / 1.2, _ARG_1_.target.walk_velocity
        end
        if _ARG_1_.target.frozen_model then
        end
      elseif _ARG_1_.attack_counter == 2 and _ARG_1_.unit.target and _ARG_1_.unit.target:is_alive() then
        _ARG_1_.unit.target.walk_velocity = {0, 0}
      elseif _ARG_1_.attack_counter == 3 and _ARG_1_.unit.target and _ARG_1_.unit.target:is_alive() then
        _ARG_1_.unit.target.walk_velocity = {0, 0}
        _ARG_1_.unit.target = nil
      end
    end
  end)
  hero.skills.HeroIronFist_ult.calc_events_multiplier = override_method(hero.skills.HeroIronFist_ult.calc_events_multiplier, function(_ARG_0_, _ARG_1_)
    do
      return 1
    end
  end)
  hero.skills.HeroIronFist_ult.start = override_method(hero.skills.HeroIronFist_ult.start, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
    end
  end)
end
if hero.skills.HeroIronFist_atk3 then
  hero.skills.HeroIronFist_atk3.take_effect_at = override_method(hero.skills.HeroIronFist_atk3.take_effect_at, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
    end
  end)
  hero.skills.HeroIronFist_atk3.calc_gs = override_method(hero.skills.HeroIronFist_atk3.calc_gs, function(_ARG_0_, _ARG_1_)
    do
      return _ARG_0_(_ARG_1_) * 0.7
    end
  end)
end
if hero.skills.HeroIronFist_atk2 then
  hero.skills.HeroIronFist_atk2.calc_aoe_multiplier = override_method(hero.skills.HeroIronFist_atk2.calc_aoe_multiplier, function(_ARG_0_, _ARG_1_)
    do
      return _ARG_0_(_ARG_1_) * 0.4
    end
  end)
end

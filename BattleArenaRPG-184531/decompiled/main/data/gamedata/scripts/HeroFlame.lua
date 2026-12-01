if hero.skills.HeroFlame_atk then
  hero.skills.HeroFlame_atk.on_attack_frame = override_method(hero.skills.HeroFlame_atk.on_attack_frame, function(_ARG_0_, _ARG_1_)
    do
      _ARG_0_(_ARG_1_)
      if _ARG_1_.unit.skills.HeroFlame_atk4 then
      end
    end
  end)
end
if hero.skills.HeroFlame_atk4 then
  hero.skills.HeroFlame_atk4.calc_gs = override_method(hero.skills.HeroFlame_atk4.calc_gs, function(_ARG_0_, _ARG_1_)
    do
      return _ARG_1_.def.script_args[1] * _ARG_1_.unit.attribs_gs.ENERGY_SUPPLY
    end
  end)
end
if hero.skills.HeroFlame_atk3 then
  hero.skills.HeroFlame_atk3.create_projectile = override_method(hero.skills.HeroFlame_atk3.create_projectile, function(_ARG_0_, _ARG_1_)
    do
      return nil
    end
  end)
end
if hero.skills.HeroFlame_ult then
  hero.skills.HeroFlame_ult.start = override_method(hero.skills.HeroFlame_ult.start, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if not _ARG_1_.unit.skills.HeroFlame_pasv and not _ARG_1_.set_new_aoe then
        _ARG_1_.def = common.wraptable(_ARG_1_.def, {
          aoe_origin = "",
          aoe_form = "",
          aoe_radius = 0
        })
        _ARG_1_.set_new_aoe = true
      end
    end
  end)
  hero.skills.HeroFlame_ult.calc_aoe_multiplier = override_method(hero.skills.HeroFlame_ult.calc_aoe_multiplier, function(_ARG_0_, _ARG_1_)
    do
      return 1
    end
  end)
  if hero.skills.HeroFlame_pasv then
    hero.skills.HeroFlame_ult.power = override_method(hero.skills.HeroFlame_ult.power, function(_ARG_0_, _ARG_1_)
      do
        if _ARG_1_.unit.skills.HeroFlame_pasv then
        end
        return _ARG_0_(_ARG_1_) + _ARG_1_.unit.skills.HeroFlame_pasv.def.base_value
      end
    end)
    hero.skills.HeroFlame_pasv.calc_events_multiplier = override_method(hero.skills.HeroFlame_pasv.calc_events_multiplier, function(_ARG_0_, _ARG_1_)
      do
        return (_ARG_0_(_ARG_1_.unit.skills.HeroFlame_ult))
      end
    end)
    hero.skills.HeroFlame_pasv.calc_gs = override_method(hero.skills.HeroFlame_pasv.calc_gs, function(_ARG_0_, _ARG_1_)
      do
        if not _ARG_1_.unit.skills.HeroFlame_ult.def.aoe_radius or _ARG_1_.unit.skills.HeroFlame_ult.def.aoe_radius == 0 then
        end
        if 0 < 50 then
        end
        return _ARG_0_(_ARG_1_) + _ARG_0_(_ARG_1_.unit.skills.HeroFlame_ult) * math.max(0, (50 + (50 - 50) * 0.25) / 50 - 1)
      end
    end)
  end
end

if hero.skills.HeroSeaLord_ult then
  hero.skills.HeroSeaLord_ult.take_effect_on = override_method(hero.skills.HeroSeaLord_ult.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if not _ARG_2_:is_alive() then
        return
      end
      _ARG_1_.def.base_value = (_ARG_2_.attribs.HP - _ARG_2_.hp) * (_ARG_1_.def.script_args[1] or 0) > (_ARG_1_.def.script_args[3] or 0) and (_ARG_1_.def.script_args[3] or 0) or (_ARG_2_.attribs.HP - _ARG_2_.hp) * (_ARG_1_.def.script_args[1] or 0) < (_ARG_1_.def.script_args[4] or 0) and (_ARG_1_.def.script_args[4] or 0) or (_ARG_2_.attribs.HP - _ARG_2_.hp) * (_ARG_1_.def.script_args[1] or 0), _ARG_1_.def.script_args[3] or 0, _ARG_1_.def.script_args[4] or 0, _ARG_1_.def
    end
  end)
  hero.skills.HeroSeaLord_ult.calc_gs = override_method(hero.skills.HeroSeaLord_ult.calc_gs, function(_ARG_0_, _ARG_1_)
    do
      _ARG_1_.def = common.wraptable(_ARG_1_.def, {
        base_value = _ARG_1_.def.script_args[3]
      })
      _ARG_1_.def = common.wraptable(_ARG_1_.def, {
        base_value = _ARG_1_.def.script_args[4]
      })
      _ARG_1_.def = _ARG_1_.def, _ARG_0_(_ARG_1_), _ARG_0_(_ARG_1_)
      return (_ARG_0_(_ARG_1_) + _ARG_0_(_ARG_1_)) / 2
    end
  end)
end
if hero.skills.HeroSeaLord_atk2 then
  hero.skills.HeroSeaLord_atk2.take_effect_on = override_method(hero.skills.HeroSeaLord_atk2.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if _ARG_1_.unit.self_camp == _ARG_2_.self_camp then
        _ARG_1_.def.damage_type = Constants.damage_type.heal
        _ARG_1_.def.impact_effect = Defs.effects.by_name.heal_plus
      else
        _ARG_1_.def.damage_type = Constants.damage_type.magic
        _ARG_1_.def.impact_effect = Defs.effects.by_name.hit_green
      end
      _ARG_1_.def.damage_type = Constants.damage_type.heal
    end
  end)
  hero.skills.HeroSeaLord_atk2.calc_gs = override_method(hero.skills.HeroSeaLord_atk2.calc_gs, function(_ARG_0_, _ARG_1_)
    do
      _ARG_1_.def = common.wraptable(_ARG_1_.def, {
        damage_type = Constants.damage_type.heal
      })
      _ARG_1_.def = _ARG_1_.def, _ARG_0_(_ARG_1_), _ARG_0_(_ARG_1_)
      return _ARG_0_(_ARG_1_) + _ARG_0_(_ARG_1_)
    end
  end)
end

hero.update = override_method(hero.update, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    if _ARG_1_:is_alive() and not _ARG_1_.buff_effects.immoblilize then
      _ARG_1_.buff_effects.immoblilize = true
      _ARG_1_.buff_effects.stable = true
    end
    _ARG_0_(_ARG_1_, _ARG_2_)
  end
end)
if hero.is_in_attack_range then
  hero.is_in_attack_range = override_method(hero.is_in_attack_range, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      return math.abs(_ARG_2_[2] - _ARG_1_.position[2]) < _ARG_3_ * Engine.iso_aspect * Engine.iso_aspect or _ARG_3_ > math.abs(_ARG_2_[1] - _ARG_1_.position[1])
    end
  end)
end
if hero.skills.MonsFlower_atk then
  hero.skills.MonsFlower_atk.create_buff = override_method(hero.skills.MonsFlower_atk.create_buff, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      return (Buff.create(common.wraptable(_ARG_1_.buff_def, {
        base_attrib = _ARG_1_.buff_def[_ARG_1_.group_def.growths[1].field] + ((_ARG_1_.unit.skill_level or 1) - 1) * _ARG_1_.group_def.growths[1].value
      }), _ARG_2_, _ARG_1_.unit))
    end
  end)
end

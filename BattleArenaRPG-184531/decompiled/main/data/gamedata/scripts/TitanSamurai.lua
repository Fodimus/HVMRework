if titan.skills.TitanSamurai_atk then
  titan.skills.TitanSamurai_atk.take_effect_on = override_method(titan.skills.TitanSamurai_atk.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_) and _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_) and _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_) > 0 and _ARG_1_.unit.support_skills.TitanSamurai_atk_support then
        _ARG_1_.unit.support_skills.TitanSamurai_atk_support.done_damage = _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_)
        _ARG_1_.unit.support_skills.TitanSamurai_atk_support.done_damage = nil
      end
      return _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_)
    end
  end)
end
if titan.support_skills.TitanSamurai_atk_support then
  titan.support_skills.TitanSamurai_atk_support.power = override_method(titan.support_skills.TitanSamurai_atk_support.power, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if not _ARG_1_.done_damage then
        return 0, 1
      end
      return _ARG_1_.done_damage * (_ARG_1_.def.script_args[1] * 0.01), 1
    end
  end)
  titan.support_skills.TitanSamurai_atk_support.calc_support_gs = override_method(titan.support_skills.TitanSamurai_atk_support.calc_support_gs, function(_ARG_0_, _ARG_1_)
    do
      if not _ARG_1_.unit.skills.TitanSamurai_atk then
        return 0
      end
      return _ARG_1_.unit.skills.TitanSamurai_atk:gs_by_damage_type() * (_ARG_1_.def.script_args[1] * 0.01)
    end
  end)
end
if titan.skills.TitanSamurai_ult then
  titan.skills.TitanSamurai_ult.take_effect_on = override_method(titan.skills.TitanSamurai_ult.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      return _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_)
    end
  end)
end
if titan.support_skills.TitanSamurai_ult_support and titan.skills.TitanSamurai_ult then
  titan.skills.TitanSamurai_ult.power = override_method(titan.skills.TitanSamurai_ult.power, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      return _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_) + _ARG_1_.unit.support_skills.TitanSamurai_ult_support:power(_ARG_2_, _ARG_3_), 1
    end
  end)
  titan.skills.TitanSamurai_ult.start = override_method(titan.skills.TitanSamurai_ult.start, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
    end
  end)
end

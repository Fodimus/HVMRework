if titan.skills.TitanSobek_ult then
  titan.skills.TitanSobek_ult.take_effect_on = override_method(titan.skills.TitanSobek_ult.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if _ARG_2_.self_camp == _ARG_1_.unit.opp_camp then
        return _ARG_0_(_ARG_1_, _ARG_2_)
      elseif _ARG_1_.unit.skills.TitanSobek_ult_support then
      end
    end
  end)
  titan.skills.TitanSobek_ult.take_effect_at = override_method(titan.skills.TitanSobek_ult.take_effect_at, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
      _ARG_1_:take_effect_on(_ARG_1_.unit)
    end
  end)
end
if titan.skills.TitanSobek_ult and titan.skills.TitanSobek_ult_support then
  titan.skills.TitanSobek_ult.power = override_method(titan.skills.TitanSobek_ult.power, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_.unit.skills.TitanSobek_ult_support then
      end
      return _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_) + _ARG_1_.unit.skills.TitanSobek_ult_support:power(_ARG_2_, _ARG_3_), _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
    end
  end)
end
if titan.skills.TitanSobek_pasv1 then
  titan.pasv_timer = titan.skills.TitanSobek_pasv1.def.script_args[1]
  titan.update = override_method(titan.update, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if _ARG_1_.pasv_timer and _ARG_1_:is_alive() then
        _ARG_1_.pasv_timer = _ARG_1_.pasv_timer - _ARG_2_
        if _ARG_1_.pasv_timer <= 0 and _ARG_1_.skills.TitanSobek_pasv1 then
          _ARG_1_.pasv_timer = _ARG_1_.pasv_timer + _ARG_1_.skills.TitanSobek_pasv1.def.script_args[1]
        end
      end
      _ARG_0_(_ARG_1_, _ARG_2_)
    end
  end)
end

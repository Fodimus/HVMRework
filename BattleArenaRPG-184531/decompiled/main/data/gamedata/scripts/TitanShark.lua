if titan.skills.TitanShark_ult then
  titan.skills.TitanShark_ult.start = override_method(titan.skills.TitanShark_ult.start, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      _ARG_1_.origin_buff_def = _ARG_1_.buff_def
      _ARG_1_.buff_def = common.wraptable(_ARG_1_.buff_def, {
        control_effects = {"stun"},
        time = _ARG_1_.def.script_args[1],
        effect_name = "stun",
        effect = Defs.effects.by_name.stun,
        name = "TitanShark_ult"
      })
      _ARG_0_(_ARG_1_, _ARG_2_)
    end
  end)
  titan.skills.TitanShark_ult.finish = override_method(titan.skills.TitanShark_ult.finish, function(_ARG_0_, _ARG_1_)
    do
      if _ARG_1_.origin_buff_def then
        _ARG_1_.buff_def = _ARG_1_.origin_buff_def
        _ARG_1_.origin_buff_def = nil
      end
      _ARG_0_(_ARG_1_)
    end
  end)
  titan.skills.TitanShark_ult.try_apply_knock = override_method(titan.skills.TitanShark_ult.try_apply_knock, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_3_ and (_ARG_1_.def.knock_up > 0 or 0 < _ARG_1_.def.knock_back) then
      end
    end
  end)
  if titan.support_skills.TitanShark_ult_support then
    titan.skills.TitanShark_ult.power = override_method(titan.skills.TitanShark_ult.power, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
      do
        return _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_) + _ARG_1_.unit.support_skills.TitanShark_ult_support:power(_ARG_2_, _ARG_3_), _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
      end
    end)
    titan.support_skills.TitanShark_ult_support.take_effect_on = override_method(titan.support_skills.TitanShark_ult_support.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
      do
        return _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
      end
    end)
  end
end
if titan.skills.TitanShark_pasv1 then
  titan.skills.TitanShark_pasv1.pasv_timer = 0
  titan.skills.TitanShark_pasv1.update = override_method(titan.skills.TitanShark_pasv1.update, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
      _ARG_1_.pasv_timer = _ARG_1_.pasv_timer + _ARG_2_
      if _ARG_1_.pasv_timer >= _ARG_1_.def.script_args[1] then
        _ARG_1_.target = _ARG_1_:select_target()
        _ARG_1_:take_effect_at()
        _ARG_1_.pasv_timer = 0
      end
    end
  end)
  titan.skills.TitanShark_pasv1.take_effect_on = override_method(titan.skills.TitanShark_pasv1.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_) and _ARG_2_ and _ARG_2_:is_alive() and _ARG_2_:take_damage({
        amount = _ARG_2_.mp or 0,
        damage_type = Constants.damage_type.holy,
        field = "mp",
        source = _ARG_1_.unit
      }) and 0 < _ARG_2_:take_damage({
        amount = _ARG_2_.mp or 0,
        damage_type = Constants.damage_type.holy,
        field = "mp",
        source = _ARG_1_.unit
      }) then
      end
      return _ARG_1_:base_take_effect_on(_ARG_2_, _ARG_3_)
    end
  end)
end
if titan.support_skills.TitanShark_atk_support then
  titan.support_skills.TitanShark_atk_support.create_buff = override_method(titan.support_skills.TitanShark_atk_support.create_buff, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      return Buff(common.wraptable(_ARG_1_.buff_def, {
        HEALTH_SUPPLY = _ARG_1_.def.script_args[1] * _ARG_1_:get_element_coeff(_ARG_1_.unit, _ARG_2_),
        time = _ARG_1_.def.script_args[2],
        name = "TitanShark_atk_support",
        effect_name = "HeroGryphon_epic_7_sp2_bottom",
        effect = Defs.effects.by_name.HeroGryphon_epic_7_sp2_bottom
      }), _ARG_2_, _ARG_1_.unit)
    end
  end)
end

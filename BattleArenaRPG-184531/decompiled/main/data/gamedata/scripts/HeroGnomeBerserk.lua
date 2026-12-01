hero.skills.HeroGnomeBerserk_ult.on_attack_frame = override_method(hero.skills.HeroGnomeBerserk_ult.on_attack_frame, function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_(_ARG_1_)
    _ARG_1_.thrown_unit = _ARG_1_.target
  end
end)
hero.skills.HeroGnomeBerserk_ult.update = override_method(hero.skills.HeroGnomeBerserk_ult.update, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
    if _ARG_1_.thrown_unit and _ARG_1_.thrown_unit.knock_up_time <= 0 then
      _ARG_1_.thrown_unit = nil
      _ARG_1_.def = common.wraptable(_ARG_1_.def, {
        damage_type = Constants.damage_type.magic,
        base_value = _ARG_1_.def.script_args[1],
        plus_mul = _ARG_1_.def.script_args[2],
        aoe_origin = "target",
        knock_up = 0,
        knock_back = 0,
        buff_id = 0,
        point_effect = Defs.effects.by_name.GnomeBerserk_explosion2_ult
      })
      _ARG_1_.buff_def = nil
      _ARG_1_.buff_def, _ARG_1_.def = _ARG_1_.buff_def, _ARG_1_.def, _ARG_1_.buff_def, _ARG_1_:take_effect_at(_ARG_1_.thrown_unit.position)
    end
  end
end)
hero.skills.HeroGnomeBerserk_ult.calc_gs = override_method(hero.skills.HeroGnomeBerserk_ult.calc_gs, function(_ARG_0_, _ARG_1_)
  do
    _ARG_1_.def = common.wraptable(_ARG_1_.def, {
      damage_type = Constants.damage_type.magic,
      base_value = _ARG_1_.def.script_args[1],
      plus_mul = _ARG_1_.def.script_args[2],
      aoe_origin = "target",
      knock_up = 0,
      knock_back = 0,
      buff_id = 0,
      point_effect = Defs.effects.by_name.GnomeBerserk_explosion
    })
    _ARG_1_.buff_def = nil
    _ARG_1_.buff_def, _ARG_1_.def = _ARG_1_.buff_def, _ARG_1_.def
    return _ARG_0_(_ARG_1_) + _ARG_0_(_ARG_1_)
  end
end)

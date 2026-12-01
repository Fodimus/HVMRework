if hero.skills.HeroCatBoxer_atk2 then
  hero.skills.HeroCatBoxer_atk2.do_attack = override_method(hero.skills.HeroCatBoxer_atk2.do_attack, function(_ARG_0_, _ARG_1_)
    do
      return
    end
  end)
end
if hero.skills.HeroCatBoxer_ult then
  hero.skills.HeroCatBoxer_ult.take_effect_on = override_method(hero.skills.HeroCatBoxer_ult.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
      if _ARG_1_.unit.skills.HeroCatBoxer_atk5 and (not _ARG_1_.unit.skills.HeroCatBoxer_atk5.cast_buff or _ARG_1_.unit.skills.HeroCatBoxer_atk5.cast_buff < _ARG_1_.unit.skills.HeroCatBoxer_atk5.def.script_args[1]) then
        _ARG_1_.unit.skills.HeroCatBoxer_atk5.cast_buff = (_ARG_1_.unit.skills.HeroCatBoxer_atk5.cast_buff or 0) + 1
      end
    end
  end)
end

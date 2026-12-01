if hero.skills.HeroAccFang_ult then
  hero.skills.HeroAccFang_ult.create_projectile = override_method(hero.skills.HeroAccFang_ult.create_projectile, function(_ARG_0_, _ARG_1_)
    do
      return nil
    end
  end)
  if hero.skills.HeroAccFang_pasv2 then
    hero.skills.HeroAccFang_ult.power = override_method(hero.skills.HeroAccFang_ult.power, function(_ARG_0_, _ARG_1_, _ARG_2_)
      do
        if _ARG_1_.unit.skills.HeroAccFang_pasv2 then
        end
        return _ARG_0_(_ARG_1_) + _ARG_1_.unit.skills.HeroAccFang_pasv2.def.base_value
      end
    end)
    hero.skills.HeroAccFang_ult.take_effect_on = override_method(hero.skills.HeroAccFang_ult.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
      do
        _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
        if _ARG_1_.unit.skills.HeroAccFang_pasv2 and not _ARG_2_:is_alive() and _ARG_1_.unit and _ARG_1_.unit:is_alive() then
          if 1 <= _ARG_1_.unit.mp - _ARG_1_.unit.mp then
          end
          if 1 <= _ARG_1_.unit.hp - _ARG_1_.unit.hp then
          end
        end
      end
    end)
  end
end

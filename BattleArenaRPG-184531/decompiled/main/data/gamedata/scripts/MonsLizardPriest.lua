if hero.skills.MonsLizardPriest_atk then
  hero.skills.MonsLizardPriest_atk.finish = override_method(hero.skills.MonsLizardPriest_atk.finish, function(_ARG_0_, _ARG_1_)
    do
      _ARG_0_(_ARG_1_)
      _ARG_1_.unit.direction = _ARG_1_.unit:get_init_dir()
    end
  end)
end

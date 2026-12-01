if hero.skills.HeroSeaWolf_atk then
  hero.skills.HeroSeaWolf_atk.start = override_method(hero.skills.HeroSeaWolf_atk.start, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
    end
  end)
  hero.skills.HeroSeaWolf_atk.interrupt = override_method(hero.skills.HeroSeaWolf_atk.interrupt, function(_ARG_0_, _ARG_1_)
    do
    end
  end)
end
if hero.skills.HeroSeaWolf_atk2 then
  hero.skills.HeroSeaWolf_atk2.take_effect_on = override_method(hero.skills.HeroSeaWolf_atk2.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_.attack_counter == 1 then
        if _ARG_1_.unit.battle.delegate then
          _ARG_1_.geyser = _ARG_1_.unit.battle.delegate:add_effect({
            def = Defs.effects.by_name.HeroSeaWolf_sp2,
            origin = {
              _ARG_2_.position[1] + 60 * _ARG_2_.direction,
              _ARG_2_.position[2] + 1
            }
          })
        end
      else
      end
    end
  end)
  hero.skills.HeroSeaWolf_atk2.interrupt = override_method(hero.skills.HeroSeaWolf_atk2.interrupt, function(_ARG_0_, _ARG_1_)
    do
      _ARG_0_(_ARG_1_)
      if _ARG_1_.geyser then
        _ARG_1_.geyser:destroy()
        _ARG_1_.geyser = nil
      end
    end
  end)
end
if hero.skills.HeroSeaWolf_ult then
  hero.skills.HeroSeaWolf_ult.start = override_method(hero.skills.HeroSeaWolf_ult.start, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
    end
  end)
  hero.skills.HeroSeaWolf_ult.interrupt = override_method(hero.skills.HeroSeaWolf_ult.interrupt, function(_ARG_0_, _ARG_1_)
    do
    end
  end)
  hero.skills.HeroSeaWolf_ult.take_effect_on = override_method(hero.skills.HeroSeaWolf_ult.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_1_.attack_counter == 1 then
        if _ARG_1_.unit.battle.delegate then
          _ARG_1_.geyser = _ARG_1_.unit.battle.delegate:add_effect({
            def = Defs.effects.by_name.HeroSeaWolf_sp1,
            origin = {
              _ARG_2_.position[1],
              _ARG_2_.position[2]
            }
          })
        end
      else
      end
    end
  end)
  hero.skills.HeroSeaWolf_ult.power = override_method(hero.skills.HeroSeaWolf_ult.power, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if _ARG_1_.unit.skills.HeroSeaWolf_pasv2 and _ARG_1_.unit.skills.HeroSeaWolf_pasv2.ult_kill_count and _ARG_1_.unit.skills.HeroSeaWolf_pasv2.ult_kill_count > 0 then
      end
      return _ARG_0_(_ARG_1_) + _ARG_1_.unit.skills.HeroSeaWolf_pasv2.def.base_value * _ARG_1_.unit.skills.HeroSeaWolf_pasv2.ult_kill_count
    end
  end)
end
if hero.skills.HeroSeaWolf_pasv2 then
  hero.skills.HeroSeaWolf_pasv2.ult_kill_count = 0
  hero.skills.HeroSeaWolf_pasv2.max_count = hero.skills.HeroSeaWolf_pasv2.def.script_args[1] or 2
  hero.handle_unit_die_event = override_method(hero.handle_unit_die_event, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
      if _ARG_3_ == _ARG_1_ and _ARG_3_.action_name == "ult" and _ARG_1_.skills.HeroSeaWolf_pasv2 and _ARG_1_.skills.HeroSeaWolf_pasv2.ult_kill_count < _ARG_1_.skills.HeroSeaWolf_pasv2.max_count then
        _ARG_1_.skills.HeroSeaWolf_pasv2.ult_kill_count = _ARG_1_.skills.HeroSeaWolf_pasv2.ult_kill_count + 1
      end
    end
  end)
end

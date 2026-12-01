hero.reset = override_method(hero.reset, function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_(_ARG_1_)
    if _ARG_1_.proto.active_skin and _ARG_1_.proto.active_skin == 3211 then
      _ARG_1_.skills.HeroPirate_ult.def = common.wraptable(_ARG_1_.skills.HeroPirate_ult.def, {
        impact_effect = Defs.effects.by_name.HeroEvilHarbinger_epic2_atk2_explosion
      })
      _ARG_1_.skills.HeroPirate_atk.def = common.wraptable(_ARG_1_.skills.HeroPirate_atk.def, {
        impact_effect = Defs.effects.by_name.HeroPirate_epic1_Attack_explosion
      })
      if _ARG_1_.skills.HeroPirate_atk2 then
        _ARG_1_.skills.HeroPirate_atk2.def = common.wraptable(_ARG_1_.skills.HeroPirate_atk2.def, {
          impact_effect = Defs.effects.by_name.HeroPirate_epic1_Sp2_explosion
        })
      end
      if _ARG_1_.skills.HeroPirate_atk3 then
        _ARG_1_.skills.HeroPirate_atk3.def = common.wraptable(_ARG_1_.skills.HeroPirate_atk3.def, {
          tile_art = "animation_HeroPirate_epic1_Sp3_bullet",
          impact_effect = Defs.effects.by_name.HeroPirate_epic1_Sp3_explosion
        })
      end
    end
  end
end)
hero.skills.HeroPirate_ult.power = override_method(hero.skills.HeroPirate_ult.power, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    if _ARG_3_.def.role == Constants.unit_role.tank then
    end
    return _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_) * _ARG_1_.def.script_args[1], _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_)
  end
end)
hero.skills.HeroPirate_ult.on_attack_frame = override_method(hero.skills.HeroPirate_ult.on_attack_frame, function(_ARG_0_, _ARG_1_)
  do
    _ARG_1_.attack_counter = _ARG_1_.attack_counter + 1
    _ARG_1_:reset_unit_manually_casting()
    if _ARG_1_.attack_counter == 1 or _ARG_1_.attack_counter == 2 then
      if not _ARG_1_:on_attack_frame_select_target() then
        return
      end
      _ARG_1_:do_attack()
    else
      _ARG_1_.originfo = _ARG_1_.def
      _ARG_1_.def = common.wraptable(_ARG_1_.def, {
        target_type = Constants.skill_target_type.random
      })
      if not _ARG_1_:on_attack_frame_select_target() then
        return
      end
      _ARG_1_.def = _ARG_1_.originfo
    end
    _ARG_1_.unit:set_mp(_ARG_1_.unit.mp + _ARG_1_.def.gain_mp * _ARG_1_.unit.battle.mp_bonus)
  end
end)
hero.skills.HeroPirate_ult.take_effect_on = override_method(hero.skills.HeroPirate_ult.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    if _ARG_1_.unit:have_passive_skill("HeroPirate_pasv2") then
    else
    end
    return _ARG_0_(_ARG_1_, _ARG_2_)
  end
end)
if hero.skills.HeroPirate_atk then
end
if hero.skills.HeroPirate_atk2 then
end
if hero.skills.HeroPirate_atk3 then
  hero.skills.HeroPirate_atk3.preload_resources = override_method(hero.skills.HeroPirate_atk3.preload_resources, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      _ARG_0_(_ARG_1_, _ARG_2_)
      if _ARG_1_.unit.proto.active_skin and _ARG_1_.unit.proto.active_skin == 3211 then
      end
    end
  end)
  hero.skills.HeroPirate_atk3.create_projectile = override_method(hero.skills.HeroPirate_atk3.create_projectile, function(_ARG_0_, _ARG_1_)
    do
      if not _ARG_0_(_ARG_1_).skill.target then
        return
      end
      _ARG_0_(_ARG_1_).velocity = Engine.vec_mult(Engine.vec_sub(_ARG_0_(_ARG_1_).skill.target.position, _ARG_1_.unit.position), 1 / ((-_ARG_0_(_ARG_1_).z_speed - (_ARG_0_(_ARG_1_).z_speed ^ 2 - 4 * (0.5 * _ARG_1_.def.tile_gravity) * _ARG_0_(_ARG_1_).height) ^ 0.5) / (2 * (0.5 * _ARG_1_.def.tile_gravity))))
    end
  end)
  hero.skills.HeroPirate_atk3.calc_events_multiplier = override_method(hero.skills.HeroPirate_atk3.calc_events_multiplier, function(_ARG_0_, _ARG_1_)
    do
      return 2
    end
  end)
  hero.skills.HeroPirate_atk3.take_effect_on = override_method(hero.skills.HeroPirate_atk3.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if _ARG_1_:check_level(_ARG_2_, _ARG_1_.def.script_args[1]) then
        _ARG_1_.unit.attribs.PHYSICAL_ARMOR_PENETRATION = 600
        _ARG_1_.unit.attribs.PHYSICAL_ARMOR_PENETRATION = _ARG_1_.unit.attribs.PHYSICAL_ARMOR_PENETRATION, _ARG_1_.unit.attribs
      else
      end
      return _ARG_0_(_ARG_1_, _ARG_2_)
    end
  end)
end

if pet.skills.PetLizard_atk then
  pet.skills.PetLizard_atk.create_buff = override_method(pet.skills.PetLizard_atk.create_buff, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      return Buff(common.wraptable(common.wraptable(_ARG_1_.buff_def, {
        PHYSICAL_DAMAGE = -_ARG_2_.attribs.PHYSICAL_DAMAGE * _ARG_1_.def.script_args[1],
        MAGIC_STRENGTH = -_ARG_2_.attribs.MAGIC_STRENGTH * _ARG_1_.def.script_args[1]
      }), (_ARG_1_:get_buff_params(common.wraptable(_ARG_1_.buff_def, {
        PHYSICAL_DAMAGE = -_ARG_2_.attribs.PHYSICAL_DAMAGE * _ARG_1_.def.script_args[1],
        MAGIC_STRENGTH = -_ARG_2_.attribs.MAGIC_STRENGTH * _ARG_1_.def.script_args[1]
      }), (_ARG_1_:calc_add_value())))), _ARG_2_, _ARG_1_.unit)
    end
  end)
end
if pet.support_skills.PetLizard_atk2 then
  pet.support_skills.PetLizard_atk2.take_effect_on = override_method(pet.support_skills.PetLizard_atk2.take_effect_on, function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if _ARG_0_(_ARG_1_, _ARG_2_, _ARG_3_) and _ARG_2_:is_alive() and Buff.check_add_buff(_ARG_1_.unit.battle.rand, Defs.buffs.by_id[_ARG_1_.def.script_args[1]], _ARG_1_.level, _ARG_2_) then
      end
    end
  end)
end

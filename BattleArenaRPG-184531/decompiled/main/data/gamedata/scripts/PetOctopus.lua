if pet.skills.PetOctopus_atk then
  pet.skills.PetOctopus_atk.create_buff = override_method(pet.skills.PetOctopus_atk.create_buff, function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      _ARG_1_:get_buff_params(_ARG_1_.buff_def, (_ARG_1_:calc_add_value())).MAGIC_SPEEDER = _ARG_1_.def.script_args[2]
      return Buff(common.wraptable(_ARG_1_.buff_def, (_ARG_1_:get_buff_params(_ARG_1_.buff_def, (_ARG_1_:calc_add_value())))), _ARG_2_, _ARG_1_.unit)
    end
  end)
end

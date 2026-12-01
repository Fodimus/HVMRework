require("utils.common").class((require("model.perk"))).is_active = function(_ARG_0_, _ARG_1_)
  do
    return _ARG_0_.root.guild_battle_pass:is_active(_ARG_1_ or _ARG_0_.root:get_command_exec_time()) and _ARG_0_.level ~= 0
  end
end
return (require("utils.common").class((require("model.perk"))))

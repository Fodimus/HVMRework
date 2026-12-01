require("utils.common").class((require("model.battle.chain"))).hit = function(_ARG_0_, _ARG_1_)
  do
    if not _ARG_1_ or not _ARG_1_:is_alive() then
      return
    end
    if _ARG_0_.skill.def.aoe_origin ~= "" then
    else
    end
    _ARG_0_.affect_times[_ARG_1_] = (_ARG_0_.affect_times[_ARG_1_] or 0) + 1
  end
end
return (require("utils.common").class((require("model.battle.chain"))))

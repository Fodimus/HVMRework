require("utils.common").class().get_modifier = function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    return math.ceil(_ARG_0_.model.perks:get_modifier(_ARG_0_.model.perks[_ARG_1_].def.name) - 100) + _ARG_0_.model.bonus_cards:get_modifier(_ARG_1_, _ARG_2_) + math.ceil(_ARG_0_.model.guild_bp_perks:get_modifier(_ARG_0_.model.perks[_ARG_1_].def.name) - 100)
  end
end
require("utils.common").class().apply = function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    return _ARG_2_ + (math.ceil(_ARG_0_.model.perks[_ARG_1_]:apply(_ARG_2_, nil, _ARG_3_) - _ARG_2_) + _ARG_0_.model.bonus_cards:apply(_ARG_1_, _ARG_2_, _ARG_3_) + math.ceil(_ARG_0_.model.guild_bp_perks[_ARG_1_]:apply(_ARG_2_, nil, _ARG_3_) - _ARG_2_))
  end
end
require("utils.common").class().has_modifier = function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    if _ARG_0_.model.perks:exist(_ARG_1_) and _ARG_0_.model.perks[_ARG_1_]:is_active() then
      return true
    end
    if _ARG_0_.model.guild_bp_perks:exist(_ARG_1_) and _ARG_0_.model.guild_bp_perks[_ARG_1_]:is_active() then
      return true
    end
    return _ARG_0_.model.bonus_cards:has_modifier(_ARG_1_, _ARG_2_)
  end
end
return (require("utils.common").class())

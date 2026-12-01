require("utils.common").class((require("model.isometric_battle.unit"))).change_sp = function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_.sp = _ARG_0_.sp + _ARG_1_
    if _ARG_0_.delegate then
      _ARG_0_.delegate:update_hp_info(_ARG_0_, _ARG_2_ or 0)
    end
  end
end
require("utils.common").class((require("model.isometric_battle.unit"))).take_damage = function(_ARG_0_, _ARG_1_)
  do
    if _ARG_1_.source:can_hit_sp(_ARG_0_) then
      _ARG_0_.hp = 0
      if _ARG_0_.delegate and _ARG_1_.source ~= _ARG_0_ then
      end
    else
      if _ARG_1_.source.delegate and _ARG_1_.source ~= _ARG_0_ then
      end
      if _ARG_0_.delegate and _ARG_1_.source ~= _ARG_0_ then
      end
    end
    return _ARG_0_.sp, false
  end
end
require("utils.common").class((require("model.isometric_battle.unit"))).can_hit_sp = function(_ARG_0_, _ARG_1_)
  do
    return false
  end
end
return (require("utils.common").class((require("model.isometric_battle.unit"))))

require("utils.common").class().get_hp_percent = function(_ARG_0_)
  do
    if _ARG_0_.is_dead == 0 then
      if _ARG_0_.hp_percent ~= 0 then
        return _ARG_0_.hp_percent
      else
        return 100
      end
    else
      return 0
    end
  end
end
require("utils.common").class().dump = function(_ARG_0_, _ARG_1_)
  do
    return {
      hp_percent = _ARG_0_:get_hp_percent(),
      mp_percent = _ARG_0_.mp_percent,
      is_dead = _ARG_0_.is_dead == 1
    }
  end
end
require("utils.common").class().save_state = function(_ARG_0_, _ARG_1_)
  do
    if _ARG_1_.is_dead then
      _ARG_0_.hp_percent = 0
      _ARG_0_.mp_percent = 0
      _ARG_0_.is_dead = 1
    else
      _ARG_0_.hp_percent = _ARG_1_.hp_percent or 0
      _ARG_0_.mp_percent = _ARG_1_.mp_percent or 0
      _ARG_0_.is_dead = 0
    end
  end
end
return (require("utils.common").class())

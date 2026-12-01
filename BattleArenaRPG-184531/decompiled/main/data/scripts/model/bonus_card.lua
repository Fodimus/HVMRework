return {
  ["add"] = function(_ARG_0_, _ARG_1_)
    do
      _ARG_0_.expire_at = _ARG_1_
    end
  end,
  ["apply"] = function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if not _ARG_0_:is_active(_ARG_2_) then
        return _ARG_1_
      end
      if _ARG_0_.def.action == "add" then
        return _ARG_1_ + _ARG_0_.def.modifier
      elseif _ARG_0_.def.action == "multiply" then
        return _ARG_1_ * _ARG_0_.def.modifier / 100
      end
      return _ARG_1_
    end
  end,
  ["is_active"] = function(_ARG_0_, _ARG_1_)
    do
      return (_ARG_1_ or _ARG_0_.root:get_command_exec_time()) < _ARG_0_.expire_at
    end
  end
}

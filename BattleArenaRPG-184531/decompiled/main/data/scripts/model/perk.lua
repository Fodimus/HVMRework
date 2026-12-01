return {
  ["reset"] = function(_ARG_0_)
    do
      _ARG_0_.level = 0
    end
  end,
  ["add"] = function(_ARG_0_)
    do
      if _ARG_0_.level == #_ARG_0_.def.levels then
        return
      end
      _ARG_0_.level = _ARG_0_.level + 1
    end
  end,
  ["apply"] = function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
    do
      if not _ARG_0_:is_active(_ARG_3_) or not _ARG_0_.def.levels[_ARG_2_ or _ARG_0_.level] then
        return _ARG_1_
      end
      if _ARG_0_.def.action == "add" then
        return _ARG_1_ + _ARG_0_.def.levels[_ARG_2_ or _ARG_0_.level].modifier
      elseif _ARG_0_.def.action == "multiply" then
        return _ARG_1_ * _ARG_0_.def.levels[_ARG_2_ or _ARG_0_.level].modifier / 100
      end
      return _ARG_1_
    end
  end,
  ["is_active"] = function(_ARG_0_, _ARG_1_)
    do
      return _ARG_0_.root.season_battle:is_active(_ARG_1_ or _ARG_0_.root:get_command_exec_time()) and _ARG_0_.level ~= 0
    end
  end
}

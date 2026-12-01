return {
  ["get_reset_time"] = function(_ARG_0_)
    do
      return _ARG_0_.reset_at
    end
  end,
  ["get_used_count"] = function(_ARG_0_, _ARG_1_)
    do
      if _ARG_0_:need_reset(_ARG_1_) then
        return 0
      else
        return _ARG_0_.used
      end
    end
  end,
  ["need_reset"] = function(_ARG_0_, _ARG_1_)
    do
      return _ARG_1_ >= _ARG_0_.reset_at
    end
  end,
  ["apply"] = function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if _ARG_2_ <= _ARG_0_:get_used_count(_ARG_1_.exec_time or _ARG_1_:server_time()) then
        return false
      end
      _ARG_0_.used = _ARG_0_:get_used_count(_ARG_1_.exec_time or _ARG_1_:server_time()) + 1
      if _ARG_0_:need_reset(_ARG_1_.exec_time or _ARG_1_:server_time()) and _ARG_1_:get_begin_of_local_day(0, _ARG_1_.exec_time or _ARG_1_:server_time()) + 86400 > _ARG_0_.reset_at then
        _ARG_0_.reset_at = _ARG_1_:get_begin_of_local_day(0, _ARG_1_.exec_time or _ARG_1_:server_time()) + 86400
      end
      return true
    end
  end,
  ["get_reset_timer"] = function(_ARG_0_, _ARG_1_)
    do
      if _ARG_0_.reset_at - _ARG_1_ < 0 then
      end
      return 0
    end
  end
}

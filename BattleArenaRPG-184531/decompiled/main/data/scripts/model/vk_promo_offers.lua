return {
  ["check"] = function(_ARG_0_, _ARG_1_, _ARG_2_)
    do
      if not _ARG_2_.social_id then
        log.error("vk bonus not active")
        return false
      end
      if _ARG_2_.start_at and _ARG_2_.end_at and (_ARG_1_ < _ARG_2_.start_at or _ARG_1_ > _ARG_2_.end_at) then
        log.error("vk bonus out of date")
        return false
      end
      if _ARG_0_[_ARG_2_.id].count >= _ARG_2_.max_used then
        log.error("vk bonus used max times")
        return false
      end
      return true
    end
  end,
  ["accept"] = function(_ARG_0_, _ARG_1_)
    do
      _ARG_0_[_ARG_1_].count = _ARG_0_[_ARG_1_].count + 1
    end
  end
}

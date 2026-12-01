return {
  ["get_reward_def"] = function(_ARG_0_)
    do
      if not _ARG_0_.def.reward_amount then
        return
      end
      return {
        id = _ARG_0_.def.reward_id,
        type = _ARG_0_.def.reward_type,
        tag = _ARG_0_.def.reward_tag or "",
        amount = _ARG_0_.def.reward_amount,
        variants = _ARG_0_.def.reward_variants
      }
    end
  end,
  ["has_reward"] = function(_ARG_0_)
    do
      return not not _ARG_0_:get_reward_def()
    end
  end,
  ["is_available"] = function(_ARG_0_)
    do
      return _ARG_0_.root.equality_arena.state.step >= _ARG_0_.def.id
    end
  end,
  ["collect"] = function(_ARG_0_, _ARG_1_)
    do
      _ARG_0_.taken_at = _ARG_1_
    end
  end,
  ["is_taken"] = function(_ARG_0_)
    do
      return _ARG_0_.taken_at > 0
    end
  end,
  ["get_reward"] = function(_ARG_0_)
    do
      if not _ARG_0_:is_available() then
        return nil
      end
      if _ARG_0_:is_taken() then
        return nil
      end
      return _ARG_0_:get_reward_def()
    end
  end
}

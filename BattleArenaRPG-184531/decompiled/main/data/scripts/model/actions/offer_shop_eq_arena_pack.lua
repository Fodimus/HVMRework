require("utils.common").class((require("model.actions.base"))).name = "offer_shop_eq_arena_pack"
require("utils.common").class((require("model.actions.base"))).get_info = function(_ARG_0_, _ARG_1_)
  do
    if _ARG_0_:get_def().level and _ARG_0_:get_def().level ~= 0 and _ARG_0_.root.user.team.level < _ARG_0_:get_def().level then
      return {
        name = _ARG_0_.name,
        def = _ARG_0_:get_def(),
        active = false
      }
    end
    return {
      name = _ARG_0_.name,
      def = _ARG_0_:get_def(),
      active = _ARG_0_.parent.equality_arena:get_info(_ARG_1_).active,
      start_at = _ARG_0_.parent.equality_arena:get_info(_ARG_1_).start_at,
      end_at = _ARG_0_.parent.equality_arena:get_info(_ARG_1_).end_at
    }
  end
end
return (require("utils.common").class((require("model.actions.base"))))

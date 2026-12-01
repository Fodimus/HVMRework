require("utils.common").class((require("model.actions.base"))).name = "offer_shop_he_pack"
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
      active = _ARG_0_.parent.hero_event:get_info(_ARG_1_).active,
      start_at = _ARG_0_.parent.hero_event:get_info(_ARG_1_).start_at,
      end_at = _ARG_0_.parent.hero_event:get_info(_ARG_1_).end_at,
      reskin = _ARG_0_.parent.hero_event:get_info(_ARG_1_).current_season and _ARG_0_.parent.hero_event:get_info(_ARG_1_).current_season.reskin or nil,
      presale_reskin = _ARG_0_.parent.hero_event:get_info(_ARG_1_).current_season and _ARG_0_.parent.hero_event:get_info(_ARG_1_).current_season.presale_reskin or nil
    }
  end
end
return (require("utils.common").class((require("model.actions.base"))))

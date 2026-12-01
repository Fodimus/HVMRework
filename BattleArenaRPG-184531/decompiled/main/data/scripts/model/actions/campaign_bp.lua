require("utils.common").class(require("model.actions.base")).name = "campaign_bp"
require("utils.common").class(require("model.actions.base")).get_info = function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    if not _ARG_0_.root.campaign_battle_pass:is_active(_ARG_1_) then
      return {
        name = _ARG_0_.name,
        def = _ARG_0_:get_def(),
        mul = 1,
        active = false,
        start_at = nil,
        end_at = nil
      }
    end
    return {
      name = _ARG_0_.name,
      def = _ARG_0_:get_def(),
      mul = 1,
      active = true,
      start_at = _ARG_0_.root.campaign_battle_pass:get_start_time(),
      end_at = _ARG_0_.root.campaign_battle_pass:get_end_time()
    }
  end
end
require("utils.common").class(require("model.actions.base")).is_active = function(_ARG_0_, _ARG_1_)
  do
    return _ARG_0_:get_info(_ARG_1_).active
  end
end
require("utils.common").class(require("model.actions.base")).process_login = function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_.root.campaign_battle_pass:process_login(_ARG_1_)
  end
end
return (require("utils.common").class(require("model.actions.base")))

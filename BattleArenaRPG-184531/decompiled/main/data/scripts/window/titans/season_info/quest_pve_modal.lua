require("utils.common").class((require("window.titans.season_info.quest_modal"))).name = "titans_quest_pve_modal"
require("utils.common").class((require("window.titans.season_info.quest_modal"))).drop_progress = function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_, _ARG_4_)
  do
    if not (_ARG_1_ and _ARG_1_:findWidget(_ARG_3_)) then
      return
    end
  end
end
return (require("utils.common").class((require("window.titans.season_info.quest_modal"))))

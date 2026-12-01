require("utils.common").class((require("window.rune.level_delegate"))).updateWidget = function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    if not _ARG_3_.update then
      return
    end
    _ARG_1_:findWidget("cell").visible = true
    _ARG_1_:findWidget("item_container").active = not not _ARG_2_.is_chosen
  end
end
return (require("utils.common").class((require("window.rune.level_delegate"))))

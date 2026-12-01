require("utils.common").class((require("window.rune.rank_delegate"))).updateWidget = function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    if not _ARG_3_.update then
      return
    end
    if _ARG_0_.add_runes[1] then
    end
    _ARG_1_:findWidget("cell").visible = true
    _ARG_1_:findWidget("item_container").active = _ARG_2_.chosen and _ARG_2_.chosen > 0
  end
end
return (require("utils.common").class((require("window.rune.rank_delegate"))))

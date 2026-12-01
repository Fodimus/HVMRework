require("utils.common").class((require("model.isometric_battle.chest"))).interact = function(_ARG_0_)
  do
    _ARG_0_._battle:on_collect_item(_ARG_0_, 1, 0)
    if _ARG_0_.delegate then
      _ARG_0_.delegate:interact()
    end
    _ARG_0_.interacted = true
  end
end
return (require("utils.common").class((require("model.isometric_battle.chest"))))

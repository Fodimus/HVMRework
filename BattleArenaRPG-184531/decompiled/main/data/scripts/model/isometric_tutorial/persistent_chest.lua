require("utils.common").class((require("model.isometric_tutorial.chest"))).interact = function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_._battle:on_collect_item(_ARG_0_, 1, _ARG_1_)
    if _ARG_0_.delegate then
      _ARG_0_.delegate:interact(_ARG_1_)
    end
    _ARG_0_.interacted = true
  end
end
return (require("utils.common").class((require("model.isometric_tutorial.chest"))))

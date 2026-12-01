require("utils.common").class((require("model.shop"))).category = "assignments"
require("utils.common").class((require("model.shop"))).is_summoned = function(_ARG_0_, _ARG_1_)
  do
    return _ARG_0_.root.assignments:is_unlocked()
  end
end
return (require("utils.common").class((require("model.shop"))))

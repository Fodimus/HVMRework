require("utils.common").class((require("model.shop"))).category = "market"
require("utils.common").class((require("model.shop"))).generate_items_param = function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    return _ARG_0_:_generate_items(_ARG_1_, true, _ARG_2_)
  end
end
return (require("utils.common").class((require("model.shop"))))

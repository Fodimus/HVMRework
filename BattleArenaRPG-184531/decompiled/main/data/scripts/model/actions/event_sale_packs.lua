require("utils.common").class().need_generate = function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    return _ARG_0_[_ARG_1_]:need_generate(_ARG_2_)
  end
end
require("utils.common").class().generate = function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    _ARG_0_[_ARG_1_]:generate(_ARG_2_, _ARG_2_.exec_time, _ARG_3_)
  end
end
require("utils.common").class().dump = function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    return _ARG_0_[_ARG_1_]:dump(_ARG_2_)
  end
end
require("utils.common").class().get_free_price = function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    return _ARG_0_[_ARG_1_]:get_free_price(_ARG_2_)
  end
end
return (require("utils.common").class())

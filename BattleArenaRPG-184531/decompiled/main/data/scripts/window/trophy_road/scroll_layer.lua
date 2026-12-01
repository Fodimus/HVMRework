require("utils.common").class()._init = function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_._container = Sandbox.Container()
    _ARG_0_._canvas_width = _ARG_0_:init_size(_ARG_1_)
    _ARG_0_._scroll_scale = _ARG_0_._canvas_width - _ARG_1_.view_width
  end
end
require("utils.common").class().init_size = function(_ARG_0_, _ARG_1_)
  do
    error("need implement")
  end
end
require("utils.common").class().update = function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_._container.Translate = {
      -_ARG_1_ * _ARG_0_._scroll_scale,
      0
    }
  end
end
require("utils.common").class().present = function(_ARG_0_, _ARG_1_)
  do
    _ARG_1_:AddObject(_ARG_0_._container)
  end
end
return (require("utils.common").class())

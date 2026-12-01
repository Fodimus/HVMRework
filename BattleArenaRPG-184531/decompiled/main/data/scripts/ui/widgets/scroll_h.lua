require("utils.common").class()._init = function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_._scroll_w = _ARG_1_.scroll
    _ARG_0_._left_w = _ARG_1_.left
    _ARG_0_._left_w.visible = false
    _ARG_0_._right_w = _ARG_1_.right
    _ARG_0_._right_w.visible = false
    _ARG_0_._widht = _ARG_0_._scroll_w.width
    _ARG_0_._step = _ARG_1_.step or 0
    _ARG_0_:update_data()
  end
end
require("utils.common").class().update_data = function(_ARG_0_)
  do
    _ARG_0_.canvas_width = _ARG_0_._scroll_w.canvasSize.width
    _ARG_0_.scroll = _ARG_0_._scroll_w.scroll
  end
end
require("utils.common").class().update = function(_ARG_0_)
  do
    if _ARG_0_.canvas_width ~= _ARG_0_._scroll_w.canvasSize.width or _ARG_0_.scroll ~= _ARG_0_._scroll_w.scroll then
      _ARG_0_:check()
    end
  end
end
require("utils.common").class().check = function(_ARG_0_)
  do
    _ARG_0_:update_data()
    if _ARG_0_.canvas_width < _ARG_0_._widht then
      _ARG_0_._left_w.visible = false
      _ARG_0_._right_w.visible = false
      return
    end
    _ARG_0_._left_w.visible = _ARG_0_.scroll > _ARG_0_._step
    _ARG_0_._right_w.visible = _ARG_0_.canvas_width - _ARG_0_._widht - _ARG_0_.scroll > _ARG_0_._step
  end
end
return (require("utils.common").class())

require("utils.common").class()._init = function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_._function = _ARG_1_
    _ARG_0_._points = {}
  end
end
require("utils.common").class().play = function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_._th = Sandbox.LuaThread(function()
      _ARG_0_._function(_ARG_0_)
      _ARG_0_:on_end()
    end)
    _ARG_1_:AddThread(_ARG_0_._th)
  end
end
require("utils.common").class().checkpoint = function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_._points[_ARG_1_] = true
  end
end
require("utils.common").class().on_end = function(_ARG_0_)
  do
    _ARG_0_._th = nil
    _ARG_0_._completed = true
  end
end
require("utils.common").class().wait_end = function(_ARG_0_)
  do
    while not _ARG_0_._completed do
      coroutine.yield()
    end
  end
end
require("utils.common").class().wait = function(_ARG_0_, _ARG_1_)
  do
    while not _ARG_0_._points[_ARG_1_] do
      coroutine.yield()
    end
  end
end
return (require("utils.common").class())

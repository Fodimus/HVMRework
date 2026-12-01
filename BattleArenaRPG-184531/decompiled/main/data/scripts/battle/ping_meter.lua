require("utils.common").class()._init = function(_ARG_0_)
  do
    _ARG_0_._ping = {}
    _ARG_0_._ping_active = 0
    _ARG_0_._ping_result = 0
    _ARG_0_._ping_results = 0
  end
end
require("utils.common").class().on_request = function(_ARG_0_, _ARG_1_)
  do
    if _ARG_0_._ping_active < 10 then
      _ARG_0_._ping[_ARG_1_] = os.timems()
      _ARG_0_._ping_active = _ARG_0_._ping_active + 1
    else
      _ARG_0_._ping = {}
      _ARG_0_._ping_active = 0
    end
  end
end
require("utils.common").class().on_response = function(_ARG_0_, _ARG_1_)
  do
    if _ARG_1_ and _ARG_0_._ping[_ARG_1_] then
      _ARG_0_._ping_result = _ARG_0_._ping_result + (os.timems() - _ARG_0_._ping[_ARG_1_])
      _ARG_0_._ping_results = _ARG_0_._ping_results + 1
      _ARG_0_._ping[_ARG_1_] = nil
      _ARG_0_._ping_active = _ARG_0_._ping_active - 1
    end
  end
end
require("utils.common").class().get_ping = function(_ARG_0_)
  do
    if _ARG_0_._ping_results < 5 then
      log.error("not enough pings")
      return nil
    end
    return _ARG_0_._ping_result / _ARG_0_._ping_results / 1000
  end
end
return (require("utils.common").class())

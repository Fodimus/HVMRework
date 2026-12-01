require("utils.common").class()._init = function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_._social = _ARG_1_
    if _ARG_1_ and _ARG_0_:is_valid() then
      _ARG_0_._friends = _ARG_1_.is_connected() and _ARG_1_.get_friends()
    else
      _ARG_0_._friends = "failed"
    end
  end
end
require("utils.common").class().is_complete = function(_ARG_0_)
  do
    if type(_ARG_0_._friends) == "string" then
      return _ARG_0_._friends ~= "pending"
    end
    return type(_ARG_0_._friends) == "table"
  end
end
require("utils.common").class().update = function(_ARG_0_)
  do
    if not _ARG_0_:is_complete() then
      _ARG_0_._friends = _ARG_0_._social and _ARG_0_._social.get_friends()
    end
  end
end
require("utils.common").class().result = function(_ARG_0_)
  do
    if type(_ARG_0_._friends) == "table" then
      return _ARG_0_._friends
    end
    return nil
  end
end
require("utils.common").class().is_valid = function(_ARG_0_)
  do
    if _ARG_0_._social and _ARG_0_._social.platform == "fb" then
      return false
    end
    return true
  end
end
return (require("utils.common").class())

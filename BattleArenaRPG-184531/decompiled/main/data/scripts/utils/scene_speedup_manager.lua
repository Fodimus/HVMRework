require("utils.common").class()._init = function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_.scene = _ARG_1_
    _ARG_0_.default_speed = 1
    _ARG_0_.increased_speed = 2
    _ARG_0_.slowed_speed = 0.5
    _ARG_0_._speedup_profile = _ARG_1_:get_profile_field() and _ARG_1_:get_profile_field().speedup or nil
  end
end
require("utils.common").class().get_speedup = function(_ARG_0_)
  do
    return _ARG_0_.scene.battle and _ARG_0_.scene.battle:get_speedup() or _ARG_0_.default_speed
  end
end
require("utils.common").class().set_scene_speed = function(_ARG_0_, _ARG_1_)
  do
    if _ARG_0_.scene.battle then
      _ARG_0_.scene.battle:set_speedup(_ARG_1_)
    end
  end
end
require("utils.common").class().update_button_state = function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    if _ARG_1_ then
      _ARG_1_.stateSelected = _ARG_2_
      _ARG_1_.caption = "x" .. (_ARG_2_ and 2 or 1)
    end
  end
end
require("utils.common").class().increase_speed = function(_ARG_0_)
  do
    _ARG_0_:set_scene_speed(_ARG_0_.increased_speed)
  end
end
require("utils.common").class().set_default_speed = function(_ARG_0_)
  do
    _ARG_0_:set_scene_speed(_ARG_0_.default_speed)
  end
end
require("utils.common").class().slow_down_speed = function(_ARG_0_, _ARG_1_)
  do
  end
end
require("utils.common").class().save_profile_speedup = function(_ARG_0_)
  do
    if not _ARG_0_._speedup_profile then
      return
    end
    if _ARG_0_.scene.gui:findWidget("speedup") then
    end
  end
end
require("utils.common").class().use_default_speed = function(_ARG_0_)
  do
    _ARG_0_:set_scene_speed(_ARG_0_.default_speed)
    _ARG_0_:update_button_state(_ARG_0_.scene.gui:findWidget("speedup"), false)
  end
end
return (require("utils.common").class())

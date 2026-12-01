require("utils.common").class()._init = function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_.modal = _ARG_1_
    _ARG_0_.index = _ARG_2_
  end
end
require("utils.common").class().createWidget = function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_.widget = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/actions/bingo_titans/bingo_line_box.layout", "", _ARG_1_)[1]
    _ARG_0_.widget:findWidget("bg").image = application.resources:GetDelayedImage("gamedata/art/bingo_titans/bingo_box_bg.nxi")
    return _ARG_0_.widget
  end
end
require("utils.common").class().update_visuals = function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    if _ARG_2_ then
      _ARG_0_.widget:findWidget("arrow_bottom").image = application.resources:GetDelayedImage("gamedata/art/bingo_titans/bingo_arrow_vertical_green.nxi")
      _ARG_0_.widget:findWidget("arrow_left").image = application.resources:GetDelayedImage("gamedata/art/bingo_titans/bingo_arrow_horizontal_green.nxi")
      if not _ARG_1_ then
        _ARG_0_.widget:findWidget("item_animation").visible = true
      else
        _ARG_0_.widget:findWidget("item_animation").visible = false
      end
    else
      _ARG_0_.widget:findWidget("arrow_bottom").image = application.resources:GetDelayedImage("gamedata/art/bingo_titans/bingo_arrow_vertical.nxi")
      _ARG_0_.widget:findWidget("arrow_left").image = application.resources:GetDelayedImage("gamedata/art/bingo_titans/bingo_arrow_horizontal.nxi")
    end
    if _ARG_1_ then
      _ARG_0_.widget:findWidget("bg").alpha = 0.6
      _ARG_0_.widget:findWidget("icon").alpha = 0.6
      _ARG_0_.widget:findWidget("tick").visible = true
    else
      _ARG_0_.widget:findWidget("bg").alpha = 1
      _ARG_0_.widget:findWidget("icon").alpha = 1
      _ARG_0_.widget:findWidget("tick").visible = false
    end
  end
end
require("utils.common").class().setup_visuals = function(_ARG_0_)
  do
    if not _ARG_0_.widget then
      return
    end
    if _ARG_0_.type == "vertical" then
      _ARG_0_.widget:findWidget("main_button").position = MyGUI.IntPoint(_ARG_0_.widget.position.left + 4, _ARG_0_.widget.position.top + 1)
      _ARG_0_.widget:findWidget("tick").position = MyGUI.IntPoint(_ARG_0_.widget.position.left + 24, _ARG_0_.widget.position.top + 1)
      _ARG_0_.widget:findWidget("arrow_bottom").visible = true
      _ARG_0_.widget:findWidget("arrow_bottom").image = application.resources:GetDelayedImage("gamedata/art/bingo_titans/bingo_arrow_vertical.nxi")
    else
      _ARG_0_.widget:findWidget("main_button").position = MyGUI.IntPoint(_ARG_0_.widget.position.left + 13, _ARG_0_.widget.position.top + 5)
      _ARG_0_.widget:findWidget("tick").position = MyGUI.IntPoint(_ARG_0_.widget.position.left + 33, _ARG_0_.widget.position.top + 5)
      _ARG_0_.widget:findWidget("arrow_left").visible = true
      _ARG_0_.widget:findWidget("arrow_left").image = application.resources:GetDelayedImage("gamedata/art/bingo_titans/bingo_arrow_horizontal.nxi")
    end
    _ARG_0_.widget:findWidget("icon").image = application.resources:GetDelayedImage("gamedata/art/bingo_titans/" .. _ARG_0_._reskin .. "/bingo_line_reward.nxi")
  end
end
return (require("utils.common").class())

require("utils.common").class()._init = function(_ARG_0_, _ARG_1_)
  do
    _ARG_0_.ui = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/tutorial/sound_button.layout", "", nil)[1]
    if _ARG_1_ and _ARG_0_.ui:findWidget("btn_settings_sound") then
      _ARG_0_.ui:findWidget("btn_settings_sound").position = {
        _ARG_1_.left or 420,
        _ARG_1_.top or 5
      }
      _ARG_0_.ui:findWidget("btn_settings_sound").size = {
        _ARG_1_.width or 26,
        _ARG_1_.height or 26
      }
      _ARG_0_.ui:findWidget("btn_settings_sound").visible = _ARG_1_.visible or false
      _ARG_0_.ui:findWidget("btn_settings_sound").stateSelected = not application.app.SoundEnabled
    end
    _ARG_0_.ui.size = MyGUI.IntSize(application.size.width, application.size.height)
  end
end
require("utils.common").class().get_widget = function(_ARG_0_)
  do
    if _ARG_0_.ui then
      return _ARG_0_.ui:findWidget("btn_settings_sound")
    end
    return nil
  end
end
require("utils.common").class().close = function(_ARG_0_)
  do
    if _ARG_0_.ui then
      MyGUI.Gui.getInstancePtr():destroyWidget(_ARG_0_.ui)
      _ARG_0_.ui = nil
    end
  end
end
return (require("utils.common").class())

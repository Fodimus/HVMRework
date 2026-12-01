require("utils.common").class((require("ui.scene_notification_popup")))._init = function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    _ARG_0_.baseclass._init(_ARG_0_, MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/manual/manual_advices_popup.layout", "", _ARG_1_)[1], {
      skin_prefix = "ng_manual_popup"
    })
    _ARG_0_.widget:eventMouseButtonClick(function()
      _ARG_0_:on_click()
    end)
    _ARG_0_.type = _ARG_2_
  end
end
require("utils.common").class((require("ui.scene_notification_popup"))).on_click = function(_ARG_0_)
  do
    require("window.manual.manual_modal")():show()
    if _ARG_0_.type ~= "server_update" then
      _ARG_0_:hide()
    end
  end
end
require("utils.common").class((require("ui.scene_notification_popup"))).show = function(_ARG_0_, _ARG_1_, _ARG_2_)
  do
    if _ARG_0_.is_showed then
      return
    end
    return true
  end
end
return (require("utils.common").class((require("ui.scene_notification_popup"))))

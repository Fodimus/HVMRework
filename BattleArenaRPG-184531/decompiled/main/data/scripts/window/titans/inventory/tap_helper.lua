require("utils.common").class((require("window.inventory.units_tap_helper"))).create_list_widget = function(_ARG_0_, _ARG_1_)
  do
    if not MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/inventory/titan_cell.layout", "", _ARG_1_) then
      return nil
    end
    MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/inventory/titan_cell.layout", "", _ARG_1_)[1].inheritsPick = true
    return MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/inventory/titan_cell.layout", "", _ARG_1_)[1]
  end
end
require("utils.common").class((require("window.inventory.units_tap_helper"))).updateWidget = function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    if not _ARG_3_.update then
      return
    end
    _ARG_1_:findWidget("hero_root").visible = true
    _ARG_1_:findWidget("hero_root"):findSkinWidget("hero_bg").selected = _ARG_2_.id == _ARG_0_.window.selected_hero_id
    if (_ARG_2_.target_level or _ARG_2_.level) >= _ARG_2_.max_level then
      _ARG_1_:findWidget("hero_root"):findWidget("add_level").enabled = false
    else
      _ARG_1_:findWidget("hero_root"):findWidget("add_level").enabled = true
    end
  end
end
return (require("utils.common").class((require("window.inventory.units_tap_helper"))))

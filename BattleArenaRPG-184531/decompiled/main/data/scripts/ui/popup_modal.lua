require("utils.common").class((require("ui.modal_base"))).parent_visible = true
require("utils.common").class((require("ui.modal_base"))).on_back_pressed = function(_ARG_0_)
  do
    if not _ARG_0_.root then
      return false
    end
    _ARG_0_:close()
    return true
  end
end
return (require("utils.common").class((require("ui.modal_base"))))

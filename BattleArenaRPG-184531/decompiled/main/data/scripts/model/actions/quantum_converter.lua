require("utils.common").class(require("model.actions.timetable_base")).name = "quantum_converter"
require("utils.common").class(require("model.actions.timetable_base")).need_give_stone = function(_ARG_0_, _ARG_1_)
  do
    if not _ARG_0_:get_info(_ARG_1_).active then
      return
    end
    return _ARG_0_.get_stone_at < _ARG_0_:get_info(_ARG_1_).start_at
  end
end
return (require("utils.common").class(require("model.actions.timetable_base")))

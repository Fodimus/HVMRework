require("utils.common").class((require("window.chest.chest_opening_base_modal"))).name = "promo_chest_opening_modal"
require("utils.common").class((require("window.chest.chest_opening_base_modal")))._init = function(_ARG_0_, _ARG_1_, _ARG_2_, _ARG_3_)
  do
    _ARG_0_.full_drop = _ARG_3_
    _ARG_0_.layout = "ui/settings/promo_chest_opening_window.layout"
    _ARG_0_.chests = _ARG_2_
    _ARG_0_.visual_data = _ARG_1_
    _ARG_0_.current_chest = 1
  end
end
require("utils.common").class((require("window.chest.chest_opening_base_modal"))).prepare_gui = function(_ARG_0_, ...)
  do
    _ARG_0_.chest_pos = {
      _ARG_0_.root:findWidget("header").absolutePosition.left + 282,
      _ARG_0_.root:findWidget("header").absolutePosition.top + 90
    }
  end
end
require("utils.common").class((require("window.chest.chest_opening_base_modal"))).get_chest_anim_data = function(_ARG_0_)
  do
    return {
      type = _ARG_0_.data.type,
      container = _ARG_0_.chest_scene,
      thread = _ARG_0_.thread,
      scale = _ARG_0_.data.scale,
      pos = _ARG_0_.data.chest_pos,
      animation_name = "/images/chests.nxa#" .. _ARG_0_.data.type
    }
  end
end
require("utils.common").class((require("window.chest.chest_opening_base_modal"))).format_chest_league = function(_ARG_0_)
  do
    return ""
  end
end
require("utils.common").class((require("window.chest.chest_opening_base_modal"))).format_chest_name = function(_ARG_0_)
  do
    return TRSTR["promocode.activated"]
  end
end
require("utils.common").class((require("window.chest.chest_opening_base_modal"))).has_next = function(_ARG_0_)
  do
    return _ARG_0_.current_chest + 1 <= #_ARG_0_.chests
  end
end
require("utils.common").class((require("window.chest.chest_opening_base_modal"))).on_next_MouseButtonClick = function(_ARG_0_, ...)
  do
    if _ARG_0_.state == "finished" then
      _ARG_0_:on_window_close_pressed()
    else
      _ARG_0_:skip_animation()
    end
  end
end
require("utils.common").class((require("window.chest.chest_opening_base_modal"))).on_close_MouseButtonClick = function(_ARG_0_, ...)
  do
    _ARG_0_:on_window_close_pressed()
  end
end
require("utils.common").class((require("window.chest.chest_opening_base_modal"))).on_window_close_pressed = function(_ARG_0_)
  do
    if _ARG_0_:has_next() then
    else
    end
  end
end
require("utils.common").class((require("window.chest.chest_opening_base_modal"))).update_header = function(_ARG_0_)
  do
    _ARG_0_.root:findWidget("chest_label").caption = _ARG_0_:format_chest_name()
    _ARG_0_.root:findWidget("league_label").caption = _ARG_0_:format_chest_league()
  end
end
require("utils.common").class((require("window.chest.chest_opening_base_modal"))).open_more_chest = function(_ARG_0_)
  do
    _ARG_0_.current_chest = _ARG_0_.current_chest + 1
    _ARG_0_.rewards = {
      _ARG_0_.chests[_ARG_0_.current_chest]
    }
    _ARG_0_.data = _ARG_0_.visual_data[_ARG_0_.current_chest]
    _ARG_0_:prepare_data()
    _ARG_0_:update_header()
    if _ARG_0_.state == "prepare" then
      return
    else
      if _ARG_0_.fill_items_thread then
        _ARG_0_.thread:RemoveThread(_ARG_0_.fill_items_thread)
        _ARG_0_.fill_items_thread = nil
      end
      _ARG_0_.state = "prepare"
      _ARG_0_.fill_items_thread = Sandbox.LuaThread(function()
        _ARG_0_:drop_out_items()
        _ARG_0_.drop = _ARG_0_.full_drop:extract(_ARG_0_.chests[_ARG_0_.current_chest])
        _ARG_0_.chest:load(_ARG_0_:get_chest_anim_data())
        _ARG_0_.chest._skeleton.data:SetMix("chest_opening", "chest_opened_2", 0)
        _ARG_0_.skeleton = _ARG_0_.chest._skeleton
        _ARG_0_:draw_chest_gui()
      end)
      _ARG_0_.thread:AddThread(_ARG_0_.fill_items_thread)
    end
  end
end
return (require("utils.common").class((require("window.chest.chest_opening_base_modal"))))

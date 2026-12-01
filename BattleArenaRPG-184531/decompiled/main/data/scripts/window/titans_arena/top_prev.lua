local L0_298748 = require, "utils.common"
local L0_298748, L1_298749 = L0_298748("utils.common"), "utils.common"
L1_298749 = require
local L1_298749, L2_298750 = L1_298749("model.defs"), "model.defs"
L2_298750 = require
local L2_298750, L3_298751 = L2_298750("window.titans_arena.top_modal"), "window.titans_arena.top_modal"
L3_298751 = require
L3_298751 = L3_298751("ui.string")
local L4_298752 = L0_298748.class, L2_298750
local L4_298752, L5_298753 = L4_298752(L2_298750), L2_298750
L4_298752.name = "ta_prev_top_wnd"

function L5_298753(A0_298754, A1_298755)
  local L3_298756 = L4_298752.baseclass._init, A0_298754, A1_298755
  L3_298756(A0_298754, A1_298755)
  local L4_298757 = A0_298754
end

L4_298752._init = L5_298753

function L5_298753(A0_298758)
  L4_298752.baseclass.on_show(A0_298758)
  A0_298758:resize_wnd()
  A0_298758.league = nil
  A0_298758:setup_header()
  local L2_298759 = A0_298758.setup_header
end

L4_298752.on_show = L5_298753

function L5_298753(A0_298760)
  A0_298760.root:findWidget("prev_season").visible = false
  A0_298760.root:findWidget("timer_panel").visible = false
  local L1_298761 = A0_298760.root.findWidget, A0_298760.root, "user_place"
  L1_298761 = L1_298761(A0_298760.root, "user_place")
  local L2_298762 = A0_298760.root.findWidget, A0_298760.root, "user_rating"
  L2_298762 = L2_298762(A0_298760.root, "user_rating")
  local L3_298763 = A0_298760.root.findWidget, A0_298760.root, "user_name"
  L3_298763 = L3_298763(A0_298760.root, "user_name")
  local L4_298764 = A0_298760.root.findWidget, A0_298760.root, "user_guild_name"
  L4_298764 = L4_298764(A0_298760.root, "user_guild_name")
  L1_298761.position = MyGUI.IntPoint(234, 8)
  L2_298762.position = MyGUI.IntPoint(234, 22)
  L3_298763.size = MyGUI.IntSize(132, L3_298763.height)
  local L5_298765 = MyGUI.IntSize, 132
  local L6_298766 = 132, L4_298764.height
  local L5_298765, L7_298767 = L5_298765(L6_298766, L4_298764.height), L4_298764.height
  L4_298764.size = L5_298765
end

L4_298752.resize_wnd = L5_298753

function L5_298753(A0_298768)
  local L1_298769
  L1_298769 = "-"
  if A0_298768.self_index ~= -1 then
    local L6_298774 = A0_298768.elements[A0_298768.self_index] or assert(A0_298768._bottom_players.elements)[A0_298768.self_index - #A0_298768.elements], A0_298768.root:findWidget("user_place"), TRSTR["tournament.user_place_lable"] .. " " .. (A0_298768.elements[A0_298768.self_index] or assert(A0_298768._bottom_players.elements)[A0_298768.self_index - #A0_298768.elements]).p
    repeat
      A0_298768.root:findWidget("user_place").caption = TRSTR["tournament.user_place_lable"] .. " " .. (A0_298768.elements[A0_298768.self_index] or assert(A0_298768._bottom_players.elements)[A0_298768.self_index - #A0_298768.elements]).p
      L1_298769 = L3_298751.int_to_string(L6_298774.s or 0)
      do break end -- pseudo-goto
      L6_298774 = A0_298768.root
      L6_298774 = L6_298774.findWidget
      L6_298774 = L6_298774(L6_298774, "user_place")
      L6_298774.caption = TRSTR["tournament.user_place_lable"] .. " -"
    until true
  end
  L6_298774 = A0_298768.root
  L6_298774 = L6_298774.findWidget
  L6_298774 = L6_298774(L6_298774, "user_rating")
  local L3_298771 = TRSTR["eq_arena.rating_title"], " "
  local L4_298772 = " ", L1_298769
  local L3_298771, L5_298773 = L3_298771 .. L4_298772 .. L1_298769, L1_298769
  L6_298774.caption = L3_298771
end

L4_298752.update_header = L5_298753

function L5_298753(A0_298775, A1_298776)
  local L3_298777 = L4_298752.baseclass.baseclass.update, A0_298775, A1_298776
  L3_298777(A0_298775, A1_298776)
  local L4_298778 = A0_298775
end

L4_298752.update = L5_298753
return L4_298752

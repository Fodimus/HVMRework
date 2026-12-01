local L0_265785 = require, "utils.common"
local L0_265785, L1_265786 = L0_265785("utils.common"), "utils.common"
L1_265786 = require
L1_265786 = L1_265786("window.chest.chest_opening_base_modal")
local L2_265787 = L0_265785.class, L1_265786
local L2_265787, L3_265788 = L2_265787(L1_265786), L1_265786
L2_265787.name = "revenge_chest_opening"

function L3_265788(A0_265789, A1_265790, A2_265791, A3_265792)
  local L4_265793 = A3_265792.extract, A3_265792, A2_265791[1]
  L4_265793 = L4_265793(A3_265792, A2_265791[1])
  local L5_265794 = L2_265787.baseclass._init, A0_265789
  local L6_265795 = A0_265789, A1_265790[1]
  local L7_265796 = A1_265790[1], {
    A2_265791[1]
  }
  local L8_265797 = {
    A2_265791[1]
  }, A2_265791[1]
  L5_265794(L6_265795, L7_265796, L8_265797, L4_265793)
  local L9_265798 = L4_265793
  A0_265789.full_drop = A3_265792
  A0_265789.layout = "ui/chests/currency_opening_window.layout"
  A0_265789.chests = A2_265791
  A0_265789.visual_data = A1_265790
  A0_265789.current_chest = 1
end

L2_265787._init = L3_265788

function L3_265788(A0_265799, ...)
  local L1_265800 = A0_265799.root.findWidget, A0_265799.root, "header"
  L1_265800 = L1_265800(A0_265799.root, "header")
  A0_265799.chest_pos = {
    L1_265800.absolutePosition.left + 282,
    L1_265800.absolutePosition.top + 90
  }
  local L2_265801 = A0_265799.root.findWidget, A0_265799.root, "panel"
  L2_265801 = L2_265801(A0_265799.root, "panel")
  local L3_265802 = MyGUI.IntPoint, L2_265801.left
  local L4_265803 = L2_265801.left, 280
  local L3_265802, L5_265804 = L3_265802(L4_265803, 280), 280
  L2_265801.position = L3_265802
  L3_265802 = L2_265787.baseclass
  L3_265802 = L3_265802.prepare_gui
  L4_265803 = A0_265799
  L5_265804 = ...
  L3_265802(L4_265803, L5_265804)
end

L2_265787.prepare_gui = L3_265788

function L3_265788(A0_265805)
  A0_265805.money_widgets = {
    gold = "add_gold_label_button",
    gems = "add_crystals_label_button"
  }
  local L1_265806, L2_265807 = A0_265805.root.findWidget, A0_265805.root, "currency_label_root"
  local L1_265806, L3_265808 = L1_265806(L2_265807, "currency_label_root"), "currency_label_root"
  L1_265806.visible = false
end

L2_265787.prepare_money_widgets = L3_265788

function L3_265788(A0_265809)
  local L1_265810, L2_265811
  L1_265810 = A0_265809.current_chest
  L1_265810 = L1_265810 + 1
  L2_265811 = A0_265809.chests
  L2_265811 = #L2_265811
  L1_265810 = L1_265810 <= L2_265811
  return L1_265810
end

L2_265787.has_next = L3_265788

function L3_265788(A0_265812, ...)
  if A0_265812.state == "finished" then
    A0_265812:on_window_close_pressed()
  else
    A0_265812:skip_animation()
    local L2_265813 = A0_265812.skip_animation
  end
end

L2_265787.on_next_MouseButtonClick = L3_265788

function L3_265788(A0_265814, ...)
  A0_265814:on_window_close_pressed()
end

L2_265787.on_close_MouseButtonClick = L3_265788

function L3_265788(A0_265815)
  local L1_265816 = A0_265815:has_next()
  if L1_265816 then
    A0_265815:open_more_chest()
  else
    local L2_265817 = L2_265787.baseclass.on_window_close_pressed, A0_265815
    L2_265817(A0_265815)
    local L3_265818 = A0_265815
  end
end

L2_265787.on_window_close_pressed = L3_265788

function L3_265788(A0_265819)
  A0_265819.root:findWidget("chest_label").caption = A0_265819:format_chest_name()
  local L1_265820 = A0_265819.root.findWidget, A0_265819.root, "league_label"
  L1_265820 = L1_265820(A0_265819.root, "league_label")
  local L2_265821, L3_265822 = A0_265819:format_chest_league(), A0_265819
  L1_265820.caption = L2_265821
end

L2_265787.update_header = L3_265788

function L3_265788(A0_265823)
  A0_265823.current_chest = A0_265823.current_chest + 1
  A0_265823.rewards = {
    A0_265823.chests[A0_265823.current_chest]
  }
  A0_265823.data = A0_265823.visual_data[A0_265823.current_chest]
  A0_265823:prepare_data()
  A0_265823:update_header()
  if A0_265823.state == "prepare" then
    return
  else
    if A0_265823.fill_items_thread then
      A0_265823.thread:RemoveThread(A0_265823.fill_items_thread)
      A0_265823.fill_items_thread = nil
    end
    A0_265823.state = "prepare"
    A0_265823.fill_items_thread = Sandbox.LuaThread(function()
      A0_265823:drop_out_items()
      A0_265823.drop = A0_265823.full_drop:extract(A0_265823.chests[A0_265823.current_chest])
      A0_265823.chest:load(A0_265823:get_chest_anim_data())
      local L2_265829 = A0_265823.chest._skeleton.data.SetMix, A0_265823.chest._skeleton.data, "chest_opening", "chest_opened_2"
      local L3_265830 = A0_265823.chest._skeleton.data, "chest_opening", "chest_opened_2", 0
      L2_265829(L3_265830, "chest_opening", "chest_opened_2", 0)
      local L4_265831 = "chest_opening"
      L2_265829 = A0_265823.chest
      L2_265829 = L2_265829._skeleton
      A0_265823.skeleton = L2_265829
      L2_265829 = A0_265823
      L3_265830 = L2_265829
      L2_265829 = L2_265829.draw_chest_gui
      L2_265829(L3_265830)
    end)
    local L1_265824, L2_265825 = A0_265823.thread.AddThread, A0_265823.thread, A0_265823.fill_items_thread
    L1_265824(L2_265825, A0_265823.fill_items_thread)
    local L3_265826 = A0_265823.fill_items_thread
  end
end

L2_265787.open_more_chest = L3_265788
return L2_265787

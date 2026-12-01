local L0_99774, L5_99779 = require, "utils.common"
L0_99774 = L0_99774(L5_99779)
L5_99779 = require
local L5_99779, L2_99776 = L5_99779("battle.pet_unit"), "battle.pet_unit"
L2_99776 = require
L2_99776 = L2_99776("battle.pet_bar")
local L3_99777 = L0_99774.class, L2_99776
local L3_99777, L4_99778 = L3_99777(L2_99776), L2_99776
L4_99778 = 8

function L3_99777.create_hp_info(A0_99782, A1_99783)
  local L2_99784 = L0_99774.new, {
    Sandbox.TextBox(),
    Font = fonts.ng_main_8_ol,
    Align = Sandbox.FontAlign.ALIGN_CENTER
  }
  L2_99784 = L2_99784({
    Sandbox.TextBox(),
    Font = fonts.ng_main_8_ol,
    Align = Sandbox.FontAlign.ALIGN_CENTER
  })
  local L3_99785 = Sandbox.TextDrawAttributes()
  L3_99785:SetPassColor("Outline", Sandbox.Color(0, 0, 0, 0.75))
  local L9_99791 = L3_99785.SetPassColor, L3_99785, "Shadow", Sandbox.Color, 0, 0, 0
  local L10_99792 = L3_99785, "Shadow", Sandbox.Color, 0, 0, 0, 0.75
  local L11_99793 = "Shadow"
  L9_99791(L10_99792, L11_99793, Sandbox.Color(0, 0, 0, 0.75))
  L2_99784.DrawAttributes = L3_99785
  L10_99792 = A0_99782
  L9_99791 = A0_99782.set_lable_text
  L11_99793 = A1_99783
  L9_99791 = L9_99791(L10_99792, L11_99793)
  L2_99784.Text = L9_99791
  L9_99791 = L2_99784.Size
  L9_99791 = L9_99791.h
  L10_99792 = L2_99784.Width
  L11_99793 = L5_99779
  L11_99793 = L11_99793(L10_99792 + L4_99778, -images.battle.bar_bg_r.Height / 2 - L9_99791)
  L2_99784.Pos = L11_99793
  A0_99782._lable = L2_99784
  L11_99793 = A0_99782._container
  L11_99793 = L11_99793.AddObject
  local L7_99789 = L11_99793, L2_99784
  L11_99793(L7_99789, L2_99784)
  local L8_99790 = L2_99784
end

local L6_99780 = Sandbox.Vector2f, L0_99774.class, L5_99779
local L7_99781 = L0_99774.class(L5_99779)

function L7_99781.initialize_bars(A0_99794, A1_99795)
  local L2_99796, L5_99799 = L3_99777, A0_99794.model
  L5_99799 = L5_99799.is_player
  L5_99799 = L5_99799(L5_99799)
  local L2_99796, L4_99798 = L2_99796(L5_99799, A0_99794), A0_99794
  A0_99794.bars = L2_99796
  if A1_99795 then
    L2_99796 = A0_99794.bars
    L2_99796 = L2_99796._transform
    L2_99796.ScaleX = -1
  end
  L2_99796 = A0_99794.bars
  L5_99799 = L2_99796
  L2_99796 = L2_99796.update_pos
  L4_99798 = A0_99794.pos_transform
  L4_99798 = L4_99798.TranslateX
  local L6_99800, L7_99801 = A0_99794.pos_transform.TranslateX, A0_99794:get_hp_pos()
  L2_99796(L5_99799, L4_99798, L6_99800, L7_99801, A0_99794:get_hp_pos())
end

function L7_99781.update(A0_99802, A1_99803)
  local L2_99804 = L6_99780.baseclass.update, A0_99802
  local L3_99805 = A0_99802, A1_99803
  L2_99804(L3_99805, A1_99803)
  local L4_99806 = A1_99803
  L2_99804 = A0_99802.root
  L3_99805 = A0_99802.position
  L3_99805 = L3_99805.y
  L3_99805 = L3_99805 + 1000
  L2_99804.Order = L3_99805
end

function L7_99781.show_hp_bar(A0_99807)
  local L1_99808 = L6_99780.baseclass.show_hp_bar, A0_99807
  L1_99808(A0_99807)
  local L2_99809 = A0_99807
  L1_99808 = A0_99807.model
  L2_99809 = A0_99807.model
  L2_99809 = L2_99809.hide_hp_level
  L2_99809 = L2_99809 - 1
  L1_99808.hide_hp_level = L2_99809
end

function L7_99781.hide_hp_bar(A0_99810)
  A0_99810.model.hide_hp_level = A0_99810.model.hide_hp_level + 1
  A0_99810.bars:hide()
  local L1_99811, L2_99812 = A0_99810.bars.hide, A0_99810.bars
end

function L7_99781.play_portal_anim(A0_99813)
  A0_99813.model.in_portal = true
  A0_99813:hide_hp_bar()
  A0_99813.cm.Alpha = 0
  A0_99813.portal_thread = Sandbox.LuaThread(function()
    L0_99774.pause(0.8)
    A0_99813:make_visible({alpha = 1, time = 0.5})
    local L2_99819 = A0_99813.make_visible
    L2_99819 = L0_99774.pause
    L2_99819(0.7)
    L2_99819 = A0_99813
    L2_99819 = L2_99819.show_hp_bar
    L2_99819(L2_99819)
    local L1_99818 = L2_99819
    L2_99819 = A0_99813.model
    L2_99819.in_portal = nil
    A0_99813.portal_thread = nil
  end)
  local L1_99814, L2_99815 = A0_99813.thread.AddThread, A0_99813.thread, A0_99813.portal_thread
  L1_99814(L2_99815, A0_99813.portal_thread)
  local L3_99816 = A0_99813.portal_thread
end

return L7_99781

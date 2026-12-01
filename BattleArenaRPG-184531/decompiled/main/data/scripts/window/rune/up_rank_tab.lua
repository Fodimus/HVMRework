local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.notification_popup"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.actions"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rune_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.rune_utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.scene_manager"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.enchantment.modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.rune.rank_delegate"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.rune.rank_simple_delegate"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "utils.animation"
L15_1 = L15_1(L16_1)
L16_1 = 0.565
L17_1 = 1
L18_1 = 0.35
L19_1 = L0_1.class
L20_1 = require
L21_1 = "ui.tab_page_base"
L20_1, L21_1, L22_1, L23_1 = L20_1(L21_1)
L19_1 = L19_1(L20_1, L21_1, L22_1, L23_1)
L20_1 = L12_1.show_msg_popup
L19_1.show_msg_popup = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L19_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/rune/rank_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = {}
  A0_2.used_runes = L2_2
  L2_2 = {}
  A0_2.runes_widgets = L2_2
end

L19_1._init = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.current_rune = nil
  L2_2 = {}
  A0_2.used_runes = L2_2
  L2_2 = A0_2._runes_tap_helper
  if L2_2 then
    L2_2 = A0_2._runes_tap_helper
    L3_2 = L2_2
    L2_2 = L2_2.reset
    L2_2(L3_2)
  end
  L2_2 = A0_2.error_msg_popup
  L3_2 = L2_2
  L2_2 = L2_2.hide
  L2_2(L3_2)
  L2_2 = A0_2.skeleton
  if L2_2 and not A1_2 then
    L2_2 = 1
    L3_2 = 4
    L4_2 = 1
    for L5_2 = L2_2, L3_2, L4_2 do
      L6_2 = A0_2.skeleton
      L6_2 = L6_2.object
      L7_2 = L6_2
      L6_2 = L6_2.RemoveAttachement
      L8_2 = "rune_place"
      L9_2 = L5_2
      L8_2 = L8_2 .. L9_2
      L6_2(L7_2, L8_2)
    end
    L2_2 = A0_2.skeleton
    L2_2 = L2_2.object
    L3_2 = L2_2
    L2_2 = L2_2.RemoveAttachement
    L4_2 = "rune_reward"
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.skeleton
    L2_2 = L2_2.object
    L3_2 = L2_2
    L2_2 = L2_2.RemoveAttachement
    L4_2 = "rune_unknown"
    L2_2(L3_2, L4_2)
  end
end

L19_1.reset = L20_1

function L20_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "page"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  A0_2.thread = L1_2
  L1_2 = L19_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.runes
  if L1_2 then
    L1_2 = next
    L2_2 = A0_2.runes
    L1_2 = L1_2(L2_2)
    if L1_2 then
      goto lbl_25
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.fill_runes
  L1_2(L2_2)
  ::lbl_25::
  L2_2 = A0_2
  L1_2 = A0_2.update_state
  L1_2(L2_2)
end

L19_1.on_show = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = Sandbox
  L3_2 = L3_2.ContainerBlend
  L3_2 = L3_2()
  L4_2 = Sandbox
  L4_2 = L4_2.Sprite
  L4_2 = L4_2()
  L6_2 = L3_2
  L5_2 = L3_2.AddObject
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L4_2.Image = A1_2
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Pos = L5_2
  L5_2 = A0_2.width
  L6_2 = A1_2.Width
  L5_2 = L5_2 / L6_2
  L6_2 = L16_1
  L5_2 = L5_2 / L6_2
  L7_2 = L3_2
  L6_2 = L3_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = A0_2.width
  L8_2 = -L8_2
  L8_2 = L8_2 * L5_2
  L8_2 = L8_2 - 2
  L9_2 = A0_2.height
  L9_2 = -L9_2
  L9_2 = L9_2 * L5_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.Translate = L7_2
  L6_2.Scale = L5_2
  L8_2 = L3_2
  L7_2 = L3_2.GetColorModificator
  L7_2 = L7_2(L8_2)
  if A2_2 then
    L7_2.Color = "#969696"
  else
    L7_2.Color = "#ffffff"
  end
  return L3_2
end

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2.skeleton
  if not L4_2 then
    return
  end
  L4_2 = 0
  L5_2 = 1
  L6_2 = 4
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A0_2.used_runes
    L9_2 = L9_2[L8_2]
    if not L9_2 then
      L9_2 = nil
    end
    if L9_2 then
      L4_2 = L4_2 + 1
    end
  end
  L5_2 = nil
  L6_2 = A0_2.locked_rune
  L6_2 = not L6_2 and L4_2 < 4
  L7_2 = A0_2.locked_rune
  if L7_2 or L4_2 == 4 then
    L7_2 = "rune_reward"
    if L7_2 then
      goto lbl_36
    end
  end
  L7_2 = "rune_unknown"
  ::lbl_36::
  if A2_2 then
    L8_2 = L8_1.runes
    L8_2 = L8_2.by_id
    L8_2 = L8_2[A2_2]
    L9_2 = L5_1.get_rune_icon
    L10_2 = L8_2.icon
    L9_2 = L9_2(L10_2)
    L5_2 = L9_2
  else
    L8_2 = A3_2 or L8_2
    if not A3_2 then
      L8_2 = 1
    end
    L9_2 = L5_1.get_rune_icon
    L10_2 = "rnd_rune_"
    L11_2 = L8_2
    L10_2 = L10_2 .. L11_2
    L9_2 = L9_2(L10_2)
    L5_2 = L9_2
  end
  L8_2 = A0_2.skeleton
  L8_2 = L8_2.object
  L9_2 = L8_2
  L8_2 = L8_2.RemoveAttachement
  L10_2 = "rune_reward"
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.skeleton
  L8_2 = L8_2.object
  L9_2 = L8_2
  L8_2 = L8_2.RemoveAttachement
  L10_2 = "rune_unknown"
  L8_2(L9_2, L10_2)
  L8_2 = L20_1
  L9_2 = A1_2
  L10_2 = L5_2
  L11_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = A0_2.skeleton
  L9_2 = L9_2.object
  L10_2 = L9_2
  L9_2 = L9_2.SetAttachement
  L11_2 = L7_2
  L12_2 = L8_2
  L9_2(L10_2, L11_2, L12_2)
end

L19_1.attach_result_rune = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2.skeleton
  if not L4_2 then
    return
  end
  L4_2 = "rune_place"
  L5_2 = A1_2
  L4_2 = L4_2 .. L5_2
  L5_2 = A0_2.skeleton
  L5_2 = L5_2.object
  L6_2 = L5_2
  L5_2 = L5_2.RemoveAttachement
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = L20_1
  L6_2 = A2_2
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.skeleton
  L6_2 = L6_2.object
  L7_2 = L6_2
  L6_2 = L6_2.SetAttachement
  L8_2 = L4_2
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
end

L19_1.attach_rune = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.skeleton
  if L2_2 then
    L2_2 = A0_2._wait_update
    if not L2_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L2_2 = "rune_place"
  L3_2 = A1_2
  L2_2 = L2_2 .. L3_2
  L3_2 = A0_2.skeleton
  L3_2 = L3_2.object
  L4_2 = L3_2
  L3_2 = L3_2.RemoveAttachement
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L19_1.deattach_rune = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = 0
  L2_2 = 1
  L3_2 = 4
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.runes_widgets
    L6_2 = L6_2[L5_2]
    L7_2 = A0_2.used_runes
    L7_2 = L7_2[L5_2]
    if not L7_2 then
      L7_2 = nil
    end
    if L7_2 then
      L9_2 = L6_2
      L8_2 = L6_2.findSkinWidget
      L10_2 = "minus"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = true
      L8_2 = L8_1.runes
      L8_2 = L8_2.by_id
      L9_2 = L7_2.id
      L8_2 = L8_2[L9_2]
      L9_2 = L5_1.get_rune_icon
      L10_2 = L8_2.icon
      L9_2 = L9_2(L10_2)
      L11_2 = A0_2
      L10_2 = A0_2.attach_rune
      L12_2 = L5_2
      L13_2 = L6_2
      L14_2 = L9_2
      L10_2(L11_2, L12_2, L13_2, L14_2)
      L1_2 = L1_2 + 1
    else
      L9_2 = L6_2
      L8_2 = L6_2.findSkinWidget
      L10_2 = "minus"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = false
      L9_2 = A0_2
      L8_2 = A0_2.deattach_rune
      L10_2 = L5_2
      L8_2(L9_2, L10_2)
    end
  end
  L2_2 = A0_2.locked_rune
  if L2_2 then
  elseif L1_2 == 4 then
    L2_2 = A0_2.skeleton
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.StartAnimation
    L4_2 = "3"
    L5_2 = 0
    L2_2(L3_2, L4_2, L5_2)
  elseif 0 < L1_2 then
    L2_2 = A0_2.skeleton
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.StartAnimation
    L4_2 = "2"
    L5_2 = 0
    L2_2(L3_2, L4_2, L5_2)
  else
    L2_2 = A0_2.skeleton
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.StartAnimation
    L4_2 = "1"
    L5_2 = 0
    L2_2(L3_2, L4_2, L5_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_buy_button
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_variants
  L2_2(L3_2)
end

L19_1.update_state = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = true
  if A2_2 then
    L4_2 = A2_2.id
    L5_2 = A1_2.id
    if L4_2 == L5_2 then
      L4_2 = A2_2.level
      L5_2 = A1_2.level
      if L4_2 == L5_2 then
        L4_2 = A1_2.count
        L4_2 = L4_2 - 1
        A1_2.count = L4_2
        L4_2 = A1_2.count
        L3_2 = 0 < L4_2
      end
    end
  end
  if L3_2 then
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = A0_2
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L8_1.runes_rank_up
  L1_2 = L1_2.by_id_sorted
  L1_2 = #L1_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L4_2 = L2_2
  L3_2 = L2_2.get_runes
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = A0_2.locked_rune
  L8_2 = pairs
  L9_2 = L3_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.def
    L13_2 = L13_2.quality
    L14_2 = L8_1.runes_rank_up
    L14_2 = L14_2.by_id
    L14_2 = L14_2[L13_2]
    L14_2 = L14_2.max_level
    L12_2.max_level = L14_2
    if L1_2 > L13_2 then
      L14_2 = L12_2.max_level
      L15_2 = L12_2.level
      if L14_2 <= L15_2 then
        L14_2 = L21_1
        L15_2 = L4_2
        L16_2 = L12_2
        L17_2 = L7_2
        L14_2(L15_2, L16_2, L17_2)
      else
        L14_2 = L21_1
        L15_2 = L5_2
        L16_2 = L12_2
        L17_2 = L7_2
        L14_2(L15_2, L16_2, L17_2)
      end
    else
      L14_2 = L21_1
      L15_2 = L6_2
      L16_2 = L12_2
      L17_2 = L7_2
      L14_2(L15_2, L16_2, L17_2)
    end
  end
  L8_2 = table
  L8_2 = L8_2.sort
  L9_2 = L4_2
  L10_2 = L5_1.common_rune_comp
  L8_2(L9_2, L10_2)
  L8_2 = table
  L8_2 = L8_2.sort
  L9_2 = L5_2
  L10_2 = L5_1.common_rune_comp
  L8_2(L9_2, L10_2)
  A0_2.runes = L4_2
  A0_2.runes_lv = L5_2
  A0_2.runes_max = L6_2
  L8_2 = ipairs
  L9_2 = A0_2.runes
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2
    L13_2.idx = L11_2
  end
  L8_2 = ipairs
  L9_2 = A0_2.runes_lv
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2
    L13_2.idx = L11_2
  end
  L8_2 = ipairs
  L9_2 = A0_2.runes_max
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2
    L13_2.idx = L11_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.update_area
  L8_2(L9_2)
  L8_2 = A0_2._runes_tap_helper
  if L8_2 then
    L8_2 = A0_2._runes_lv_delegate
    if L8_2 then
      L8_2 = A0_2._runes_tap_helper
      L9_2 = L8_2
      L8_2 = L8_2.update_data
      L10_2 = A0_2.runes
      L8_2(L9_2, L10_2)
      L8_2 = A0_2._runes_lv_delegate
      L9_2 = L8_2
      L8_2 = L8_2.update_data
      L10_2 = A0_2.runes_lv
      L8_2(L9_2, L10_2)
      L8_2 = A0_2._runes_max_delegate
      L9_2 = L8_2
      L8_2 = L8_2.update_data
      L10_2 = A0_2.runes_max
      L8_2(L9_2, L10_2)
      return
    end
  end
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "runes_list"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.findSkinWidget
  L11_2 = "list"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "runes_lv_list"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L10_2
  L11_2 = L10_2.findSkinWidget
  L13_2 = "list"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "runes_max_list"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = L12_2
  L13_2 = L12_2.findSkinWidget
  L15_2 = "list"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L13_1
  L15_2 = L9_2
  L16_2 = A0_2.runes
  L17_2 = A0_2
  L14_2 = L14_2(L15_2, L16_2, L17_2)
  A0_2._runes_tap_helper = L14_2
  L14_2 = A0_2._runes_tap_helper
  L9_2.delegate = L14_2
  L14_2 = L14_1
  L15_2 = L11_2
  L16_2 = A0_2.runes_lv
  L17_2 = A0_2
  L14_2 = L14_2(L15_2, L16_2, L17_2)
  A0_2._runes_lv_delegate = L14_2
  L14_2 = A0_2._runes_lv_delegate
  L11_2.delegate = L14_2
  L14_2 = L14_1
  L15_2 = L13_2
  L16_2 = A0_2.runes_max
  L17_2 = A0_2
  L14_2 = L14_2(L15_2, L16_2, L17_2)
  A0_2._runes_max_delegate = L14_2
  L14_2 = A0_2._runes_max_delegate
  L13_2.delegate = L14_2
end

L19_1.fill_runes = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = 2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "area"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "runes_list"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findSkinWidget
  L6_2 = "list"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "runes_lv_list"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findSkinWidget
  L8_2 = "list"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "runes_max_list"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findSkinWidget
  L10_2 = "list"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "separator_max"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "separator"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "choose_lb"
  L11_2 = L11_2(L12_2, L13_2)
  L5_2.visible = false
  L7_2.visible = false
  L9_2.visible = false
  L10_2.visible = false
  L11_2.visible = true
  L12_2 = L3_2.top
  L13_2 = next
  L14_2 = A0_2.runes
  L13_2 = L13_2(L14_2)
  if not L13_2 then
    L12_2 = -L1_2
    L11_2.visible = false
  end
  L13_2 = tonumber
  L15_2 = L4_2
  L14_2 = L4_2.getUserString
  L16_2 = "SubItemsCount"
  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L14_2(L15_2, L16_2)
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L14_2 = math
  L14_2 = L14_2.ceil
  L15_2 = A0_2.runes
  L15_2 = #L15_2
  L15_2 = L15_2 / L13_2
  L14_2 = L14_2(L15_2)
  L15_2 = L4_2.itemSize
  L16_2 = MyGUI
  L16_2 = L16_2.IntSize
  L17_2 = L4_2.size
  L17_2 = L17_2.width
  L18_2 = L14_2 * L15_2
  L18_2 = L18_2 + L1_2
  L16_2 = L16_2(L17_2, L18_2)
  L4_2.size = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntSize
  L17_2 = L4_2.size
  L17_2 = L17_2.width
  L18_2 = L14_2 * L15_2
  L18_2 = L18_2 + L1_2
  L16_2 = L16_2(L17_2, L18_2)
  L4_2.canvasSize = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntSize
  L17_2 = L3_2.size
  L17_2 = L17_2.width
  L18_2 = L14_2 * L15_2
  L18_2 = L18_2 + L1_2
  L16_2 = L16_2(L17_2, L18_2)
  L3_2.size = L16_2
  L16_2 = L4_2.height
  L16_2 = L12_2 + L16_2
  L12_2 = L16_2 + L1_2
  L16_2 = next
  L17_2 = A0_2.runes_lv
  L16_2 = L16_2(L17_2)
  if L16_2 then
    L10_2.visible = true
    L5_2.visible = true
    L16_2 = MyGUI
    L16_2 = L16_2.IntPoint
    L17_2 = L10_2.left
    L18_2 = L12_2
    L16_2 = L16_2(L17_2, L18_2)
    L10_2.position = L16_2
    L16_2 = L10_2.height
    L16_2 = L12_2 + L16_2
    L12_2 = L16_2 + L1_2
    L16_2 = math
    L16_2 = L16_2.ceil
    L17_2 = A0_2.runes_lv
    L17_2 = #L17_2
    L17_2 = L17_2 / L13_2
    L16_2 = L16_2(L17_2)
    L17_2 = MyGUI
    L17_2 = L17_2.IntSize
    L18_2 = L5_2.size
    L18_2 = L18_2.width
    L19_2 = L16_2 * L15_2
    L19_2 = L19_2 + L1_2
    L17_2 = L17_2(L18_2, L19_2)
    L5_2.size = L17_2
    L17_2 = MyGUI
    L17_2 = L17_2.IntPoint
    L18_2 = L5_2.left
    L19_2 = L12_2
    L17_2 = L17_2(L18_2, L19_2)
    L5_2.position = L17_2
    L17_2 = MyGUI
    L17_2 = L17_2.IntSize
    L18_2 = L6_2.size
    L18_2 = L18_2.width
    L19_2 = L16_2 * L15_2
    L19_2 = L19_2 + L1_2
    L17_2 = L17_2(L18_2, L19_2)
    L6_2.size = L17_2
    L17_2 = MyGUI
    L17_2 = L17_2.IntSize
    L18_2 = L6_2.size
    L18_2 = L18_2.width
    L19_2 = L16_2 * L15_2
    L19_2 = L19_2 + L1_2
    L17_2 = L17_2(L18_2, L19_2)
    L6_2.canvasSize = L17_2
    L17_2 = L6_2.height
    L17_2 = L12_2 + L17_2
    L12_2 = L17_2 + L1_2
  end
  L16_2 = next
  L17_2 = A0_2.runes_max
  L16_2 = L16_2(L17_2)
  if L16_2 then
    L9_2.visible = true
    L7_2.visible = true
    L16_2 = MyGUI
    L16_2 = L16_2.IntPoint
    L17_2 = L9_2.left
    L18_2 = L12_2
    L16_2 = L16_2(L17_2, L18_2)
    L9_2.position = L16_2
    L16_2 = L9_2.height
    L16_2 = L12_2 + L16_2
    L12_2 = L16_2 + L1_2
    L16_2 = math
    L16_2 = L16_2.ceil
    L17_2 = A0_2.runes_max
    L17_2 = #L17_2
    L17_2 = L17_2 / L13_2
    L16_2 = L16_2(L17_2)
    L17_2 = MyGUI
    L17_2 = L17_2.IntSize
    L18_2 = L7_2.size
    L18_2 = L18_2.width
    L19_2 = L16_2 * L15_2
    L19_2 = L19_2 + L1_2
    L17_2 = L17_2(L18_2, L19_2)
    L7_2.size = L17_2
    L17_2 = MyGUI
    L17_2 = L17_2.IntPoint
    L18_2 = L7_2.left
    L19_2 = L12_2
    L17_2 = L17_2(L18_2, L19_2)
    L7_2.position = L17_2
    L17_2 = MyGUI
    L17_2 = L17_2.IntSize
    L18_2 = L8_2.size
    L18_2 = L18_2.width
    L19_2 = L16_2 * L15_2
    L19_2 = L19_2 + L1_2
    L17_2 = L17_2(L18_2, L19_2)
    L8_2.size = L17_2
    L17_2 = MyGUI
    L17_2 = L17_2.IntSize
    L18_2 = L8_2.size
    L18_2 = L18_2.width
    L19_2 = L16_2 * L15_2
    L19_2 = L19_2 + L1_2
    L17_2 = L17_2(L18_2, L19_2)
    L8_2.canvasSize = L17_2
    L17_2 = L8_2.height
    L17_2 = L12_2 + L17_2
    L12_2 = L17_2 + L1_2
  end
  L16_2 = MyGUI
  L16_2 = L16_2.IntSize
  L17_2 = L2_2.canvasSize
  L17_2 = L17_2.width
  L18_2 = math
  L18_2 = L18_2.max
  L19_2 = 70
  L20_2 = L12_2
  L18_2, L19_2, L20_2 = L18_2(L19_2, L20_2)
  L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
  L2_2.canvasSize = L16_2
end

L19_1.update_area = L22_1

function L22_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2._wait_anim
  if L4_2 then
    return
  end
  L4_2 = A0_2.locked_rune
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.take_updated_rune
    L4_2(L5_2)
    L4_2 = false
    return L4_2
  end
  if A3_2 then
    L4_2 = A3_2.def
    L4_2 = L4_2.quality
    L5_2 = A2_2.def
    L5_2 = L5_2.quality
    if L4_2 ~= L5_2 then
      L4_2 = A0_2.error_msg_popup
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L7_2 = TRSTR
      L7_2 = L7_2["rune.need_same_rank"]
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = false
      return L4_2
    end
  end
  L4_2 = true
  return L4_2
end

L19_1.try_use_rune = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.skeleton
  if L1_2 then
    L1_2 = A0_2.skeleton
    L1_2 = L1_2.object
    L2_2 = L1_2
    L1_2 = L1_2.RemoveAttachement
    L3_2 = "rune_reward"
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.skeleton
    L1_2 = L1_2.object
    L2_2 = L1_2
    L1_2 = L1_2.RemoveAttachement
    L3_2 = "rune_unknown"
    L1_2(L2_2, L3_2)
  end
end

L19_1.on_add_rune_cancel = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.used_runes
  L3_2 = A1_2.idx
  L2_2[L3_2] = nil
  L3_2 = A0_2
  L2_2 = A0_2.update_state
  L2_2(L3_2)
end

L19_1.start_fly_from_rune = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L8_1.runes
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L4_2 = L8_1.runes_rank_up
  L4_2 = L4_2.by_id
  L5_2 = L3_2.quality
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.max_level
  L5_2 = {}
  L5_2.id = A1_2
  L5_2.level = A2_2
  L5_2.def = L3_2
  L5_2.max_level = L4_2
  return L5_2
end

L19_1.get_rune_data = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 1
  L3_2 = 4
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.used_runes
    L6_2 = L6_2[L5_2]
    if not L6_2 then
      L6_2 = A0_2.used_runes
      L6_2[L5_2] = A1_2
      break
    end
  end
end

L19_1.set_rune_data = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.set_rune_data
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_state
  L2_2(L3_2)
end

L19_1.on_rune_fly_end = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = L19_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.reset_locked_rune
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.reset
  L1_2(L2_2)
  L1_2 = {}
  A0_2.runes = L1_2
end

L19_1.on_hide = L22_1

function L22_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.reset
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_runes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_state
  L1_2(L2_2)
end

L19_1.on_show_modal = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L1_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.error_msg_popup = L1_2
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = A0_2.item_popup
    if not L1_2 then
      L1_2 = L1_1
      L2_2 = MyGUI
      L2_2 = L2_2.LayoutManager
      L2_2 = L2_2.getInstancePtr
      L2_2 = L2_2()
      L3_2 = L2_2
      L2_2 = L2_2.loadLayout
      L4_2 = "ui/common/baloon_title.layout"
      L5_2 = ""
      L6_2 = A0_2.root
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = L2_2[1]
      L1_2 = L1_2(L2_2)
      A0_2.item_popup = L1_2
    end
  end
  L1_2 = L8_1.settings
  L1_2 = L1_2.rune_update_rank_sacrifice
  L2_2 = 1
  L3_2 = L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "rune_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2.runes_widgets
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L8_2 = L6_2
    L7_2 = L6_2.findSkinWidget
    L9_2 = "minus_button"
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.eventMouseButtonClick
    
    function L10_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_rune_click
      L3_3 = L6_2
      L4_3 = L5_2
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L8_2(L9_2, L10_2)
  end
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "scene_anim"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L15_1.load_skeleton_animation
  L5_2 = {}
  L5_2.skelet = "/images/animations/rune_update.nxa"
  L5_2.shared = true
  L6_2 = L16_1
  L5_2.scale = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.window
  L5_2 = L5_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = L4_2.controller
  L5_2(L6_2, L7_2)
  A0_2.skeleton = L4_2
  L5_2 = A0_2.skeleton
  L5_2 = L5_2.controller
  L6_2 = L5_2
  L5_2 = L5_2.StartAnimation
  L7_2 = "1"
  L8_2 = 0
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = {}
  L6_2 = 7
  L7_2 = 7
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = L4_2.transform
  L6_2.Translate = L5_2
  L3_2.object = L2_2
  L7_2 = L2_2
  L6_2 = L2_2.AddObject
  L8_2 = L4_2.container
  L6_2(L7_2, L8_2)
end

L19_1.create_ui_elements = L22_1

function L22_1(A0_2)
  local L1_2
end

L19_1.get_need_notification = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L19_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._wait_anim
  if L2_2 then
    L2_2 = A0_2._wait_anim
    L2_2 = L2_2 - A1_2
    A0_2._wait_anim = L2_2
    L2_2 = A0_2._wait_anim
    if L2_2 <= 0 then
      L2_2 = A0_2.window
      L3_2 = L2_2
      L2_2 = L2_2.unlock
      L2_2(L3_2)
      A0_2._wait_anim = nil
    end
    L2_2 = A0_2._wait_update
    if L2_2 then
      L2_2 = A0_2._wait_update
      L2_2 = L2_2 - A1_2
      A0_2._wait_update = L2_2
      L2_2 = A0_2._wait_update
      if L2_2 <= 0 then
        A0_2._wait_update = nil
        L3_2 = A0_2
        L2_2 = A0_2.update_state
        L2_2(L3_2)
      end
    end
  end
end

L19_1.update = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "update_btn"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "do_update"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "describe"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "take_btn"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.locked_rune
  if L5_2 then
    L4_2.visible = true
    L1_2.visible = false
    L2_2.visible = false
    L3_2.visible = false
    return
  end
  L4_2.visible = false
  L5_2 = A0_2.used_runes
  L6_2 = true
  L7_2 = 0
  L8_2 = nil
  L9_2 = pairs
  L10_2 = L5_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L7_2 = L7_2 + 1
    L8_2 = L13_2
  end
  if L7_2 < 4 then
    L6_2 = false
  end
  L9_2 = L7_2 == 4
  L1_2.visible = L9_2
  if L8_2 then
    L9_2 = L8_2.def
    L10_2 = L9_2.quality
    L11_2 = L8_1.runes_rank_up
    L11_2 = L11_2.by_id
    L12_2 = L10_2 + 1
    L11_2 = L11_2[L12_2]
    L12_2 = L11_2.price
    L13_2 = L5_1.configure_purchase_button
    L14_2 = L1_2
    L15_2 = L12_2
    L16_2 = L7_1.currency
    L16_2 = L16_2.gold
    L17_2 = nil
    L13_2(L14_2, L15_2, L16_2, L17_2)
  else
    L9_2 = TRSTR
    L9_2 = L9_2["rune.update_rank.bnt"]
    L1_2.caption = L9_2
  end
  L1_2.stateSelected = L6_2
  L9_2 = L1_2.visible
  L9_2 = not L9_2
  L3_2.visible = L9_2
  L9_2 = L1_2.visible
  L2_2.visible = L9_2
end

L19_1.update_buy_button = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = 1
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L3_2 = L9_2.quality
    L10_2 = L9_2.prob
    L4_2 = L4_2 + L10_2
    L10_2 = L9_2.prob
    if L10_2 == 100 then
      L10_2 = L10_1.get_rune_by_tq
      L11_2 = L9_2.type
      L12_2 = L3_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L6_1.fill_layout
      L12_2 = A2_2
      L13_2 = L10_2.id
      L11_2(L12_2, L13_2)
      L12_2 = A0_2
      L11_2 = A0_2.attach_result_rune
      L13_2 = A2_2
      L14_2 = L10_2.id
      L11_2(L12_2, L13_2, L14_2)
      return
    end
  end
  L5_2 = L6_1.fill_rnd_rune
  L6_2 = A2_2
  L7_2 = {}
  L7_2.quality = L3_2
  L8_2 = {}
  L9_2 = L4_2 < 100
  L8_2.disabled = L9_2
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.attach_result_rune
  L7_2 = A2_2
  L8_2 = nil
  L9_2 = L3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L19_1.fill_result = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = A1_2
  L3_2 = A1_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = A1_2.width
  L4_2 = 32
  L5_2 = 5
  L6_2 = #A0_2
  L7_2 = math
  L7_2 = L7_2.ceil
  L8_2 = L4_2 * L6_2
  L9_2 = L6_2 - 1
  L9_2 = L5_2 * L9_2
  L8_2 = L8_2 + L9_2
  L8_2 = L3_2 - L8_2
  L8_2 = L8_2 / 2
  L7_2 = L7_2(L8_2)
  L8_2 = ipairs
  L9_2 = A0_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = A1_2
    L13_2 = A1_2.createWidget
    L15_2 = "Widget"
    L16_2 = "nx_rune_32"
    L17_2 = MyGUI
    L17_2 = L17_2.IntCoord
    L18_2 = L7_2
    L19_2 = 0
    L20_2 = L4_2
    L21_2 = L4_2
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
    L18_2 = MyGUI
    L18_2 = L18_2.Align
    L18_2 = L18_2()
    L19_2 = ""
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L14_2 = L7_2 + L4_2
    L7_2 = L14_2 + L5_2
    L14_2 = L10_1.get_rune_by_tq
    L15_2 = L12_2.type
    L16_2 = L12_2.quality
    L14_2 = L14_2(L15_2, L16_2)
    if not L14_2 then
      L15_2 = L6_1.fill_rnd_rune
      L16_2 = L13_2
      L17_2 = {}
      L18_2 = L12_2.quality
      L17_2.quality = L18_2
      L15_2(L16_2, L17_2)
    else
      L15_2 = L6_1.fill_layout
      L16_2 = L13_2
      L17_2 = L14_2.id
      L15_2(L16_2, L17_2)
    end
    L16_2 = L13_2
    L15_2 = L13_2.findSkinWidget
    L17_2 = "x_value"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = L12_2.prob
    L17_2 = "%"
    L16_2 = L16_2 .. L17_2
    L15_2.caption = L16_2
    L13_2.inheritsPick = false
    L16_2 = L13_2
    L15_2 = L13_2.eventMouseButtonClick
    
    function L17_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L1_3 = A2_2
      if L1_3 then
        L1_3 = L14_2
        if L1_3 then
          L1_3 = A2_2.item_popup
          L2_3 = L1_3
          L1_3 = L1_3.show_on_widget
          L3_3 = L13_2
          L4_3 = TRSTR
          L5_3 = "rune."
          L6_3 = L14_2.group_id
          L7_3 = ".name"
          L5_3 = L5_3 .. L6_3 .. L7_3
          L4_3 = L4_3[L5_3]
          L1_3(L2_3, L3_3, L4_3)
        end
      end
    end
    
    L15_2(L16_2, L17_2)
  end
end

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "varians_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "varians_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "rune_result"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L4_2 = A0_2.locked_rune
  if L4_2 then
    L4_2 = L22_1
    L5_2 = {}
    L6_2 = {}
    L6_2.prob = 100
    L7_2 = A0_2.locked_rune
    L7_2 = L7_2.def
    L7_2 = L7_2.quality
    L6_2.quality = L7_2
    L7_2 = A0_2.locked_rune
    L7_2 = L7_2.def
    L7_2 = L7_2.type
    L6_2.type = L7_2
    L5_2[1] = L6_2
    L6_2 = L2_2
    L7_2 = nil
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L6_1.fill_layout
    L5_2 = L3_2
    L6_2 = A0_2.locked_rune
    L6_2 = L6_2.id
    L4_2(L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.attach_result_rune
    L6_2 = L3_2
    L7_2 = A0_2.locked_rune
    L7_2 = L7_2.id
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = {}
  A0_2.variants = L4_2
  L4_2 = {}
  L5_2 = A0_2.used_runes
  L6_2 = 0
  L7_2 = 1
  L8_2 = pairs
  L9_2 = L5_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L6_2 = L6_2 + 1
    L13_2 = L12_2.def
    L13_2 = L13_2.type
    L14_2 = L12_2.def
    L14_2 = L14_2.type
    L14_2 = L4_2[L14_2]
    if not L14_2 then
      L14_2 = 0
    end
    L14_2 = L14_2 + 1
    L4_2[L13_2] = L14_2
    L13_2 = L12_2.def
    L13_2 = L13_2.quality
    L7_2 = L13_2 + 1
  end
  if L6_2 < 1 then
    L8_2 = L22_1
    L9_2 = {}
    L10_2 = {}
    L10_2.prob = 100
    L10_2.quality = L7_2
    L9_2[1] = L10_2
    L10_2 = L2_2
    L11_2 = nil
    L8_2(L9_2, L10_2, L11_2)
    L3_2.visible = false
    return
  end
  L8_2 = {}
  L9_2 = L8_1.settings
  L9_2 = L9_2.rune_update_rank_sacrifice
  L10_2 = 100 / L9_2
  L11_2 = pairs
  L12_2 = L4_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L8_2
    L18_2 = {}
    L18_2.type = L14_2
    L19_2 = L15_2 * L10_2
    L18_2.prob = L19_2
    L18_2.quality = L7_2
    L16_2(L17_2, L18_2)
  end
  L11_2 = L22_1
  L12_2 = L8_2
  L13_2 = L2_2
  L14_2 = A0_2
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = A0_2
  L11_2 = A0_2.fill_result
  L13_2 = L8_2
  L14_2 = L3_2
  L11_2(L12_2, L13_2, L14_2)
end

L19_1.update_variants = L23_1

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2._wait_anim
  if L3_2 then
    return
  end
  L3_2 = A0_2.used_runes
  L3_2 = L3_2[A2_2]
  if not L3_2 then
    return
  end
  L4_2 = A0_2._runes_tap_helper
  L5_2 = L4_2
  L4_2 = L4_2.use_item_minus
  L6_2 = A1_2
  L7_2 = L3_2
  L8_2 = A2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L19_1.on_rune_click = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A1_2.stateSelected
  if not L2_2 then
    return
  end
  L2_2 = {}
  L3_2 = 1
  L4_2 = 4
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.used_runes
    L7_2 = L7_2[L6_2]
    if not L7_2 then
      return
    end
    L8_2 = false
    L9_2 = ipairs
    L10_2 = L2_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.id
      L15_2 = L7_2.id
      if L14_2 == L15_2 then
        L14_2 = L13_2.l
        L15_2 = L7_2.level
        if L14_2 == L15_2 then
          L14_2 = L13_2.c
          L14_2 = L14_2 + 1
          L13_2.c = L14_2
          L8_2 = true
          break
        end
      end
    end
    if not L8_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = {}
      L12_2 = L7_2.id
      L11_2.id = L12_2
      L11_2.c = 1
      L12_2 = L7_2.level
      L11_2.l = L12_2
      L9_2(L10_2, L11_2)
    end
  end
  L3_2 = L4_1.instance
  L4_2 = L8_1.runes
  L4_2 = L4_2.by_id
  L5_2 = L2_2[1]
  L5_2 = L5_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.quality
  L6_2 = L8_1.runes_rank_up
  L6_2 = L6_2.by_id
  L7_2 = L5_2 + 1
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2.price
  L8_2 = L3_2.model
  L8_2 = L8_2.user
  L9_2 = L8_2
  L8_2 = L8_2.get_resource
  L10_2 = L7_1.currency
  L10_2 = L10_2.gold
  L8_2 = L8_2(L9_2, L10_2)
  if L7_2 > L8_2 then
    L9_2 = L2_1.need_more_gold
    L10_2 = {}
    L10_2.cost = L7_2
    L9_2(L10_2)
    return
  end
  L9_2 = L9_1.rune_rank_up
  L10_2 = {}
  L10_2.runes = L2_2
  L9_2 = L9_2(L10_2)
  L11_2 = L3_2
  L10_2 = L3_2.execute
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L10_2 = ui_event_sound
    L11_2 = "snd_magic_attack_1"
    L10_2(L11_2)
    L10_2 = L9_2.new_rune_id
    L11_2 = L9_2.new_rune_level
    L12_2 = L8_1.runes
    L12_2 = L12_2.by_id
    L12_2 = L12_2[L10_2]
    L13_2 = L12_2.quality
    L14_2 = A0_2.window
    L15_2 = L14_2
    L14_2 = L14_2.update_rune_data
    L16_2 = L9_2.new_rune_id
    L17_2 = L9_2.new_rune_level
    L14_2(L15_2, L16_2, L17_2)
    L14_2 = A0_2.window
    L15_2 = L14_2
    L14_2 = L14_2.set_changes
    L14_2(L15_2)
    L15_2 = A0_2
    L14_2 = A0_2.get_rune_data
    L16_2 = L9_2.new_rune_id
    L17_2 = L9_2.new_rune_level
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L16_2 = A0_2
    L15_2 = A0_2.save_locked_rune
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
    L15_2 = {}
    L16_2 = "improve_rune_rank"
    L15_2[1] = L16_2
    L16_2 = application
    L16_2 = L16_2.stat
    L17_2 = L16_2
    L16_2 = L16_2.spent
    L18_2 = {}
    L19_2 = L7_1.currency
    L19_2 = L19_2._tostring
    L20_2 = L9_2.currency
    L19_2 = L19_2[L20_2]
    L18_2.currency = L19_2
    L19_2 = L9_2.spent_currency
    L18_2.amount = L19_2
    L18_2.mechanics = L15_2
    L19_2 = L4_1.instance
    L19_2 = L19_2.model
    L19_2 = L19_2.user
    L19_2 = L19_2.resources
    L20_2 = L7_1.currency
    L20_2 = L20_2._tostring
    L21_2 = L9_2.currency
    L20_2 = L20_2[L21_2]
    L19_2 = L19_2[L20_2]
    L18_2.value = L19_2
    L16_2(L17_2, L18_2)
    L16_2 = L5_1.spent_runes_stat
    L17_2 = L2_2
    L18_2 = L15_2
    L16_2(L17_2, L18_2)
    L16_2 = application
    L16_2 = L16_2.stat
    L17_2 = L16_2
    L16_2 = L16_2.send_event
    L18_2 = "rune_upgrade"
    L19_2 = L0_1.merge
    L20_2 = L15_2
    L21_2 = {}
    L21_2.type = "items"
    L21_2.sub_type = "rune"
    L21_2.item = L10_2
    L21_2.value = L13_2
    L21_2.count = L11_2
    L19_2, L20_2, L21_2 = L19_2(L20_2, L21_2)
    L16_2(L17_2, L18_2, L19_2, L20_2, L21_2)
    L16_2 = A0_2.window
    L17_2 = L16_2
    L16_2 = L16_2.lock
    L16_2(L17_2)
    L16_2 = L17_1
    A0_2._wait_anim = L16_2
    L16_2 = L18_1
    A0_2._wait_update = L16_2
    L16_2 = A0_2.skeleton
    L16_2 = L16_2.controller
    L17_2 = L16_2
    L16_2 = L16_2.StartAnimation
    L18_2 = "4"
    L19_2 = 1
    L16_2(L17_2, L18_2, L19_2)
    L16_2 = A0_2.skeleton
    L16_2 = L16_2.controller
    L17_2 = L16_2
    L16_2 = L16_2.AddAnimation
    L18_2 = "5"
    L19_2 = 0
    L16_2(L17_2, L18_2, L19_2)
    L17_2 = A0_2
    L16_2 = A0_2.reset
    L18_2 = true
    L16_2(L17_2, L18_2)
    L17_2 = A0_2
    L16_2 = A0_2.fill_runes
    L16_2(L17_2)
    L17_2 = A0_2
    L16_2 = A0_2.update_state
    L16_2(L17_2)
  end
end

L19_1.on_update_btn_MouseButtonClick = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A2_2.def
  L4_2 = L4_2.quality
  if A3_2 <= L4_2 then
    L4_2 = A0_2.error_msg_popup
    L5_2 = L4_2
    L4_2 = L4_2.show_on_widget
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2["rune.update_rank.max_popup"]
    L4_2(L5_2, L6_2, L7_2)
  else
    L4_2 = A2_2.max_level
    L5_2 = A2_2.level
    if L4_2 > L5_2 then
      L4_2 = A0_2.error_msg_popup
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L7_2 = TRSTR
      L7_2 = L7_2["rune.need_update_lv"]
      L4_2(L5_2, L6_2, L7_2)
    end
  end
  L4_2 = true
  return L4_2
end

L19_1.on_simple_item_click = L23_1

function L23_1(A0_2, A1_2)
  A0_2.locked_rune = A1_2
end

L19_1.save_locked_rune = L23_1

function L23_1(A0_2)
  local L1_2
  A0_2.locked_rune = nil
end

L19_1.reset_locked_rune = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.StartAnimation
  L3_2 = "6"
  L4_2 = 1
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.skeleton
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.AddAnimation
  L3_2 = "1"
  L4_2 = 0
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rune_result"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L2_2 = L3_1.drop_widget
  L3_2 = L1_2
  L4_2 = L11_1.current_scene
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.reset_locked_rune
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.reset
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_runes
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_state
  L2_2(L3_2)
end

L19_1.take_updated_rune = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.take_updated_rune
  L2_2(L3_2)
end

L19_1.on_take_btn_MouseButtonClick = L23_1
return L19_1

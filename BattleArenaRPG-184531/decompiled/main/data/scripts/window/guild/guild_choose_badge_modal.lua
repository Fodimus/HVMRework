local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.guild_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.guild.icons"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.parent_visible = true
L4_1.name = "guild_choose_badge_modal"

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = L3_1.fg
  L3_2 = math
  L3_2 = L3_2.random
  L4_2 = L3_1.fg
  L4_2 = #L4_2
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  L1_2.fg = L2_2
  L2_2 = L4_1.update_badge
  L3_2 = L1_2
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  return L1_2
end

L4_1.get_random_badge = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 then
    L2_2 = L0_1.indexof
    L3_2 = L3_1.bg
    L4_2 = "flag_"
    L5_2 = A1_2
    L4_2 = L4_2 .. L5_2
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = "flag_"
      L3_2 = A1_2
      L2_2 = L2_2 .. L3_2
      A0_2.bg = L2_2
  end
  else
    A0_2.bg = nil
  end
end

L4_1.update_badge = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/guild/choose_badge_window.layout"
  L3_2 = L0_1.indexof
  L4_2 = L3_1.bg
  L5_2 = A1_2.bg
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.current_bg = L3_2
  L3_2 = L0_1.indexof
  L4_2 = L3_1.fg
  L5_2 = A1_2.fg
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.current_fg = L3_2
  A0_2.guild_id = A2_2
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "image"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "empty"
  L5_2 = L5_2(L6_2, L7_2)
  if A2_2 then
    L5_2.visible = false
    L4_2.visible = true
    L6_2 = application
    L6_2 = L6_2.resources
    L7_2 = L6_2
    L6_2 = L6_2.GetImage
    L8_2 = "gamedata/art/guild_icon/"
    L9_2 = A1_2[A2_2]
    L10_2 = A3_2
    L8_2 = L8_2 .. L9_2 .. L10_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.image = L6_2
  else
    L5_2.visible = true
    L4_2.visible = false
  end
end

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2, L4_2, L5_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L5_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.bg
  L4_2 = A0_2.current_bg
  L5_2 = L2_1.bg_ext
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L5_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "fg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.fg
  L4_2 = A0_2.current_fg
  L5_2 = L2_1.fg_ext
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.on_change_icon
  L1_2(L2_2)
end

L4_1.on_show = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  if A2_2 then
    if 1 < A2_2 then
      A2_2 = A2_2 - 1
    else
      if not A3_2 then
        L5_2 = #A1_2
        if L5_2 then
          goto lbl_13
          A2_2 = L5_2 or A2_2
        end
      end
      A2_2 = nil
    end
    ::lbl_13::
  else
    A2_2 = #A1_2
  end
  L5_2 = L5_1
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  return A2_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  if A2_2 then
    L5_2 = #A1_2
    if A2_2 < L5_2 then
      A2_2 = A2_2 + 1
    else
      if not A3_2 then
        L5_2 = 1
        if L5_2 then
          goto lbl_14
          A2_2 = L5_2 or A2_2
        end
      end
      A2_2 = nil
    end
    ::lbl_14::
  else
    A2_2 = 1
  end
  L5_2 = L5_1
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  return A2_2
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.current_bg
  if L1_2 then
    L1_2 = string
    L1_2 = L1_2.find
    L2_2 = L3_1.bg
    L3_2 = A0_2.current_bg
    L2_2 = L2_2[L3_2]
    L3_2 = "flag_"
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 == 1 then
      A0_2.current_fg = nil
      L1_2 = L5_1
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "fg"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = L3_1.fg
      L4_2 = A0_2.current_fg
      L5_2 = L2_1.fg_ext
      L1_2(L2_2, L3_2, L4_2, L5_2)
    end
  end
end

L4_1.on_bg_changed = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L6_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.bg
  L4_2 = A0_2.current_bg
  L5_2 = A0_2.current_fg
  L6_2 = L2_1.bg_ext
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.current_bg = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.on_bg_changed
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.on_change_icon
  L1_2(L2_2)
end

L4_1.on_bg_prev_MouseButtonClick = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L7_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.bg
  L4_2 = A0_2.current_bg
  L5_2 = A0_2.current_fg
  L6_2 = L2_1.bg_ext
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.current_bg = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.on_bg_changed
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.on_change_icon
  L1_2(L2_2)
end

L4_1.on_bg_next_MouseButtonClick = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L6_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "fg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.fg
  L4_2 = A0_2.current_fg
  L5_2 = A0_2.current_bg
  L6_2 = L2_1.fg_ext
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.current_fg = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.on_change_icon
  L1_2(L2_2)
end

L4_1.on_fg_prev_MouseButtonClick = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L7_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "fg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.fg
  L4_2 = A0_2.current_fg
  L5_2 = A0_2.current_bg
  L6_2 = L2_1.fg_ext
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.current_fg = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.on_change_icon
  L1_2(L2_2)
end

L4_1.on_fg_next_MouseButtonClick = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.get_badge
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.setup_guild_icon
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_2
  L5_2 = false
  L6_2 = A0_2.guild_id
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L4_1.on_change_icon = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2
  A0_2.accepted = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L4_1.on_confirm_MouseButtonClick = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = A0_2.current_fg
  if L2_2 then
    L2_2 = L3_1.fg
    L3_2 = A0_2.current_fg
    L2_2 = L2_2[L3_2]
  end
  L1_2.fg = L2_2
  L2_2 = A0_2.current_bg
  if L2_2 then
    L2_2 = L3_1.bg
    L3_2 = A0_2.current_bg
    L2_2 = L2_2[L3_2]
  end
  L1_2.bg = L2_2
  return L1_2
end

L4_1.get_badge = L8_1
return L4_1

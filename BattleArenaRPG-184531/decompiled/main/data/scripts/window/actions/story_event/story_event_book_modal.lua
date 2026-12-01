local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.actions.story_event.book"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.name = "story_event_book_modal"

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/story_event/book_window.layout"
  A0_2._time = 1
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = 1
  end
  A0_2._book_chapter = L2_2
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._time
  if 1 < L3_2 then
    L3_2 = A0_2._time
    L3_2 = L3_2 - 1
    A0_2._time = L3_2
    L3_2 = A0_2._action_info
    L3_2 = L3_2.end_at
    if not L3_2 then
      L3_2 = 0
    end
    L3_2 = L3_2 - L2_2
    if L3_2 < 0 then
      A0_2._need_close = true
    end
    L4_2 = A0_2._need_close
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.close
      L4_2(L5_2)
    end
  end
end

L4_1.update = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.story_event
  L5_2 = L3_2
  L4_2 = L3_2.get_stage_stars
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2._earned_stars = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.count_unlocked_chapters
  L4_2, L5_2 = L4_2(L5_2)
  A0_2._all_chapters_count = L5_2
  A0_2._count_chapters = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.get_info
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2._action_info = L4_2
  L4_2 = L3_1
  L5_2 = A0_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "book_animation"
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  A0_2.book = L4_2
  L4_2 = A0_2.book
  L5_2 = L4_2
  L4_2 = L4_2.load
  L4_2(L5_2)
  L4_2 = A0_2._action_info
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.setup_book
    L6_2 = "open"
    L4_2(L5_2, L6_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
  end
end

L4_1.on_show = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.story_event
  L4_2 = L2_2
  L3_2 = L2_2.get_main_rewards
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L4_2 = 1
  L5_2 = 1
  L6_2 = ipairs
  L7_2 = L3_2.free
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.before_art
    if L11_2 then
      L5_2 = L5_2 + 1
      L11_2 = L10_2.progress_target
      L12_2 = A0_2._earned_stars
      if L11_2 < L12_2 then
        L4_2 = L4_2 + 1
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L4_1.count_unlocked_chapters = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.story_event
  L5_2 = L3_2
  L4_2 = L3_2.get_info
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2._action_info = L4_2
  L4_2 = A0_2._action_info
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.setup_book
    L4_2(L5_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.close
    L4_2(L5_2)
  end
end

L4_1.on_show_modal = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_page
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_buttons
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
end

L4_1.setup_book = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.book
  L3_2 = L2_2
  L2_2 = L2_2.setup_page
  L4_2 = A0_2._book_chapter
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1.setup_page = L5_1

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._book_chapter
  if not L1_2 then
    return
  end
  L1_2 = A0_2.book
  L2_2 = L1_2
  L1_2 = L1_2.page_is_animating
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  L1_2 = A0_2._book_chapter
  L1_2 = L1_2 - 1
  if L1_2 <= 0 then
    return
  end
  A0_2._book_chapter = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_page
  L4_2 = "prev"
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_buttons
  L2_2(L3_2)
end

L4_1.on_prev_button_MouseButtonClick = L5_1

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._book_chapter
  if not L1_2 then
    return
  end
  L1_2 = A0_2.book
  L2_2 = L1_2
  L1_2 = L1_2.page_is_animating
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  L1_2 = A0_2._book_chapter
  L1_2 = L1_2 + 1
  L2_2 = A0_2._count_chapters
  if not L2_2 then
    L2_2 = 1
  end
  if L1_2 > L2_2 then
    return
  end
  A0_2._book_chapter = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_page
  L4_2 = "next"
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_pointer
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_buttons
  L2_2(L3_2)
end

L4_1.on_nex_button_MouseButtonClick = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pointer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._count_chapters
  if L2_2 then
    L2_2 = A0_2._count_chapters
    if not (L2_2 <= 1) then
      goto lbl_13
    end
  end
  L1_2.visible = false
  do return end
  ::lbl_13::
  L2_2 = A0_2._count_chapters
  L3_2 = A0_2._pointers
  if not L3_2 then
    L3_2 = {}
    A0_2._pointers = L3_2
    L3_2 = 0
    L4_2 = 18
    L5_2 = 1
    L6_2 = L2_2
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L10_2 = L1_2
      L9_2 = L1_2.createWidget
      L11_2 = "MultistateWidget"
      L12_2 = "nx_book_dot"
      L13_2 = MyGUI
      L13_2 = L13_2.IntCoord
      L14_2 = L8_2 - 1
      L14_2 = L14_2 * L4_2
      L14_2 = L3_2 + L14_2
      L15_2 = 0
      L16_2 = 8
      L17_2 = 8
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
      L14_2 = MyGUI
      L14_2 = L14_2.Align
      L15_2 = "Center"
      L14_2 = L14_2(L15_2)
      L15_2 = ""
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      L10_2 = A0_2._book_chapter
      if L8_2 == L10_2 then
        L10_2 = 0
        if L10_2 then
          goto lbl_50
        end
      end
      L10_2 = 1
      ::lbl_50::
      L9_2.multistate = L10_2
      L10_2 = A0_2._pointers
      L10_2[L8_2] = L9_2
    end
    L5_2 = L4_2 * L2_2
    L5_2 = L5_2 - 10
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = L5_2
    L8_2 = L1_2.height
    L6_2 = L6_2(L7_2, L8_2)
    L1_2.size = L6_2
    L6_2 = 480 - L5_2
    L6_2 = L6_2 / 2
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = L6_2
    L9_2 = L1_2.top
    L7_2 = L7_2(L8_2, L9_2)
    L1_2.position = L7_2
  else
    L3_2 = 1
    L4_2 = L2_2
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L7_2 = A0_2._pointers
      L7_2 = L7_2[L6_2]
      L8_2 = A0_2._book_chapter
      if L6_2 == L8_2 then
        L8_2 = 0
        if L8_2 then
          goto lbl_84
        end
      end
      L8_2 = 1
      ::lbl_84::
      L7_2.multistate = L8_2
    end
  end
end

L4_1.set_pointer = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "prev_button"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "nex_button"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "active_button"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._count_chapters
  if L4_2 then
    L4_2 = A0_2._count_chapters
    if not (L4_2 <= 1) then
      goto lbl_22
    end
  end
  L1_2.visible = false
  L2_2.visible = false
  do return end
  ::lbl_22::
  L4_2 = A0_2._count_chapters
  L5_2 = A0_2._book_chapter
  L5_2 = 1 < L5_2
  L1_2.visible = L5_2
  L5_2 = A0_2._book_chapter
  L5_2 = L4_2 > L5_2
  L2_2.visible = L5_2
  L5_2 = A0_2._book_chapter
  L5_2 = L5_2 == L4_2
  L3_2.visible = L5_2
end

L4_1.set_buttons = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L4_1.on_close_MouseButtonClick = L5_1
return L4_1

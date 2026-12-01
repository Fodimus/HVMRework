local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.resource_drop_label"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.actions"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L2_1
L6_1 = L6_1(L7_1)
L6_1.parent_visible = true

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L6_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/actions/bingo_titans/not_enough_skips.layout"
  A0_2.timer = 0
  A0_2.reskin = A1_2
  A0_2.price = A2_2
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_layout
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_button"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "wnd_caption"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["bingo_titans.skip_quest"]
  L4_2.caption = L5_2
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.bingo_titans
  L6_2 = L4_2
  L5_2 = L4_2.has_advance_donate_pass
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L1_2.visible = false
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "window"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2 = L5_2.coord
    L5_2.height = 130
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "pass_icon"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = false
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "window"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.coord = L5_2
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "skip_description"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["bingo_titans.info_skips"]
    L6_2.caption = L7_2
  else
    L6_2 = L4_2
    L5_2 = L4_2.has_donate_pass
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "pass_icon"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = application
      L6_2 = L6_2.resources
      L7_2 = L6_2
      L6_2 = L6_2.GetDelayedImage
      L8_2 = "gamedata/art/bingo_titans/"
      L9_2 = A0_2.reskin
      L10_2 = "/icon_pass_advanced.nxi"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.image = L6_2
      L5_2 = TRSTR
      L5_2 = L5_2.bingo_titans_upgrade_neutral
      L1_2.caption = L5_2
    else
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "pass_icon"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = application
      L6_2 = L6_2.resources
      L7_2 = L6_2
      L6_2 = L6_2.GetDelayedImage
      L8_2 = "gamedata/art/bingo_titans/"
      L9_2 = A0_2.reskin
      L10_2 = "/icon_pass_gold.nxi"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.image = L6_2
      L5_2 = TRSTR
      L5_2 = L5_2["inventory.get"]
      L1_2.caption = L5_2
    end
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "attack_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "icon"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.setUserString
  L9_2 = "icon"
  L10_2 = "icons.currency.bingo_skip"
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L4_1
  L8_2 = L5_2
  L9_2 = A0_2
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.bingo_skip_label = L7_2
  L7_2 = L5_1.configure_bingo_skip_label
  L8_2 = A0_2.bingo_skip_label
  L7_2(L8_2)
end

L6_1.on_show = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_bingo_skip_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.info = L3_2
end

L6_1.get_skip_info = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_skip_info
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "next_timer_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "full_timer_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "skip_description"
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.visible = true
  L6_2 = L1_2.model
  L6_2 = L6_2.actions
  L6_2 = L6_2.bingo_titans
  L8_2 = L6_2
  L7_2 = L6_2.has_advance_donate_pass
  L9_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["bingo_titans.more_skips"]
    L10_2 = "#0fe7ff"
    L11_2 = L3_1.timediff_tostring
    L12_2 = A0_2.info
    L12_2 = L12_2.next_get_time
    L11_2 = L11_2(L12_2)
    L10_2 = L10_2 .. L11_2
    L8_2.next = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L3_2.caption = L7_2
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["bingo_titans.full_skips"]
    L10_2 = "#0fe7ff"
    L11_2 = L3_1.timediff_tostring
    L12_2 = A0_2.info
    L12_2 = L12_2.max_get_time
    L11_2 = L11_2(L12_2)
    L10_2 = L10_2 .. L11_2
    L8_2.full = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L4_2.caption = L7_2
    L7_2 = TRSTR
    L7_2 = L7_2["bingo_titans.info_skips"]
    L5_2.caption = L7_2
  else
    L8_2 = L6_2
    L7_2 = L6_2.has_donate_pass
    L9_2 = L2_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = L0_1.format
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["bingo_titans.more_skips"]
      L10_2 = "#0fe7ff"
      L11_2 = L3_1.timediff_tostring
      L12_2 = A0_2.info
      L12_2 = L12_2.next_get_time
      L11_2 = L11_2(L12_2)
      L10_2 = L10_2 .. L11_2
      L8_2.next = L10_2
      L8_2[1] = L9_2
      L7_2 = L7_2(L8_2)
      L3_2.caption = L7_2
      L7_2 = L0_1.format
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["bingo_titans.full_skips"]
      L10_2 = "#0fe7ff"
      L11_2 = L3_1.timediff_tostring
      L12_2 = A0_2.info
      L12_2 = L12_2.max_get_time
      L11_2 = L11_2(L12_2)
      L10_2 = L10_2 .. L11_2
      L8_2.full = L10_2
      L8_2[1] = L9_2
      L7_2 = L7_2(L8_2)
      L4_2.caption = L7_2
      L7_2 = TRSTR
      L7_2 = L7_2["bingo_titans.skip_full_upgrade"]
      L5_2.caption = L7_2
    else
      L7_2 = A0_2.info
      L7_2 = L7_2.max
      L8_2 = A0_2.price
      if not (L7_2 < L8_2) then
        L7_2 = A0_2.info
        L7_2 = L7_2.current
        L8_2 = A0_2.price
        if not (L7_2 < L8_2) then
          goto lbl_164
        end
      end
      L7_2 = A0_2.info
      L7_2 = L7_2.max
      L8_2 = A0_2.info
      L8_2 = L8_2.current
      if L7_2 == L8_2 then
        L7_2 = MyGUI
        L7_2 = L7_2.IntPoint
        L8_2 = 9
        L9_2 = 14
        L7_2 = L7_2(L8_2, L9_2)
        L3_2.position = L7_2
        L7_2 = TRSTR
        L7_2 = L7_2["bingo_titans.skip_full_max"]
        L3_2.caption = L7_2
        L4_2.visible = false
        L7_2 = TRSTR
        L7_2 = L7_2["bingo_titans.skip_full_buy"]
        L5_2.caption = L7_2
        L7_2 = MyGUI
        L7_2 = L7_2.IntPoint
        L8_2 = 9
        L9_2 = 46
        L7_2 = L7_2(L8_2, L9_2)
        L5_2.position = L7_2
      else
        L7_2 = L0_1.format
        L8_2 = {}
        L9_2 = TRSTR
        L9_2 = L9_2["bingo_titans.more_skips"]
        L10_2 = "#0fe7ff"
        L11_2 = L3_1.timediff_tostring
        L12_2 = A0_2.info
        L12_2 = L12_2.next_get_time
        L11_2 = L11_2(L12_2)
        L10_2 = L10_2 .. L11_2
        L8_2.next = L10_2
        L8_2[1] = L9_2
        L7_2 = L7_2(L8_2)
        L3_2.caption = L7_2
        L7_2 = L0_1.format
        L8_2 = {}
        L9_2 = TRSTR
        L9_2 = L9_2["bingo_titans.full_skips"]
        L10_2 = "#0fe7ff"
        L11_2 = L3_1.timediff_tostring
        L12_2 = A0_2.info
        L12_2 = L12_2.max_get_time
        L11_2 = L11_2(L12_2)
        L10_2 = L10_2 .. L11_2
        L8_2.full = L10_2
        L8_2[1] = L9_2
        L7_2 = L7_2(L8_2)
        L4_2.caption = L7_2
        L7_2 = TRSTR
        L7_2 = L7_2["bingo_titans.skip_full_buy"]
        L5_2.caption = L7_2
      end
    end
  end
  ::lbl_164::
end

L6_1.fill_layout = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
  L2_2 = require
  L3_2 = "window.choose_pass.choose_bingo_titans_pass"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L6_1.on_pass_button_MouseButtonClick = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.bingo_skip_label
  if L1_2 then
    L1_2 = A0_2.bingo_skip_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_close
  L1_2()
end

L6_1.on_close = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L6_1.on_close_button_MouseButtonClick = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.timer
  L2_2 = L2_2 - A1_2
  A0_2.timer = L2_2
  L2_2 = A0_2.timer
  if L2_2 <= 0 then
    L2_2 = A0_2.timer
    L2_2 = L2_2 + 1
    A0_2.timer = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.fill_layout
    L2_2(L3_2)
  end
end

L6_1.update = L7_1
return L6_1

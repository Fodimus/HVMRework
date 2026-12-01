local L0_211632, L4_211636 = require, "utils.common"
L0_211632 = L0_211632(L4_211636)
L4_211636 = require
local L4_211636, L2_211634 = L4_211636("ui.notification_popup"), "ui.notification_popup"
L2_211634 = require
L2_211634 = L2_211634("client.context")
local L3_211635 = L0_211632.class()

function L3_211635._init(A0_211637, A1_211638, A2_211639)
  A0_211637._window = assert(A2_211639)
  local L3_211640 = MyGUI.LayoutManager.getInstancePtr()
  local L4_211641 = L1_211633
  local L6_211643 = L3_211640.loadLayout, L3_211640, "ui/actions/hero_event/prev_point_popup.layout"
  local L7_211644 = L3_211640, "ui/actions/hero_event/prev_point_popup.layout", ""
  local L8_211645 = "ui/actions/hero_event/prev_point_popup.layout", "", A1_211638
  local L6_211643, L9_211646 = L6_211643(L7_211644, L8_211645, "", A1_211638), ""
  L6_211643 = L6_211643[1]
  L4_211641 = L4_211641(L6_211643)
  A0_211637.root = L4_211641
end

function L3_211635.show(A0_211647, A1_211648, A2_211649, A3_211650)
  local L4_211651
  L4_211651 = A3_211650 or {}
  local L5_211652, L6_211653 = A0_211647.root.findWidget, A0_211647.root, "descr"
  L5_211652 = L5_211652(L6_211653, "descr")
  L5_211652.caption = A2_211649
  L6_211653 = A0_211647.root
  L6_211653 = L6_211653.widget
  local L7_211654 = L6_211653.findWidget, L6_211653, "go_to"
  L7_211654 = L7_211654(L6_211653, "go_to")
  local L8_211655, L9_211656 = L6_211653.findWidget, L6_211653, "_content"
  local L8_211655, L10_211657 = L8_211655(L9_211656, "_content"), "_content"
  L9_211656 = 11
  L10_211657 = 11
  local L11_211658 = MyGUI.IntPoint, L8_211655.left
  L11_211658 = L11_211658(L8_211655.left, L9_211656)
  L8_211655.position = L11_211658
  L11_211658 = L5_211652.textSize
  L11_211658 = L11_211658.height
  L5_211652.size = MyGUI.IntSize(L5_211652.width, L11_211658)
  L8_211655.size = MyGUI.IntSize(L8_211655.width, L11_211658)
  L9_211656 = L9_211656 + L11_211658 + L10_211657
  if not L4_211651.hide_button then
    L7_211654.visible = true
    L7_211654.position = MyGUI.IntPoint(L7_211654.left, L9_211656)
    L9_211656 = L9_211656 + L7_211654.height + L10_211657
  else
    L7_211654.visible = false
  end
  L6_211653.size = MyGUI.IntSize(L6_211653.width, L9_211656)
  L7_211654:eventMouseButtonPressed(function()
    A0_211647.root:hide()
    local L2_211664 = A0_211647._window, A0_211647:find_prev_point()
    L2_211664._show_preview = A0_211647:find_prev_point()
    L2_211664 = A0_211647._window
    L2_211664 = L2_211664.close
    if L2_211664 then
      L2_211664 = A0_211647._window
      L2_211664 = L2_211664.close
      L2_211664(L2_211664)
      local L1_211663 = L2_211664
    end
  end)
  local L12_211659, L13_211660 = A0_211647.root.show_on_widget, A0_211647.root, A1_211648
  L12_211659(L13_211660, A1_211648)
  local L14_211661 = A1_211648
end

function L3_211635.close(A0_211665)
  A0_211665.root:close()
  local L2_211666 = A0_211665.root.close
end

function L3_211635.find_prev_point(A0_211667)
  local L1_211668, L2_211669
  L1_211668 = L2_211634.instance
  L1_211668 = L1_211668.model
  L1_211668 = L1_211668.hero_event_enemy_map
  L2_211669 = A0_211667._window
  L2_211669 = L2_211669.opponent
  if L2_211669 then
    L2_211669 = A0_211667._window
    L2_211669 = L2_211669.opponent
    L2_211669 = L2_211669.id
    if L2_211669 then
      goto lbl_15
    end
  end
  L2_211669 = A0_211667._window
  L2_211669 = L2_211669._point_id
  ::lbl_15::
  local L3_211670, L4_211671 = L1_211668.find_prev_point, L1_211668, nil
  do return L3_211670(L4_211671, L2_211669 or 1) end
  local L5_211672 = L2_211669 or 1
end

return L3_211635

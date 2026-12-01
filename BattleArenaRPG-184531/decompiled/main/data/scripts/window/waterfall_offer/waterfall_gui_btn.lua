local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.time"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L3_1 = L3_1()

function L4_1(A0_2)
  local L1_2
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/waterfall_offer/gui_btn.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  A0_2._layout = L2_2
  L2_2 = A0_2._layout
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonClick
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_click
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
  return A0_2
end

L3_1.create_gui_btn = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L0_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.waterfall_offer
  L4_2 = L3_2
  L3_2 = L3_2.get_active_offer
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2._layout
    L4_2.visible = true
    L4_2 = A0_2._layout
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "w_icon"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = images
    L5_2 = L5_2.icons
    L6_2 = "waterfall_"
    L7_2 = L3_2.def
    L7_2 = L7_2.type
    L6_2 = L6_2 .. L7_2
    L5_2 = L5_2[L6_2]
    L4_2.image = L5_2
    L5_2 = A0_2._layout
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "w_timer"
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = L3_2
    L6_2 = L3_2.get_end_at
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2 - A1_2
    L7_2 = 0 < L6_2
    L5_2.visible = L7_2
    if 0 < L6_2 then
      L7_2 = L2_1.timediff_tostring
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      L5_2.caption = L7_2
    end
  else
    L4_2 = A0_2._layout
    L4_2.visible = true
  end
end

L3_1.update = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L0_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.waterfall_offer
  L3_2 = L2_2
  L2_2 = L2_2.get_active_offer
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if L2_2 then
    L3_2 = require
    L4_2 = "window.waterfall_offer."
    L5_2 = L2_2.def
    L5_2 = L5_2.type
    L6_2 = "_modal"
    L4_2 = L4_2 .. L5_2 .. L6_2
    L3_2 = L3_2(L4_2)
    L3_2 = L3_2()
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
  end
end

L3_1.on_click = L4_1
return L3_1

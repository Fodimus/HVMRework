local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.actions.special_actions"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "alerts.mechanics_closed"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.depths_chaos
  A0_2._depths_chaos = L1_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.depths_chaos
  L3_2 = L1_2
  L2_2 = L1_2.get
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.active
  if L3_2 then
    L4_2 = L1_2
    L3_2 = L1_2.on_click
    L3_2(L4_2)
  else
    L3_2 = L1_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.user
    L4_2 = L3_2
    L3_2 = L3_2.get_team_level
    L3_2 = L3_2(L4_2)
    L4_2 = L2_2.def
    L4_2 = L4_2.level
    if L3_2 < L4_2 then
      L4_2 = application
      L4_2 = L4_2.thread
      L5_2 = L4_2
      L4_2 = L4_2.AddThread
      
      function L6_2()
        local L0_3, L1_3, L2_3
        L0_3 = L4_1
        L1_3 = "depths_chaos"
        L2_3 = L2_2.def
        L2_3 = L2_3.level
        L0_3 = L0_3(L1_3, L2_3)
        L2_3 = L0_3
        L1_3 = L0_3.show
        L1_3(L2_3)
        L2_3 = L0_3
        L1_3 = L0_3.wait_close
        L1_3(L2_3)
      end
      
      L4_2(L5_2, L6_2)
    else
      L4_2 = L1_1.instance
      L5_2 = L4_2
      L4_2 = L4_2.server_time
      L4_2 = L4_2(L5_2)
      L5_2 = L2_2.completed_view_time
      if L5_2 then
        L5_2 = L2_2.completed_view_time
        if L4_2 < L5_2 then
          L6_2 = L1_2
          L5_2 = L1_2.on_click
          L5_2(L6_2)
      end
      else
        L5_2 = L3_1.show
        L6_2 = {}
        L7_2 = TRSTR
        L7_2 = L7_2["depths_chaos.lock_caption"]
        L6_2.caption = L7_2
        L7_2 = TRSTR
        L7_2 = L7_2["depths_chaos.lock_text"]
        L6_2.text = L7_2
        L6_2.sound = "tap_gui"
        L5_2(L6_2)
      end
    end
  end
end

L5_1.on_building_click = L6_1
return L5_1

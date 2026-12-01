local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "map.game_building"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.message_box"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L3_1
L6_1 = L6_1(L7_1)
L7_1 = 0.5

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L6_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = assert
  L4_2 = A1_2.category
  L3_2 = L3_2(L4_2)
  A0_2._category = L3_2
end

L6_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.need_refresh = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.set_notification
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.change_notification_state = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.is_summoned = A1_2
  A0_2.can_summoned_permanently = A2_2
  if A1_2 or A2_2 then
    L3_2 = A0_2._container
    L3_2.Visible = true
    L3_2 = A0_2._skeleton
    L3_2 = L3_2.controller
    L4_2 = L3_2
    L3_2 = L3_2.StartAnimation
    if A1_2 then
      L5_2 = "Loop"
      if L5_2 then
        goto lbl_18
      end
    end
    L5_2 = "Disabled"
    ::lbl_18::
    L6_2 = 0
    L3_2(L4_2, L5_2, L6_2)
  else
    L3_2 = A0_2._container
    L3_2.Visible = false
  end
end

L6_1.change_summon_state = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = "shop_"
  L2_2 = A0_2._category
  L1_2 = L1_2 .. L2_2
  L2_2 = L4_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2[L1_2]
  L5_2 = L2_2
  L4_2 = L2_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.is_summoned
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.can_summoned_permanently
  L6_2 = L6_2(L7_2)
  L8_2 = A0_2
  L7_2 = A0_2.change_summon_state
  L9_2 = L5_2
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2.is_summoned
  if L7_2 then
    L8_2 = L3_2
    L7_2 = L3_2.need_refresh
    L9_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.change_notification_state
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  else
    L8_2 = A0_2
    L7_2 = A0_2.set_notification
    L9_2 = A0_2.is_summoned
    L7_2(L8_2, L9_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.enable_action_notification
  L7_2(L8_2)
end

L6_1.update_visual = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = "shop_"
  L2_2 = A0_2._category
  L1_2 = L1_2 .. L2_2
  L2_2 = L4_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2[L1_2]
  L5_2 = L2_2
  L4_2 = L2_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.is_summoned
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.can_summoned_permanently
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.is_summoned
  if L7_2 == L5_2 then
    L7_2 = A0_2.can_summoned_permanently
    if L7_2 == L6_2 then
      goto lbl_24
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.change_summon_state
  L9_2 = L5_2
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
  ::lbl_24::
  L7_2 = A0_2.is_summoned
  if L7_2 then
    L8_2 = L3_2
    L7_2 = L3_2.need_refresh
    L9_2 = L4_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2.need_refresh
    if L7_2 ~= L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2.change_notification_state
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
end

L6_1.check_update_state = L8_1
return L6_1

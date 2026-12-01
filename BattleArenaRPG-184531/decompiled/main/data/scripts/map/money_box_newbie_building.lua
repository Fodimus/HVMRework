local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.special_action_building"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.check_updated
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._skeleton
  if L3_2 then
    L3_2 = A0_2._is_ready
    if L3_2 ~= L2_2 then
      A0_2._is_ready = L2_2
      L3_2 = A0_2._skeleton
      L3_2 = L3_2.controller
      L4_2 = L3_2
      L3_2 = L3_2.StartAnimation
      if L2_2 then
        L5_2 = "Loop"
        if L5_2 then
          goto lbl_19
        end
      end
      L5_2 = "Idle"
      ::lbl_19::
      L6_2 = 0
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L5_1.update_animation = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ""
  L3_2 = A0_2._next_update
  if L3_2 then
    L3_2 = 0
    L4_2 = L2_1.instance
    L5_2 = L4_2.model
    L5_2 = L5_2.actions
    L6_2 = A0_2._action
    L5_2 = L5_2[L6_2]
    L6_2 = L3_1.money_box_newbie_levels
    L6_2 = L6_2.by_id
    L7_2 = L5_2.level
    L6_2 = L6_2[L7_2]
    if L6_2 then
      L8_2 = L5_2
      L7_2 = L5_2.get_current_buy_point
      L7_2 = L7_2(L8_2)
      L8_2 = L6_2.points
      L8_2 = L8_2.by_num
      L8_2 = L8_2[L7_2]
      if L8_2 then
        L3_2 = L8_2.gems
      end
    end
    L7_2 = L4_1.int_to_string
    L8_2 = L3_2
    L7_2 = L7_2(L8_2)
    L8_2 = TRSTR
    L8_2 = L8_2.icon_gems
    L2_2 = L7_2 .. L8_2
  end
  return L2_2
end

L5_1.get_name = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
end

L5_1.fix_selection_scale = L6_1
return L5_1

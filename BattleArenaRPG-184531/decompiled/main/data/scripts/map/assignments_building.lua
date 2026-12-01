local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.game_building"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.is_unlocked
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  if L1_2 then
    L4_2 = true
    return L4_2
  end
  L4_2 = L2_1.instance
  L4_2 = L4_2.available
  L5_2 = L4_2
  L4_2 = L4_2.have_pet
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = true
    return L5_2
  end
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L3_1.is_unlocked = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.assignments
  L5_2 = L3_2
  L4_2 = L3_2.get_next_update
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2._next_update = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.need_reset
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.have_completed
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 or L5_2 then
    L6_2 = true
    return L6_2
  end
  L6_2 = require
  L7_2 = "map.pets_summon_building"
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2.check_updated
  L6_2 = L6_2()
  if L6_2 then
    return L6_2
  end
  L7_2 = require
  L8_2 = "map.pets_info_building"
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2.check_updated
  L7_2 = L7_2()
  return L7_2
end

L3_1.check_updated = L4_1

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.check_updated
    L2_2 = L2_2(L3_2)
    L4_2 = A0_2
    L3_2 = A0_2.change_state
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.hide_sublabels
    L2_2(L3_2)
  end
end

L3_1.update_visual = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.set_notification
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.change_state = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._next_update
  if L4_2 then
    L4_2 = A0_2._next_update
    if L3_2 >= L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.check_updated
      L4_2 = L4_2(L5_2)
      L6_2 = A0_2
      L5_2 = A0_2.change_state
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    end
  end
end

L3_1.check_update_state = L4_1
return L3_1

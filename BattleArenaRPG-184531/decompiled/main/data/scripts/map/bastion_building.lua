local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.game_building"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.bastion
  L5_2 = L1_2
  L4_2 = L1_2.get_user_profile_data
  L6_2 = "last_bastion_season"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1
  L6_2 = L5_2
  L5_2 = L5_2.get_bastion_season
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = false
  L7_2 = false
  L9_2 = L3_2
  L8_2 = L3_2.is_active
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L9_2 = L3_2
    L8_2 = L3_2.get_active_phase
    L8_2 = L8_2(L9_2)
    L10_2 = L3_2
    L9_2 = L3_2.can_attack
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L7_2 = L9_2
  else
    L8_2 = L1_2.model
    L8_2 = L8_2.bastion_road
    L9_2 = L8_2
    L8_2 = L8_2.has_avail_trophy_reward
    L10_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2)
    L6_2 = L8_2
  end
  L8_2 = L6_2 or L8_2
  L8_2 = L7_2 or L8_2
  L8_2 = L5_2 or L8_2
  L8_2 = L6_2 or L7_2 or not L4_2 or L5_2 and L4_2 ~= L5_2
  return L8_2
end

L4_1.check_updated = L5_1

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.baseclass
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

L4_1.update_visual = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.set_notification
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.change_state = L5_1

function L5_1(A0_2)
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

L4_1.check_update_state = L5_1
return L4_1

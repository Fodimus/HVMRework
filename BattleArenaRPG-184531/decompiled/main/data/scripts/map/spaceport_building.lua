local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "map.game_building"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.spaceport_class"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.spaceport
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.shop_spaceport
  L6_2 = L1_2
  L5_2 = L1_2.get_user_profile_data
  L7_2 = "last_spaceport_view_time"
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = 0
  end
  L7_2 = L1_2
  L6_2 = L1_2.get_begin_of_local_day
  L8_2 = L4_1.day_reset_time
  L8_2 = L8_2()
  L9_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L5_2 < L6_2
  L9_2 = L4_2
  L8_2 = L4_2.need_refresh
  L10_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L4_2
  L9_2 = L4_2.get_next_refresh_time_from
  L11_2 = L2_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = math
  L10_2 = L10_2.min
  L11_2 = L6_2 + 86400
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  A0_2._next_update = L10_2
  L10_2 = L7_2 or L10_2
  if not L7_2 then
    L10_2 = L8_2
  end
  return L10_2
end

L5_1.check_updated = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.have_new = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.set_notification
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1.change_state = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L3_1.instance
    L3_2 = L2_2.model
    L3_2 = L3_2.user
    L4_2 = L3_2.spaceport
    L5_2 = L4_2
    L4_2 = L4_2.get_max_exist_level
    L4_2 = L4_2(L5_2)
    L5_2 = L3_2.spaceport
    L6_2 = L5_2
    L5_2 = L5_2.get_current_complexity
    L5_2 = L5_2(L6_2)
    L6_2 = L4_2
    L7_2 = L5_2
    L8_2 = 2
    L9_2 = -1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = L1_1.spaceport_levels
      L11_2 = L11_2.by_spaceport_complexity
      L12_2 = L10_2 - 1
      L11_2 = L11_2[L12_2]
      L11_2 = #L11_2
      L6_2 = L6_2 - L11_2
    end
    L8_2 = A0_2
    L7_2 = A0_2.set_sublabels
    L9_2 = {}
    L10_2 = L0_1.format
    L11_2 = {}
    L12_2 = TRSTR
    L12_2 = L12_2["building.spaceport.suffix_format"]
    L13_2 = TRSTR
    L14_2 = "battle.hardness."
    L15_2 = L5_2
    L14_2 = L14_2 .. L15_2
    L13_2 = L13_2[L14_2]
    L11_2.hardness = L13_2
    L11_2.level = L6_2
    L11_2[1] = L12_2
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2)
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L9_2[3] = L12_2
    L9_2[4] = L13_2
    L9_2[5] = L14_2
    L9_2[6] = L15_2
    L7_2(L8_2, L9_2)
    L8_2 = A0_2
    L7_2 = A0_2.check_updated
    L7_2 = L7_2(L8_2)
    L9_2 = A0_2
    L8_2 = A0_2.change_state
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.hide_sublabels
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.enable_action_notification
  L2_2(L3_2)
end

L5_1.update_visual = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = L3_1.instance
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

L5_1.check_update_state = L6_1
return L5_1

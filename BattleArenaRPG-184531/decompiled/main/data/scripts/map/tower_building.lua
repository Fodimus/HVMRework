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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.islands
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_collect_time
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.collect_time = L4_2
end

L3_1._init = L4_1

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L2_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.islands
    L4_2 = L2_2
    L3_2 = L2_2.get_level
    L3_2 = L3_2(L4_2)
    L5_2 = A0_2
    L4_2 = A0_2.set_sublabels
    L6_2 = {}
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["building.island_tower.suffix_format"]
    L8_2.level = L3_2
    L8_2[1] = L9_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L6_2[3] = L9_2
    L4_2(L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.set_notification
    L7_2 = A0_2
    L6_2 = A0_2.check_need_notifications
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.hide_sublabels
    L2_2(L3_2)
  end
end

L3_1.update_visual = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.islands
  L3_2 = L1_2.model
  L3_2 = L3_2.islands_history
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.shop_islands
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2 = L5_2(L6_2)
  L7_2 = L2_2
  L6_2 = L2_2.need_collect_mines
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2 = true
    return L6_2
  end
  L7_2 = L1_2
  L6_2 = L1_2.get_user_profile_data
  L8_2 = "view_islands_history"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = ipairs
  L9_2 = L3_2
  L8_2 = L3_2.get_defend_events
  L8_2 = L8_2(L9_2)
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    if L6_2 then
      if not L6_2 then
        goto lbl_38
      end
      L12_2 = L11_2.at
      if not (L6_2 < L12_2) then
        goto lbl_38
      end
    end
    L12_2 = true
    do return L12_2 end
    ::lbl_38::
  end
  L8_2 = L2_2
  L7_2 = L2_2.has_available_chest
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2 = true
    return L7_2
  end
  L8_2 = L2_2
  L7_2 = L2_2.is_shop_available
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L8_2 = L4_2
    L7_2 = L4_2.need_refresh
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L7_2 = false
  return L7_2
end

L3_1.check_need_notifications = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.collect_time
    if L1_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.collect_time
  if L2_2 > L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.check_need_notifications
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.set_notification
      L5_2 = true
      L3_2(L4_2, L5_2)
      A0_2.collect_time = nil
    end
  end
end

L3_1.check_update_state = L4_1
return L3_1
